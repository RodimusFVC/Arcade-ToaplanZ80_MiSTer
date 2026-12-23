8000: 70        ld   (hl),b
8001: 80        add  a,b
8002: 70        ld   (hl),b
8003: 80        add  a,b
8004: 70        ld   (hl),b
8005: 80        add  a,b
8006: 70        ld   (hl),b
8007: 80        add  a,b
8008: d9        exx
8009: 80        add  a,b
800a: 46        ld   b,(hl)
800b: 81        add  a,c
800c: a3        and  e
800d: 81        add  a,c
800e: e4 81 31  call po,$3181
8011: 82        add  a,d
8012: 31 82 56  ld   sp,$5682
8015: 82        add  a,d
8016: 9f        sbc  a,a
8017: 82        add  a,d
8018: 04        inc  b
8019: 83        add  a,e
801a: 65        ld   h,l
801b: 83        add  a,e
801c: 82        add  a,d
801d: 83        add  a,e
801e: b3        or   e
801f: 83        add  a,e
8020: f4 83 f4  call p,$F483
8023: 83        add  a,e
8024: f4 83 f5  call p,$F583
8027: 83        add  a,e
8028: 02        ld   (bc),a
8029: 84        add  a,h
802a: 1b        dec  de
802b: 84        add  a,h
802c: 34        inc  (hl)
802d: 84        add  a,h
802e: 3d        dec  a
802f: 84        add  a,h
8030: 96        sub  (hl)
8031: 84        add  a,h
8032: 96        sub  (hl)
8033: 84        add  a,h
8034: 96        sub  (hl)
8035: 84        add  a,h
8036: 97        sub  a
8037: 84        add  a,h
8038: ac        xor  h
8039: 84        add  a,h
803a: c1        pop  bc
803b: 84        add  a,h
803c: de 84     sbc  a,$84
803e: f3        di
803f: 84        add  a,h
8040: 10 85     djnz $7FC7
8042: 10 85     djnz $7FC9
8044: 10 85     djnz $7FCB
8046: 45        ld   b,l
8047: 85        add  a,l
8048: 7e        ld   a,(hl)
8049: 85        add  a,l
804a: bf        cp   a
804b: 85        add  a,l
804c: fc 85 31  call m,$3185
804f: 86        add  a,(hl)
8050: 8e        adc  a,(hl)
8051: 86        add  a,(hl)
8052: bb        cp   e
8053: 86        add  a,(hl)
8054: d8        ret  c
8055: 86        add  a,(hl)
8056: e1        pop  hl
8057: 86        add  a,(hl)
8058: 1a        ld   a,(de)
8059: 87        add  a,a
805a: 53        ld   d,e
805b: 87        add  a,a
805c: 70        ld   (hl),b
805d: 87        add  a,a
805e: 75        ld   (hl),l
805f: 87        add  a,a
8060: a2        and  d
8061: 87        add  a,a
8062: f3        di
8063: 87        add  a,a
8064: 20 88     jr   nz,$7FEE
8066: 21 88 26  ld   hl,$2688
8069: 88        adc  a,b
806a: 53        ld   d,e
806b: 88        adc  a,b
806c: 74        ld   (hl),h
806d: 88        adc  a,b
806e: a1        and  c
806f: 88        adc  a,b
8070: 00        nop
8071: 11 00 92  ld   de,$9200
8074: 05        dec  b
8075: 02        ld   (bc),a
8076: 04        inc  b
8077: 92        sub  d
8078: 06 07     ld   b,$07
807a: 06 94     ld   b,$94
807c: 08        ex   af,af'
807d: 14        inc  d
807e: 8a        adc  a,d
807f: ab        xor  e
8080: 0b        dec  bc
8081: 11 0c 92  ld   de,$920C
8084: 0c        inc  c
8085: 07        rlca
8086: 08        ex   af,af'
8087: 92        sub  d
8088: 0e 01     ld   c,$01
808a: 20 94     jr   nz,$8020
808c: 0f        rrca
808d: 11 c4 ab  ld   de,$ABC4
8090: 13        inc  de
8091: 0b        dec  bc
8092: 40        ld   b,b
8093: ab        xor  e
8094: 17        rla
8095: 03        inc  bc
8096: 20 94     jr   nz,$802C
8098: 18 12     jr   $80AC
809a: 44        ld   b,h
809b: ac        xor  h
809c: 1b        dec  de
809d: 15        dec  d
809e: 6a        ld   l,d
809f: ac        xor  h
80a0: 1c        inc  e
80a1: 04        inc  b
80a2: 00        nop
80a3: 92        sub  d
80a4: 21 00 20  ld   hl,$2000
80a7: 94        sub  h
80a8: 22 11 04  ld   ($0411),hl
80ab: 92        sub  d
80ac: 24        inc  h
80ad: 17        rla
80ae: 0c        inc  c
80af: 92        sub  d
80b0: 28 07     jr   z,$80B9
80b2: 54        ld   d,h
80b3: 94        sub  h
80b4: 2b        dec  hl
80b5: 04        inc  b
80b6: 80        add  a,b
80b7: 94        sub  h
80b8: 2d        dec  l
80b9: 13        inc  de
80ba: 08        ex   af,af'
80bb: 92        sub  d
80bc: 2f        cpl
80bd: 04        inc  b
80be: e2 94 34  jp   po,$3494
80c1: 04        inc  b
80c2: 06 94     ld   b,$94
80c4: 36 01     ld   (hl),$01
80c6: 08        ex   af,af'
80c7: 92        sub  d
80c8: 39        add  hl,sp
80c9: 15        dec  d
80ca: 08        ex   af,af'
80cb: 92        sub  d
80cc: 3a 07 0c  ld   a,($0C07)
80cf: 92        sub  d
80d0: 3d        dec  a
80d1: 0f        rrca
80d2: 04        inc  b
80d3: 92        sub  d
80d4: 3f        ccf
80d5: 0a        ld   a,(bc)
80d6: 00        nop
80d7: 92        sub  d
80d8: ff        rst  $38
80d9: 01 09 0c  ld   bc,$0C09
80dc: 92        sub  d
80dd: 02        ld   (bc),a
80de: 0c        inc  c
80df: 06 94     ld   b,$94
80e1: 04        inc  b
80e2: 00        nop
80e3: 20 94     jr   nz,$8079
80e5: 06 0f     ld   b,$0F
80e7: 04        inc  b
80e8: a4        and  h
80e9: 08        ex   af,af'
80ea: 05        dec  b
80eb: 06 94     ld   b,$94
80ed: 0a        ld   a,(bc)
80ee: 0b        dec  bc
80ef: 4e        ld   c,(hl)
80f0: a4        and  h
80f1: 0d        dec  c
80f2: 0d        dec  c
80f3: 9e        sbc  a,(hl)
80f4: a4        and  h
80f5: 0e 08     ld   c,$08
80f7: 3a 94 10  ld   a,($1094)
80fa: 0d        dec  c
80fb: 9e        sbc  a,(hl)
80fc: a4        and  h
80fd: 13        inc  de
80fe: 0d        dec  c
80ff: 9e        sbc  a,(hl)
8100: a4        and  h
8101: 16 12     ld   d,$12
8103: e2 a4 18  jp   po,$18A4
8106: 04        inc  b
8107: 00        nop
8108: 92        sub  d
8109: 1d        dec  e
810a: 0e 08     ld   c,$08
810c: 92        sub  d
810d: 20 05     jr   nz,$8114
810f: 0c        inc  c
8110: 92        sub  d
8111: 21 0b 20  ld   hl,$200B
8114: 94        sub  h
8115: 26 0a     ld   h,$0A
8117: 7c        ld   a,h
8118: 97        sub  a
8119: 27        daa
811a: 01 3a 94  ld   bc,$943A
811d: 28 17     jr   z,$8136
811f: b4        or   h
8120: af        xor  a
8121: 29        add  hl,hl
8122: 12        ld   (de),a
8123: 46        ld   b,(hl)
8124: af        xor  a
8125: 2b        dec  hl
8126: 19        add  hl,de
8127: c8        ret  z
8128: af        xor  a
8129: 2f        cpl
812a: 0d        dec  c
812b: 04        inc  b
812c: 92        sub  d
812d: 34        inc  (hl)
812e: 05        dec  b
812f: 7c        ld   a,h
8130: 97        sub  a
8131: 36 17     ld   (hl),$17
8133: b4        or   h
8134: af        xor  a
8135: 37        scf
8136: 0d        dec  c
8137: 86        add  a,(hl)
8138: af        xor  a
8139: 39        add  hl,sp
813a: 19        add  hl,de
813b: c8        ret  z
813c: af        xor  a
813d: 3b        dec  sp
813e: 15        dec  d
813f: 0c        inc  c
8140: 92        sub  d
8141: 3d        dec  a
8142: 12        ld   (de),a
8143: 00        nop
8144: 92        sub  d
8145: ff        rst  $38
8146: 00        nop
8147: 05        dec  b
8148: 3a 94 07  ld   a,($0794)
814b: 0a        ld   a,(bc)
814c: 7c        ld   a,h
814d: 97        sub  a
814e: 09        add  hl,bc
814f: 17        rla
8150: b4        or   h
8151: af        xor  a
8152: 0a        ld   a,(bc)
8153: 12        ld   (de),a
8154: 46        ld   b,(hl)
8155: af        xor  a
8156: 0c        inc  c
8157: 19        add  hl,de
8158: c8        ret  z
8159: af        xor  a
815a: 15        dec  d
815b: 01 04 92  ld   bc,$9204
815e: 17        rla
815f: 10 20     djnz $8181
8161: 94        sub  h
8162: 18 05     jr   $8169
8164: 7c        ld   a,h
8165: 97        sub  a
8166: 1a        ld   a,(de)
8167: 17        rla
8168: b4        or   h
8169: af        xor  a
816a: 1b        dec  de
816b: 0d        dec  c
816c: 5c        ld   e,h
816d: af        xor  a
816e: 1d        dec  e
816f: 19        add  hl,de
8170: c8        ret  z
8171: af        xor  a
8172: 21 06 06  ld   hl,$0606
8175: 94        sub  h
8176: 24        inc  h
8177: 0f        rrca
8178: 08        ex   af,af'
8179: 92        sub  d
817a: 26 0a     ld   h,$0A
817c: 7c        ld   a,h
817d: 97        sub  a
817e: 28 17     jr   z,$8197
8180: b4        or   h
8181: af        xor  a
8182: 29        add  hl,hl
8183: 12        ld   (de),a
8184: 46        ld   b,(hl)
8185: af        xor  a
8186: 2b        dec  hl
8187: 19        add  hl,de
8188: c8        ret  z
8189: af        xor  a
818a: 32 05 7c  ld   ($7C05),a
818d: 97        sub  a
818e: 34        inc  (hl)
818f: 17        rla
8190: b4        or   h
8191: af        xor  a
8192: 35        dec  (hl)
8193: 0d        dec  c
8194: 86        add  a,(hl)
8195: af        xor  a
8196: 37        scf
8197: 19        add  hl,de
8198: c8        ret  z
8199: af        xor  a
819a: 3b        dec  sp
819b: 0a        ld   a,(bc)
819c: 0c        inc  c
819d: 92        sub  d
819e: 3c        inc  a
819f: 0e 20     ld   c,$20
81a1: 94        sub  h
81a2: ff        rst  $38
81a3: 00        nop
81a4: 06 06     ld   b,$06
81a6: 94        sub  h
81a7: 06 0b     ld   b,$0B
81a9: 04        inc  b
81aa: 92        sub  d
81ab: 0a        ld   a,(bc)
81ac: 02        ld   (bc),a
81ad: 20 94     jr   nz,$8143
81af: 0c        inc  c
81b0: 07        rlca
81b1: 08        ex   af,af'
81b2: 92        sub  d
81b3: 0f        rrca
81b4: 11 0c 92  ld   de,$920C
81b7: 19        add  hl,de
81b8: 05        dec  b
81b9: 24        inc  h
81ba: 95        sub  l
81bb: 21 02 20  ld   hl,$2002
81be: 94        sub  h
81bf: 24        inc  h
81c0: 08        ex   af,af'
81c1: 46        ld   b,(hl)
81c2: 95        sub  l
81c3: 2f        cpl
81c4: 03        inc  bc
81c5: 54        ld   d,h
81c6: 95        sub  l
81c7: 30 13     jr   nc,$81DC
81c9: 10 a2     djnz $816D
81cb: 31 0e e2  ld   sp,$E20E
81ce: a2        and  d
81cf: 32 08 ba  ld   ($BA08),a
81d2: a1        and  c
81d3: 33        inc  sp
81d4: 02        ld   (bc),a
81d5: 4c        ld   c,h
81d6: a1        and  c
81d7: 34        inc  (hl)
81d8: 00        nop
81d9: 0e a1     ld   c,$A1
81db: 38 0e     jr   c,$81EB
81dd: 90        sub  b
81de: a2        and  d
81df: 39        add  hl,sp
81e0: 08        ex   af,af'
81e1: 9c        sbc  a,h
81e2: a2        and  d
81e3: ff        rst  $38
81e4: 00        nop
81e5: 00        nop
81e6: dc b0 04  call c,$04B0
81e9: 00        nop
81ea: ea b0 06  jp   pe,$06B0
81ed: 00        nop
81ee: dc b0 08  call c,$08B0
81f1: 14        inc  d
81f2: 2a a3 0c  ld   hl,($0CA3)
81f5: 00        nop
81f6: 14        inc  d
81f7: b1        or   c
81f8: 0f        rrca
81f9: 00        nop
81fa: dc b0 12  call c,$12B0
81fd: 00        nop
81fe: ea b0 14  jp   pe,$14B0
8201: 14        inc  d
8202: 2a a3 19  ld   hl,($19A3)
8205: 00        nop
8206: dc b0 1b  call c,$1BB0
8209: 00        nop
820a: ea b0 20  jp   pe,$20B0
820d: 14        inc  d
820e: 2a a3 23  ld   hl,($23A3)
8211: 00        nop
8212: dc b0 2c  call c,$2CB0
8215: 14        inc  d
8216: 2a a3 2d  ld   hl,($2DA3)
8219: 00        nop
821a: ea b0 2f  jp   pe,$2FB0
821d: 00        nop
821e: dc b0 35  call c,$35B0
8221: 00        nop
8222: ea b0 38  jp   pe,$38B0
8225: 14        inc  d
8226: 2a a3 39  ld   hl,($39A3)
8229: 00        nop
822a: 14        inc  d
822b: b1        or   c
822c: 3d        dec  a
822d: 00        nop
822e: ea b0 ff  jp   pe,$FFB0
8231: 10 10     djnz $8243
8233: 9e        sbc  a,(hl)
8234: a5        and  l
8235: 13        inc  de
8236: 18 d6     jr   $820E
8238: a5        and  l
8239: 14        inc  d
823a: 0e dc     ld   c,$DC
823c: a5        and  l
823d: 15        dec  d
823e: 10 36     djnz $8276
8240: a6        and  (hl)
8241: 18 18     jr   $825B
8243: 6e        ld   l,(hl)
8244: a6        and  (hl)
8245: 1c        inc  e
8246: 10 74     djnz $82BC
8248: a6        and  (hl)
8249: 22 18 2e  ld   ($2E18),hl
824c: a7        and  a
824d: 27        daa
824e: 10 e2     djnz $8232
8250: a6        and  (hl)
8251: 2a 18 20  ld   hl,($2018)
8254: a7        and  a
8255: ff        rst  $38
8256: 05        dec  b
8257: 17        rla
8258: ee 88     xor  $88
825a: 09        add  hl,bc
825b: 17        rla
825c: 00        nop
825d: 89        adc  a,c
825e: 0f        rrca
825f: 17        rla
8260: 1a        ld   a,(de)
8261: 89        adc  a,c
8262: 15        dec  d
8263: 16 3e     ld   d,$3E
8265: 89        adc  a,c
8266: 17        rla
8267: 16 4c     ld   d,$4C
8269: 89        adc  a,c
826a: 1b        dec  de
826b: 16 4c     ld   d,$4C
826d: 89        adc  a,c
826e: 1c        inc  e
826f: 14        inc  d
8270: f2 8c 1f  jp   p,$1F8C
8273: 17        rla
8274: 12        ld   (de),a
8275: 8e        adc  a,(hl)
8276: 21 12 82  ld   hl,$8212
8279: 8d        adc  a,l
827a: 23        inc  hl
827b: 17        rla
827c: 12        ld   (de),a
827d: 8e        adc  a,(hl)
827e: 27        daa
827f: 17        rla
8280: 12        ld   (de),a
8281: 8e        adc  a,(hl)
8282: 29        add  hl,hl
8283: 16 24     ld   d,$24
8285: 8e        adc  a,(hl)
8286: 2b        dec  hl
8287: 16 66     ld   d,$66
8289: 89        adc  a,c
828a: 2d        dec  l
828b: 17        rla
828c: 1a        ld   a,(de)
828d: 89        adc  a,c
828e: 33        inc  sp
828f: 17        rla
8290: 00        nop
8291: 89        adc  a,c
8292: 39        add  hl,sp
8293: 16 3e     ld   d,$3E
8295: 89        adc  a,c
8296: 3b        dec  sp
8297: 16 4c     ld   d,$4C
8299: 89        adc  a,c
829a: 3f        ccf
829b: 16 0c     ld   d,$0C
829d: 8c        adc  a,h
829e: ff        rst  $38
829f: 00        nop
82a0: 16 14     ld   d,$14
82a2: 8c        adc  a,h
82a3: 03        inc  bc
82a4: 14        inc  d
82a5: 7e        ld   a,(hl)
82a6: 89        adc  a,c
82a7: 06 0f     ld   b,$0F
82a9: a4        and  h
82aa: 89        adc  a,c
82ab: 09        add  hl,bc
82ac: 0f        rrca
82ad: ee 89     xor  $89
82af: 0a        ld   a,(bc)
82b0: 10 f4     djnz $82A6
82b2: 89        adc  a,c
82b3: 0b        dec  bc
82b4: 09        add  hl,bc
82b5: 26 8a     ld   h,$8A
82b7: 0d        dec  c
82b8: 10 8a     djnz $8244
82ba: 8b        adc  a,e
82bb: 10 06     djnz $82C3
82bd: 6e        ld   l,(hl)
82be: 8a        adc  a,d
82bf: 16 09     ld   d,$09
82c1: e8        ret  pe
82c2: 8a        adc  a,d
82c3: 19        add  hl,de
82c4: 0e 14     ld   c,$14
82c6: 8b        adc  a,e
82c7: 1c        inc  e
82c8: 10 22     djnz $82EC
82ca: 8b        adc  a,e
82cb: 1d        dec  e
82cc: 1c        inc  e
82cd: 04        inc  b
82ce: 97        sub  a
82cf: 1e 15     ld   e,$15
82d1: 4c        ld   c,h
82d2: 8b        adc  a,e
82d3: 21 1b 16  ld   hl,$161B
82d6: 97        sub  a
82d7: 24        inc  h
82d8: 16 4c     ld   d,$4C
82da: 89        adc  a,c
82db: 27        daa
82dc: 1b        dec  de
82dd: 56        ld   d,(hl)
82de: 97        sub  a
82df: 28 16     jr   z,$82F7
82e1: 4c        ld   c,h
82e2: 89        adc  a,c
82e3: 2c        inc  l
82e4: 16 66     ld   d,$66
82e6: 89        adc  a,c
82e7: 2e 17     ld   l,$17
82e9: 1a        ld   a,(de)
82ea: 89        adc  a,c
82eb: 31 1c 04  ld   sp,$041C
82ee: 97        sub  a
82ef: 34        inc  (hl)
82f0: 17        rla
82f1: 00        nop
82f2: 89        adc  a,c
82f3: 35        dec  (hl)
82f4: 1b        dec  de
82f5: 3c        inc  a
82f6: 97        sub  a
82f7: 39        add  hl,sp
82f8: 1b        dec  de
82f9: 56        ld   d,(hl)
82fa: 97        sub  a
82fb: 3a 16 3e  ld   a,($3E16)
82fe: 89        adc  a,c
82ff: 3c        inc  a
8300: 16 4c     ld   d,$4C
8302: 89        adc  a,c
8303: ff        rst  $38
8304: 00        nop
8305: 16 4c     ld   d,$4C
8307: 89        adc  a,c
8308: 01 14 f2  ld   bc,$F214
830b: 8c        adc  a,h
830c: 04        inc  b
830d: 17        rla
830e: 12        ld   (de),a
830f: 8e        adc  a,(hl)
8310: 06 12     ld   b,$12
8312: 12        ld   (de),a
8313: 8d        adc  a,l
8314: 08        ex   af,af'
8315: 17        rla
8316: 12        ld   (de),a
8317: 8e        adc  a,(hl)
8318: 0c        inc  c
8319: 17        rla
831a: 12        ld   (de),a
831b: 8e        adc  a,(hl)
831c: 10 17     djnz $8335
831e: 12        ld   (de),a
831f: 8e        adc  a,(hl)
8320: 11 14 f2  ld   de,$F214
8323: 8c        adc  a,h
8324: 14        inc  d
8325: 17        rla
8326: 12        ld   (de),a
8327: 8e        adc  a,(hl)
8328: 16 12     ld   d,$12
832a: 82        add  a,d
832b: 8d        adc  a,l
832c: 18 17     jr   $8345
832e: 12        ld   (de),a
832f: 8e        adc  a,(hl)
8330: 1b        dec  de
8331: 1c        inc  e
8332: 04        inc  b
8333: 97        sub  a
8334: 1c        inc  e
8335: 17        rla
8336: 12        ld   (de),a
8337: 8e        adc  a,(hl)
8338: 1e 16     ld   e,$16
833a: 24        inc  h
833b: 8e        adc  a,(hl)
833c: 1f        rra
833d: 1b        dec  de
833e: 16 97     ld   d,$97
8340: 20 16     jr   nz,$8358
8342: 66        ld   h,(hl)
8343: 89        adc  a,c
8344: 22 17 1a  ld   ($1A17),hl
8347: 89        adc  a,c
8348: 25        dec  h
8349: 1b        dec  de
834a: 3c        inc  a
834b: 97        sub  a
834c: 28 17     jr   z,$8365
834e: 00        nop
834f: 89        adc  a,c
8350: 29        add  hl,hl
8351: 1b        dec  de
8352: 3c        inc  a
8353: 97        sub  a
8354: 2d        dec  l
8355: 1b        dec  de
8356: 3c        inc  a
8357: 97        sub  a
8358: 2e 17     ld   l,$17
835a: 74        ld   (hl),h
835b: 89        adc  a,c
835c: 31 1b 16  ld   sp,$161B
835f: 97        sub  a
8360: 37        scf
8361: 1b        dec  de
8362: 56        ld   d,(hl)
8363: 97        sub  a
8364: ff        rst  $38
8365: 06 13     ld   b,$13
8367: 5a        ld   e,d
8368: 95        sub  l
8369: 0b        dec  bc
836a: 13        inc  de
836b: ac        xor  h
836c: 95        sub  l
836d: 14        inc  d
836e: 15        dec  d
836f: 18 ae     jr   $831F
8371: 20 13     jr   nz,$8386
8373: 5a        ld   e,d
8374: 95        sub  l
8375: 25        dec  h
8376: 13        inc  de
8377: ac        xor  h
8378: 95        sub  l
8379: 31 13 5a  ld   sp,$5A13
837c: 95        sub  l
837d: 36 13     ld   (hl),$13
837f: ac        xor  h
8380: 95        sub  l
8381: ff        rst  $38
8382: 00        nop
8383: 0c        inc  c
8384: ec b1 04  call pe,$04B1
8387: 16 da     ld   d,$DA
8389: 96        sub  (hl)
838a: 05        dec  b
838b: 0c        inc  c
838c: 52        ld   d,d
838d: b2        or   d
838e: 12        ld   (de),a
838f: 13        inc  de
8390: 5a        ld   e,d
8391: 95        sub  l
8392: 17        rla
8393: 13        inc  de
8394: ac        xor  h
8395: 95        sub  l
8396: 20 0c     jr   nz,$83A4
8398: ec b1 24  call pe,$24B1
839b: 16 da     ld   d,$DA
839d: 96        sub  (hl)
839e: 25        dec  h
839f: 0c        inc  c
83a0: 52        ld   d,d
83a1: b2        or   d
83a2: 30 0c     jr   nc,$83B0
83a4: ec b1 34  call pe,$34B1
83a7: 16 da     ld   d,$DA
83a9: 96        sub  (hl)
83aa: 35        dec  (hl)
83ab: 0c        inc  c
83ac: 52        ld   d,d
83ad: b2        or   d
83ae: 3a 15 18  ld   a,($1815)
83b1: ae        xor  (hl)
83b2: ff        rst  $38
83b3: 00        nop
83b4: 19        add  hl,de
83b5: 14        inc  d
83b6: a5        and  l
83b7: 01 05 44  ld   bc,$4405
83ba: a3        and  e
83bb: 08        ex   af,af'
83bc: 19        add  hl,de
83bd: 14        inc  d
83be: a5        and  l
83bf: 09        add  hl,bc
83c0: 05        dec  b
83c1: 44        ld   b,h
83c2: a3        and  e
83c3: 10 19     djnz $83DE
83c5: 14        inc  d
83c6: a5        and  l
83c7: 11 05 44  ld   de,$4405
83ca: a3        and  e
83cb: 18 19     jr   $83E6
83cd: 14        inc  d
83ce: a5        and  l
83cf: 19        add  hl,de
83d0: 05        dec  b
83d1: 44        ld   b,h
83d2: a3        and  e
83d3: 20 19     jr   nz,$83EE
83d5: 14        inc  d
83d6: a5        and  l
83d7: 21 05 44  ld   hl,$4405
83da: a3        and  e
83db: 28 19     jr   z,$83F6
83dd: 14        inc  d
83de: a5        and  l
83df: 29        add  hl,hl
83e0: 05        dec  b
83e1: 44        ld   b,h
83e2: a3        and  e
83e3: 30 19     jr   nc,$83FE
83e5: 14        inc  d
83e6: a5        and  l
83e7: 31 05 44  ld   sp,$4405
83ea: a3        and  e
83eb: 38 19     jr   c,$8406
83ed: 14        inc  d
83ee: a5        and  l
83ef: 39        add  hl,sp
83f0: 05        dec  b
83f1: 44        ld   b,h
83f2: a3        and  e
83f3: ff        rst  $38
83f4: ff        rst  $38
83f5: 25        dec  h
83f6: 1b        dec  de
83f7: 20 a5     jr   nz,$839E
83f9: 2d        dec  l
83fa: 1b        dec  de
83fb: 52        ld   d,d
83fc: a5        and  l
83fd: 35        dec  (hl)
83fe: 1b        dec  de
83ff: 84        add  a,h
8400: a5        and  l
8401: ff        rst  $38
8402: 05        dec  b
8403: 1b        dec  de
8404: 20 a5     jr   nz,$83AB
8406: 0d        dec  c
8407: 1b        dec  de
8408: 52        ld   d,d
8409: a5        and  l
840a: 15        dec  d
840b: 1b        dec  de
840c: 84        add  a,h
840d: a5        and  l
840e: 25        dec  h
840f: 1b        dec  de
8410: 20 a5     jr   nz,$83B7
8412: 2d        dec  l
8413: 1b        dec  de
8414: 52        ld   d,d
8415: a5        and  l
8416: 35        dec  (hl)
8417: 1b        dec  de
8418: 84        add  a,h
8419: a5        and  l
841a: ff        rst  $38
841b: 05        dec  b
841c: 1b        dec  de
841d: 20 a5     jr   nz,$83C4
841f: 0d        dec  c
8420: 1b        dec  de
8421: 52        ld   d,d
8422: a5        and  l
8423: 15        dec  d
8424: 1b        dec  de
8425: 84        add  a,h
8426: a5        and  l
8427: 25        dec  h
8428: 1b        dec  de
8429: 20 a5     jr   nz,$83D0
842b: 2d        dec  l
842c: 1b        dec  de
842d: 52        ld   d,d
842e: a5        and  l
842f: 35        dec  (hl)
8430: 1b        dec  de
8431: 84        add  a,h
8432: a5        and  l
8433: ff        rst  $38
8434: 29        add  hl,hl
8435: 16 60     ld   d,$60
8437: ae        xor  (hl)
8438: 39        add  hl,sp
8439: 16 60     ld   d,$60
843b: ae        xor  (hl)
843c: ff        rst  $38
843d: 18 10     jr   $844F
843f: f2 ae 19  jp   p,$19AE
8442: 14        inc  d
8443: 08        ex   af,af'
8444: af        xor  a
8445: 1a        ld   a,(de)
8446: 10 30     djnz $8478
8448: af        xor  a
8449: 1b        dec  de
844a: 17        rla
844b: 1e af     ld   e,$AF
844d: 1c        inc  e
844e: 13        inc  de
844f: d4 af 21  call nc,$21AF
8452: 0f        rrca
8453: 9e        sbc  a,(hl)
8454: ae        xor  (hl)
8455: 22 12 a2  ld   ($A212),hl
8458: ae        xor  (hl)
8459: 23        inc  hl
845a: 0e e0     ld   c,$E0
845c: ae        xor  (hl)
845d: 24        inc  h
845e: 17        rla
845f: e4 ae 28  call po,$28AE
8462: 10 f2     djnz $8456
8464: ae        xor  (hl)
8465: 29        add  hl,hl
8466: 14        inc  d
8467: 08        ex   af,af'
8468: af        xor  a
8469: 2a 10 30  ld   hl,($3010)
846c: af        xor  a
846d: 2c        inc  l
846e: 13        inc  de
846f: d4 af 31  call nc,$31AF
8472: 0f        rrca
8473: 9e        sbc  a,(hl)
8474: ae        xor  (hl)
8475: 32 12 a2  ld   ($A212),a
8478: ae        xor  (hl)
8479: 33        inc  sp
847a: 0e e0     ld   c,$E0
847c: ae        xor  (hl)
847d: 34        inc  (hl)
847e: 17        rla
847f: e4 ae 38  call po,$38AE
8482: 10 f2     djnz $8476
8484: ae        xor  (hl)
8485: 39        add  hl,sp
8486: 14        inc  d
8487: 08        ex   af,af'
8488: af        xor  a
8489: 3a 10 30  ld   a,($3010)
848c: af        xor  a
848d: 3b        dec  sp
848e: 17        rla
848f: 1e af     ld   e,$AF
8491: 3c        inc  a
8492: 13        inc  de
8493: d4 af ff  call nc,$FFAF
8496: ff        rst  $38
8497: 14        inc  d
8498: 18 a2     jr   $843C
849a: 8e        adc  a,(hl)
849b: 1a        ld   a,(de)
849c: 15        dec  d
849d: f8        ret  m
849e: 8e        adc  a,(hl)
849f: 1c        inc  e
84a0: 0c        inc  c
84a1: 2a 8e 2b  ld   hl,($2B8E)
84a4: 16 d4     ld   d,$D4
84a6: 8d        adc  a,l
84a7: 30 03     jr   nc,$84AC
84a9: 4c        ld   c,h
84aa: 8e        adc  a,(hl)
84ab: ff        rst  $38
84ac: 07        rlca
84ad: 0c        inc  c
84ae: 2a 8e 12  ld   hl,($128E)
84b1: 18 32     jr   $84E5
84b3: 8c        adc  a,h
84b4: 17        rla
84b5: 16 48     ld   d,$48
84b7: 8c        adc  a,h
84b8: 1c        inc  e
84b9: 15        dec  d
84ba: 7c        ld   a,h
84bb: 8c        adc  a,h
84bc: 23        inc  hl
84bd: 18 d2     jr   $8491
84bf: 8c        adc  a,h
84c0: ff        rst  $38
84c1: 01 16 9a  ld   bc,$9A16
84c4: 99        sbc  a,c
84c5: 02        ld   (bc),a
84c6: 13        inc  de
84c7: 2c        inc  l
84c8: 99        sbc  a,c
84c9: 03        inc  bc
84ca: 10 ca     djnz $8496
84cc: 98        sbc  a,b
84cd: 04        inc  b
84ce: 0d        dec  c
84cf: 74        ld   (hl),h
84d0: 98        sbc  a,b
84d1: 05        dec  b
84d2: 0a        ld   a,(bc)
84d3: 2a 98 06  ld   hl,($0698)
84d6: 07        rlca
84d7: fe 97     cp   $97
84d9: 09        add  hl,bc
84da: 16 dc     ld   d,$DC
84dc: 99        sbc  a,c
84dd: ff        rst  $38
84de: 0d        dec  c
84df: 16 12     ld   d,$12
84e1: 8f        adc  a,a
84e2: 10 12     djnz $84F6
84e4: 2c        inc  l
84e5: 8f        adc  a,a
84e6: 13        inc  de
84e7: 13        inc  de
84e8: 5e        ld   e,(hl)
84e9: 8f        adc  a,a
84ea: 14        inc  d
84eb: 1a        ld   a,(de)
84ec: c8        ret  z
84ed: 8f        adc  a,a
84ee: 1b        dec  de
84ef: 19        add  hl,de
84f0: c2 8f ff  jp   nz,$FF8F
84f3: 23        inc  hl
84f4: 15        dec  d
84f5: 8a        adc  a,d
84f6: ac        xor  h
84f7: 27        daa
84f8: 0b        dec  bc
84f9: b4        or   h
84fa: ac        xor  h
84fb: 29        add  hl,hl
84fc: 09        add  hl,bc
84fd: 56        ld   d,(hl)
84fe: ae        xor  (hl)
84ff: 2b        dec  hl
8500: 0a        ld   a,(bc)
8501: 26 ad     ld   h,$AD
8503: 2f        cpl
8504: 09        add  hl,bc
8505: a0        and  b
8506: ad        xor  l
8507: 31 0e e2  ld   sp,$E20E
850a: ad        xor  l
850b: 33        inc  sp
850c: 16 10     ld   d,$10
850e: ae        xor  (hl)
850f: ff        rst  $38
8510: 13        inc  de
8511: 10 8e     djnz $84A1
8513: 9e        sbc  a,(hl)
8514: 15        dec  d
8515: 05        dec  b
8516: 68        ld   l,b
8517: 9f        sbc  a,a
8518: 19        add  hl,de
8519: 10 08     djnz $8523
851b: 9f        sbc  a,a
851c: 1b        dec  de
851d: 14        inc  d
851e: 32 9f 28  ld   ($289F),a
8521: 10 8e     djnz $84B1
8523: 9e        sbc  a,(hl)
8524: 2a 04 c4  ld   hl,($C404)
8527: 9c        sbc  a,h
8528: 2c        inc  l
8529: 04        inc  b
852a: fa 9c 2e  jp   m,$2E9C
852d: 10 08     djnz $8537
852f: 9f        sbc  a,a
8530: 30 14     jr   nc,$8546
8532: 32 9f 35  ld   ($359F),a
8535: 10 4a     djnz $8581
8537: 9d        sbc  a,l
8538: 37        scf
8539: 04        inc  b
853a: c4 9c 39  call nz,$399C
853d: 04        inc  b
853e: fa 9c 3b  jp   m,$3B9C
8541: 10 c4     djnz $8507
8543: 9d        sbc  a,l
8544: ff        rst  $38
8545: 0b        dec  bc
8546: 0e 70     ld   c,$70
8548: a7        and  a
8549: 0c        inc  c
854a: 08        ex   af,af'
854b: 32 a7 0d  ld   ($0DA7),a
854e: 0f        rrca
854f: aa        xor  d
8550: aa        xor  d
8551: 10 0e     djnz $8561
8553: ea a7 17  jp   pe,$17A7
8556: 10 8e     djnz $84E6
8558: 9e        sbc  a,(hl)
8559: 19        add  hl,de
855a: 05        dec  b
855b: 68        ld   l,b
855c: 9f        sbc  a,a
855d: 1d        dec  e
855e: 10 08     djnz $8568
8560: 9f        sbc  a,a
8561: 1f        rra
8562: 14        inc  d
8563: 32 9f 29  ld   ($299F),a
8566: 10 4a     djnz $85B2
8568: 9d        sbc  a,l
8569: 2b        dec  hl
856a: 05        dec  b
856b: 68        ld   l,b
856c: 9f        sbc  a,a
856d: 2f        cpl
856e: 10 c4     djnz $8534
8570: 9d        sbc  a,l
8571: 34        inc  (hl)
8572: 10 4a     djnz $85BE
8574: 9d        sbc  a,l
8575: 36 05     ld   (hl),$05
8577: 68        ld   l,b
8578: 9f        sbc  a,a
8579: 39        add  hl,sp
857a: 10 c4     djnz $8540
857c: 9d        sbc  a,l
857d: ff        rst  $38
857e: 09        add  hl,bc
857f: 10 8e     djnz $850F
8581: 9e        sbc  a,(hl)
8582: 0a        ld   a,(bc)
8583: 04        inc  b
8584: 02        ld   (bc),a
8585: 9e        sbc  a,(hl)
8586: 0b        dec  bc
8587: 05        dec  b
8588: 10 9e     djnz $8528
858a: 0d        dec  c
858b: 03        inc  bc
858c: 64        ld   h,h
858d: 9f        sbc  a,a
858e: 0f        rrca
858f: 10 08     djnz $8599
8591: 9f        sbc  a,a
8592: 10 04     djnz $8598
8594: 80        add  a,b
8595: 9e        sbc  a,(hl)
8596: 11 14 32  ld   de,$3214
8599: 9f        sbc  a,a
859a: 1b        dec  de
859b: 10 4a     djnz $85E7
859d: 9d        sbc  a,l
859e: 1d        dec  e
859f: 03        inc  bc
85a0: c4 9c 1f  call nz,$1F9C
85a3: 03        inc  bc
85a4: fa 9c 21  jp   m,$219C
85a7: 10 c4     djnz $856D
85a9: 9d        sbc  a,l
85aa: 2f        cpl
85ab: 10 8e     djnz $853B
85ad: 9e        sbc  a,(hl)
85ae: 31 03 c4  ld   sp,$C403
85b1: 9c        sbc  a,h
85b2: 33        inc  sp
85b3: 03        inc  bc
85b4: fa 9c 35  jp   m,$359C
85b7: 10 08     djnz $85C1
85b9: 9f        sbc  a,a
85ba: 37        scf
85bb: 14        inc  d
85bc: 32 9f ff  ld   ($FF9F),a
85bf: 0b        dec  bc
85c0: 0e 70     ld   c,$70
85c2: a7        and  a
85c3: 0c        inc  c
85c4: 08        ex   af,af'
85c5: 32 a7 0d  ld   ($0DA7),a
85c8: 0f        rrca
85c9: be        cp   (hl)
85ca: aa        xor  d
85cb: 0e 04     ld   c,$04
85cd: 64        ld   h,h
85ce: 9f        sbc  a,a
85cf: 10 0e     djnz $85DF
85d1: ea a7 1d  jp   pe,$1DA7
85d4: 0b        dec  bc
85d5: 3e 9a     ld   a,$9A
85d7: 1e 0f     ld   e,$0F
85d9: 8a        adc  a,d
85da: 9a        sbc  a,d
85db: 1f        rra
85dc: 0a        ld   a,(bc)
85dd: 4c        ld   c,h
85de: 9a        sbc  a,d
85df: 22 0d aa  ld   ($AA0D),hl
85e2: 9a        sbc  a,d
85e3: 23        inc  hl
85e4: 0d        dec  c
85e5: b0        or   b
85e6: 9a        sbc  a,d
85e7: 29        add  hl,hl
85e8: 09        add  hl,bc
85e9: fa 9a 2f  jp   m,$2F9A
85ec: 09        add  hl,bc
85ed: 74        ld   (hl),h
85ee: 9b        sbc  a,e
85ef: 32 0a b2  ld   ($B20A),a
85f2: 9b        sbc  a,e
85f3: 35        dec  (hl)
85f4: 04        inc  b
85f5: 34        inc  (hl)
85f6: 9c        sbc  a,h
85f7: 3a 0b 66  ld   a,($660B)
85fa: 9c        sbc  a,h
85fb: ff        rst  $38
85fc: 0b        dec  bc
85fd: 0e 70     ld   c,$70
85ff: a7        and  a
8600: 0c        inc  c
8601: 08        ex   af,af'
8602: 32 a7 0d  ld   ($0DA7),a
8605: 04        inc  b
8606: fc a8 10  call m,$10A8
8609: 0e ea     ld   c,$EA
860b: a7        and  a
860c: 1b        dec  de
860d: 10 4a     djnz $8659
860f: 9d        sbc  a,l
8610: 1d        dec  e
8611: 03        inc  bc
8612: c4 9c 1f  call nz,$1F9C
8615: 03        inc  bc
8616: fa 9c 21  jp   m,$219C
8619: 10 c4     djnz $85DF
861b: 9d        sbc  a,l
861c: 32 08 1c  ld   ($1C08),a
861f: a8        xor  b
8620: 33        inc  sp
8621: 15        dec  d
8622: aa        xor  d
8623: a8        xor  b
8624: 34        inc  (hl)
8625: 10 9e     djnz $85C5
8627: a8        xor  b
8628: 38 0b     jr   c,$8635
862a: 7e        ld   a,(hl)
862b: a8        xor  b
862c: 39        add  hl,sp
862d: 10 9e     djnz $85CD
862f: a8        xor  b
8630: ff        rst  $38
8631: 00        nop
8632: 1a        ld   a,(de)
8633: 06 ab     ld   b,$AB
8635: 04        inc  b
8636: 0c        inc  c
8637: d2 aa 05  jp   nc,$05AA
863a: 0e ec     ld   c,$EC
863c: aa        xor  d
863d: 08        ex   af,af'
863e: 0e ec     ld   c,$EC
8640: aa        xor  d
8641: 12        ld   (de),a
8642: 1a        ld   a,(de)
8643: 06 ab     ld   b,$AB
8645: 16 0c     ld   d,$0C
8647: d2 aa 17  jp   nc,$17AA
864a: 0e ec     ld   c,$EC
864c: aa        xor  d
864d: 1a        ld   a,(de)
864e: 0e ec     ld   c,$EC
8650: aa        xor  d
8651: 24        inc  h
8652: 1a        ld   a,(de)
8653: 06 ab     ld   b,$AB
8655: 28 0c     jr   z,$8663
8657: d2 aa 29  jp   nc,$29AA
865a: 0e ec     ld   c,$EC
865c: aa        xor  d
865d: 2b        dec  hl
865e: 00        nop
865f: 34        inc  (hl)
8660: b5        or   l
8661: 2c        inc  l
8662: 0e ec     ld   c,$EC
8664: aa        xor  d
8665: 32 01 8c  ld   ($8C01),a
8668: b5        or   l
8669: 33        inc  sp
866a: 02        ld   (bc),a
866b: 82        add  a,d
866c: b5        or   l
866d: 34        inc  (hl)
866e: 04        inc  b
866f: 82        add  a,d
8670: b5        or   l
8671: 35        dec  (hl)
8672: 06 82     ld   b,$82
8674: b5        or   l
8675: 36 08     ld   (hl),$08
8677: 60        ld   h,b
8678: b5        or   l
8679: 37        scf
867a: 0a        ld   a,(bc)
867b: 6e        ld   l,(hl)
867c: b5        or   l
867d: 38 0b     jr   c,$868A
867f: b8        cp   b
8680: b2        or   d
8681: 3a 1a 32  ld   a,($321A)
8684: b3        or   e
8685: 3c        inc  a
8686: 0b        dec  bc
8687: 40        ld   b,b
8688: b3        or   e
8689: 3d        dec  a
868a: 0b        dec  bc
868b: 66        ld   h,(hl)
868c: b3        or   e
868d: ff        rst  $38
868e: 11 18 fe  ld   de,$FE18
8691: a0        and  b
8692: 12        ld   (de),a
8693: 12        ld   (de),a
8694: 22 a0 13  ld   ($13A0),hl
8697: 0c        inc  c
8698: d8        ret  c
8699: 9f        sbc  a,a
869a: 18 11     jr   $86AD
869c: 0c        inc  c
869d: 92        sub  d
869e: 1b        dec  de
869f: 13        inc  de
86a0: 20 94     jr   nz,$8636
86a2: 21 11 00  ld   hl,$0011
86a5: 92        sub  d
86a6: 27        daa
86a7: 13        inc  de
86a8: 3a 94 2e  ld   a,($2E94)
86ab: 0c        inc  c
86ac: 78        ld   a,b
86ad: a0        and  b
86ae: 2f        cpl
86af: 18 6c     jr   $871D
86b1: a0        and  b
86b2: 30 12     jr   nc,$86C6
86b4: c2 a0 37  jp   nz,$37A0
86b7: 0c        inc  c
86b8: d8        ret  c
86b9: b1        or   c
86ba: ff        rst  $38
86bb: 06 11     ld   b,$11
86bd: 96        sub  (hl)
86be: a3        and  e
86bf: 08        ex   af,af'
86c0: 17        rla
86c1: f8        ret  m
86c2: a3        and  e
86c3: 0e 17     ld   c,$17
86c5: fe a3     cp   $A3
86c7: 21 17 f8  ld   hl,$F817
86ca: a3        and  e
86cb: 23        inc  hl
86cc: 17        rla
86cd: fe a3     cp   $A3
86cf: 2a 11 c8  ld   hl,($C811)
86d2: a3        and  e
86d3: 39        add  hl,sp
86d4: 17        rla
86d5: fe a3     cp   $A3
86d7: ff        rst  $38
86d8: 05        dec  b
86d9: 0b        dec  bc
86da: de a3     sbc  a,$A3
86dc: 14        inc  d
86dd: 0b        dec  bc
86de: c4 b1 ff  call nz,$FFB1
86e1: 0a        ld   a,(bc)
86e2: 17        rla
86e3: f8        ret  m
86e4: a3        and  e
86e5: 11 18 fe  ld   de,$FE18
86e8: a0        and  b
86e9: 12        ld   (de),a
86ea: 12        ld   (de),a
86eb: 22 a0 13  ld   ($13A0),hl
86ee: 0c        inc  c
86ef: d8        ret  c
86f0: 9f        sbc  a,a
86f1: 18 11     jr   $8704
86f3: 0c        inc  c
86f4: 92        sub  d
86f5: 1b        dec  de
86f6: 13        inc  de
86f7: 20 94     jr   nz,$868D
86f9: 21 11 00  ld   hl,$0011
86fc: 92        sub  d
86fd: 27        daa
86fe: 13        inc  de
86ff: 3a 94 2e  ld   a,($2E94)
8702: 0c        inc  c
8703: 78        ld   a,b
8704: a0        and  b
8705: 2f        cpl
8706: 18 6c     jr   $8774
8708: a0        and  b
8709: 30 12     jr   nc,$871D
870b: c2 a0 37  jp   nz,$37A0
870e: 0c        inc  c
870f: aa        xor  d
8710: b1        or   c
8711: 38 17     jr   c,$872A
8713: fe a3     cp   $A3
8715: 39        add  hl,sp
8716: 11 c8 a3  ld   de,$A3C8
8719: ff        rst  $38
871a: 06 18     ld   b,$18
871c: fe a0     cp   $A0
871e: 07        rlca
871f: 12        ld   (de),a
8720: 22 a0 08  ld   ($08A0),hl
8723: 0c        inc  c
8724: d8        ret  c
8725: 9f        sbc  a,a
8726: 0d        dec  c
8727: 11 0c 92  ld   de,$920C
872a: 17        rla
872b: 13        inc  de
872c: 20 94     jr   nz,$86C2
872e: 1a        ld   a,(de)
872f: 15        dec  d
8730: 00        nop
8731: 92        sub  d
8732: 1e 11     ld   e,$11
8734: 00        nop
8735: 92        sub  d
8736: 1f        rra
8737: 12        ld   (de),a
8738: 20 94     jr   nz,$86CE
873a: 23        inc  hl
873b: 11 06 94  ld   de,$9406
873e: 28 12     jr   z,$8752
8740: 0c        inc  c
8741: 92        sub  d
8742: 2d        dec  l
8743: 13        inc  de
8744: 3a 94 35  ld   a,($3594)
8747: 0c        inc  c
8748: 78        ld   a,b
8749: a0        and  b
874a: 36 18     ld   (hl),$18
874c: 6c        ld   l,h
874d: a0        and  b
874e: 37        scf
874f: 12        ld   (de),a
8750: c2 a0 ff  jp   nz,$FFA0
8753: 09        add  hl,bc
8754: 17        rla
8755: fe a3     cp   $A3
8757: 0c        inc  c
8758: 0b        dec  bc
8759: 90        sub  b
875a: b1        or   c
875b: 0e 17     ld   c,$17
875d: fe a3     cp   $A3
875f: 11 11 96  ld   de,$9611
8762: a3        and  e
8763: 2c        inc  l
8764: 17        rla
8765: f8        ret  m
8766: a3        and  e
8767: 2e 11     ld   l,$11
8769: 96        sub  (hl)
876a: a3        and  e
876b: 34        inc  (hl)
876c: 17        rla
876d: fe a3     cp   $A3
876f: ff        rst  $38
8770: 30 0b     jr   nc,$877D
8772: 7c        ld   a,h
8773: b1        or   c
8774: ff        rst  $38
8775: 20 11     jr   nz,$8788
8777: de af     sbc  a,$AF
8779: 24        inc  h
877a: 17        rla
877b: f8        ret  m
877c: a3        and  e
877d: 26 0b     ld   h,$0B
877f: 4e        ld   c,(hl)
8780: b0        or   b
8781: 29        add  hl,hl
8782: 13        inc  de
8783: 92        sub  d
8784: b0        or   b
8785: 31 11 f4  ld   sp,$F411
8788: af        xor  a
8789: 33        inc  sp
878a: 0d        dec  c
878b: 02        ld   (bc),a
878c: b0        or   b
878d: 34        inc  (hl)
878e: 11 1c b0  ld   de,$B01C
8791: 35        dec  (hl)
8792: 17        rla
8793: fe a3     cp   $A3
8795: 38 11     jr   c,$87A8
8797: 26 b0     ld   h,$B0
8799: 3a 17 f8  ld   a,($F817)
879c: a3        and  e
879d: 3b        dec  sp
879e: 0d        dec  c
879f: 34        inc  (hl)
87a0: b0        or   b
87a1: ff        rst  $38
87a2: 05        dec  b
87a3: 0b        dec  bc
87a4: 4e        ld   c,(hl)
87a5: b0        or   b
87a6: 07        rlca
87a7: 17        rla
87a8: fe a3     cp   $A3
87aa: 0a        ld   a,(bc)
87ab: 11 de af  ld   de,$AFDE
87ae: 0d        dec  c
87af: 17        rla
87b0: f8        ret  m
87b1: a3        and  e
87b2: 11 0b 68  ld   de,$680B
87b5: b1        or   c
87b6: 12        ld   (de),a
87b7: 13        inc  de
87b8: 92        sub  d
87b9: b0        or   b
87ba: 15        dec  d
87bb: 0b        dec  bc
87bc: 4e        ld   c,(hl)
87bd: b0        or   b
87be: 18 14     jr   $87D4
87c0: c8        ret  z
87c1: a3        and  e
87c2: 25        dec  h
87c3: 17        rla
87c4: fe a3     cp   $A3
87c6: 27        daa
87c7: 11 f4 af  ld   de,$AFF4
87ca: 29        add  hl,hl
87cb: 0d        dec  c
87cc: 02        ld   (bc),a
87cd: b0        or   b
87ce: 2a 11 1c  ld   hl,($1C11)
87d1: b0        or   b
87d2: 2b        dec  hl
87d3: 14        inc  d
87d4: 96        sub  (hl)
87d5: a3        and  e
87d6: 2d        dec  l
87d7: 0b        dec  bc
87d8: 4e        ld   c,(hl)
87d9: b0        or   b
87da: 2e 11     ld   l,$11
87dc: 1c        inc  e
87dd: b0        or   b
87de: 32 11 1c  ld   ($1C11),a
87e1: b0        or   b
87e2: 36 11     ld   (hl),$11
87e4: 26 b0     ld   h,$B0
87e6: 38 17     jr   c,$87FF
87e8: f8        ret  m
87e9: a3        and  e
87ea: 39        add  hl,sp
87eb: 0d        dec  c
87ec: 34        inc  (hl)
87ed: b0        or   b
87ee: 3a 17 fe  ld   a,($FE17)
87f1: a3        and  e
87f2: ff        rst  $38
87f3: 11 18 fe  ld   de,$FE18
87f6: a0        and  b
87f7: 12        ld   (de),a
87f8: 12        ld   (de),a
87f9: 22 a0 13  ld   ($13A0),hl
87fc: 0c        inc  c
87fd: d8        ret  c
87fe: 9f        sbc  a,a
87ff: 18 11     jr   $8812
8801: 0c        inc  c
8802: 92        sub  d
8803: 1c        inc  e
8804: 0f        rrca
8805: 4a        ld   c,d
8806: aa        xor  d
8807: 1d        dec  e
8808: 11 78 aa  ld   de,$AA78
880b: 27        daa
880c: 13        inc  de
880d: 3a 94 2e  ld   a,($2E94)
8810: 0c        inc  c
8811: 78        ld   a,b
8812: a0        and  b
8813: 2f        cpl
8814: 18 6c     jr   $8882
8816: a0        and  b
8817: 30 12     jr   nc,$882B
8819: c2 a0 38  jp   nz,$38A0
881c: 0c        inc  c
881d: 54        ld   d,h
881e: b1        or   c
881f: ff        rst  $38
8820: ff        rst  $38
8821: 10 0b     djnz $882E
8823: 46        ld   b,(hl)
8824: b1        or   c
8825: ff        rst  $38
8826: 11 18 fe  ld   de,$FE18
8829: a0        and  b
882a: 12        ld   (de),a
882b: 12        ld   (de),a
882c: 22 a0 13  ld   ($13A0),hl
882f: 0c        inc  c
8830: d8        ret  c
8831: 9f        sbc  a,a
8832: 18 11     jr   $8845
8834: 0c        inc  c
8835: 92        sub  d
8836: 1b        dec  de
8837: 13        inc  de
8838: 20 94     jr   nz,$87CE
883a: 21 11 00  ld   hl,$0011
883d: 92        sub  d
883e: 27        daa
883f: 13        inc  de
8840: 3a 94 2e  ld   a,($2E94)
8843: 0c        inc  c
8844: 78        ld   a,b
8845: a0        and  b
8846: 2f        cpl
8847: 18 6c     jr   $88B5
8849: a0        and  b
884a: 30 12     jr   nc,$885E
884c: c2 a0 38  jp   nz,$38A0
884f: 0c        inc  c
8850: 38 b1     jr   c,$8803
8852: ff        rst  $38
8853: 20 11     jr   nz,$8866
8855: de af     sbc  a,$AF
8857: 31 11 f4  ld   sp,$F411
885a: af        xor  a
885b: 33        inc  sp
885c: 0d        dec  c
885d: 02        ld   (bc),a
885e: b0        or   b
885f: 34        inc  (hl)
8860: 11 1c b0  ld   de,$B01C
8863: 35        dec  (hl)
8864: 17        rla
8865: fe a3     cp   $A3
8867: 38 11     jr   c,$887A
8869: 26 b0     ld   h,$B0
886b: 3a 17 f8  ld   a,($F817)
886e: a3        and  e
886f: 3b        dec  sp
8870: 0d        dec  c
8871: 34        inc  (hl)
8872: b0        or   b
8873: ff        rst  $38
8874: 0e 0c     ld   c,$0C
8876: 2a b1 17  ld   hl,($17B1)
8879: 17        rla
887a: fe a3     cp   $A3
887c: 20 11     jr   nz,$888F
887e: de af     sbc  a,$AF
8880: 25        dec  h
8881: 13        inc  de
8882: 92        sub  d
8883: b0        or   b
8884: 2b        dec  hl
8885: 14        inc  d
8886: 96        sub  (hl)
8887: a3        and  e
8888: 2d        dec  l
8889: 17        rla
888a: fe a3     cp   $A3
888c: 31 11 f4  ld   sp,$F411
888f: af        xor  a
8890: 33        inc  sp
8891: 0d        dec  c
8892: 02        ld   (bc),a
8893: b0        or   b
8894: 34        inc  (hl)
8895: 11 1c b0  ld   de,$B01C
8898: 38 11     jr   c,$88AB
889a: 26 b0     ld   h,$B0
889c: 3b        dec  sp
889d: 0d        dec  c
889e: 34        inc  (hl)
889f: b0        or   b
88a0: ff        rst  $38
88a1: 1d        dec  e
88a2: 16 d8     ld   d,$D8
88a4: a9        xor  c
88a5: 1e 0d     ld   e,$0D
88a7: 3a 94 21  ld   a,($2194)
88aa: 0c        inc  c
88ab: d2 a9 25  jp   nc,$25A9
88ae: 09        add  hl,bc
88af: 04        inc  b
88b0: 92        sub  d
88b1: 26 0a     ld   h,$0A
88b3: 08        ex   af,af'
88b4: 92        sub  d
88b5: 27        daa
88b6: 09        add  hl,bc
88b7: 06 94     ld   b,$94
88b9: 28 02     jr   z,$88BD
88bb: 00        nop
88bc: 92        sub  d
88bd: 29        add  hl,hl
88be: 01 0c 92  ld   bc,$920C
88c1: 2a 08 20  ld   hl,($2008)
88c4: 94        sub  h
88c5: 2b        dec  hl
88c6: 01 06 94  ld   bc,$9406
88c9: 2c        inc  l
88ca: 10 36     djnz $8902
88cc: aa        xor  d
88cd: 2d        dec  l
88ce: 0a        ld   a,(bc)
88cf: 20 94     jr   nz,$8865
88d1: 2e 08     ld   l,$08
88d3: 00        nop
88d4: 92        sub  d
88d5: 31 08 3a  ld   sp,$3A08
88d8: 94        sub  h
88d9: 36 16     ld   (hl),$16
88db: 10 aa     djnz $8887
88dd: 38 0c     jr   c,$88EB
88df: 0a        ld   a,(bc)
88e0: aa        xor  d
88e1: 39        add  hl,sp
88e2: 0d        dec  c
88e3: 3a 94 3c  ld   a,($3C94)
88e6: 18 98     jr   $8880
88e8: ae        xor  (hl)
88e9: 3d        dec  a
88ea: 0e 00     ld   c,$00
88ec: 92        sub  d
88ed: ff        rst  $38
88ee: 04        inc  b
88ef: 02        ld   (bc),a
88f0: 30 80     jr   nc,$8872
88f2: 32 80 31  ld   ($3180),a
88f5: 80        add  a,b
88f6: 33        inc  sp
88f7: 80        add  a,b
88f8: 34        inc  (hl)
88f9: 80        add  a,b
88fa: 36 80     ld   (hl),$80
88fc: 35        dec  (hl)
88fd: 80        add  a,b
88fe: 37        scf
88ff: 80        add  a,b
8900: 06 02     ld   b,$02
8902: 38 80     jr   c,$8884
8904: 3a 80 39  ld   a,($3980)
8907: 80        add  a,b
8908: 3b        dec  sp
8909: 80        add  a,b
890a: 34        inc  (hl)
890b: 80        add  a,b
890c: 36 80     ld   (hl),$80
890e: 35        dec  (hl)
890f: 80        add  a,b
8910: 37        scf
8911: 80        add  a,b
8912: 38 80     jr   c,$8894
8914: 3a 80 39  ld   a,($3980)
8917: 80        add  a,b
8918: 3b        dec  sp
8919: 80        add  a,b
891a: 06 02     ld   b,$02
891c: 34        inc  (hl)
891d: 80        add  a,b
891e: 36 80     ld   (hl),$80
8920: 35        dec  (hl)
8921: 80        add  a,b
8922: 37        scf
8923: 80        add  a,b
8924: 38 80     jr   c,$88A6
8926: 3a 80 39  ld   a,($3980)
8929: 80        add  a,b
892a: 3b        dec  sp
892b: 80        add  a,b
892c: 34        inc  (hl)
892d: 80        add  a,b
892e: 36 80     ld   (hl),$80
8930: 35        dec  (hl)
8931: 80        add  a,b
8932: 37        scf
8933: 80        add  a,b
8934: 02        ld   (bc),a
8935: 02        ld   (bc),a
8936: 34        inc  (hl)
8937: 80        add  a,b
8938: 36 80     ld   (hl),$80
893a: 35        dec  (hl)
893b: 80        add  a,b
893c: 37        scf
893d: 80        add  a,b
893e: 02        ld   (bc),a
893f: 03        inc  bc
8940: 40        ld   b,b
8941: 80        add  a,b
8942: 42        ld   b,d
8943: 80        add  a,b
8944: 44        ld   b,h
8945: 80        add  a,b
8946: 41        ld   b,c
8947: 80        add  a,b
8948: 43        ld   b,e
8949: 80        add  a,b
894a: 45        ld   b,l
894b: 80        add  a,b
894c: 04        inc  b
894d: 03        inc  bc
894e: 46        ld   b,(hl)
894f: 80        add  a,b
8950: 48        ld   c,b
8951: 80        add  a,b
8952: 4a        ld   c,d
8953: 80        add  a,b
8954: 47        ld   b,a
8955: 80        add  a,b
8956: 49        ld   c,c
8957: 80        add  a,b
8958: 4b        ld   c,e
8959: 80        add  a,b
895a: 46        ld   b,(hl)
895b: 80        add  a,b
895c: 48        ld   c,b
895d: 80        add  a,b
895e: 4a        ld   c,d
895f: 80        add  a,b
8960: 47        ld   b,a
8961: 80        add  a,b
8962: 49        ld   c,c
8963: 80        add  a,b
8964: 4b        ld   c,e
8965: 80        add  a,b
8966: 02        ld   (bc),a
8967: 03        inc  bc
8968: 60        ld   h,b
8969: 80        add  a,b
896a: 62        ld   h,d
896b: 80        add  a,b
896c: 64        ld   h,h
896d: 80        add  a,b
896e: 61        ld   h,c
896f: 80        add  a,b
8970: 63        ld   h,e
8971: 80        add  a,b
8972: 65        ld   h,l
8973: 80        add  a,b
8974: 02        ld   (bc),a
8975: 02        ld   (bc),a
8976: 66        ld   h,(hl)
8977: 80        add  a,b
8978: 68        ld   l,b
8979: 80        add  a,b
897a: 67        ld   h,a
897b: 80        add  a,b
897c: 69        ld   l,c
897d: 80        add  a,b
897e: 03        inc  bc
897f: 06 00     ld   b,$00
8981: 80        add  a,b
8982: 00        nop
8983: 80        add  a,b
8984: 70        ld   (hl),b
8985: 80        add  a,b
8986: 71        ld   (hl),c
8987: 80        add  a,b
8988: 72        ld   (hl),d
8989: 80        add  a,b
898a: 2a 80 00  ld   hl,($0080)
898d: 80        add  a,b
898e: 73        ld   (hl),e
898f: 80        add  a,b
8990: 75        ld   (hl),l
8991: 80        add  a,b
8992: 77        ld   (hl),a
8993: 80        add  a,b
8994: 8c        adc  a,h
8995: 80        add  a,b
8996: 8e        adc  a,(hl)
8997: 80        add  a,b
8998: 73        ld   (hl),e
8999: 80        add  a,b
899a: 74        ld   (hl),h
899b: 80        add  a,b
899c: 76        halt
899d: 80        add  a,b
899e: 78        ld   a,b
899f: 80        add  a,b
89a0: 8d        adc  a,l
89a1: 80        add  a,b
89a2: 8f        adc  a,a
89a3: 80        add  a,b
89a4: 04        inc  b
89a5: 09        add  hl,bc
89a6: 00        nop
89a7: 80        add  a,b
89a8: 00        nop
89a9: 80        add  a,b
89aa: 00        nop
89ab: 80        add  a,b
89ac: 7b        ld   a,e
89ad: 80        add  a,b
89ae: 7d        ld   a,l
89af: 80        add  a,b
89b0: 79        ld   a,c
89b1: 80        add  a,b
89b2: 77        ld   (hl),a
89b3: 80        add  a,b
89b4: 79        ld   a,c
89b5: 80        add  a,b
89b6: 77        ld   (hl),a
89b7: 80        add  a,b
89b8: 00        nop
89b9: 80        add  a,b
89ba: 00        nop
89bb: 80        add  a,b
89bc: 00        nop
89bd: 80        add  a,b
89be: 7c        ld   a,h
89bf: 80        add  a,b
89c0: 77        ld   (hl),a
89c1: 80        add  a,b
89c2: 7a        ld   a,d
89c3: 80        add  a,b
89c4: 78        ld   a,b
89c5: 80        add  a,b
89c6: 7a        ld   a,d
89c7: 80        add  a,b
89c8: 78        ld   a,b
89c9: 80        add  a,b
89ca: 00        nop
89cb: 80        add  a,b
89cc: 00        nop
89cd: 80        add  a,b
89ce: 73        ld   (hl),e
89cf: 80        add  a,b
89d0: 79        ld   a,c
89d1: 80        add  a,b
89d2: 78        ld   a,b
89d3: 80        add  a,b
89d4: 7a        ld   a,d
89d5: 80        add  a,b
89d6: 77        ld   (hl),a
89d7: 80        add  a,b
89d8: 79        ld   a,c
89d9: 80        add  a,b
89da: 64        ld   h,h
89db: 81        add  a,c
89dc: 7b        ld   a,e
89dd: 80        add  a,b
89de: 7d        ld   a,l
89df: 80        add  a,b
89e0: 78        ld   a,b
89e1: 80        add  a,b
89e2: 7a        ld   a,d
89e3: 80        add  a,b
89e4: 77        ld   (hl),a
89e5: 80        add  a,b
89e6: 79        ld   a,c
89e7: 80        add  a,b
89e8: 78        ld   a,b
89e9: 80        add  a,b
89ea: 7a        ld   a,d
89eb: 80        add  a,b
89ec: 65        ld   h,l
89ed: 81        add  a,c
89ee: 02        ld   (bc),a
89ef: 01 7b 80  ld   bc,$807B
89f2: 7c        ld   a,h
89f3: 80        add  a,b
89f4: 03        inc  bc
89f5: 08        ex   af,af'
89f6: 77        ld   (hl),a
89f7: 80        add  a,b
89f8: 79        ld   a,c
89f9: 80        add  a,b
89fa: 78        ld   a,b
89fb: 80        add  a,b
89fc: 7a        ld   a,d
89fd: 80        add  a,b
89fe: 79        ld   a,c
89ff: 80        add  a,b
8a00: 77        ld   (hl),a
8a01: 80        add  a,b
8a02: 79        ld   a,c
8a03: 80        add  a,b
8a04: 66        ld   h,(hl)
8a05: 81        add  a,c
8a06: 78        ld   a,b
8a07: 80        add  a,b
8a08: 77        ld   (hl),a
8a09: 80        add  a,b
8a0a: 79        ld   a,c
8a0b: 80        add  a,b
8a0c: 78        ld   a,b
8a0d: 80        add  a,b
8a0e: 7a        ld   a,d
8a0f: 80        add  a,b
8a10: 78        ld   a,b
8a11: 80        add  a,b
8a12: 63        ld   h,e
8a13: 81        add  a,c
8a14: 67        ld   h,a
8a15: 81        add  a,c
8a16: 79        ld   a,c
8a17: 80        add  a,b
8a18: 78        ld   a,b
8a19: 80        add  a,b
8a1a: 7a        ld   a,d
8a1b: 80        add  a,b
8a1c: 7a        ld   a,d
8a1d: 80        add  a,b
8a1e: 49        ld   c,c
8a1f: 81        add  a,c
8a20: 5c        ld   e,h
8a21: 81        add  a,c
8a22: 5e        ld   e,(hl)
8a23: 81        add  a,c
8a24: 68        ld   l,b
8a25: 81        add  a,c
8a26: 05        dec  b
8a27: 07        rlca
8a28: 12        ld   (de),a
8a29: 80        add  a,b
8a2a: 04        inc  b
8a2b: 80        add  a,b
8a2c: 04        inc  b
8a2d: 80        add  a,b
8a2e: 13        inc  de
8a2f: 80        add  a,b
8a30: 7e        ld   a,(hl)
8a31: 80        add  a,b
8a32: 7f        ld   a,a
8a33: 80        add  a,b
8a34: 77        ld   (hl),a
8a35: 80        add  a,b
8a36: 12        ld   (de),a
8a37: 80        add  a,b
8a38: 04        inc  b
8a39: 80        add  a,b
8a3a: 04        inc  b
8a3b: 80        add  a,b
8a3c: 80        add  a,b
8a3d: 80        add  a,b
8a3e: 79        ld   a,c
8a3f: 80        add  a,b
8a40: 77        ld   (hl),a
8a41: 80        add  a,b
8a42: 79        ld   a,c
8a43: 80        add  a,b
8a44: 12        ld   (de),a
8a45: 80        add  a,b
8a46: 04        inc  b
8a47: 80        add  a,b
8a48: 81        add  a,c
8a49: 80        add  a,b
8a4a: 77        ld   (hl),a
8a4b: 80        add  a,b
8a4c: 79        ld   a,c
8a4d: 80        add  a,b
8a4e: 78        ld   a,b
8a4f: 80        add  a,b
8a50: 7a        ld   a,d
8a51: 80        add  a,b
8a52: 12        ld   (de),a
8a53: 80        add  a,b
8a54: 04        inc  b
8a55: 80        add  a,b
8a56: 82        add  a,d
8a57: 80        add  a,b
8a58: 78        ld   a,b
8a59: 80        add  a,b
8a5a: 7a        ld   a,d
8a5b: 80        add  a,b
8a5c: 77        ld   (hl),a
8a5d: 80        add  a,b
8a5e: 79        ld   a,c
8a5f: 80        add  a,b
8a60: 83        add  a,e
8a61: 80        add  a,b
8a62: 85        add  a,l
8a63: 80        add  a,b
8a64: 77        ld   (hl),a
8a65: 80        add  a,b
8a66: 79        ld   a,c
8a67: 80        add  a,b
8a68: 33        inc  sp
8a69: 81        add  a,c
8a6a: 34        inc  (hl)
8a6b: 81        add  a,c
8a6c: 35        dec  (hl)
8a6d: 81        add  a,c
8a6e: 06 0a     ld   b,$0A
8a70: 11 80 03  ld   de,$0380
8a73: 80        add  a,b
8a74: 84        add  a,h
8a75: 80        add  a,b
8a76: 78        ld   a,b
8a77: 80        add  a,b
8a78: 7a        ld   a,d
8a79: 80        add  a,b
8a7a: 1a        ld   a,(de)
8a7b: 81        add  a,c
8a7c: 1c        inc  e
8a7d: 81        add  a,c
8a7e: 29        add  hl,hl
8a7f: 81        add  a,c
8a80: 2b        dec  hl
8a81: 81        add  a,c
8a82: 36 81     ld   (hl),$81
8a84: 11 80 03  ld   de,$0380
8a87: 80        add  a,b
8a88: 86        add  a,(hl)
8a89: 80        add  a,b
8a8a: 18 81     jr   $8A0D
8a8c: 19        add  hl,de
8a8d: 81        add  a,c
8a8e: 1b        dec  de
8a8f: 81        add  a,c
8a90: 1d        dec  e
8a91: 81        add  a,c
8a92: 2a 81 2c  ld   hl,($2C81)
8a95: 81        add  a,c
8a96: 39        add  hl,sp
8a97: 81        add  a,c
8a98: 11 80 87  ld   de,$8780
8a9b: 80        add  a,b
8a9c: 77        ld   (hl),a
8a9d: 80        add  a,b
8a9e: 10 81     djnz $8A21
8aa0: 12        ld   (de),a
8aa1: 81        add  a,c
8aa2: 1e 81     ld   e,$81
8aa4: 20 81     jr   nz,$8A27
8aa6: 2d        dec  l
8aa7: 81        add  a,c
8aa8: 2f        cpl
8aa9: 81        add  a,c
8aaa: 3a 81 88  ld   a,($8881)
8aad: 80        add  a,b
8aae: 77        ld   (hl),a
8aaf: 80        add  a,b
8ab0: 78        ld   a,b
8ab1: 80        add  a,b
8ab2: 11 81 13  ld   de,$1381
8ab5: 81        add  a,c
8ab6: 1f        rra
8ab7: 81        add  a,c
8ab8: 21 81 2e  ld   hl,$2E81
8abb: 81        add  a,c
8abc: 30 81     jr   nc,$8A3F
8abe: 3d        dec  a
8abf: 81        add  a,c
8ac0: 89        adc  a,c
8ac1: 80        add  a,b
8ac2: 8a        adc  a,d
8ac3: 80        add  a,b
8ac4: 79        ld   a,c
8ac5: 80        add  a,b
8ac6: 14        inc  d
8ac7: 81        add  a,c
8ac8: 16 81     ld   d,$81
8aca: 22 81 24  ld   ($2481),hl
8acd: 81        add  a,c
8ace: 31 81 7a  ld   sp,$7A81
8ad1: 80        add  a,b
8ad2: 3e 81     ld   a,$81
8ad4: 11 80 03  ld   de,$0380
8ad7: 80        add  a,b
8ad8: 8b        adc  a,e
8ad9: 80        add  a,b
8ada: 15        dec  d
8adb: 81        add  a,c
8adc: 17        rla
8add: 81        add  a,c
8ade: 23        inc  hl
8adf: 81        add  a,c
8ae0: 25        dec  h
8ae1: 81        add  a,c
8ae2: 32 81 78  ld   ($7881),a
8ae5: 80        add  a,b
8ae6: 7a        ld   a,d
8ae7: 80        add  a,b
8ae8: 03        inc  bc
8ae9: 07        rlca
8aea: 94        sub  h
8aeb: 80        add  a,b
8aec: 26 81     ld   h,$81
8aee: 27        daa
8aef: 81        add  a,c
8af0: 28 81     jr   z,$8A73
8af2: 9a        sbc  a,d
8af3: 80        add  a,b
8af4: 9c        sbc  a,h
8af5: 80        add  a,b
8af6: 79        ld   a,c
8af7: 80        add  a,b
8af8: 95        sub  l
8af9: 80        add  a,b
8afa: 9a        sbc  a,d
8afb: 80        add  a,b
8afc: 9c        sbc  a,h
8afd: 80        add  a,b
8afe: 9d        sbc  a,l
8aff: 80        add  a,b
8b00: 9b        sbc  a,e
8b01: 80        add  a,b
8b02: 9d        sbc  a,l
8b03: 80        add  a,b
8b04: 9c        sbc  a,h
8b05: 80        add  a,b
8b06: 12        ld   (de),a
8b07: 80        add  a,b
8b08: 96        sub  (hl)
8b09: 80        add  a,b
8b0a: 97        sub  a
8b0b: 80        add  a,b
8b0c: 98        sbc  a,b
8b0d: 80        add  a,b
8b0e: 99        sbc  a,c
8b0f: 80        add  a,b
8b10: 9b        sbc  a,e
8b11: 80        add  a,b
8b12: 9d        sbc  a,l
8b13: 80        add  a,b
8b14: 03        inc  bc
8b15: 02        ld   (bc),a
8b16: 9e        sbc  a,(hl)
8b17: 80        add  a,b
8b18: 9b        sbc  a,e
8b19: 80        add  a,b
8b1a: 00        nop
8b1b: 80        add  a,b
8b1c: 9f        sbc  a,a
8b1d: 80        add  a,b
8b1e: 00        nop
8b1f: 80        add  a,b
8b20: a0        and  b
8b21: 80        add  a,b
8b22: 02        ld   (bc),a
8b23: 0a        ld   a,(bc)
8b24: 9e        sbc  a,(hl)
8b25: 80        add  a,b
8b26: a1        and  c
8b27: 80        add  a,b
8b28: 9b        sbc  a,e
8b29: 80        add  a,b
8b2a: 9d        sbc  a,l
8b2b: 80        add  a,b
8b2c: 9a        sbc  a,d
8b2d: 80        add  a,b
8b2e: 9c        sbc  a,h
8b2f: 80        add  a,b
8b30: 9a        sbc  a,d
8b31: 80        add  a,b
8b32: 9c        sbc  a,h
8b33: 80        add  a,b
8b34: 90        sub  b
8b35: 80        add  a,b
8b36: 92        sub  d
8b37: 80        add  a,b
8b38: 00        nop
8b39: 80        add  a,b
8b3a: 00        nop
8b3b: 80        add  a,b
8b3c: 9e        sbc  a,(hl)
8b3d: 80        add  a,b
8b3e: a1        and  c
8b3f: 80        add  a,b
8b40: a1        and  c
8b41: 80        add  a,b
8b42: 9a        sbc  a,d
8b43: 80        add  a,b
8b44: 9c        sbc  a,h
8b45: 80        add  a,b
8b46: 9d        sbc  a,l
8b47: 80        add  a,b
8b48: 91        sub  c
8b49: 80        add  a,b
8b4a: 93        sub  e
8b4b: 80        add  a,b
8b4c: 06 05     ld   b,$05
8b4e: 9e        sbc  a,(hl)
8b4f: 80        add  a,b
8b50: 9d        sbc  a,l
8b51: 80        add  a,b
8b52: 9a        sbc  a,d
8b53: 80        add  a,b
8b54: 90        sub  b
8b55: 80        add  a,b
8b56: 92        sub  d
8b57: 80        add  a,b
8b58: 00        nop
8b59: 80        add  a,b
8b5a: 9e        sbc  a,(hl)
8b5b: 80        add  a,b
8b5c: 9b        sbc  a,e
8b5d: 80        add  a,b
8b5e: 91        sub  c
8b5f: 80        add  a,b
8b60: 93        sub  e
8b61: 80        add  a,b
8b62: 00        nop
8b63: 80        add  a,b
8b64: 46        ld   b,(hl)
8b65: 80        add  a,b
8b66: 48        ld   c,b
8b67: 80        add  a,b
8b68: 48        ld   c,b
8b69: 80        add  a,b
8b6a: a6        and  (hl)
8b6b: 80        add  a,b
8b6c: 00        nop
8b6d: 80        add  a,b
8b6e: 47        ld   b,a
8b6f: 80        add  a,b
8b70: 49        ld   c,c
8b71: 80        add  a,b
8b72: 49        ld   c,c
8b73: 80        add  a,b
8b74: a5        and  l
8b75: 80        add  a,b
8b76: 00        nop
8b77: 80        add  a,b
8b78: 46        ld   b,(hl)
8b79: 80        add  a,b
8b7a: 48        ld   c,b
8b7b: 80        add  a,b
8b7c: a9        xor  c
8b7d: 80        add  a,b
8b7e: 2a 80 00  ld   hl,($0080)
8b81: 80        add  a,b
8b82: 47        ld   b,a
8b83: 80        add  a,b
8b84: 49        ld   c,c
8b85: 80        add  a,b
8b86: aa        xor  d
8b87: 80        add  a,b
8b88: 2b        dec  hl
8b89: 80        add  a,b
8b8a: 08        ex   af,af'
8b8b: 08        ex   af,af'
8b8c: 77        ld   (hl),a
8b8d: 80        add  a,b
8b8e: 79        ld   a,c
8b8f: 80        add  a,b
8b90: 49        ld   c,c
8b91: 81        add  a,c
8b92: 4a        ld   c,d
8b93: 81        add  a,c
8b94: 4c        ld   c,h
8b95: 81        add  a,c
8b96: 5d        ld   e,l
8b97: 81        add  a,c
8b98: 5f        ld   e,a
8b99: 81        add  a,c
8b9a: 69        ld   l,c
8b9b: 81        add  a,c
8b9c: 40        ld   b,b
8b9d: 81        add  a,c
8b9e: 41        ld   b,c
8b9f: 81        add  a,c
8ba0: 43        ld   b,e
8ba1: 81        add  a,c
8ba2: 4b        ld   c,e
8ba3: 81        add  a,c
8ba4: 4d        ld   c,l
8ba5: 81        add  a,c
8ba6: 60        ld   h,b
8ba7: 81        add  a,c
8ba8: 62        ld   h,d
8ba9: 81        add  a,c
8baa: 78        ld   a,b
8bab: 80        add  a,b
8bac: 37        scf
8bad: 81        add  a,c
8bae: 42        ld   b,d
8baf: 81        add  a,c
8bb0: 44        ld   b,h
8bb1: 81        add  a,c
8bb2: 4e        ld   c,(hl)
8bb3: 81        add  a,c
8bb4: 50        ld   d,b
8bb5: 81        add  a,c
8bb6: 61        ld   h,c
8bb7: 81        add  a,c
8bb8: 79        ld   a,c
8bb9: 80        add  a,b
8bba: 6a        ld   l,d
8bbb: 81        add  a,c
8bbc: 38 81     jr   c,$8B3F
8bbe: 41        ld   b,c
8bbf: 81        add  a,c
8bc0: 43        ld   b,e
8bc1: 81        add  a,c
8bc2: 4f        ld   c,a
8bc3: 81        add  a,c
8bc4: 51        ld   d,c
8bc5: 81        add  a,c
8bc6: 56        ld   d,(hl)
8bc7: 81        add  a,c
8bc8: 58        ld   e,b
8bc9: 81        add  a,c
8bca: 6b        ld   l,e
8bcb: 81        add  a,c
8bcc: 3b        dec  sp
8bcd: 81        add  a,c
8bce: 42        ld   b,d
8bcf: 81        add  a,c
8bd0: 44        ld   b,h
8bd1: 81        add  a,c
8bd2: 52        ld   d,d
8bd3: 81        add  a,c
8bd4: 54        ld   d,h
8bd5: 81        add  a,c
8bd6: 57        ld   d,a
8bd7: 81        add  a,c
8bd8: 59        ld   e,c
8bd9: 81        add  a,c
8bda: 6c        ld   l,h
8bdb: 81        add  a,c
8bdc: 3c        inc  a
8bdd: 81        add  a,c
8bde: 45        ld   b,l
8bdf: 81        add  a,c
8be0: 47        ld   b,a
8be1: 81        add  a,c
8be2: 53        ld   d,e
8be3: 81        add  a,c
8be4: 55        ld   d,l
8be5: 81        add  a,c
8be6: 5a        ld   e,d
8be7: 81        add  a,c
8be8: 5b        ld   e,e
8be9: 81        add  a,c
8bea: 6d        ld   l,l
8beb: 81        add  a,c
8bec: 3f        ccf
8bed: 81        add  a,c
8bee: 46        ld   b,(hl)
8bef: 81        add  a,c
8bf0: 48        ld   c,b
8bf1: 81        add  a,c
8bf2: 9c        sbc  a,h
8bf3: 80        add  a,b
8bf4: 9a        sbc  a,d
8bf5: 80        add  a,b
8bf6: 9c        sbc  a,h
8bf7: 80        add  a,b
8bf8: 6e        ld   l,(hl)
8bf9: 81        add  a,c
8bfa: 70        ld   (hl),b
8bfb: 81        add  a,c
8bfc: 9a        sbc  a,d
8bfd: 80        add  a,b
8bfe: 9c        sbc  a,h
8bff: 80        add  a,b
8c00: 9b        sbc  a,e
8c01: 80        add  a,b
8c02: 9d        sbc  a,l
8c03: 80        add  a,b
8c04: 9b        sbc  a,e
8c05: 80        add  a,b
8c06: 9a        sbc  a,d
8c07: 80        add  a,b
8c08: 6f        ld   l,a
8c09: 81        add  a,c
8c0a: 71        ld   (hl),c
8c0b: 81        add  a,c
8c0c: 01 03 46  ld   bc,$4603
8c0f: 80        add  a,b
8c10: 48        ld   c,b
8c11: 80        add  a,b
8c12: 4a        ld   c,d
8c13: 80        add  a,b
8c14: 03        inc  bc
8c15: 03        inc  bc
8c16: 47        ld   b,a
8c17: 80        add  a,b
8c18: 49        ld   c,c
8c19: 80        add  a,b
8c1a: 4b        ld   c,e
8c1b: 80        add  a,b
8c1c: 46        ld   b,(hl)
8c1d: 80        add  a,b
8c1e: 48        ld   c,b
8c1f: 80        add  a,b
8c20: 4a        ld   c,d
8c21: 80        add  a,b
8c22: 47        ld   b,a
8c23: 80        add  a,b
8c24: 49        ld   c,c
8c25: 80        add  a,b
8c26: 4b        ld   c,e
8c27: 80        add  a,b
8c28: 02        ld   (bc),a
8c29: 02        ld   (bc),a
8c2a: f9        ld   sp,hl
8c2b: a2        and  d
8c2c: fb        ei
8c2d: a2        and  d
8c2e: fa a2 fc  jp   m,$FCA2
8c31: a2        and  d
8c32: 05        dec  b
8c33: 02        ld   (bc),a
8c34: a0        and  b
8c35: b3        or   e
8c36: a2        and  d
8c37: b3        or   e
8c38: a1        and  c
8c39: b3        or   e
8c3a: a3        and  e
8c3b: b3        or   e
8c3c: 9c        sbc  a,h
8c3d: b3        or   e
8c3e: 9e        sbc  a,(hl)
8c3f: b3        or   e
8c40: 9d        sbc  a,l
8c41: b3        or   e
8c42: 9f        sbc  a,a
8c43: b3        or   e
8c44: 88        adc  a,b
8c45: b3        or   e
8c46: 8a        adc  a,d
8c47: b3        or   e
8c48: 05        dec  b
8c49: 05        dec  b
8c4a: 00        nop
8c4b: b3        or   e
8c4c: 87        add  a,a
8c4d: b3        or   e
8c4e: 89        adc  a,c
8c4f: b3        or   e
8c50: 8b        adc  a,e
8c51: b3        or   e
8c52: 05        dec  b
8c53: b3        or   e
8c54: 00        nop
8c55: b3        or   e
8c56: 7c        ld   a,h
8c57: b3        or   e
8c58: 7e        ld   a,(hl)
8c59: b3        or   e
8c5a: 80        add  a,b
8c5b: b3        or   e
8c5c: 82        add  a,d
8c5d: b3        or   e
8c5e: 84        add  a,h
8c5f: b3        or   e
8c60: 7d        ld   a,l
8c61: b3        or   e
8c62: 7f        ld   a,a
8c63: b3        or   e
8c64: 81        add  a,c
8c65: b3        or   e
8c66: 83        add  a,e
8c67: b3        or   e
8c68: 74        ld   (hl),h
8c69: b3        or   e
8c6a: 76        halt
8c6b: b3        or   e
8c6c: 78        ld   a,b
8c6d: b3        or   e
8c6e: 7a        ld   a,d
8c6f: b3        or   e
8c70: 4f        ld   c,a
8c71: b3        or   e
8c72: 75        ld   (hl),l
8c73: b3        or   e
8c74: 77        ld   (hl),a
8c75: b3        or   e
8c76: 79        ld   a,c
8c77: b3        or   e
8c78: 7b        ld   a,e
8c79: b3        or   e
8c7a: 50        ld   d,b
8c7b: b3        or   e
8c7c: 07        rlca
8c7d: 06 85     ld   b,$85
8c7f: b3        or   e
8c80: 60        ld   h,b
8c81: b3        or   e
8c82: 62        ld   h,d
8c83: b3        or   e
8c84: 68        ld   l,b
8c85: b3        or   e
8c86: 6a        ld   l,d
8c87: b3        or   e
8c88: 70        ld   (hl),b
8c89: b3        or   e
8c8a: 00        nop
8c8b: b3        or   e
8c8c: 61        ld   h,c
8c8d: b3        or   e
8c8e: 63        ld   h,e
8c8f: b3        or   e
8c90: 69        ld   l,c
8c91: b3        or   e
8c92: 6b        ld   l,e
8c93: b3        or   e
8c94: 71        ld   (hl),c
8c95: b3        or   e
8c96: 86        add  a,(hl)
8c97: b3        or   e
8c98: 64        ld   h,h
8c99: b3        or   e
8c9a: 66        ld   h,(hl)
8c9b: b3        or   e
8c9c: 6c        ld   l,h
8c9d: b3        or   e
8c9e: 6e        ld   l,(hl)
8c9f: b3        or   e
8ca0: 72        ld   (hl),d
8ca1: b3        or   e
8ca2: 00        nop
8ca3: b3        or   e
8ca4: 65        ld   h,l
8ca5: b3        or   e
8ca6: 67        ld   h,a
8ca7: b3        or   e
8ca8: 6d        ld   l,l
8ca9: b3        or   e
8caa: 6f        ld   l,a
8cab: b3        or   e
8cac: 73        ld   (hl),e
8cad: b3        or   e
8cae: 00        nop
8caf: b3        or   e
8cb0: 8c        adc  a,h
8cb1: b3        or   e
8cb2: 8e        adc  a,(hl)
8cb3: b3        or   e
8cb4: 90        sub  b
8cb5: b3        or   e
8cb6: 92        sub  d
8cb7: b3        or   e
8cb8: 94        sub  h
8cb9: b3        or   e
8cba: 00        nop
8cbb: b3        or   e
8cbc: 00        nop
8cbd: b3        or   e
8cbe: 00        nop
8cbf: b3        or   e
8cc0: 91        sub  c
8cc1: b3        or   e
8cc2: 93        sub  e
8cc3: b3        or   e
8cc4: 95        sub  l
8cc5: b3        or   e
8cc6: 00        nop
8cc7: b3        or   e
8cc8: 8d        adc  a,l
8cc9: b3        or   e
8cca: 8f        adc  a,a
8ccb: b3        or   e
8ccc: 96        sub  (hl)
8ccd: b3        or   e
8cce: 98        sbc  a,b
8ccf: b3        or   e
8cd0: 9a        sbc  a,d
8cd1: b3        or   e
8cd2: 05        dec  b
8cd3: 03        inc  bc
8cd4: 97        sub  a
8cd5: b3        or   e
8cd6: 99        sbc  a,c
8cd7: b3        or   e
8cd8: 9b        sbc  a,e
8cd9: b3        or   e
8cda: 45        ld   b,l
8cdb: b3        or   e
8cdc: a4        and  h
8cdd: b3        or   e
8cde: a6        and  (hl)
8cdf: b3        or   e
8ce0: 48        ld   c,b
8ce1: b3        or   e
8ce2: a5        and  l
8ce3: b3        or   e
8ce4: a7        and  a
8ce5: b3        or   e
8ce6: 20 b3     jr   nz,$8C9B
8ce8: a8        xor  b
8ce9: b3        or   e
8cea: aa        xor  d
8ceb: b3        or   e
8cec: 21 b3 a9  ld   hl,$A9B3
8cef: b3        or   e
8cf0: ab        xor  e
8cf1: b3        or   e
8cf2: 05        dec  b
8cf3: 03        inc  bc
8cf4: 00        nop
8cf5: 83        add  a,e
8cf6: 00        nop
8cf7: 83        add  a,e
8cf8: d1        pop  de
8cf9: 83        add  a,e
8cfa: 00        nop
8cfb: 83        add  a,e
8cfc: 00        nop
8cfd: 83        add  a,e
8cfe: d2 83 00  jp   nc,$0083
8d01: 83        add  a,e
8d02: d0        ret  nc
8d03: 83        add  a,e
8d04: d3 83     out  ($83),a
8d06: cc 83 ce  call z,$CE83
8d09: 83        add  a,e
8d0a: d4 83 cd  call nc,$CD83
8d0d: 83        add  a,e
8d0e: cf        rst  $08
8d0f: 83        add  a,e
8d10: d3 83     out  ($83),a
8d12: 0b        dec  bc
8d13: 05        dec  b
8d14: 00        nop
8d15: 83        add  a,e
8d16: cd 83 d5  call $D583
8d19: 83        add  a,e
8d1a: d6 83     sub  $83
8d1c: d4 83 c4  call nc,$C483
8d1f: 83        add  a,e
8d20: c6 83     add  a,$83
8d22: d5        push de
8d23: 83        add  a,e
8d24: d6 83     sub  $83
8d26: d3 83     out  ($83),a
8d28: c5        push bc
8d29: 83        add  a,e
8d2a: c7        rst  $00
8d2b: 83        add  a,e
8d2c: d6 83     sub  $83
8d2e: d5        push de
8d2f: 83        add  a,e
8d30: d4 83 c8  call nc,$C883
8d33: 83        add  a,e
8d34: ca 83 d7  jp   z,$D783
8d37: 83        add  a,e
8d38: d9        exx
8d39: 83        add  a,e
8d3a: db 83     in   a,($83)
8d3c: c9        ret
8d3d: 83        add  a,e
8d3e: cb 83     res  0,e
8d40: d8        ret  c
8d41: 83        add  a,e
8d42: da 83 dc  jp   c,$DC83
8d45: 83        add  a,e
8d46: c5        push bc
8d47: 83        add  a,e
8d48: c7        rst  $00
8d49: 83        add  a,e
8d4a: dd        db   $dd
8d4b: 83        add  a,e
8d4c: df        rst  $18
8d4d: 83        add  a,e
8d4e: db 83     in   a,($83)
8d50: c8        ret  z
8d51: 83        add  a,e
8d52: ca 83 de  jp   z,$DE83
8d55: 83        add  a,e
8d56: e0        ret  po
8d57: 83        add  a,e
8d58: dc 83 00  call c,$0083
8d5b: 83        add  a,e
8d5c: e1        pop  hl
8d5d: 83        add  a,e
8d5e: e2 83 e3  jp   po,$E383
8d61: 83        add  a,e
8d62: e5        push hl
8d63: 83        add  a,e
8d64: 00        nop
8d65: 83        add  a,e
8d66: 00        nop
8d67: 83        add  a,e
8d68: e1        pop  hl
8d69: 83        add  a,e
8d6a: e4 83 e6  call po,$E683
8d6d: 83        add  a,e
8d6e: 00        nop
8d6f: 83        add  a,e
8d70: 00        nop
8d71: 83        add  a,e
8d72: 00        nop
8d73: 83        add  a,e
8d74: e7        rst  $20
8d75: 83        add  a,e
8d76: e9        jp   (hl)
8d77: 83        add  a,e
8d78: 00        nop
8d79: 83        add  a,e
8d7a: 00        nop
8d7b: 83        add  a,e
8d7c: 00        nop
8d7d: 83        add  a,e
8d7e: e8        ret  pe
8d7f: 83        add  a,e
8d80: ea 83 08  jp   pe,$0883
8d83: 05        dec  b
8d84: 00        nop
8d85: 83        add  a,e
8d86: cd 83 d5  call $D583
8d89: 83        add  a,e
8d8a: d6 83     sub  $83
8d8c: d4 83 c4  call nc,$C483
8d8f: 83        add  a,e
8d90: c6 83     add  a,$83
8d92: d5        push de
8d93: 83        add  a,e
8d94: d6 83     sub  $83
8d96: d4 83 c5  call nc,$C583
8d99: 83        add  a,e
8d9a: c7        rst  $00
8d9b: 83        add  a,e
8d9c: d6 83     sub  $83
8d9e: d5        push de
8d9f: 83        add  a,e
8da0: d4 83 c8  call nc,$C883
8da3: 83        add  a,e
8da4: ca 83 d7  jp   z,$D783
8da7: 83        add  a,e
8da8: d9        exx
8da9: 83        add  a,e
8daa: db 83     in   a,($83)
8dac: 00        nop
8dad: 83        add  a,e
8dae: e1        pop  hl
8daf: 83        add  a,e
8db0: e2 83 da  jp   po,$DA83
8db3: 83        add  a,e
8db4: dc 83 00  call c,$0083
8db7: 83        add  a,e
8db8: 00        nop
8db9: 83        add  a,e
8dba: e1        pop  hl
8dbb: 83        add  a,e
8dbc: e4 83 db  call po,$DB83
8dbf: 83        add  a,e
8dc0: 00        nop
8dc1: 83        add  a,e
8dc2: 00        nop
8dc3: 83        add  a,e
8dc4: 00        nop
8dc5: 83        add  a,e
8dc6: e7        rst  $20
8dc7: 83        add  a,e
8dc8: e9        jp   (hl)
8dc9: 83        add  a,e
8dca: 00        nop
8dcb: 83        add  a,e
8dcc: 00        nop
8dcd: 83        add  a,e
8dce: 00        nop
8dcf: 83        add  a,e
8dd0: e8        ret  pe
8dd1: 83        add  a,e
8dd2: ea 83 06  jp   pe,$0683
8dd5: 05        dec  b
8dd6: ad        xor  l
8dd7: b3        or   e
8dd8: ec b3 ee  call pe,$EEB3
8ddb: b3        or   e
8ddc: f5        push af
8ddd: b3        or   e
8dde: f7        rst  $30
8ddf: b3        or   e
8de0: eb        ex   de,hl
8de1: b3        or   e
8de2: ed b3     otir
8de4: ef        rst  $28
8de5: b3        or   e
8de6: f6 b3     or   $B3
8de8: f8        ret  m
8de9: b3        or   e
8dea: f4 b3 f0  call p,$F0B3
8ded: b3        or   e
8dee: f2 b3 f9  jp   p,$F9B3
8df1: b3        or   e
8df2: fb        ei
8df3: b3        or   e
8df4: 00        nop
8df5: b3        or   e
8df6: f1        pop  af
8df7: b3        or   e
8df8: f3        di
8df9: b3        or   e
8dfa: fa b3 fc  jp   m,$FCB3
8dfd: b3        or   e
8dfe: 00        nop
8dff: b3        or   e
8e00: 00        nop
8e01: b3        or   e
8e02: fe b3     cp   $B3
8e04: fd        db   $fd
8e05: b3        or   e
8e06: ff        rst  $38
8e07: b3        or   e
8e08: 00        nop
8e09: b3        or   e
8e0a: 00        nop
8e0b: b3        or   e
8e0c: 31 b3 33  ld   sp,$33B3
8e0f: b3        or   e
8e10: ac        xor  h
8e11: b3        or   e
8e12: 04        inc  b
8e13: 02        ld   (bc),a
8e14: 48        ld   c,b
8e15: 80        add  a,b
8e16: 4a        ld   c,d
8e17: 80        add  a,b
8e18: 49        ld   c,c
8e19: 80        add  a,b
8e1a: 4b        ld   c,e
8e1b: 80        add  a,b
8e1c: 48        ld   c,b
8e1d: 80        add  a,b
8e1e: 4a        ld   c,d
8e1f: 80        add  a,b
8e20: 49        ld   c,c
8e21: 80        add  a,b
8e22: 4b        ld   c,e
8e23: 80        add  a,b
8e24: 02        ld   (bc),a
8e25: 01 46 80  ld   bc,$8046
8e28: 47        ld   b,a
8e29: 80        add  a,b
8e2a: 04        inc  b
8e2b: 04        inc  b
8e2c: 86        add  a,(hl)
8e2d: b4        or   h
8e2e: 88        adc  a,b
8e2f: b4        or   h
8e30: 8e        adc  a,(hl)
8e31: b4        or   h
8e32: 90        sub  b
8e33: b4        or   h
8e34: 87        add  a,a
8e35: b4        or   h
8e36: 89        adc  a,c
8e37: b4        or   h
8e38: 8f        adc  a,a
8e39: b4        or   h
8e3a: 91        sub  c
8e3b: b4        or   h
8e3c: 8a        adc  a,d
8e3d: b4        or   h
8e3e: 8c        adc  a,h
8e3f: b4        or   h
8e40: 92        sub  d
8e41: b4        or   h
8e42: 94        sub  h
8e43: b4        or   h
8e44: 8b        adc  a,e
8e45: b4        or   h
8e46: 8d        adc  a,l
8e47: b4        or   h
8e48: 93        sub  e
8e49: b4        or   h
8e4a: 95        sub  l
8e4b: b4        or   h
8e4c: 06 07     ld   b,$07
8e4e: 03        inc  bc
8e4f: b4        or   h
8e50: 68        ld   l,b
8e51: b4        or   h
8e52: 6a        ld   l,d
8e53: b4        or   h
8e54: 6c        ld   l,h
8e55: b4        or   h
8e56: 76        halt
8e57: b4        or   h
8e58: 78        ld   a,b
8e59: b4        or   h
8e5a: 02        ld   (bc),a
8e5b: b4        or   h
8e5c: 60        ld   h,b
8e5d: b4        or   h
8e5e: 62        ld   h,d
8e5f: b4        or   h
8e60: 6b        ld   l,e
8e61: b4        or   h
8e62: 6d        ld   l,l
8e63: b4        or   h
8e64: 77        ld   (hl),a
8e65: b4        or   h
8e66: 79        ld   a,c
8e67: b4        or   h
8e68: 82        add  a,d
8e69: b4        or   h
8e6a: 61        ld   h,c
8e6b: b4        or   h
8e6c: 63        ld   h,e
8e6d: b4        or   h
8e6e: 6e        ld   l,(hl)
8e6f: b4        or   h
8e70: 70        ld   (hl),b
8e71: b4        or   h
8e72: 7a        ld   a,d
8e73: b4        or   h
8e74: 7c        ld   a,h
8e75: b4        or   h
8e76: 83        add  a,e
8e77: b4        or   h
8e78: 64        ld   h,h
8e79: b4        or   h
8e7a: 66        ld   h,(hl)
8e7b: b4        or   h
8e7c: 6f        ld   l,a
8e7d: b4        or   h
8e7e: 71        ld   (hl),c
8e7f: b4        or   h
8e80: 7b        ld   a,e
8e81: b4        or   h
8e82: 7d        ld   a,l
8e83: b4        or   h
8e84: 84        add  a,h
8e85: b4        or   h
8e86: 65        ld   h,l
8e87: b4        or   h
8e88: 67        ld   h,a
8e89: b4        or   h
8e8a: 72        ld   (hl),d
8e8b: b4        or   h
8e8c: 74        ld   (hl),h
8e8d: b4        or   h
8e8e: 7e        ld   a,(hl)
8e8f: b4        or   h
8e90: 80        add  a,b
8e91: b4        or   h
8e92: 85        add  a,l
8e93: b4        or   h
8e94: 03        inc  bc
8e95: b4        or   h
8e96: 69        ld   l,c
8e97: b4        or   h
8e98: 73        ld   (hl),e
8e99: b4        or   h
8e9a: 75        ld   (hl),l
8e9b: b4        or   h
8e9c: 7f        ld   a,a
8e9d: b4        or   h
8e9e: 81        add  a,c
8e9f: b4        or   h
8ea0: 02        ld   (bc),a
8ea1: b4        or   h
8ea2: 0e 03     ld   c,$03
8ea4: 24        inc  h
8ea5: b3        or   e
8ea6: 96        sub  (hl)
8ea7: b4        or   h
8ea8: 98        sbc  a,b
8ea9: b4        or   h
8eaa: 25        dec  h
8eab: b3        or   e
8eac: 97        sub  a
8ead: b4        or   h
8eae: 99        sbc  a,c
8eaf: b4        or   h
8eb0: 9a        sbc  a,d
8eb1: b4        or   h
8eb2: 9c        sbc  a,h
8eb3: b4        or   h
8eb4: 9e        sbc  a,(hl)
8eb5: b4        or   h
8eb6: 9b        sbc  a,e
8eb7: b4        or   h
8eb8: 9d        sbc  a,l
8eb9: b4        or   h
8eba: 9f        sbc  a,a
8ebb: b4        or   h
8ebc: a0        and  b
8ebd: b4        or   h
8ebe: a2        and  d
8ebf: b4        or   h
8ec0: a4        and  h
8ec1: b4        or   h
8ec2: a1        and  c
8ec3: b4        or   h
8ec4: a3        and  e
8ec5: b4        or   h
8ec6: a5        and  l
8ec7: b4        or   h
8ec8: ac        xor  h
8ec9: b4        or   h
8eca: ae        xor  (hl)
8ecb: b4        or   h
8ecc: b0        or   b
8ecd: b4        or   h
8ece: ad        xor  l
8ecf: b4        or   h
8ed0: af        xor  a
8ed1: b4        or   h
8ed2: b1        or   c
8ed3: b4        or   h
8ed4: b8        cp   b
8ed5: b4        or   h
8ed6: ba        cp   d
8ed7: b4        or   h
8ed8: bc        cp   h
8ed9: b4        or   h
8eda: b9        cp   c
8edb: b4        or   h
8edc: bb        cp   e
8edd: b4        or   h
8ede: bd        cp   l
8edf: b4        or   h
8ee0: be        cp   (hl)
8ee1: b4        or   h
8ee2: c0        ret  nz
8ee3: b4        or   h
8ee4: c2 b4 bf  jp   nz,$BFB4
8ee7: b4        or   h
8ee8: c1        pop  bc
8ee9: b4        or   h
8eea: c3 b4 c4  jp   $C4B4
8eed: b4        or   h
8eee: c6 b4     add  a,$B4
8ef0: c8        ret  z
8ef1: b4        or   h
8ef2: c5        push bc
8ef3: b4        or   h
8ef4: c7        rst  $00
8ef5: b4        or   h
8ef6: c9        ret
8ef7: b4        or   h
8ef8: 04        inc  b
8ef9: 03        inc  bc
8efa: a6        and  (hl)
8efb: b4        or   h
8efc: a8        xor  b
8efd: b4        or   h
8efe: aa        xor  d
8eff: b4        or   h
8f00: a7        and  a
8f01: b4        or   h
8f02: a9        xor  c
8f03: b4        or   h
8f04: ab        xor  e
8f05: b4        or   h
8f06: b2        or   d
8f07: b4        or   h
8f08: b4        or   h
8f09: b4        or   h
8f0a: b6        or   (hl)
8f0b: b4        or   h
8f0c: b3        or   e
8f0d: b4        or   h
8f0e: b5        or   l
8f0f: b4        or   h
8f10: b7        or   a
8f11: b4        or   h
8f12: 03        inc  bc
8f13: 04        inc  b
8f14: 00        nop
8f15: b0        or   b
8f16: 00        nop
8f17: b0        or   b
8f18: 45        ld   b,l
8f19: b3        or   e
8f1a: 07        rlca
8f1b: b5        or   l
8f1c: 00        nop
8f1d: b0        or   b
8f1e: 05        dec  b
8f1f: b5        or   l
8f20: 06 b5     ld   b,$B5
8f22: 08        ex   af,af'
8f23: b5        or   l
8f24: 03        inc  bc
8f25: b5        or   l
8f26: 04        inc  b
8f27: b5        or   l
8f28: 20 b3     jr   nz,$8EDD
8f2a: 22 b3 03  ld   ($03B3),hl
8f2d: 08        ex   af,af'
8f2e: ca b4 cc  jp   z,$CCB4
8f31: b4        or   h
8f32: ce b4     adc  a,$B4
8f34: d0        ret  nc
8f35: b4        or   h
8f36: d2 b4 00  jp   nc,$00B4
8f39: b0        or   b
8f3a: 21 b3 23  ld   hl,$23B3
8f3d: b3        or   e
8f3e: cb b4     res  6,h
8f40: cd b4 cf  call $CFB4
8f43: b4        or   h
8f44: d1        pop  de
8f45: b4        or   h
8f46: d3 b4     out  ($B4),a
8f48: d4 b4 d5  call nc,$D5B4
8f4b: b4        or   h
8f4c: 26 b3     ld   h,$B3
8f4e: d6 b4     sub  $B4
8f50: d7        rst  $10
8f51: b4        or   h
8f52: d9        exx
8f53: b4        or   h
8f54: db b4     in   a,($B4)
8f56: dd b4     or   ixh
8f58: df        rst  $18
8f59: b4        or   h
8f5a: e1        pop  hl
8f5b: b4        or   h
8f5c: e3        ex   (sp),hl
8f5d: b4        or   h
8f5e: 07        rlca
8f5f: 07        rlca
8f60: d8        ret  c
8f61: b4        or   h
8f62: da b4 dc  jp   c,$DCB4
8f65: b4        or   h
8f66: de b4     sbc  a,$B4
8f68: e0        ret  po
8f69: b4        or   h
8f6a: e2 b4 e4  jp   po,$E4B4
8f6d: b4        or   h
8f6e: 00        nop
8f6f: b0        or   b
8f70: e5        push hl
8f71: b4        or   h
8f72: e7        rst  $20
8f73: b4        or   h
8f74: e9        jp   (hl)
8f75: b4        or   h
8f76: eb        ex   de,hl
8f77: b4        or   h
8f78: ed        db   $ed
8f79: b4        or   h
8f7a: ef        rst  $28
8f7b: b4        or   h
8f7c: 00        nop
8f7d: b0        or   b
8f7e: e6 b4     and  $B4
8f80: e8        ret  pe
8f81: b4        or   h
8f82: ea b4 ec  jp   pe,$ECB4
8f85: b4        or   h
8f86: ee b4     xor  $B4
8f88: f0        ret  p
8f89: b4        or   h
8f8a: 00        nop
8f8b: b0        or   b
8f8c: 00        nop
8f8d: b0        or   b
8f8e: f1        pop  af
8f8f: b4        or   h
8f90: f2 b4 f4  jp   p,$F4B4
8f93: b4        or   h
8f94: f6 b4     or   $B4
8f96: f8        ret  m
8f97: b4        or   h
8f98: 00        nop
8f99: b0        or   b
8f9a: 00        nop
8f9b: b0        or   b
8f9c: 00        nop
8f9d: b0        or   b
8f9e: f3        di
8f9f: b4        or   h
8fa0: f5        push af
8fa1: b4        or   h
8fa2: f7        rst  $30
8fa3: b4        or   h
8fa4: f9        ld   sp,hl
8fa5: b4        or   h
8fa6: 00        nop
8fa7: b0        or   b
8fa8: 00        nop
8fa9: b0        or   b
8faa: 00        nop
8fab: b0        or   b
8fac: fa b4 fb  jp   m,$FBB4
8faf: b4        or   h
8fb0: fd b4     or   iyh
8fb2: ff        rst  $38
8fb3: b4        or   h
8fb4: 00        nop
8fb5: b0        or   b
8fb6: 00        nop
8fb7: b0        or   b
8fb8: 00        nop
8fb9: b0        or   b
8fba: 00        nop
8fbb: b0        or   b
8fbc: fc b4 ff  call m,$FFB4
8fbf: b4        or   h
8fc0: 00        nop
8fc1: b5        or   l
8fc2: 02        ld   (bc),a
8fc3: 01 01 b5  ld   bc,$B501
8fc6: 02        ld   (bc),a
8fc7: b5        or   l
8fc8: 02        ld   (bc),a
8fc9: 01 09 b5  ld   bc,$B509
8fcc: 0a        ld   a,(bc)
8fcd: b5        or   l
8fce: 04        inc  b
8fcf: 04        inc  b
8fd0: 00        nop
8fd1: c6 00     add  a,$00
8fd3: c6 d4     add  a,$D4
8fd5: c6 d6     add  a,$D6
8fd7: c6 00     add  a,$00
8fd9: c6 00     add  a,$00
8fdb: c6 d5     add  a,$D5
8fdd: c6 d7     add  a,$D7
8fdf: c6 cc     add  a,$CC
8fe1: c6 ce     add  a,$CE
8fe3: c6 c8     add  a,$C8
8fe5: c6 ca     add  a,$CA
8fe7: c6 cd     add  a,$CD
8fe9: c6 cf     add  a,$CF
8feb: c6 c9     add  a,$C9
8fed: c6 cb     add  a,$CB
8fef: c6 08     add  a,$08
8ff1: 08        ex   af,af'
8ff2: 00        nop
8ff3: c6 00     add  a,$00
8ff5: c6 cc     add  a,$CC
8ff7: c6 ce     add  a,$CE
8ff9: c6 d0     add  a,$D0
8ffb: c6 d2     add  a,$D2
8ffd: c6 c4     add  a,$C4
8fff: c6 c6     add  a,$C6
9001: c6 00     add  a,$00
9003: c6 00     add  a,$00
9005: c6 cd     add  a,$CD
9007: c6 cf     add  a,$CF
9009: c6 d1     add  a,$D1
900b: c6 d3     add  a,$D3
900d: c6 c5     add  a,$C5
900f: c6 c7     add  a,$C7
9011: c6 cc     add  a,$CC
9013: c6 ce     add  a,$CE
9015: c6 d0     add  a,$D0
9017: c6 d2     add  a,$D2
9019: c6 d0     add  a,$D0
901b: c6 d2     add  a,$D2
901d: c6 c4     add  a,$C4
901f: c6 c6     add  a,$C6
9021: c6 cd     add  a,$CD
9023: c6 cf     add  a,$CF
9025: c6 d1     add  a,$D1
9027: c6 d3     add  a,$D3
9029: c6 d1     add  a,$D1
902b: c6 d3     add  a,$D3
902d: c6 c5     add  a,$C5
902f: c6 c7     add  a,$C7
9031: c6 b0     add  a,$B0
9033: c6 b2     add  a,$B2
9035: c6 b1     add  a,$B1
9037: c6 b3     add  a,$B3
9039: c6 c0     add  a,$C0
903b: c6 c2     add  a,$C2
903d: c6 4c     add  a,$4C
903f: c6 4e     add  a,$4E
9041: c6 b1     add  a,$B1
9043: c6 b3     add  a,$B3
9045: c6 b2     add  a,$B2
9047: c6 b4     add  a,$B4
9049: c6 c1     add  a,$C1
904b: c6 c3     add  a,$C3
904d: c6 4d     add  a,$4D
904f: c6 4f     add  a,$4F
9051: c6 a0     add  a,$A0
9053: c6 a2     add  a,$A2
9055: c6 80     add  a,$80
9057: c6 82     add  a,$82
9059: c6 68     add  a,$68
905b: c6 6a     add  a,$6A
905d: c6 6c     add  a,$6C
905f: c6 6e     add  a,$6E
9061: c6 a1     add  a,$A1
9063: c6 a3     add  a,$A3
9065: c6 81     add  a,$81
9067: c6 83     add  a,$83
9069: c6 69     add  a,$69
906b: c6 6b     add  a,$6B
906d: c6 6d     add  a,$6D
906f: c6 6f     add  a,$6F
9071: c6 06     add  a,$06
9073: 0a        ld   a,(bc)
9074: 00        nop
9075: c6 b0     add  a,$B0
9077: c6 a0     add  a,$A0
9079: c6 a2     add  a,$A2
907b: c6 84     add  a,$84
907d: c6 86     add  a,$86
907f: c6 68     add  a,$68
9081: c6 6a     add  a,$6A
9083: c6 4c     add  a,$4C
9085: c6 4e     add  a,$4E
9087: c6 00     add  a,$00
9089: c6 b8     add  a,$B8
908b: c6 a1     add  a,$A1
908d: c6 a3     add  a,$A3
908f: c6 85     add  a,$85
9091: c6 87     add  a,$87
9093: c6 69     add  a,$69
9095: c6 6b     add  a,$6B
9097: c6 4d     add  a,$4D
9099: c6 4f     add  a,$4F
909b: c6 b4     add  a,$B4
909d: c6 b6     add  a,$B6
909f: c6 b8     add  a,$B8
90a1: c6 ba     add  a,$BA
90a3: c6 88     add  a,$88
90a5: c6 8a     add  a,$8A
90a7: c6 64     add  a,$64
90a9: c6 66     add  a,$66
90ab: c6 40     add  a,$40
90ad: c6 42     add  a,$42
90af: c6 b5     add  a,$B5
90b1: c6 b7     add  a,$B7
90b3: c6 b9     add  a,$B9
90b5: c6 bb     add  a,$BB
90b7: c6 89     add  a,$89
90b9: c6 8b     add  a,$8B
90bb: c6 65     add  a,$65
90bd: c6 67     add  a,$67
90bf: c6 41     add  a,$41
90c1: c6 43     add  a,$43
90c3: c6 b0     add  a,$B0
90c5: c6 b2     add  a,$B2
90c7: c6 a4     add  a,$A4
90c9: c6 a6     add  a,$A6
90cb: c6 88     add  a,$88
90cd: c6 8a     add  a,$8A
90cf: c6 60     add  a,$60
90d1: c6 62     add  a,$62
90d3: c6 44     add  a,$44
90d5: c6 46     add  a,$46
90d7: c6 b1     add  a,$B1
90d9: c6 b3     add  a,$B3
90db: c6 b8     add  a,$B8
90dd: c6 a7     add  a,$A7
90df: c6 89     add  a,$89
90e1: c6 8b     add  a,$8B
90e3: c6 61     add  a,$61
90e5: c6 63     add  a,$63
90e7: c6 45     add  a,$45
90e9: c6 47     add  a,$47
90eb: c6 06     add  a,$06
90ed: 0a        ld   a,(bc)
90ee: b4        or   h
90ef: c6 b6     add  a,$B6
90f1: c6 a0     add  a,$A0
90f3: c6 a2     add  a,$A2
90f5: c6 90     add  a,$90
90f7: c6 92     add  a,$92
90f9: c6 5c     add  a,$5C
90fb: c6 5e     add  a,$5E
90fd: c6 48     add  a,$48
90ff: c6 4a     add  a,$4A
9101: c6 b5     add  a,$B5
9103: c6 b7     add  a,$B7
9105: c6 a1     add  a,$A1
9107: c6 a3     add  a,$A3
9109: c6 91     add  a,$91
910b: c6 93     add  a,$93
910d: c6 5d     add  a,$5D
910f: c6 5f     add  a,$5F
9111: c6 49     add  a,$49
9113: c6 4b     add  a,$4B
9115: c6 00     add  a,$00
9117: c6 00     add  a,$00
9119: c6 ac     add  a,$AC
911b: c6 ae     add  a,$AE
911d: c6 94     add  a,$94
911f: c6 96     add  a,$96
9121: c6 58     add  a,$58
9123: c6 5a     add  a,$5A
9125: c6 4c     add  a,$4C
9127: c6 4e     add  a,$4E
9129: c6 00     add  a,$00
912b: c6 00     add  a,$00
912d: c6 ad     add  a,$AD
912f: c6 af     add  a,$AF
9131: c6 95     add  a,$95
9133: c6 97     add  a,$97
9135: c6 59     add  a,$59
9137: c6 5b     add  a,$5B
9139: c6 4d     add  a,$4D
913b: c6 4f     add  a,$4F
913d: c6 00     add  a,$00
913f: c6 00     add  a,$00
9141: c6 a8     add  a,$A8
9143: c6 aa     add  a,$AA
9145: c6 98     add  a,$98
9147: c6 9a     add  a,$9A
9149: c6 54     add  a,$54
914b: c6 56     add  a,$56
914d: c6 50     add  a,$50
914f: c6 52     add  a,$52
9151: c6 00     add  a,$00
9153: c6 00     add  a,$00
9155: c6 a9     add  a,$A9
9157: c6 ab     add  a,$AB
9159: c6 99     add  a,$99
915b: c6 9b     add  a,$9B
915d: c6 55     add  a,$55
915f: c6 57     add  a,$57
9161: c6 51     add  a,$51
9163: c6 53     add  a,$53
9165: c6 05     add  a,$05
9167: 08        ex   af,af'
9168: 00        nop
9169: c6 00     add  a,$00
916b: c6 9c     add  a,$9C
916d: c6 9e     add  a,$9E
916f: c6 5d     add  a,$5D
9171: c6 5f     add  a,$5F
9173: c6 4c     add  a,$4C
9175: c6 4e     add  a,$4E
9177: c6 00     add  a,$00
9179: c6 00     add  a,$00
917b: c6 9d     add  a,$9D
917d: c6 9f     add  a,$9F
917f: c6 58     add  a,$58
9181: c6 5a     add  a,$5A
9183: c6 4d     add  a,$4D
9185: c6 4f     add  a,$4F
9187: c6 00     add  a,$00
9189: c6 00     add  a,$00
918b: c6 00     add  a,$00
918d: c6 00     add  a,$00
918f: c6 70     add  a,$70
9191: c6 72     add  a,$72
9193: c6 50     add  a,$50
9195: c6 52     add  a,$52
9197: c6 00     add  a,$00
9199: c6 00     add  a,$00
919b: c6 00     add  a,$00
919d: c6 00     add  a,$00
919f: c6 71     add  a,$71
91a1: c6 73     add  a,$73
91a3: c6 51     add  a,$51
91a5: c6 53     add  a,$53
91a7: c6 b4     add  a,$B4
91a9: c6 00     add  a,$00
91ab: c6 00     add  a,$00
91ad: c6 00     add  a,$00
91af: c6 00     add  a,$00
91b1: c6 be     add  a,$BE
91b3: c6 74     add  a,$74
91b5: c6 76     add  a,$76
91b7: c6 05     add  a,$05
91b9: 07        rlca
91ba: b0        or   b
91bb: c6 00     add  a,$00
91bd: c6 bc     add  a,$BC
91bf: c6 bd     add  a,$BD
91c1: c6 bf     add  a,$BF
91c3: c6 75     add  a,$75
91c5: c6 77     add  a,$77
91c7: c6 00     add  a,$00
91c9: c6 7c     add  a,$7C
91cb: c6 7e     add  a,$7E
91cd: c6 5f     add  a,$5F
91cf: c6 4c     add  a,$4C
91d1: c6 78     add  a,$78
91d3: c6 7a     add  a,$7A
91d5: c6 00     add  a,$00
91d7: c6 7d     add  a,$7D
91d9: c6 7f     add  a,$7F
91db: c6 5a     add  a,$5A
91dd: c6 4d     add  a,$4D
91df: c6 79     add  a,$79
91e1: c6 7b     add  a,$7B
91e3: c6 00     add  a,$00
91e5: c6 00     add  a,$00
91e7: c6 00     add  a,$00
91e9: c6 80     add  a,$80
91eb: c6 82     add  a,$82
91ed: c6 bc     add  a,$BC
91ef: c6 7d     add  a,$7D
91f1: c6 00     add  a,$00
91f3: c6 00     add  a,$00
91f5: c6 00     add  a,$00
91f7: c6 81     add  a,$81
91f9: c6 83     add  a,$83
91fb: c6 00     add  a,$00
91fd: c6 00     add  a,$00
91ff: c6 01     add  a,$01
9201: 01 30 c6  ld   bc,$C630
9204: 01 01 31  ld   bc,$3101
9207: c6 01     add  a,$01
9209: 01 32 c6  ld   bc,$C632
920c: 01 01 33  ld   bc,$3301
920f: c6 02     add  a,$02
9211: 06 00     ld   b,$00
9213: c6 00     add  a,$00
9215: c6 33     add  a,$33
9217: c6 00     add  a,$00
9219: c6 00     add  a,$00
921b: c6 00     add  a,$00
921d: c6 34     add  a,$34
921f: c6 00     add  a,$00
9221: c6 36     add  a,$36
9223: c6 37     add  a,$37
9225: c6 00     add  a,$00
9227: c6 35     add  a,$35
9229: c6 03     add  a,$03
922b: 0d        dec  c
922c: 00        nop
922d: c6 00     add  a,$00
922f: c6 00     add  a,$00
9231: c6 00     add  a,$00
9233: c6 00     add  a,$00
9235: c6 32     add  a,$32
9237: c6 00     add  a,$00
9239: c6 00     add  a,$00
923b: c6 35     add  a,$35
923d: c6 00     add  a,$00
923f: c6 00     add  a,$00
9241: c6 36     add  a,$36
9243: c6 00     add  a,$00
9245: c6 32     add  a,$32
9247: c6 00     add  a,$00
9249: c6 00     add  a,$00
924b: c6 39     add  a,$39
924d: c6 00     add  a,$00
924f: c6 00     add  a,$00
9251: c6 3c     add  a,$3C
9253: c6 00     add  a,$00
9255: c6 37     add  a,$37
9257: c6 00     add  a,$00
9259: c6 00     add  a,$00
925b: c6 00     add  a,$00
925d: c6 34     add  a,$34
925f: c6 00     add  a,$00
9261: c6 00     add  a,$00
9263: c6 34     add  a,$34
9265: c6 00     add  a,$00
9267: c6 3c     add  a,$3C
9269: c6 37     add  a,$37
926b: c6 00     add  a,$00
926d: c6 00     add  a,$00
926f: c6 3a     add  a,$3A
9271: c6 35     add  a,$35
9273: c6 3f     add  a,$3F
9275: c6 3d     add  a,$3D
9277: c6 00     add  a,$00
9279: c6 04     add  a,$04
927b: 10 00     djnz $927D
927d: c6 00     add  a,$00
927f: c6 00     add  a,$00
9281: c6 00     add  a,$00
9283: c6 3b     add  a,$3B
9285: c6 00     add  a,$00
9287: c6 00     add  a,$00
9289: c6 36     add  a,$36
928b: c6 34     add  a,$34
928d: c6 3d     add  a,$3D
928f: c6 3e     add  a,$3E
9291: c6 34     add  a,$34
9293: c6 00     add  a,$00
9295: c6 37     add  a,$37
9297: c6 36     add  a,$36
9299: c6 3e     add  a,$3E
929b: c6 35     add  a,$35
929d: c6 00     add  a,$00
929f: c6 00     add  a,$00
92a1: c6 35     add  a,$35
92a3: c6 00     add  a,$00
92a5: c6 3d     add  a,$3D
92a7: c6 00     add  a,$00
92a9: c6 3a     add  a,$3A
92ab: c6 3f     add  a,$3F
92ad: c6 37     add  a,$37
92af: c6 00     add  a,$00
92b1: c6 3d     add  a,$3D
92b3: c6 3f     add  a,$3F
92b5: c6 00     add  a,$00
92b7: c6 39     add  a,$39
92b9: c6 37     add  a,$37
92bb: c6 00     add  a,$00
92bd: c6 3b     add  a,$3B
92bf: c6 34     add  a,$34
92c1: c6 3c     add  a,$3C
92c3: c6 36     add  a,$36
92c5: c6 3e     add  a,$3E
92c7: c6 34     add  a,$34
92c9: c6 3f     add  a,$3F
92cb: c6 39     add  a,$39
92cd: c6 3e     add  a,$3E
92cf: c6 3e     add  a,$3E
92d1: c6 3f     add  a,$3F
92d3: c6 38     add  a,$38
92d5: c6 35     add  a,$35
92d7: c6 00     add  a,$00
92d9: c6 3c     add  a,$3C
92db: c6 34     add  a,$34
92dd: c6 36     add  a,$36
92df: c6 3e     add  a,$3E
92e1: c6 34     add  a,$34
92e3: c6 3f     add  a,$3F
92e5: c6 35     add  a,$35
92e7: c6 3e     add  a,$3E
92e9: c6 37     add  a,$37
92eb: c6 3c     add  a,$3C
92ed: c6 3f     add  a,$3F
92ef: c6 36     add  a,$36
92f1: c6 3e     add  a,$3E
92f3: c6 00     add  a,$00
92f5: c6 3b     add  a,$3B
92f7: c6 00     add  a,$00
92f9: c6 00     add  a,$00
92fb: c6 02     add  a,$02
92fd: 03        inc  bc
92fe: 32 c6 00  ld   ($00C6),a
9301: c6 00     add  a,$00
9303: c6 00     add  a,$00
9305: c6 00     add  a,$00
9307: c6 34     add  a,$34
9309: c6 08     add  a,$08
930b: 08        ex   af,af'
930c: 00        nop
930d: c6 00     add  a,$00
930f: c6 00     add  a,$00
9311: c6 00     add  a,$00
9313: c6 32     add  a,$32
9315: c6 00     add  a,$00
9317: c6 38     add  a,$38
9319: c6 00     add  a,$00
931b: c6 37     add  a,$37
931d: c6 00     add  a,$00
931f: c6 35     add  a,$35
9321: c6 00     add  a,$00
9323: c6 36     add  a,$36
9325: c6 3a     add  a,$3A
9327: c6 3e     add  a,$3E
9329: c6 39     add  a,$39
932b: c6 3b     add  a,$3B
932d: c6 36     add  a,$36
932f: c6 00     add  a,$00
9331: c6 36     add  a,$36
9333: c6 00     add  a,$00
9335: c6 34     add  a,$34
9337: c6 3b     add  a,$3B
9339: c6 3d     add  a,$3D
933b: c6 00     add  a,$00
933d: c6 3c     add  a,$3C
933f: c6 34     add  a,$34
9341: c6 3e     add  a,$3E
9343: c6 38     add  a,$38
9345: c6 3f     add  a,$3F
9347: c6 37     add  a,$37
9349: c6 3a     add  a,$3A
934b: c6 37     add  a,$37
934d: c6 36     add  a,$36
934f: c6 3a     add  a,$3A
9351: c6 35     add  a,$35
9353: c6 3d     add  a,$3D
9355: c6 00     add  a,$00
9357: c6 35     add  a,$35
9359: c6 37     add  a,$37
935b: c6 00     add  a,$00
935d: c6 3c     add  a,$3C
935f: c6 00     add  a,$00
9361: c6 37     add  a,$37
9363: c6 00     add  a,$00
9365: c6 39     add  a,$39
9367: c6 00     add  a,$00
9369: c6 32     add  a,$32
936b: c6 34     add  a,$34
936d: c6 00     add  a,$00
936f: c6 00     add  a,$00
9371: c6 00     add  a,$00
9373: c6 00     add  a,$00
9375: c6 00     add  a,$00
9377: c6 00     add  a,$00
9379: c6 00     add  a,$00
937b: c6 00     add  a,$00
937d: c6 33     add  a,$33
937f: c6 00     add  a,$00
9381: c6 00     add  a,$00
9383: c6 00     add  a,$00
9385: c6 00     add  a,$00
9387: c6 00     add  a,$00
9389: c6 00     add  a,$00
938b: c6 04     add  a,$04
938d: 0f        rrca
938e: 35        dec  (hl)
938f: c6 3f     add  a,$3F
9391: c6 34     add  a,$34
9393: c6 3a     add  a,$3A
9395: c6 35     add  a,$35
9397: c6 38     add  a,$38
9399: c6 3f     add  a,$3F
939b: c6 36     add  a,$36
939d: c6 37     add  a,$37
939f: c6 3b     add  a,$3B
93a1: c6 00     add  a,$00
93a3: c6 37     add  a,$37
93a5: c6 00     add  a,$00
93a7: c6 00     add  a,$00
93a9: c6 32     add  a,$32
93ab: c6 3e     add  a,$3E
93ad: c6 38     add  a,$38
93af: c6 35     add  a,$35
93b1: c6 3e     add  a,$3E
93b3: c6 3f     add  a,$3F
93b5: c6 3e     add  a,$3E
93b7: c6 3b     add  a,$3B
93b9: c6 00     add  a,$00
93bb: c6 00     add  a,$00
93bd: c6 00     add  a,$00
93bf: c6 34     add  a,$34
93c1: c6 00     add  a,$00
93c3: c6 38     add  a,$38
93c5: c6 00     add  a,$00
93c7: c6 00     add  a,$00
93c9: c6 00     add  a,$00
93cb: c6 36     add  a,$36
93cd: c6 3d     add  a,$3D
93cf: c6 00     add  a,$00
93d1: c6 00     add  a,$00
93d3: c6 36     add  a,$36
93d5: c6 00     add  a,$00
93d7: c6 00     add  a,$00
93d9: c6 35     add  a,$35
93db: c6 00     add  a,$00
93dd: c6 00     add  a,$00
93df: c6 00     add  a,$00
93e1: c6 00     add  a,$00
93e3: c6 00     add  a,$00
93e5: c6 00     add  a,$00
93e7: c6 36     add  a,$36
93e9: c6 31     add  a,$31
93eb: c6 34     add  a,$34
93ed: c6 00     add  a,$00
93ef: c6 3c     add  a,$3C
93f1: c6 00     add  a,$00
93f3: c6 00     add  a,$00
93f5: c6 00     add  a,$00
93f7: c6 00     add  a,$00
93f9: c6 00     add  a,$00
93fb: c6 00     add  a,$00
93fd: c6 33     add  a,$33
93ff: c6 00     add  a,$00
9401: c6 00     add  a,$00
9403: c6 00     add  a,$00
9405: c6 04     add  a,$04
9407: 03        inc  bc
9408: 00        nop
9409: c6 32     add  a,$32
940b: c6 00     add  a,$00
940d: c6 33     add  a,$33
940f: c6 00     add  a,$00
9411: c6 00     add  a,$00
9413: c6 00     add  a,$00
9415: c6 00     add  a,$00
9417: c6 00     add  a,$00
9419: c6 00     add  a,$00
941b: c6 00     add  a,$00
941d: c6 32     add  a,$32
941f: c6 04     add  a,$04
9421: 03        inc  bc
9422: 32 c6 00  ld   ($00C6),a
9425: c6 00     add  a,$00
9427: c6 00     add  a,$00
9429: c6 00     add  a,$00
942b: c6 00     add  a,$00
942d: c6 00     add  a,$00
942f: c6 00     add  a,$00
9431: c6 32     add  a,$32
9433: c6 00     add  a,$00
9435: c6 33     add  a,$33
9437: c6 00     add  a,$00
9439: c6 03     add  a,$03
943b: 04        inc  b
943c: 00        nop
943d: c6 00     add  a,$00
943f: c6 00     add  a,$00
9441: c6 32     add  a,$32
9443: c6 00     add  a,$00
9445: c6 32     add  a,$32
9447: c6 00     add  a,$00
9449: c6 00     add  a,$00
944b: c6 33     add  a,$33
944d: c6 00     add  a,$00
944f: c6 00     add  a,$00
9451: c6 00     add  a,$00
9453: c6 03     add  a,$03
9455: 07        rlca
9456: 00        nop
9457: c0        ret  nz
9458: 00        nop
9459: c0        ret  nz
945a: 00        nop
945b: c0        ret  nz
945c: 60        ld   h,b
945d: c5        push bc
945e: 61        ld   h,c
945f: c5        push bc
9460: 00        nop
9461: c0        ret  nz
9462: 00        nop
9463: c0        ret  nz
9464: 53        ld   d,e
9465: c5        push bc
9466: 55        ld   d,l
9467: c5        push bc
9468: 57        ld   d,a
9469: c5        push bc
946a: 59        ld   e,c
946b: c5        push bc
946c: 5b        ld   e,e
946d: c5        push bc
946e: 5d        ld   e,l
946f: c5        push bc
9470: 62        ld   h,d
9471: c5        push bc
9472: 54        ld   d,h
9473: c5        push bc
9474: 56        ld   d,(hl)
9475: c5        push bc
9476: 58        ld   e,b
9477: c5        push bc
9478: 5a        ld   e,d
9479: c5        push bc
947a: 5c        ld   e,h
947b: c5        push bc
947c: 5e        ld   e,(hl)
947d: c5        push bc
947e: 63        ld   h,e
947f: c5        push bc
9480: 04        inc  b
9481: 0c        inc  c
9482: 00        nop
9483: c0        ret  nz
9484: 3a c5 3c  ld   a,($3CC5)
9487: c5        push bc
9488: 00        nop
9489: c0        ret  nz
948a: 00        nop
948b: c0        ret  nz
948c: 00        nop
948d: c0        ret  nz
948e: 5f        ld   e,a
948f: c5        push bc
9490: 00        nop
9491: c0        ret  nz
9492: 4b        ld   c,e
9493: c5        push bc
9494: 4d        ld   c,l
9495: c5        push bc
9496: 4f        ld   c,a
9497: c5        push bc
9498: 51        ld   d,c
9499: c5        push bc
949a: 00        nop
949b: c0        ret  nz
949c: 3b        dec  sp
949d: c5        push bc
949e: 3d        dec  a
949f: c5        push bc
94a0: 3e c5     ld   a,$C5
94a2: 3f        ccf
94a3: c5        push bc
94a4: 40        ld   b,b
94a5: c5        push bc
94a6: 00        nop
94a7: c0        ret  nz
94a8: 00        nop
94a9: c0        ret  nz
94aa: 4c        ld   c,h
94ab: c5        push bc
94ac: 4e        ld   c,(hl)
94ad: c5        push bc
94ae: 50        ld   d,b
94af: c5        push bc
94b0: 52        ld   d,d
94b1: c5        push bc
94b2: 20 c5     jr   nz,$9479
94b4: 22 c5 24  ld   ($24C5),hl
94b7: c5        push bc
94b8: 26 c5     ld   h,$C5
94ba: 33        inc  sp
94bb: c5        push bc
94bc: 35        dec  (hl)
94bd: c5        push bc
94be: 41        ld   b,c
94bf: c5        push bc
94c0: 43        ld   b,e
94c1: c5        push bc
94c2: 45        ld   b,l
94c3: c5        push bc
94c4: 47        ld   b,a
94c5: c5        push bc
94c6: 49        ld   c,c
94c7: c5        push bc
94c8: 00        nop
94c9: c0        ret  nz
94ca: 21 c5 23  ld   hl,$23C5
94cd: c5        push bc
94ce: 25        dec  h
94cf: c5        push bc
94d0: 27        daa
94d1: c5        push bc
94d2: 34        inc  (hl)
94d3: c5        push bc
94d4: 36 c5     ld   (hl),$C5
94d6: 42        ld   b,d
94d7: c5        push bc
94d8: 44        ld   b,h
94d9: c5        push bc
94da: 46        ld   b,(hl)
94db: c5        push bc
94dc: 48        ld   c,b
94dd: c5        push bc
94de: 4a        ld   c,d
94df: c5        push bc
94e0: 00        nop
94e1: c0        ret  nz
94e2: 04        inc  b
94e3: 08        ex   af,af'
94e4: 28 c5     jr   z,$94AB
94e6: 2a c5 2c  ld   hl,($2CC5)
94e9: c5        push bc
94ea: 2e c5     ld   l,$C5
94ec: 37        scf
94ed: c5        push bc
94ee: 00        nop
94ef: c0        ret  nz
94f0: 00        nop
94f1: c0        ret  nz
94f2: 00        nop
94f3: c0        ret  nz
94f4: 29        add  hl,hl
94f5: c5        push bc
94f6: 2b        dec  hl
94f7: c5        push bc
94f8: 2d        dec  l
94f9: c5        push bc
94fa: 2f        cpl
94fb: c5        push bc
94fc: 38 c5     jr   c,$94C3
94fe: 00        nop
94ff: c0        ret  nz
9500: 64        ld   h,h
9501: c5        push bc
9502: 66        ld   h,(hl)
9503: c5        push bc
9504: 00        nop
9505: c0        ret  nz
9506: 30 c5     jr   nc,$94CD
9508: 31 c5 32  ld   sp,$32C5
950b: c5        push bc
950c: 39        add  hl,sp
950d: c5        push bc
950e: 00        nop
950f: c0        ret  nz
9510: 65        ld   h,l
9511: c5        push bc
9512: 67        ld   h,a
9513: c5        push bc
9514: 00        nop
9515: c0        ret  nz
9516: 00        nop
9517: c0        ret  nz
9518: 00        nop
9519: c0        ret  nz
951a: 00        nop
951b: c0        ret  nz
951c: 00        nop
951d: c0        ret  nz
951e: 00        nop
951f: c0        ret  nz
9520: 68        ld   l,b
9521: c5        push bc
9522: 69        ld   l,c
9523: c5        push bc
9524: 04        inc  b
9525: 04        inc  b
9526: 00        nop
9527: c0        ret  nz
9528: 00        nop
9529: c0        ret  nz
952a: 00        nop
952b: c0        ret  nz
952c: 72        ld   (hl),d
952d: 75        ld   (hl),l
952e: 00        nop
952f: c0        ret  nz
9530: 00        nop
9531: c0        ret  nz
9532: 00        nop
9533: c0        ret  nz
9534: 73        ld   (hl),e
9535: 75        ld   (hl),l
9536: 6a        ld   l,d
9537: 75        ld   (hl),l
9538: 6c        ld   l,h
9539: 75        ld   (hl),l
953a: 6e        ld   l,(hl)
953b: 75        ld   (hl),l
953c: 70        ld   (hl),b
953d: 75        ld   (hl),l
953e: 6b        ld   l,e
953f: 75        ld   (hl),l
9540: 6d        ld   l,l
9541: 75        ld   (hl),l
9542: 6f        ld   l,a
9543: 75        ld   (hl),l
9544: 71        ld   (hl),c
9545: 75        ld   (hl),l
9546: 02        ld   (bc),a
9547: 03        inc  bc
9548: 00        nop
9549: c0        ret  nz
954a: 00        nop
954b: c0        ret  nz
954c: 77        ld   (hl),a
954d: 75        ld   (hl),l
954e: 74        ld   (hl),h
954f: 75        ld   (hl),l
9550: 75        ld   (hl),l
9551: 75        ld   (hl),l
9552: 78        ld   a,b
9553: 75        ld   (hl),l
9554: 01 02 76  ld   bc,$7602
9557: 75        ld   (hl),l
9558: 79        ld   a,c
9559: 75        ld   (hl),l
955a: 05        dec  b
955b: 08        ex   af,af'
955c: 00        nop
955d: 80        add  a,b
955e: 00        nop
955f: 80        add  a,b
9560: bb        cp   e
9561: 80        add  a,b
9562: bd        cp   l
9563: 80        add  a,b
9564: c0        ret  nz
9565: 80        add  a,b
9566: c2 80 c4  jp   nz,$C480
9569: 80        add  a,b
956a: c6 80     add  a,$80
956c: 00        nop
956d: 80        add  a,b
956e: ba        cp   d
956f: 80        add  a,b
9570: bc        cp   h
9571: 80        add  a,b
9572: be        cp   (hl)
9573: 80        add  a,b
9574: c1        pop  bc
9575: 80        add  a,b
9576: c3 80 c5  jp   $C580
9579: 80        add  a,b
957a: c7        rst  $00
957b: 80        add  a,b
957c: b4        or   h
957d: 80        add  a,b
957e: b6        or   (hl)
957f: 80        add  a,b
9580: bf        cp   a
9581: 80        add  a,b
9582: b0        or   b
9583: 80        add  a,b
9584: b2        or   d
9585: 80        add  a,b
9586: b0        or   b
9587: 80        add  a,b
9588: b2        or   d
9589: 80        add  a,b
958a: e3        ex   (sp),hl
958b: 80        add  a,b
958c: b5        or   l
958d: 80        add  a,b
958e: b7        or   a
958f: 80        add  a,b
9590: b3        or   e
9591: 80        add  a,b
9592: b1        or   c
9593: 80        add  a,b
9594: d5        push de
9595: 80        add  a,b
9596: d7        rst  $10
9597: 80        add  a,b
9598: e4 80 e6  call po,$E680
959b: 80        add  a,b
959c: b8        cp   b
959d: 80        add  a,b
959e: b0        or   b
959f: 80        add  a,b
95a0: b2        or   d
95a1: 80        add  a,b
95a2: b0        or   b
95a3: 80        add  a,b
95a4: d6 80     sub  $80
95a6: d8        ret  c
95a7: 80        add  a,b
95a8: e5        push hl
95a9: 80        add  a,b
95aa: e7        rst  $20
95ab: 80        add  a,b
95ac: 06 08     ld   b,$08
95ae: b9        cp   c
95af: 80        add  a,b
95b0: b1        or   c
95b1: 80        add  a,b
95b2: b3        or   e
95b3: 80        add  a,b
95b4: b1        or   c
95b5: 80        add  a,b
95b6: d9        exx
95b7: 80        add  a,b
95b8: db 80     in   a,($80)
95ba: e8        ret  pe
95bb: 80        add  a,b
95bc: ea 80 c8  jp   pe,$C880
95bf: 80        add  a,b
95c0: ca 80 cc  jp   z,$CC80
95c3: 80        add  a,b
95c4: ce 80     adc  a,$80
95c6: da 80 dc  jp   c,$DC80
95c9: 80        add  a,b
95ca: e9        jp   (hl)
95cb: 80        add  a,b
95cc: eb        ex   de,hl
95cd: 80        add  a,b
95ce: c9        ret
95cf: 80        add  a,b
95d0: cb 80     res  0,b
95d2: cd 80 cf  call $CF80
95d5: 80        add  a,b
95d6: dd        db   $dd
95d7: 80        add  a,b
95d8: df        rst  $18
95d9: 80        add  a,b
95da: ec 80 ee  call pe,$EE80
95dd: 80        add  a,b
95de: 00        nop
95df: 80        add  a,b
95e0: d0        ret  nc
95e1: 80        add  a,b
95e2: d1        pop  de
95e3: 80        add  a,b
95e4: d3 80     out  ($80),a
95e6: de 80     sbc  a,$80
95e8: e0        ret  po
95e9: 80        add  a,b
95ea: ed        db   $ed
95eb: 80        add  a,b
95ec: ef        rst  $28
95ed: 80        add  a,b
95ee: 00        nop
95ef: 80        add  a,b
95f0: 00        nop
95f1: 80        add  a,b
95f2: d2 80 d4  jp   nc,$D480
95f5: 80        add  a,b
95f6: e1        pop  hl
95f7: 80        add  a,b
95f8: e2 80 f0  jp   po,$F080
95fb: 80        add  a,b
95fc: f1        pop  af
95fd: 80        add  a,b
95fe: 00        nop
95ff: 80        add  a,b
9600: 00        nop
9601: 80        add  a,b
9602: 00        nop
9603: 80        add  a,b
9604: 00        nop
9605: 80        add  a,b
9606: 00        nop
9607: 80        add  a,b
9608: 07        rlca
9609: 80        add  a,b
960a: f2 80 f3  jp   p,$F380
960d: 80        add  a,b
960e: 05        dec  b
960f: 0a        ld   a,(bc)
9610: 00        nop
9611: 80        add  a,b
9612: 00        nop
9613: 80        add  a,b
9614: bb        cp   e
9615: 80        add  a,b
9616: bd        cp   l
9617: 80        add  a,b
9618: c0        ret  nz
9619: 80        add  a,b
961a: f4 80 f6  call p,$F680
961d: 80        add  a,b
961e: f8        ret  m
961f: 80        add  a,b
9620: fa 80 00  jp   m,$0080
9623: 80        add  a,b
9624: 00        nop
9625: 80        add  a,b
9626: ba        cp   d
9627: 80        add  a,b
9628: bc        cp   h
9629: 80        add  a,b
962a: be        cp   (hl)
962b: 80        add  a,b
962c: c1        pop  bc
962d: 80        add  a,b
962e: c3 80 c5  jp   $C580
9631: 80        add  a,b
9632: f9        ld   sp,hl
9633: 80        add  a,b
9634: fb        ei
9635: 80        add  a,b
9636: 00        nop
9637: 80        add  a,b
9638: b4        or   h
9639: 80        add  a,b
963a: b6        or   (hl)
963b: 80        add  a,b
963c: bf        cp   a
963d: 80        add  a,b
963e: b0        or   b
963f: 80        add  a,b
9640: c2 80 b0  jp   nz,$B080
9643: 80        add  a,b
9644: b2        or   d
9645: 80        add  a,b
9646: fc 80 fe  call m,$FE80
9649: 80        add  a,b
964a: 00        nop
964b: 80        add  a,b
964c: b5        or   l
964d: 80        add  a,b
964e: b7        or   a
964f: 80        add  a,b
9650: b3        or   e
9651: 80        add  a,b
9652: b1        or   c
9653: 80        add  a,b
9654: d5        push de
9655: 80        add  a,b
9656: d7        rst  $10
9657: 80        add  a,b
9658: e4 80 fd  call po,$FD80
965b: 80        add  a,b
965c: ff        rst  $38
965d: 80        add  a,b
965e: 7e        ld   a,(hl)
965f: 81        add  a,c
9660: b8        cp   b
9661: 80        add  a,b
9662: b0        or   b
9663: 80        add  a,b
9664: b2        or   d
9665: 80        add  a,b
9666: b0        or   b
9667: 80        add  a,b
9668: d6 80     sub  $80
966a: d8        ret  c
966b: 80        add  a,b
966c: e5        push hl
966d: 80        add  a,b
966e: 72        ld   (hl),d
966f: 81        add  a,c
9670: 74        ld   (hl),h
9671: 81        add  a,c
9672: 7f        ld   a,a
9673: 81        add  a,c
9674: 05        dec  b
9675: 0a        ld   a,(bc)
9676: b9        cp   c
9677: 80        add  a,b
9678: b1        or   c
9679: 80        add  a,b
967a: b3        or   e
967b: 80        add  a,b
967c: b1        or   c
967d: 80        add  a,b
967e: d9        exx
967f: 80        add  a,b
9680: db 80     in   a,($80)
9682: e8        ret  pe
9683: 80        add  a,b
9684: 73        ld   (hl),e
9685: 81        add  a,c
9686: 75        ld   (hl),l
9687: 81        add  a,c
9688: 80        add  a,b
9689: 81        add  a,c
968a: c8        ret  z
968b: 80        add  a,b
968c: ca 80 cc  jp   z,$CC80
968f: 80        add  a,b
9690: ce 80     adc  a,$80
9692: da 80 dc  jp   c,$DC80
9695: 80        add  a,b
9696: e9        jp   (hl)
9697: 80        add  a,b
9698: 76        halt
9699: 81        add  a,c
969a: 78        ld   a,b
969b: 81        add  a,c
969c: 81        add  a,c
969d: 81        add  a,c
969e: c9        ret
969f: 80        add  a,b
96a0: cb 80     res  0,b
96a2: cd 80 cf  call $CF80
96a5: 80        add  a,b
96a6: dd        db   $dd
96a7: 80        add  a,b
96a8: df        rst  $18
96a9: 80        add  a,b
96aa: ec 80 77  call pe,$7780
96ad: 81        add  a,c
96ae: 79        ld   a,c
96af: 81        add  a,c
96b0: 00        nop
96b1: 80        add  a,b
96b2: 00        nop
96b3: 80        add  a,b
96b4: d0        ret  nc
96b5: 80        add  a,b
96b6: d1        pop  de
96b7: 80        add  a,b
96b8: d3 80     out  ($80),a
96ba: de 80     sbc  a,$80
96bc: e0        ret  po
96bd: 80        add  a,b
96be: ed        db   $ed
96bf: 80        add  a,b
96c0: 7a        ld   a,d
96c1: 81        add  a,c
96c2: 7c        ld   a,h
96c3: 81        add  a,c
96c4: 00        nop
96c5: 80        add  a,b
96c6: 00        nop
96c7: 80        add  a,b
96c8: 00        nop
96c9: 80        add  a,b
96ca: d2 80 d4  jp   nc,$D480
96cd: 80        add  a,b
96ce: e1        pop  hl
96cf: 80        add  a,b
96d0: f5        push af
96d1: 80        add  a,b
96d2: f7        rst  $30
96d3: 80        add  a,b
96d4: 7b        ld   a,e
96d5: 81        add  a,c
96d6: 7d        ld   a,l
96d7: 81        add  a,c
96d8: 00        nop
96d9: 80        add  a,b
96da: 04        inc  b
96db: 05        dec  b
96dc: 82        add  a,d
96dd: 81        add  a,c
96de: 84        add  a,h
96df: 81        add  a,c
96e0: 86        add  a,(hl)
96e1: 81        add  a,c
96e2: 86        add  a,(hl)
96e3: 81        add  a,c
96e4: 88        adc  a,b
96e5: 81        add  a,c
96e6: 83        add  a,e
96e7: 81        add  a,c
96e8: 85        add  a,l
96e9: 81        add  a,c
96ea: 87        add  a,a
96eb: 81        add  a,c
96ec: 87        add  a,a
96ed: 81        add  a,c
96ee: 89        adc  a,c
96ef: 81        add  a,c
96f0: 00        nop
96f1: 80        add  a,b
96f2: 00        nop
96f3: 80        add  a,b
96f4: 28 80     jr   z,$9676
96f6: 07        rlca
96f7: 80        add  a,b
96f8: 8a        adc  a,d
96f9: 81        add  a,c
96fa: 00        nop
96fb: 80        add  a,b
96fc: 00        nop
96fd: 80        add  a,b
96fe: 29        add  hl,hl
96ff: 80        add  a,b
9700: 07        rlca
9701: 80        add  a,b
9702: 8b        adc  a,e
9703: 81        add  a,c
9704: 04        inc  b
9705: 02        ld   (bc),a
9706: 8c        adc  a,h
9707: 81        add  a,c
9708: 8e        adc  a,(hl)
9709: 81        add  a,c
970a: 8d        adc  a,l
970b: 81        add  a,c
970c: 8f        adc  a,a
970d: 81        add  a,c
970e: 90        sub  b
970f: 81        add  a,c
9710: 92        sub  d
9711: 81        add  a,c
9712: 91        sub  c
9713: 81        add  a,c
9714: 93        sub  e
9715: 81        add  a,c
9716: 06 03     ld   b,$03
9718: 94        sub  h
9719: 81        add  a,c
971a: 96        sub  (hl)
971b: 81        add  a,c
971c: 98        sbc  a,b
971d: 81        add  a,c
971e: 95        sub  l
971f: 81        add  a,c
9720: 97        sub  a
9721: 81        add  a,c
9722: 99        sbc  a,c
9723: 81        add  a,c
9724: 9a        sbc  a,d
9725: 81        add  a,c
9726: 9c        sbc  a,h
9727: 81        add  a,c
9728: 9e        sbc  a,(hl)
9729: 81        add  a,c
972a: 9b        sbc  a,e
972b: 81        add  a,c
972c: 9d        sbc  a,l
972d: 81        add  a,c
972e: 9f        sbc  a,a
972f: 81        add  a,c
9730: a0        and  b
9731: 81        add  a,c
9732: a2        and  d
9733: 81        add  a,c
9734: 98        sbc  a,b
9735: 81        add  a,c
9736: a1        and  c
9737: 81        add  a,c
9738: a3        and  e
9739: 81        add  a,c
973a: 99        sbc  a,c
973b: 81        add  a,c
973c: 04        inc  b
973d: 03        inc  bc
973e: 9a        sbc  a,d
973f: 81        add  a,c
9740: 9c        sbc  a,h
9741: 81        add  a,c
9742: 98        sbc  a,b
9743: 81        add  a,c
9744: 9b        sbc  a,e
9745: 81        add  a,c
9746: 9d        sbc  a,l
9747: 81        add  a,c
9748: 99        sbc  a,c
9749: 81        add  a,c
974a: a0        and  b
974b: 81        add  a,c
974c: a2        and  d
974d: 81        add  a,c
974e: 9e        sbc  a,(hl)
974f: 81        add  a,c
9750: a1        and  c
9751: 81        add  a,c
9752: a3        and  e
9753: 81        add  a,c
9754: 9f        sbc  a,a
9755: 81        add  a,c
9756: 06 03     ld   b,$03
9758: a4        and  h
9759: 81        add  a,c
975a: a6        and  (hl)
975b: 81        add  a,c
975c: 98        sbc  a,b
975d: 81        add  a,c
975e: a5        and  l
975f: 81        add  a,c
9760: a7        and  a
9761: 81        add  a,c
9762: 99        sbc  a,c
9763: 81        add  a,c
9764: 07        rlca
9765: 81        add  a,c
9766: aa        xor  d
9767: 81        add  a,c
9768: ac        xor  h
9769: 81        add  a,c
976a: 07        rlca
976b: 81        add  a,c
976c: ab        xor  e
976d: 81        add  a,c
976e: ad        xor  l
976f: 81        add  a,c
9770: 07        rlca
9771: 81        add  a,c
9772: ae        xor  (hl)
9773: 81        add  a,c
9774: b0        or   b
9775: 81        add  a,c
9776: 07        rlca
9777: 81        add  a,c
9778: af        xor  a
9779: 81        add  a,c
977a: b1        or   c
977b: 81        add  a,c
977c: 08        ex   af,af'
977d: 08        ex   af,af'
977e: 00        nop
977f: c0        ret  nz
9780: 86        add  a,(hl)
9781: c5        push bc
9782: 88        adc  a,b
9783: c5        push bc
9784: 8a        adc  a,d
9785: c5        push bc
9786: 8c        adc  a,h
9787: c5        push bc
9788: 8e        adc  a,(hl)
9789: c5        push bc
978a: 00        nop
978b: c0        ret  nz
978c: 00        nop
978d: c0        ret  nz
978e: 7a        ld   a,d
978f: c5        push bc
9790: 7c        ld   a,h
9791: c5        push bc
9792: 89        adc  a,c
9793: c5        push bc
9794: 8b        adc  a,e
9795: c5        push bc
9796: 8d        adc  a,l
9797: c5        push bc
9798: 8f        adc  a,a
9799: c5        push bc
979a: a8        xor  b
979b: c5        push bc
979c: aa        xor  d
979d: c5        push bc
979e: 7b        ld   a,e
979f: c5        push bc
97a0: 7d        ld   a,l
97a1: c5        push bc
97a2: 90        sub  b
97a3: c5        push bc
97a4: 92        sub  d
97a5: c5        push bc
97a6: 94        sub  h
97a7: c5        push bc
97a8: 96        sub  (hl)
97a9: c5        push bc
97aa: a9        xor  c
97ab: c5        push bc
97ac: ab        xor  e
97ad: c5        push bc
97ae: 7e        ld   a,(hl)
97af: c5        push bc
97b0: 80        add  a,b
97b1: c5        push bc
97b2: 91        sub  c
97b3: c5        push bc
97b4: 93        sub  e
97b5: c5        push bc
97b6: 95        sub  l
97b7: c5        push bc
97b8: 97        sub  a
97b9: c5        push bc
97ba: ac        xor  h
97bb: c5        push bc
97bc: ae        xor  (hl)
97bd: c5        push bc
97be: 7f        ld   a,a
97bf: c5        push bc
97c0: 81        add  a,c
97c1: c5        push bc
97c2: 98        sbc  a,b
97c3: c5        push bc
97c4: 9a        sbc  a,d
97c5: c5        push bc
97c6: 9c        sbc  a,h
97c7: c5        push bc
97c8: 9e        sbc  a,(hl)
97c9: c5        push bc
97ca: ad        xor  l
97cb: c5        push bc
97cc: af        xor  a
97cd: c5        push bc
97ce: 82        add  a,d
97cf: c5        push bc
97d0: 84        add  a,h
97d1: c5        push bc
97d2: 99        sbc  a,c
97d3: c5        push bc
97d4: 9b        sbc  a,e
97d5: c5        push bc
97d6: 9d        sbc  a,l
97d7: c5        push bc
97d8: 9f        sbc  a,a
97d9: c5        push bc
97da: b0        or   b
97db: c5        push bc
97dc: b2        or   d
97dd: c5        push bc
97de: 83        add  a,e
97df: c5        push bc
97e0: 85        add  a,l
97e1: c5        push bc
97e2: a0        and  b
97e3: c5        push bc
97e4: a2        and  d
97e5: c5        push bc
97e6: a4        and  h
97e7: c5        push bc
97e8: a6        and  (hl)
97e9: c5        push bc
97ea: b1        or   c
97eb: c5        push bc
97ec: b3        or   e
97ed: c5        push bc
97ee: 00        nop
97ef: c0        ret  nz
97f0: 87        add  a,a
97f1: c5        push bc
97f2: a1        and  c
97f3: c5        push bc
97f4: a3        and  e
97f5: c5        push bc
97f6: a5        and  l
97f7: c5        push bc
97f8: a7        and  a
97f9: c5        push bc
97fa: b4        or   h
97fb: c5        push bc
97fc: 00        nop
97fd: c0        ret  nz
97fe: 07        rlca
97ff: 03        inc  bc
9800: 99        sbc  a,c
9801: d7        rst  $10
9802: 95        sub  l
9803: d7        rst  $10
9804: 97        sub  a
9805: d7        rst  $10
9806: 9a        sbc  a,d
9807: d7        rst  $10
9808: 96        sub  (hl)
9809: d7        rst  $10
980a: 98        sbc  a,b
980b: d7        rst  $10
980c: 9b        sbc  a,e
980d: d7        rst  $10
980e: 9d        sbc  a,l
980f: d7        rst  $10
9810: 9f        sbc  a,a
9811: d7        rst  $10
9812: 9c        sbc  a,h
9813: d7        rst  $10
9814: 9e        sbc  a,(hl)
9815: d7        rst  $10
9816: a0        and  b
9817: d7        rst  $10
9818: 02        ld   (bc),a
9819: b0        or   b
981a: a1        and  c
981b: d7        rst  $10
981c: a3        and  e
981d: d7        rst  $10
981e: 02        ld   (bc),a
981f: b0        or   b
9820: a2        and  d
9821: d7        rst  $10
9822: a4        and  h
9823: d7        rst  $10
9824: 02        ld   (bc),a
9825: b0        or   b
9826: a5        and  l
9827: d7        rst  $10
9828: a6        and  (hl)
9829: d7        rst  $10
982a: 0c        inc  c
982b: 03        inc  bc
982c: 72        ld   (hl),d
982d: d7        rst  $10
982e: 4a        ld   c,d
982f: d7        rst  $10
9830: 73        ld   (hl),e
9831: d7        rst  $10
9832: 80        add  a,b
9833: d7        rst  $10
9834: 82        add  a,d
9835: d7        rst  $10
9836: 84        add  a,h
9837: d7        rst  $10
9838: 81        add  a,c
9839: d7        rst  $10
983a: 83        add  a,e
983b: d7        rst  $10
983c: 85        add  a,l
983d: d7        rst  $10
983e: 86        add  a,(hl)
983f: d7        rst  $10
9840: 88        adc  a,b
9841: d7        rst  $10
9842: 8a        adc  a,d
9843: d7        rst  $10
9844: 87        add  a,a
9845: d7        rst  $10
9846: 89        adc  a,c
9847: d7        rst  $10
9848: 89        adc  a,c
9849: d7        rst  $10
984a: 01 d7 1f  ld   bc,$1FD7
984d: d7        rst  $10
984e: 28 d7     jr   z,$9827
9850: 01 d7 26  ld   bc,$26D7
9853: d7        rst  $10
9854: 28 d7     jr   z,$982D
9856: 8b        adc  a,e
9857: d7        rst  $10
9858: 8c        adc  a,h
9859: d7        rst  $10
985a: 8c        adc  a,h
985b: d7        rst  $10
985c: 2d        dec  l
985d: d7        rst  $10
985e: 8d        adc  a,l
985f: d7        rst  $10
9860: 8f        adc  a,a
9861: d7        rst  $10
9862: 3b        dec  sp
9863: d7        rst  $10
9864: 8e        adc  a,(hl)
9865: d7        rst  $10
9866: 90        sub  b
9867: d7        rst  $10
9868: 91        sub  c
9869: d7        rst  $10
986a: 93        sub  e
986b: d7        rst  $10
986c: 94        sub  h
986d: d7        rst  $10
986e: 92        sub  d
986f: d7        rst  $10
9870: 7e        ld   a,(hl)
9871: d7        rst  $10
9872: 7f        ld   a,a
9873: d7        rst  $10
9874: 0e 03     ld   c,$03
9876: 60        ld   h,b
9877: d7        rst  $10
9878: 71        ld   (hl),c
9879: d7        rst  $10
987a: 73        ld   (hl),e
987b: d7        rst  $10
987c: 01 d7 03  ld   bc,$03D7
987f: d7        rst  $10
9880: 49        ld   c,c
9881: d7        rst  $10
9882: 5b        ld   e,e
9883: d7        rst  $10
9884: 74        ld   (hl),h
9885: d7        rst  $10
9886: 76        halt
9887: d7        rst  $10
9888: 01 d7 75  ld   bc,$75D7
988b: d7        rst  $10
988c: 77        ld   (hl),a
988d: d7        rst  $10
988e: 01 d7 75  ld   bc,$75D7
9891: d7        rst  $10
9892: 77        ld   (hl),a
9893: d7        rst  $10
9894: 62        ld   h,d
9895: d7        rst  $10
9896: 63        ld   h,e
9897: d7        rst  $10
9898: 63        ld   h,e
9899: d7        rst  $10
989a: 01 d7 1f  ld   bc,$1FD7
989d: d7        rst  $10
989e: 28 d7     jr   z,$9877
98a0: 01 d7 26  ld   bc,$26D7
98a3: d7        rst  $10
98a4: 28 d7     jr   z,$987D
98a6: 64        ld   h,h
98a7: d7        rst  $10
98a8: 65        ld   h,l
98a9: d7        rst  $10
98aa: 66        ld   h,(hl)
98ab: d7        rst  $10
98ac: 2c        inc  l
98ad: d7        rst  $10
98ae: 78        ld   a,b
98af: d7        rst  $10
98b0: 79        ld   a,c
98b1: d7        rst  $10
98b2: 2d        dec  l
98b3: d7        rst  $10
98b4: 78        ld   a,b
98b5: d7        rst  $10
98b6: 79        ld   a,c
98b7: d7        rst  $10
98b8: 67        ld   h,a
98b9: d7        rst  $10
98ba: 7a        ld   a,d
98bb: d7        rst  $10
98bc: 7c        ld   a,h
98bd: d7        rst  $10
98be: 3b        dec  sp
98bf: d7        rst  $10
98c0: 7b        ld   a,e
98c1: d7        rst  $10
98c2: 7d        ld   a,l
98c3: d7        rst  $10
98c4: 6d        ld   l,l
98c5: d7        rst  $10
98c6: 7e        ld   a,(hl)
98c7: d7        rst  $10
98c8: 7f        ld   a,a
98c9: d7        rst  $10
98ca: 10 03     djnz $98CF
98cc: 60        ld   h,b
98cd: d7        rst  $10
98ce: 61        ld   h,c
98cf: d7        rst  $10
98d0: 48        ld   c,b
98d1: d7        rst  $10
98d2: 01 d7 59  ld   bc,$59D7
98d5: d7        rst  $10
98d6: 5a        ld   e,d
98d7: d7        rst  $10
98d8: 01 d7 5c  ld   bc,$5CD7
98db: d7        rst  $10
98dc: 5e        ld   e,(hl)
98dd: d7        rst  $10
98de: 5b        ld   e,e
98df: d7        rst  $10
98e0: 5d        ld   e,l
98e1: d7        rst  $10
98e2: 5f        ld   e,a
98e3: d7        rst  $10
98e4: 01 d7 16  ld   bc,$16D7
98e7: d7        rst  $10
98e8: 18 d7     jr   $98C1
98ea: 1d        dec  e
98eb: d7        rst  $10
98ec: 17        rla
98ed: d7        rst  $10
98ee: 19        add  hl,de
98ef: d7        rst  $10
98f0: 62        ld   h,d
98f1: d7        rst  $10
98f2: 63        ld   h,e
98f3: d7        rst  $10
98f4: 63        ld   h,e
98f5: d7        rst  $10
98f6: 01 d7 1f  ld   bc,$1FD7
98f9: d7        rst  $10
98fa: 28 d7     jr   z,$98D3
98fc: 24        inc  h
98fd: d7        rst  $10
98fe: 26 d7     ld   h,$D7
9900: 28 d7     jr   z,$98D9
9902: 64        ld   h,h
9903: d7        rst  $10
9904: 65        ld   h,l
9905: d7        rst  $10
9906: 66        ld   h,(hl)
9907: d7        rst  $10
9908: 2c        inc  l
9909: d7        rst  $10
990a: 2e d7     ld   l,$D7
990c: 30 d7     jr   nc,$98E5
990e: 2d        dec  l
990f: d7        rst  $10
9910: 2f        cpl
9911: d7        rst  $10
9912: 31 d7 67  ld   sp,$67D7
9915: d7        rst  $10
9916: 68        ld   l,b
9917: d7        rst  $10
9918: 6a        ld   l,d
9919: d7        rst  $10
991a: 2d        dec  l
991b: d7        rst  $10
991c: 69        ld   l,c
991d: d7        rst  $10
991e: 6b        ld   l,e
991f: d7        rst  $10
9920: 3b        dec  sp
9921: d7        rst  $10
9922: 6e        ld   l,(hl)
9923: d7        rst  $10
9924: 70        ld   (hl),b
9925: d7        rst  $10
9926: 6d        ld   l,l
9927: d7        rst  $10
9928: 6f        ld   l,a
9929: d7        rst  $10
992a: 58        ld   e,b
992b: d7        rst  $10
992c: 12        ld   (de),a
992d: 03        inc  bc
992e: 00        nop
992f: d7        rst  $10
9930: 02        ld   (bc),a
9931: d7        rst  $10
9932: 48        ld   c,b
9933: d7        rst  $10
9934: 01 d7 03  ld   bc,$03D7
9937: d7        rst  $10
9938: 49        ld   c,c
9939: d7        rst  $10
993a: 06 d7     ld   b,$D7
993c: 4b        ld   c,e
993d: d7        rst  $10
993e: 4d        ld   c,l
993f: d7        rst  $10
9940: 01 d7 4c  ld   bc,$4CD7
9943: d7        rst  $10
9944: 4e        ld   c,(hl)
9945: d7        rst  $10
9946: 0f        rrca
9947: d7        rst  $10
9948: 11 d7 13  ld   de,$13D7
994b: d7        rst  $10
994c: 01 d7 16  ld   bc,$16D7
994f: d7        rst  $10
9950: 18 d7     jr   $9929
9952: 06 d7     ld   b,$D7
9954: 17        rla
9955: d7        rst  $10
9956: 19        add  hl,de
9957: d7        rst  $10
9958: 1c        inc  e
9959: d7        rst  $10
995a: 1e d7     ld   e,$D7
995c: 20 d7     jr   nz,$9935
995e: 01 d7 1f  ld   bc,$1FD7
9961: d7        rst  $10
9962: 21 d7 07  ld   hl,$07D7
9965: d7        rst  $10
9966: 26 d7     ld   h,$D7
9968: 28 d7     jr   z,$9941
996a: 25        dec  h
996b: d7        rst  $10
996c: 27        daa
996d: d7        rst  $10
996e: 4f        ld   c,a
996f: d7        rst  $10
9970: 2c        inc  l
9971: d7        rst  $10
9972: 2e d7     ld   l,$D7
9974: 30 d7     jr   nc,$994D
9976: 2d        dec  l
9977: d7        rst  $10
9978: 2f        cpl
9979: d7        rst  $10
997a: 31 d7 34  ld   sp,$34D7
997d: d7        rst  $10
997e: 35        dec  (hl)
997f: d7        rst  $10
9980: 37        scf
9981: d7        rst  $10
9982: 50        ld   d,b
9983: d7        rst  $10
9984: 51        ld   d,c
9985: d7        rst  $10
9986: 53        ld   d,e
9987: d7        rst  $10
9988: 3b        dec  sp
9989: d7        rst  $10
998a: 52        ld   d,d
998b: d7        rst  $10
998c: 54        ld   d,h
998d: d7        rst  $10
998e: 3c        inc  a
998f: d7        rst  $10
9990: 55        ld   d,l
9991: d7        rst  $10
9992: 57        ld   d,a
9993: d7        rst  $10
9994: 43        ld   b,e
9995: d7        rst  $10
9996: 56        ld   d,(hl)
9997: d7        rst  $10
9998: 58        ld   e,b
9999: d7        rst  $10
999a: 08        ex   af,af'
999b: 04        inc  b
999c: 00        nop
999d: d7        rst  $10
999e: 02        ld   (bc),a
999f: d7        rst  $10
99a0: 04        inc  b
99a1: d7        rst  $10
99a2: 2e b3     ld   l,$B3
99a4: 01 d7 03  ld   bc,$03D7
99a7: d7        rst  $10
99a8: 05        dec  b
99a9: d7        rst  $10
99aa: 2f        cpl
99ab: b3        or   e
99ac: 06 d7     ld   b,$D7
99ae: 08        ex   af,af'
99af: d7        rst  $10
99b0: 0a        ld   a,(bc)
99b1: d7        rst  $10
99b2: 0c        inc  c
99b3: d7        rst  $10
99b4: 07        rlca
99b5: d7        rst  $10
99b6: 09        add  hl,bc
99b7: d7        rst  $10
99b8: 0b        dec  bc
99b9: d7        rst  $10
99ba: 0d        dec  c
99bb: d7        rst  $10
99bc: 0e d7     ld   c,$D7
99be: 10 d7     djnz $9997
99c0: 12        ld   (de),a
99c1: d7        rst  $10
99c2: 14        inc  d
99c3: d7        rst  $10
99c4: 0f        rrca
99c5: d7        rst  $10
99c6: 11 d7 13  ld   de,$13D7
99c9: d7        rst  $10
99ca: 15        dec  d
99cb: d7        rst  $10
99cc: 01 d7 16  ld   bc,$16D7
99cf: d7        rst  $10
99d0: 18 d7     jr   $99A9
99d2: 1a        ld   a,(de)
99d3: d7        rst  $10
99d4: 06 d7     ld   b,$D7
99d6: 17        rla
99d7: d7        rst  $10
99d8: 19        add  hl,de
99d9: d7        rst  $10
99da: 1b        dec  de
99db: d7        rst  $10
99dc: 0c        inc  c
99dd: 04        inc  b
99de: 1c        inc  e
99df: d7        rst  $10
99e0: 1e d7     ld   e,$D7
99e2: 20 d7     jr   nz,$99BB
99e4: 22 d7 1d  ld   ($1DD7),hl
99e7: d7        rst  $10
99e8: 1f        rra
99e9: d7        rst  $10
99ea: 21 d7 23  ld   hl,$23D7
99ed: d7        rst  $10
99ee: 24        inc  h
99ef: d7        rst  $10
99f0: 26 d7     ld   h,$D7
99f2: 28 d7     jr   z,$99CB
99f4: 2a d7 25  ld   hl,($25D7)
99f7: d7        rst  $10
99f8: 27        daa
99f9: d7        rst  $10
99fa: 29        add  hl,hl
99fb: d7        rst  $10
99fc: 2b        dec  hl
99fd: d7        rst  $10
99fe: 2c        inc  l
99ff: d7        rst  $10
9a00: 2e d7     ld   l,$D7
9a02: 30 d7     jr   nc,$99DB
9a04: 32 d7 2d  ld   ($2DD7),a
9a07: d7        rst  $10
9a08: 2f        cpl
9a09: d7        rst  $10
9a0a: 31 d7 33  ld   sp,$33D7
9a0d: d7        rst  $10
9a0e: 34        inc  (hl)
9a0f: d7        rst  $10
9a10: 35        dec  (hl)
9a11: d7        rst  $10
9a12: 37        scf
9a13: d7        rst  $10
9a14: 39        add  hl,sp
9a15: d7        rst  $10
9a16: 2c        inc  l
9a17: d7        rst  $10
9a18: 36 d7     ld   (hl),$D7
9a1a: 38 d7     jr   c,$99F3
9a1c: 3a d7 3b  ld   a,($3BD7)
9a1f: d7        rst  $10
9a20: 3d        dec  a
9a21: d7        rst  $10
9a22: 3f        ccf
9a23: d7        rst  $10
9a24: 41        ld   b,c
9a25: d7        rst  $10
9a26: 3c        inc  a
9a27: d7        rst  $10
9a28: 3e d7     ld   a,$D7
9a2a: 40        ld   b,b
9a2b: d7        rst  $10
9a2c: 42        ld   b,d
9a2d: d7        rst  $10
9a2e: 3c        inc  a
9a2f: d7        rst  $10
9a30: 44        ld   b,h
9a31: d7        rst  $10
9a32: 46        ld   b,(hl)
9a33: d7        rst  $10
9a34: 27        daa
9a35: b3        or   e
9a36: 43        ld   b,e
9a37: d7        rst  $10
9a38: 45        ld   b,l
9a39: d7        rst  $10
9a3a: 47        ld   b,a
9a3b: d7        rst  $10
9a3c: 2a b3 02  ld   hl,($02B3)
9a3f: 03        inc  bc
9a40: 00        nop
9a41: 30 06     jr   nc,$9A49
9a43: 3a 08 3a  ld   a,($3A08)
9a46: 05        dec  b
9a47: 3a 07 3a  ld   a,($3A07)
9a4a: 00        nop
9a4b: 30 0a     jr   nc,$9A57
9a4d: 03        inc  bc
9a4e: 01 3a 03  ld   bc,$033A
9a51: 3a 09 3a  ld   a,($3A09)
9a54: 02        ld   (bc),a
9a55: 3a 04 3a  ld   a,($3A04)
9a58: 0b        dec  bc
9a59: 3a 00 3a  ld   a,($3A00)
9a5c: 0a        ld   a,(bc)
9a5d: 3a 0c 3a  ld   a,($3A0C)
9a60: 00        nop
9a61: 3a 0d 3a  ld   a,($3A0D)
9a64: 0e 3a     ld   c,$3A
9a66: 00        nop
9a67: 3a 0a 3a  ld   a,($3A0A)
9a6a: 0f        rrca
9a6b: 3a 00 3a  ld   a,($3A00)
9a6e: 0d        dec  c
9a6f: 3a 21 3a  ld   a,($3A21)
9a72: 00        nop
9a73: 3a 0a 3a  ld   a,($3A0A)
9a76: 22 3a 2d  ld   ($2D3A),hl
9a79: 3a 2f 3a  ld   a,($3A2F)
9a7c: 31 3a 2e  ld   sp,$2E3A
9a7f: 3a 30 3a  ld   a,($3A30)
9a82: 32 3a 40  ld   ($403A),a
9a85: 3a 42 3a  ld   a,($3A42)
9a88: 44        ld   b,h
9a89: 3a 05 03  ld   a,($0305)
9a8c: 00        nop
9a8d: 30 1c     jr   nc,$9AAB
9a8f: 3a 00 30  ld   a,($3000)
9a92: 19        add  hl,de
9a93: 3a 1a 3a  ld   a,($3A1A)
9a96: 00        nop
9a97: 30 17     jr   nc,$9AB0
9a99: 3a 1b 3a  ld   a,($3A1B)
9a9c: 1d        dec  e
9a9d: 3a 18 3a  ld   a,($3A18)
9aa0: 16 3a     ld   d,$3A
9aa2: 1e 3a     ld   e,$3A
9aa4: 14        inc  d
9aa5: 3a 16 3a  ld   a,($3A16)
9aa8: 1f        rra
9aa9: 3a 01 02  ld   a,($0201)
9aac: 10 3a     djnz $9AE8
9aae: 12        ld   (de),a
9aaf: 3a 06 06  ld   a,($0606)
9ab2: 11 3a 13  ld   de,$133A
9ab5: 3a 15 3a  ld   a,($3A15)
9ab8: 16 3a     ld   d,$3A
9aba: 20 3a     jr   nz,$9AF6
9abc: 00        nop
9abd: 30 23     jr   nc,$9AE2
9abf: 3a 25 3a  ld   a,($3A25)
9ac2: 27        daa
9ac3: 3a 29 3a  ld   a,($3A29)
9ac6: 2b        dec  hl
9ac7: 3a 00 30  ld   a,($3000)
9aca: 24        inc  h
9acb: 3a 26 3a  ld   a,($3A26)
9ace: 28 3a     jr   z,$9B0A
9ad0: 2a 3a 2c  ld   hl,($2C3A)
9ad3: 3a 3d 3a  ld   a,($3A3D)
9ad6: 33        inc  sp
9ad7: 3a 35 3a  ld   a,($3A35)
9ada: 37        scf
9adb: 3a 39 3a  ld   a,($3A39)
9ade: 3b        dec  sp
9adf: 3a 3e 3a  ld   a,($3A3E)
9ae2: 34        inc  (hl)
9ae3: 3a 36 3a  ld   a,($3A36)
9ae6: 38 3a     jr   c,$9B22
9ae8: 3a 3a 3c  ld   a,($3C3A)
9aeb: 3a 3f 3a  ld   a,($3A3F)
9aee: 46        ld   b,(hl)
9aef: 3a 48 3a  ld   a,($3A48)
9af2: 4a        ld   c,d
9af3: 3a 4c 3a  ld   a,($3A4C)
9af6: 4e        ld   c,(hl)
9af7: 3a 50 3a  ld   a,($3A50)
9afa: 06 0a     ld   b,$0A
9afc: 52        ld   d,d
9afd: 3a 41 3a  ld   a,($3A41)
9b00: 43        ld   b,e
9b01: 3a 45 3a  ld   a,($3A45)
9b04: 47        ld   b,a
9b05: 3a 49 3a  ld   a,($3A49)
9b08: 4b        ld   c,e
9b09: 3a 4d 3a  ld   a,($3A4D)
9b0c: 4f        ld   c,a
9b0d: 3a 51 3a  ld   a,($3A51)
9b10: 53        ld   d,e
9b11: 3a 55 3a  ld   a,($3A55)
9b14: 57        ld   d,a
9b15: 3a 59 3a  ld   a,($3A59)
9b18: 5b        ld   e,e
9b19: 3a 5d 3a  ld   a,($3A5D)
9b1c: 4b        ld   c,e
9b1d: 3a 5f 3a  ld   a,($3A5F)
9b20: 61        ld   h,c
9b21: 3a 63 3a  ld   a,($3A63)
9b24: 54        ld   d,h
9b25: 3a 56 3a  ld   a,($3A56)
9b28: 58        ld   e,b
9b29: 3a 5a 3a  ld   a,($3A5A)
9b2c: 5c        ld   e,h
9b2d: 3a 5e 3a  ld   a,($3A5E)
9b30: 4b        ld   c,e
9b31: 3a 60 3a  ld   a,($3A60)
9b34: 62        ld   h,d
9b35: 3a 64 3a  ld   a,($3A64)
9b38: 65        ld   h,l
9b39: 3a 67 3a  ld   a,($3A67)
9b3c: 69        ld   l,c
9b3d: 3a 6b 3a  ld   a,($3A6B)
9b40: 6d        ld   l,l
9b41: 3a 6f 3a  ld   a,($3A6F)
9b44: 4b        ld   c,e
9b45: 3a 70 3a  ld   a,($3A70)
9b48: 71        ld   (hl),c
9b49: 3a 72 3a  ld   a,($3A72)
9b4c: 66        ld   h,(hl)
9b4d: 3a 68 3a  ld   a,($3A68)
9b50: 6a        ld   l,d
9b51: 3a 6c 3a  ld   a,($3A6C)
9b54: 6e        ld   l,(hl)
9b55: 3a 6f 3a  ld   a,($3A6F)
9b58: 4b        ld   c,e
9b59: 3a 70 3a  ld   a,($3A70)
9b5c: 71        ld   (hl),c
9b5d: 3a 73 3a  ld   a,($3A73)
9b60: 74        ld   (hl),h
9b61: 3a 76 3a  ld   a,($3A76)
9b64: 78        ld   a,b
9b65: 3a 7a 3a  ld   a,($3A7A)
9b68: 6e        ld   l,(hl)
9b69: 3a 6f 3a  ld   a,($3A6F)
9b6c: 4b        ld   c,e
9b6d: 3a 70 3a  ld   a,($3A70)
9b70: 71        ld   (hl),c
9b71: 3a 7c 3a  ld   a,($3A7C)
9b74: 03        inc  bc
9b75: 0a        ld   a,(bc)
9b76: 75        ld   (hl),l
9b77: 3a 77 3a  ld   a,($3A77)
9b7a: 79        ld   a,c
9b7b: 3a 7b 3a  ld   a,($3A7B)
9b7e: 6e        ld   l,(hl)
9b7f: 3a 6f 3a  ld   a,($3A6F)
9b82: 4b        ld   c,e
9b83: 3a 70 3a  ld   a,($3A70)
9b86: 71        ld   (hl),c
9b87: 3a 7d 3a  ld   a,($3A7D)
9b8a: 00        nop
9b8b: 30 00     jr   nc,$9B8D
9b8d: 30 7e     jr   nc,$9C0D
9b8f: 3a 80 3a  ld   a,($3A80)
9b92: 82        add  a,d
9b93: 3a 84 3a  ld   a,($3A84)
9b96: 86        add  a,(hl)
9b97: 3a 70 3a  ld   a,($3A70)
9b9a: 71        ld   (hl),c
9b9b: 3a 88 3a  ld   a,($3A88)
9b9e: 00        nop
9b9f: 30 00     jr   nc,$9BA1
9ba1: 30 7f     jr   nc,$9C22
9ba3: 3a 81 3a  ld   a,($3A81)
9ba6: 83        add  a,e
9ba7: 3a 85 3a  ld   a,($3A85)
9baa: 87        add  a,a
9bab: 3a 70 3a  ld   a,($3A70)
9bae: 71        ld   (hl),c
9baf: 3a 89 3a  ld   a,($3A89)
9bb2: 08        ex   af,af'
9bb3: 08        ex   af,af'
9bb4: 00        nop
9bb5: 30 8a     jr   nc,$9B41
9bb7: 3a 8c 3a  ld   a,($3A8C)
9bba: 8e        adc  a,(hl)
9bbb: 3a 90 3a  ld   a,($3A90)
9bbe: 92        sub  d
9bbf: 3a 70 3a  ld   a,($3A70)
9bc2: 94        sub  h
9bc3: 3a 00 30  ld   a,($3000)
9bc6: 8b        adc  a,e
9bc7: 3a 8d 3a  ld   a,($3A8D)
9bca: 8f        adc  a,a
9bcb: 3a 91 3a  ld   a,($3A91)
9bce: 93        sub  e
9bcf: 3a 70 3a  ld   a,($3A70)
9bd2: 95        sub  l
9bd3: 3a 98 3a  ld   a,($3A98)
9bd6: 9a        sbc  a,d
9bd7: 3a 9c 3a  ld   a,($3A9C)
9bda: 9e        sbc  a,(hl)
9bdb: 3a a0 3a  ld   a,($3AA0)
9bde: a2        and  d
9bdf: 3a a4 3a  ld   a,($3AA4)
9be2: a6        and  (hl)
9be3: 3a 99 3a  ld   a,($3A99)
9be6: 9b        sbc  a,e
9be7: 3a 9d 3a  ld   a,($3A9D)
9bea: 9f        sbc  a,a
9beb: 3a a1 3a  ld   a,($3AA1)
9bee: a3        and  e
9bef: 3a a5 3a  ld   a,($3AA5)
9bf2: a7        and  a
9bf3: 3a a8 3a  ld   a,($3AA8)
9bf6: aa        xor  d
9bf7: 3a ac 3a  ld   a,($3AAC)
9bfa: ae        xor  (hl)
9bfb: 3a b0 3a  ld   a,($3AB0)
9bfe: b2        or   d
9bff: 3a b4 3a  ld   a,($3AB4)
9c02: 00        nop
9c03: 30 a9     jr   nc,$9BAE
9c05: 3a ab 3a  ld   a,($3AAB)
9c08: ad        xor  l
9c09: 3a af 3a  ld   a,($3AAF)
9c0c: b1        or   c
9c0d: 3a b3 3a  ld   a,($3AB3)
9c10: b5        or   l
9c11: 3a 00 30  ld   a,($3000)
9c14: b6        or   (hl)
9c15: 3a b7 3a  ld   a,($3AB7)
9c18: b9        cp   c
9c19: 3a bb 3a  ld   a,($3ABB)
9c1c: bd        cp   l
9c1d: 3a bf 3a  ld   a,($3ABF)
9c20: c1        pop  bc
9c21: 3a 00 30  ld   a,($3000)
9c24: 00        nop
9c25: 30 b8     jr   nc,$9BDF
9c27: 3a ba 3a  ld   a,($3ABA)
9c2a: bc        cp   h
9c2b: 3a be 3a  ld   a,($3ABE)
9c2e: c0        ret  nz
9c2f: 3a c2 3a  ld   a,($3AC2)
9c32: 00        nop
9c33: 30 04     jr   nc,$9C39
9c35: 06 e8     ld   b,$E8
9c37: 39        add  hl,sp
9c38: ea 39 f0  jp   pe,$F039
9c3b: 39        add  hl,sp
9c3c: f2 39 f8  jp   p,$F839
9c3f: 39        add  hl,sp
9c40: fa 39 e9  jp   m,$E939
9c43: 39        add  hl,sp
9c44: eb        ex   de,hl
9c45: 39        add  hl,sp
9c46: f1        pop  af
9c47: 39        add  hl,sp
9c48: f3        di
9c49: 39        add  hl,sp
9c4a: f9        ld   sp,hl
9c4b: 39        add  hl,sp
9c4c: fb        ei
9c4d: 39        add  hl,sp
9c4e: ec 39 ee  call pe,$EE39
9c51: 39        add  hl,sp
9c52: f4 39 f6  call p,$F639
9c55: 39        add  hl,sp
9c56: fc 39 fe  call m,$FE39
9c59: 39        add  hl,sp
9c5a: ed        db   $ed
9c5b: 39        add  hl,sp
9c5c: ef        rst  $28
9c5d: 39        add  hl,sp
9c5e: f5        push af
9c5f: 39        add  hl,sp
9c60: f7        rst  $30
9c61: 39        add  hl,sp
9c62: fd 39     add  iy,sp
9c64: ff        rst  $38
9c65: 39        add  hl,sp
9c66: 04        inc  b
9c67: 07        rlca
9c68: c3 3a c5  jp   $C53A
9c6b: 3a c7 3a  ld   a,($3AC7)
9c6e: c9        ret
9c6f: 3a cb 3a  ld   a,($3ACB)
9c72: cd 3a ce  call $CE3A
9c75: 3a c4 3a  ld   a,($3AC4)
9c78: c6 3a     add  a,$3A
9c7a: c8        ret  z
9c7b: 3a ca 3a  ld   a,($3ACA)
9c7e: cc 3a 00  call z,$003A
9c81: 30 cf     jr   nc,$9C52
9c83: 3a d2 3a  ld   a,($3AD2)
9c86: 00        nop
9c87: 30 00     jr   nc,$9C89
9c89: 30 d0     jr   nc,$9C5B
9c8b: 3a d1 3a  ld   a,($3AD1)
9c8e: 00        nop
9c8f: 30 00     jr   nc,$9C91
9c91: 30 d3     jr   nc,$9C66
9c93: 3a 00 30  ld   a,($3000)
9c96: 00        nop
9c97: 30 00     jr   nc,$9C99
9c99: 30 00     jr   nc,$9C9B
9c9b: 30 00     jr   nc,$9C9D
9c9d: 30 00     jr   nc,$9C9F
9c9f: 30 05     jr   nc,$9CA6
9ca1: 02        ld   (bc),a
9ca2: e0        ret  po
9ca3: ea 00 ee  jp   pe,$EE00
9ca6: 00        nop
9ca7: e0        ret  po
9ca8: 00        nop
9ca9: e0        ret  po
9caa: 00        nop
9cab: e0        ret  po
9cac: e2 ea e6  jp   po,$E6EA
9caf: ea e3 ea  jp   pe,$EAE3
9cb2: e4 ea 00  call po,$00EA
9cb5: e0        ret  po
9cb6: 01 03 e7  ld   bc,$E703
9cb9: ea e8 ea  jp   pe,$EAE8
9cbc: e5        push hl
9cbd: ea 02 01  jp   pe,$0102
9cc0: e6 ea     and  $EA
9cc2: e5        push hl
9cc3: ea 02 0d  jp   pe,$0D02
9cc6: 00        nop
9cc7: eb        ex   de,hl
9cc8: 00        nop
9cc9: eb        ex   de,hl
9cca: 0d        dec  c
9ccb: 7b        ld   a,e
9ccc: 98        sbc  a,b
9ccd: eb        ex   de,hl
9cce: 9a        sbc  a,d
9ccf: eb        ex   de,hl
9cd0: 9c        sbc  a,h
9cd1: eb        ex   de,hl
9cd2: 9e        sbc  a,(hl)
9cd3: eb        ex   de,hl
9cd4: 9e        sbc  a,(hl)
9cd5: eb        ex   de,hl
9cd6: 9e        sbc  a,(hl)
9cd7: eb        ex   de,hl
9cd8: 9e        sbc  a,(hl)
9cd9: eb        ex   de,hl
9cda: 9e        sbc  a,(hl)
9cdb: eb        ex   de,hl
9cdc: ac        xor  h
9cdd: eb        ex   de,hl
9cde: ae        xor  (hl)
9cdf: eb        ex   de,hl
9ce0: 00        nop
9ce1: eb        ex   de,hl
9ce2: 00        nop
9ce3: eb        ex   de,hl
9ce4: 0c        inc  c
9ce5: 7b        ld   a,e
9ce6: 99        sbc  a,c
9ce7: eb        ex   de,hl
9ce8: 9b        sbc  a,e
9ce9: eb        ex   de,hl
9cea: 9d        sbc  a,l
9ceb: eb        ex   de,hl
9cec: 9f        sbc  a,a
9ced: eb        ex   de,hl
9cee: b6        or   (hl)
9cef: eb        ex   de,hl
9cf0: b8        cp   b
9cf1: eb        ex   de,hl
9cf2: b6        or   (hl)
9cf3: eb        ex   de,hl
9cf4: b8        cp   b
9cf5: eb        ex   de,hl
9cf6: ad        xor  l
9cf7: eb        ex   de,hl
9cf8: af        xor  a
9cf9: eb        ex   de,hl
9cfa: 03        inc  bc
9cfb: 0d        dec  c
9cfc: 0c        inc  c
9cfd: 7b        ld   a,e
9cfe: 0c        inc  c
9cff: 7b        ld   a,e
9d00: 0d        dec  c
9d01: 7b        ld   a,e
9d02: a0        and  b
9d03: eb        ex   de,hl
9d04: a2        and  d
9d05: eb        ex   de,hl
9d06: a6        and  (hl)
9d07: eb        ex   de,hl
9d08: a8        xor  b
9d09: eb        ex   de,hl
9d0a: b7        or   a
9d0b: eb        ex   de,hl
9d0c: b9        cp   c
9d0d: eb        ex   de,hl
9d0e: b7        or   a
9d0f: eb        ex   de,hl
9d10: b9        cp   c
9d11: eb        ex   de,hl
9d12: b4        or   h
9d13: eb        ex   de,hl
9d14: b5        or   l
9d15: eb        ex   de,hl
9d16: 00        nop
9d17: eb        ex   de,hl
9d18: 00        nop
9d19: eb        ex   de,hl
9d1a: 0c        inc  c
9d1b: 7b        ld   a,e
9d1c: a1        and  c
9d1d: eb        ex   de,hl
9d1e: a3        and  e
9d1f: eb        ex   de,hl
9d20: a7        and  a
9d21: eb        ex   de,hl
9d22: a9        xor  c
9d23: eb        ex   de,hl
9d24: ba        cp   d
9d25: eb        ex   de,hl
9d26: bb        cp   e
9d27: eb        ex   de,hl
9d28: ba        cp   d
9d29: eb        ex   de,hl
9d2a: bb        cp   e
9d2b: eb        ex   de,hl
9d2c: b0        or   b
9d2d: eb        ex   de,hl
9d2e: b2        or   d
9d2f: eb        ex   de,hl
9d30: 00        nop
9d31: eb        ex   de,hl
9d32: 00        nop
9d33: eb        ex   de,hl
9d34: 0d        dec  c
9d35: 7b        ld   a,e
9d36: a4        and  h
9d37: eb        ex   de,hl
9d38: a5        and  l
9d39: eb        ex   de,hl
9d3a: aa        xor  d
9d3b: eb        ex   de,hl
9d3c: ab        xor  e
9d3d: eb        ex   de,hl
9d3e: ab        xor  e
9d3f: eb        ex   de,hl
9d40: ab        xor  e
9d41: eb        ex   de,hl
9d42: ab        xor  e
9d43: eb        ex   de,hl
9d44: ab        xor  e
9d45: eb        ex   de,hl
9d46: b1        or   c
9d47: eb        ex   de,hl
9d48: b3        or   e
9d49: eb        ex   de,hl
9d4a: 06 0a     ld   b,$0A
9d4c: 00        nop
9d4d: eb        ex   de,hl
9d4e: 00        nop
9d4f: eb        ex   de,hl
9d50: 00        nop
9d51: eb        ex   de,hl
9d52: 00        nop
9d53: eb        ex   de,hl
9d54: 00        nop
9d55: eb        ex   de,hl
9d56: 00        nop
9d57: eb        ex   de,hl
9d58: 32 eb 31  ld   ($31EB),a
9d5b: eb        ex   de,hl
9d5c: 00        nop
9d5d: eb        ex   de,hl
9d5e: 2e eb     ld   l,$EB
9d60: 00        nop
9d61: eb        ex   de,hl
9d62: 00        nop
9d63: eb        ex   de,hl
9d64: 00        nop
9d65: eb        ex   de,hl
9d66: 00        nop
9d67: eb        ex   de,hl
9d68: 00        nop
9d69: eb        ex   de,hl
9d6a: 00        nop
9d6b: eb        ex   de,hl
9d6c: 70        ld   (hl),b
9d6d: eb        ex   de,hl
9d6e: 72        ld   (hl),d
9d6f: eb        ex   de,hl
9d70: 74        ld   (hl),h
9d71: eb        ex   de,hl
9d72: 76        halt
9d73: eb        ex   de,hl
9d74: 8f        adc  a,a
9d75: eb        ex   de,hl
9d76: 91        sub  c
9d77: eb        ex   de,hl
9d78: 00        nop
9d79: eb        ex   de,hl
9d7a: 00        nop
9d7b: eb        ex   de,hl
9d7c: 00        nop
9d7d: eb        ex   de,hl
9d7e: 00        nop
9d7f: eb        ex   de,hl
9d80: 71        ld   (hl),c
9d81: eb        ex   de,hl
9d82: 73        ld   (hl),e
9d83: eb        ex   de,hl
9d84: 75        ld   (hl),l
9d85: eb        ex   de,hl
9d86: 77        ld   (hl),a
9d87: eb        ex   de,hl
9d88: 90        sub  b
9d89: eb        ex   de,hl
9d8a: 92        sub  d
9d8b: eb        ex   de,hl
9d8c: 8c        adc  a,h
9d8d: eb        ex   de,hl
9d8e: 8c        adc  a,h
9d8f: eb        ex   de,hl
9d90: 8c        adc  a,h
9d91: eb        ex   de,hl
9d92: 8c        adc  a,h
9d93: eb        ex   de,hl
9d94: 78        ld   a,b
9d95: eb        ex   de,hl
9d96: 7a        ld   a,d
9d97: eb        ex   de,hl
9d98: 7c        ld   a,h
9d99: eb        ex   de,hl
9d9a: 7e        ld   a,(hl)
9d9b: eb        ex   de,hl
9d9c: 93        sub  e
9d9d: eb        ex   de,hl
9d9e: 95        sub  l
9d9f: eb        ex   de,hl
9da0: 8d        adc  a,l
9da1: eb        ex   de,hl
9da2: 8d        adc  a,l
9da3: eb        ex   de,hl
9da4: 8d        adc  a,l
9da5: eb        ex   de,hl
9da6: 8d        adc  a,l
9da7: eb        ex   de,hl
9da8: 79        ld   a,c
9da9: eb        ex   de,hl
9daa: 7b        ld   a,e
9dab: eb        ex   de,hl
9dac: 7d        ld   a,l
9dad: eb        ex   de,hl
9dae: 7f        ld   a,a
9daf: eb        ex   de,hl
9db0: 94        sub  h
9db1: eb        ex   de,hl
9db2: 96        sub  (hl)
9db3: eb        ex   de,hl
9db4: 8e        adc  a,(hl)
9db5: eb        ex   de,hl
9db6: 8e        adc  a,(hl)
9db7: eb        ex   de,hl
9db8: 8e        adc  a,(hl)
9db9: eb        ex   de,hl
9dba: 8e        adc  a,(hl)
9dbb: eb        ex   de,hl
9dbc: 80        add  a,b
9dbd: eb        ex   de,hl
9dbe: 82        add  a,d
9dbf: eb        ex   de,hl
9dc0: 84        add  a,h
9dc1: eb        ex   de,hl
9dc2: 86        add  a,(hl)
9dc3: eb        ex   de,hl
9dc4: 03        inc  bc
9dc5: 0a        ld   a,(bc)
9dc6: 97        sub  a
9dc7: eb        ex   de,hl
9dc8: 00        nop
9dc9: eb        ex   de,hl
9dca: bc        cp   h
9dcb: eb        ex   de,hl
9dcc: be        cp   (hl)
9dcd: eb        ex   de,hl
9dce: c0        ret  nz
9dcf: eb        ex   de,hl
9dd0: c2 eb 81  jp   nz,$81EB
9dd3: eb        ex   de,hl
9dd4: 83        add  a,e
9dd5: eb        ex   de,hl
9dd6: 85        add  a,l
9dd7: eb        ex   de,hl
9dd8: 87        add  a,a
9dd9: eb        ex   de,hl
9dda: 00        nop
9ddb: eb        ex   de,hl
9ddc: 00        nop
9ddd: eb        ex   de,hl
9dde: bd        cp   l
9ddf: eb        ex   de,hl
9de0: bf        cp   a
9de1: eb        ex   de,hl
9de2: c1        pop  bc
9de3: eb        ex   de,hl
9de4: c3 eb 88  jp   $88EB
9de7: eb        ex   de,hl
9de8: 89        adc  a,c
9de9: eb        ex   de,hl
9dea: 8a        adc  a,d
9deb: eb        ex   de,hl
9dec: 8b        adc  a,e
9ded: eb        ex   de,hl
9dee: 0c        inc  c
9def: 7b        ld   a,e
9df0: 00        nop
9df1: eb        ex   de,hl
9df2: c4 eb c7  call nz,$C7EB
9df5: eb        ex   de,hl
9df6: c7        rst  $00
9df7: eb        ex   de,hl
9df8: c7        rst  $00
9df9: eb        ex   de,hl
9dfa: c5        push bc
9dfb: eb        ex   de,hl
9dfc: c6 eb     add  a,$EB
9dfe: c7        rst  $00
9dff: eb        ex   de,hl
9e00: c8        ret  z
9e01: eb        ex   de,hl
9e02: 01 06 0c  ld   bc,$0C06
9e05: 7b        ld   a,e
9e06: 0d        dec  c
9e07: 7b        ld   a,e
9e08: f8        ret  m
9e09: eb        ex   de,hl
9e0a: e9        jp   (hl)
9e0b: eb        ex   de,hl
9e0c: eb        ex   de,hl
9e0d: eb        ex   de,hl
9e0e: e8        ret  pe
9e0f: eb        ex   de,hl
9e10: 05        dec  b
9e11: 0b        dec  bc
9e12: 0d        dec  c
9e13: 7b        ld   a,e
9e14: f9        ld   sp,hl
9e15: eb        ex   de,hl
9e16: ea eb ec  jp   pe,$ECEB
9e19: eb        ex   de,hl
9e1a: de eb     sbc  a,$EB
9e1c: e0        ret  po
9e1d: eb        ex   de,hl
9e1e: 00        nop
9e1f: eb        ex   de,hl
9e20: c9        ret
9e21: eb        ex   de,hl
9e22: cb eb     set  5,e
9e24: cd eb cf  call $CFEB
9e27: eb        ex   de,hl
9e28: 00        nop
9e29: eb        ex   de,hl
9e2a: fa eb ed  jp   m,$EDEB
9e2d: eb        ex   de,hl
9e2e: ef        rst  $28
9e2f: eb        ex   de,hl
9e30: df        rst  $18
9e31: eb        ex   de,hl
9e32: e1        pop  hl
9e33: eb        ex   de,hl
9e34: db eb     in   a,($EB)
9e36: ca eb cc  jp   z,$CCEB
9e39: eb        ex   de,hl
9e3a: ce eb     adc  a,$EB
9e3c: d0        ret  nc
9e3d: eb        ex   de,hl
9e3e: 00        nop
9e3f: eb        ex   de,hl
9e40: fb        ei
9e41: eb        ex   de,hl
9e42: ee eb     xor  $EB
9e44: f0        ret  p
9e45: eb        ex   de,hl
9e46: e2 eb e4  jp   po,$E4EB
9e49: eb        ex   de,hl
9e4a: dc eb d1  call c,$D1EB
9e4d: eb        ex   de,hl
9e4e: d3 eb     out  ($EB),a
9e50: d5        push de
9e51: eb        ex   de,hl
9e52: d7        rst  $10
9e53: eb        ex   de,hl
9e54: 00        nop
9e55: eb        ex   de,hl
9e56: fc eb f1  call m,$F1EB
9e59: eb        ex   de,hl
9e5a: f3        di
9e5b: eb        ex   de,hl
9e5c: f3        di
9e5d: eb        ex   de,hl
9e5e: e5        push hl
9e5f: eb        ex   de,hl
9e60: dd        db   $dd
9e61: eb        ex   de,hl
9e62: d2 eb d4  jp   nc,$D4EB
9e65: eb        ex   de,hl
9e66: d6 eb     sub  $EB
9e68: d8        ret  c
9e69: eb        ex   de,hl
9e6a: 0d        dec  c
9e6b: 7b        ld   a,e
9e6c: fd        db   $fd
9e6d: eb        ex   de,hl
9e6e: f2 eb f4  jp   p,$F4EB
9e71: eb        ex   de,hl
9e72: e6 eb     and  $EB
9e74: e7        rst  $20
9e75: eb        ex   de,hl
9e76: 00        nop
9e77: eb        ex   de,hl
9e78: d9        exx
9e79: eb        ex   de,hl
9e7a: da eb da  jp   c,$DAEB
9e7d: eb        ex   de,hl
9e7e: da eb 01  jp   c,$01EB
9e81: 06 0c     ld   b,$0C
9e83: 7b        ld   a,e
9e84: 0d        dec  c
9e85: 7b        ld   a,e
9e86: fe eb     cp   $EB
9e88: f5        push af
9e89: eb        ex   de,hl
9e8a: f6 eb     or   $EB
9e8c: f7        rst  $30
9e8d: eb        ex   de,hl
9e8e: 06 0a     ld   b,$0A
9e90: 00        nop
9e91: eb        ex   de,hl
9e92: 00        nop
9e93: eb        ex   de,hl
9e94: 00        nop
9e95: eb        ex   de,hl
9e96: 00        nop
9e97: eb        ex   de,hl
9e98: 00        nop
9e99: eb        ex   de,hl
9e9a: 49        ld   c,c
9e9b: eb        ex   de,hl
9e9c: 4b        ld   c,e
9e9d: eb        ex   de,hl
9e9e: 04        inc  b
9e9f: eb        ex   de,hl
9ea0: 04        inc  b
9ea1: eb        ex   de,hl
9ea2: 62        ld   h,d
9ea3: eb        ex   de,hl
9ea4: 00        nop
9ea5: eb        ex   de,hl
9ea6: 00        nop
9ea7: eb        ex   de,hl
9ea8: 00        nop
9ea9: eb        ex   de,hl
9eaa: 00        nop
9eab: eb        ex   de,hl
9eac: 00        nop
9ead: eb        ex   de,hl
9eae: 4a        ld   c,d
9eaf: eb        ex   de,hl
9eb0: 4c        ld   c,h
9eb1: eb        ex   de,hl
9eb2: 04        inc  b
9eb3: eb        ex   de,hl
9eb4: 04        inc  b
9eb5: eb        ex   de,hl
9eb6: 62        ld   h,d
9eb7: eb        ex   de,hl
9eb8: 34        inc  (hl)
9eb9: eb        ex   de,hl
9eba: 36 eb     ld   (hl),$EB
9ebc: 3e eb     ld   a,$EB
9ebe: 40        ld   b,b
9ebf: eb        ex   de,hl
9ec0: 3e eb     ld   a,$EB
9ec2: 40        ld   b,b
9ec3: eb        ex   de,hl
9ec4: 4d        ld   c,l
9ec5: eb        ex   de,hl
9ec6: 4f        ld   c,a
9ec7: eb        ex   de,hl
9ec8: 63        ld   h,e
9ec9: eb        ex   de,hl
9eca: 65        ld   h,l
9ecb: eb        ex   de,hl
9ecc: 35        dec  (hl)
9ecd: eb        ex   de,hl
9ece: 37        scf
9ecf: eb        ex   de,hl
9ed0: 3f        ccf
9ed1: eb        ex   de,hl
9ed2: 41        ld   b,c
9ed3: eb        ex   de,hl
9ed4: 3f        ccf
9ed5: eb        ex   de,hl
9ed6: 41        ld   b,c
9ed7: eb        ex   de,hl
9ed8: 4e        ld   c,(hl)
9ed9: eb        ex   de,hl
9eda: 50        ld   d,b
9edb: eb        ex   de,hl
9edc: 64        ld   h,h
9edd: eb        ex   de,hl
9ede: 66        ld   h,(hl)
9edf: eb        ex   de,hl
9ee0: 38 eb     jr   c,$9ECD
9ee2: 3a eb 42  ld   a,($42EB)
9ee5: eb        ex   de,hl
9ee6: 44        ld   b,h
9ee7: eb        ex   de,hl
9ee8: 42        ld   b,d
9ee9: eb        ex   de,hl
9eea: 48        ld   c,b
9eeb: eb        ex   de,hl
9eec: 42        ld   b,d
9eed: eb        ex   de,hl
9eee: 48        ld   c,b
9eef: eb        ex   de,hl
9ef0: 48        ld   c,b
9ef1: eb        ex   de,hl
9ef2: 68        ld   l,b
9ef3: eb        ex   de,hl
9ef4: 39        add  hl,sp
9ef5: eb        ex   de,hl
9ef6: 3b        dec  sp
9ef7: eb        ex   de,hl
9ef8: 43        ld   b,e
9ef9: eb        ex   de,hl
9efa: 45        ld   b,l
9efb: eb        ex   de,hl
9efc: 39        add  hl,sp
9efd: eb        ex   de,hl
9efe: 3b        dec  sp
9eff: eb        ex   de,hl
9f00: 39        add  hl,sp
9f01: eb        ex   de,hl
9f02: 3b        dec  sp
9f03: eb        ex   de,hl
9f04: 67        ld   h,a
9f05: eb        ex   de,hl
9f06: 69        ld   l,c
9f07: eb        ex   de,hl
9f08: 02        ld   (bc),a
9f09: 0a        ld   a,(bc)
9f0a: 3c        inc  a
9f0b: eb        ex   de,hl
9f0c: 3d        dec  a
9f0d: eb        ex   de,hl
9f0e: 46        ld   b,(hl)
9f0f: eb        ex   de,hl
9f10: 47        ld   b,a
9f11: eb        ex   de,hl
9f12: 52        ld   d,d
9f13: eb        ex   de,hl
9f14: 54        ld   d,h
9f15: eb        ex   de,hl
9f16: 51        ld   d,c
9f17: eb        ex   de,hl
9f18: 57        ld   d,a
9f19: eb        ex   de,hl
9f1a: 6a        ld   l,d
9f1b: eb        ex   de,hl
9f1c: 6c        ld   l,h
9f1d: eb        ex   de,hl
9f1e: 00        nop
9f1f: eb        ex   de,hl
9f20: 00        nop
9f21: eb        ex   de,hl
9f22: 00        nop
9f23: eb        ex   de,hl
9f24: 00        nop
9f25: eb        ex   de,hl
9f26: 53        ld   d,e
9f27: eb        ex   de,hl
9f28: 55        ld   d,l
9f29: eb        ex   de,hl
9f2a: 56        ld   d,(hl)
9f2b: eb        ex   de,hl
9f2c: 58        ld   e,b
9f2d: eb        ex   de,hl
9f2e: 6b        ld   l,e
9f2f: eb        ex   de,hl
9f30: 6d        ld   l,l
9f31: eb        ex   de,hl
9f32: 04        inc  b
9f33: 06 59     ld   b,$59
9f35: eb        ex   de,hl
9f36: 5a        ld   e,d
9f37: eb        ex   de,hl
9f38: 5c        ld   e,h
9f39: eb        ex   de,hl
9f3a: 05        dec  b
9f3b: eb        ex   de,hl
9f3c: 6a        ld   l,d
9f3d: eb        ex   de,hl
9f3e: 6c        ld   l,h
9f3f: eb        ex   de,hl
9f40: 00        nop
9f41: eb        ex   de,hl
9f42: 5b        ld   e,e
9f43: eb        ex   de,hl
9f44: 5d        ld   e,l
9f45: eb        ex   de,hl
9f46: 05        dec  b
9f47: eb        ex   de,hl
9f48: 6b        ld   l,e
9f49: eb        ex   de,hl
9f4a: 6d        ld   l,l
9f4b: eb        ex   de,hl
9f4c: 00        nop
9f4d: eb        ex   de,hl
9f4e: 5e        ld   e,(hl)
9f4f: eb        ex   de,hl
9f50: 60        ld   h,b
9f51: eb        ex   de,hl
9f52: 6e        ld   l,(hl)
9f53: eb        ex   de,hl
9f54: 6f        ld   l,a
9f55: eb        ex   de,hl
9f56: ff        rst  $38
9f57: eb        ex   de,hl
9f58: 00        nop
9f59: eb        ex   de,hl
9f5a: 5f        ld   e,a
9f5b: eb        ex   de,hl
9f5c: 61        ld   h,c
9f5d: eb        ex   de,hl
9f5e: 31 eb 00  ld   sp,$00EB
9f61: eb        ex   de,hl
9f62: 2e eb     ld   l,$EB
9f64: 01 01 0c  ld   bc,$0C01
9f67: 7b        ld   a,e
9f68: 05        dec  b
9f69: 0b        dec  bc
9f6a: 00        nop
9f6b: e0        ret  po
9f6c: 00        nop
9f6d: e0        ret  po
9f6e: 00        nop
9f6f: e0        ret  po
9f70: 00        nop
9f71: e0        ret  po
9f72: 00        nop
9f73: e0        ret  po
9f74: 00        nop
9f75: e0        ret  po
9f76: 00        nop
9f77: e0        ret  po
9f78: 00        nop
9f79: e0        ret  po
9f7a: e9        jp   (hl)
9f7b: ea d6 ea  jp   pe,$EAD6
9f7e: d8        ret  c
9f7f: ea a8 e8  jp   pe,$E8A8
9f82: fd        db   $fd
9f83: ea ff ea  jp   pe,$EAFF
9f86: f7        rst  $30
9f87: ea f9 ea  jp   pe,$EAF9
9f8a: f1        pop  af
9f8b: ea f3 ea  jp   pe,$EAF3
9f8e: eb        ex   de,hl
9f8f: ea ed ea  jp   pe,$EAED
9f92: d7        rst  $10
9f93: ea d9 ea  jp   pe,$EAD9
9f96: 00        nop
9f97: e0        ret  po
9f98: fe ea     cp   $EA
9f9a: a5        and  l
9f9b: e8        ret  pe
9f9c: f8        ret  m
9f9d: ea fa ea  jp   pe,$EAFA
9fa0: f2 ea f4  jp   p,$F4EA
9fa3: ea ec ea  jp   pe,$EAEC
9fa6: ee ea     xor  $EA
9fa8: da ea dc  jp   c,$DCEA
9fab: ea a9 e8  jp   pe,$E8A9
9fae: a6        and  (hl)
9faf: e8        ret  pe
9fb0: a7        and  a
9fb1: e8        ret  pe
9fb2: fb        ei
9fb3: ea fc ea  jp   pe,$EAFC
9fb6: f5        push af
9fb7: ea f6 ea  jp   pe,$EAF6
9fba: ef        rst  $28
9fbb: ea f0 ea  jp   pe,$EAF0
9fbe: db ea     in   a,($EA)
9fc0: dd        db   $dd
9fc1: ea 00 e0  jp   pe,$E000
9fc4: 00        nop
9fc5: e0        ret  po
9fc6: 00        nop
9fc7: e0        ret  po
9fc8: 00        nop
9fc9: e0        ret  po
9fca: 00        nop
9fcb: e0        ret  po
9fcc: 00        nop
9fcd: e0        ret  po
9fce: 00        nop
9fcf: e0        ret  po
9fd0: 00        nop
9fd1: e0        ret  po
9fd2: e0        ret  po
9fd3: ea de ea  jp   pe,$EADE
9fd6: df        rst  $18
9fd7: ea 06 06  jp   pe,$0606
9fda: 00        nop
9fdb: 6c        ld   l,h
9fdc: 00        nop
9fdd: 6c        ld   l,h
9fde: 00        nop
9fdf: 6c        ld   l,h
9fe0: 57        ld   d,a
9fe1: 6c        ld   l,h
9fe2: 58        ld   e,b
9fe3: 6c        ld   l,h
9fe4: 2f        cpl
9fe5: 6c        ld   l,h
9fe6: 00        nop
9fe7: 6c        ld   l,h
9fe8: 00        nop
9fe9: 6c        ld   l,h
9fea: 55        ld   d,l
9feb: 6c        ld   l,h
9fec: 56        ld   d,(hl)
9fed: 6c        ld   l,h
9fee: 4e        ld   c,(hl)
9fef: 6c        ld   l,h
9ff0: 59        ld   e,c
9ff1: 6c        ld   l,h
9ff2: 00        nop
9ff3: 6c        ld   l,h
9ff4: 55        ld   d,l
9ff5: 6c        ld   l,h
9ff6: 56        ld   d,(hl)
9ff7: 6c        ld   l,h
9ff8: 4e        ld   c,(hl)
9ff9: 6c        ld   l,h
9ffa: 50        ld   d,b
9ffb: 6c        ld   l,h
9ffc: 5a        ld   e,d
9ffd: 6c        ld   l,h
9ffe: 55        ld   d,l
9fff: 6c        ld   l,h
a000: 56        ld   d,(hl)
a001: 6c        ld   l,h
a002: 4e        ld   c,(hl)
a003: 6c        ld   l,h
a004: 50        ld   d,b
a005: 6c        ld   l,h
a006: 52        ld   d,d
a007: 6c        ld   l,h
a008: 5b        ld   e,e
a009: 6c        ld   l,h
a00a: 4c        ld   c,h
a00b: 6c        ld   l,h
a00c: 4e        ld   c,(hl)
a00d: 6c        ld   l,h
a00e: 50        ld   d,b
a00f: 6c        ld   l,h
a010: 52        ld   d,d
a011: 6c        ld   l,h
a012: 54        ld   d,h
a013: 6c        ld   l,h
a014: 33        inc  sp
a015: c6 28     add  a,$28
a017: 6c        ld   l,h
a018: 4f        ld   c,a
a019: 6c        ld   l,h
a01a: 51        ld   d,c
a01b: 6c        ld   l,h
a01c: 53        ld   d,e
a01d: 6c        ld   l,h
a01e: 32 c6 00  ld   ($00C6),a
a021: c0        ret  nz
a022: 06 06     ld   b,$06
a024: 00        nop
a025: 6c        ld   l,h
a026: 11 6c 11  ld   de,$116C
a029: 6c        ld   l,h
a02a: 00        nop
a02b: 6c        ld   l,h
a02c: 00        nop
a02d: 6c        ld   l,h
a02e: 00        nop
a02f: 6c        ld   l,h
a030: 30 6c     jr   nc,$A09E
a032: 33        inc  sp
a033: 6c        ld   l,h
a034: 35        dec  (hl)
a035: 6c        ld   l,h
a036: 37        scf
a037: 6c        ld   l,h
a038: 2f        cpl
a039: 6c        ld   l,h
a03a: 30 6c     jr   nc,$A0A8
a03c: 31 6c 34  ld   sp,$346C
a03f: 6c        ld   l,h
a040: 36 6c     ld   (hl),$6C
a042: 38 6c     jr   c,$A0B0
a044: 31 6c 3d  ld   sp,$3D6C
a047: 6c        ld   l,h
a048: 31 6c 34  ld   sp,$346C
a04b: 6c        ld   l,h
a04c: 39        add  hl,sp
a04d: 6c        ld   l,h
a04e: 3a 6c 31  ld   a,($316C)
a051: 6c        ld   l,h
a052: 3e 6c     ld   a,$6C
a054: 31 c6 00  ld   sp,$00C6
a057: c6 00     add  a,$00
a059: c6 00     add  a,$00
a05b: c6 00     add  a,$00
a05d: c6 2d     add  a,$2D
a05f: 6c        ld   l,h
a060: 00        nop
a061: c6 00     add  a,$00
a063: c6 00     add  a,$00
a065: c6 32     add  a,$32
a067: c6 00     add  a,$00
a069: c6 2c     add  a,$2C
a06b: 6c        ld   l,h
a06c: 05        dec  b
a06d: 01 0a 6c  ld   bc,$6C0A
a070: 0a        ld   a,(bc)
a071: 6c        ld   l,h
a072: 0a        ld   a,(bc)
a073: 6c        ld   l,h
a074: 0a        ld   a,(bc)
a075: 6c        ld   l,h
a076: 3c        inc  a
a077: 6c        ld   l,h
a078: 06 06     ld   b,$06
a07a: 28 6c     jr   z,$A0E8
a07c: 5d        ld   e,l
a07d: 6c        ld   l,h
a07e: 5f        ld   e,a
a07f: 6c        ld   l,h
a080: 63        ld   h,e
a081: 6c        ld   l,h
a082: 00        nop
a083: c6 32     add  a,$32
a085: c6 5c     add  a,$5C
a087: 6c        ld   l,h
a088: 5e        ld   e,(hl)
a089: 6c        ld   l,h
a08a: 60        ld   h,b
a08b: 6c        ld   l,h
a08c: 64        ld   h,h
a08d: 6c        ld   l,h
a08e: 63        ld   h,e
a08f: 6c        ld   l,h
a090: 00        nop
a091: c6 61     add  a,$61
a093: 6c        ld   l,h
a094: 62        ld   h,d
a095: 6c        ld   l,h
a096: 5e        ld   e,(hl)
a097: 6c        ld   l,h
a098: 60        ld   h,b
a099: 6c        ld   l,h
a09a: 64        ld   h,h
a09b: 6c        ld   l,h
a09c: 63        ld   h,e
a09d: 6c        ld   l,h
a09e: 00        nop
a09f: 6c        ld   l,h
a0a0: 61        ld   h,c
a0a1: 6c        ld   l,h
a0a2: 62        ld   h,d
a0a3: 6c        ld   l,h
a0a4: 5e        ld   e,(hl)
a0a5: 6c        ld   l,h
a0a6: 60        ld   h,b
a0a7: 6c        ld   l,h
a0a8: 67        ld   h,a
a0a9: 6c        ld   l,h
a0aa: 00        nop
a0ab: 6c        ld   l,h
a0ac: 00        nop
a0ad: 6c        ld   l,h
a0ae: 61        ld   h,c
a0af: 6c        ld   l,h
a0b0: 62        ld   h,d
a0b1: 6c        ld   l,h
a0b2: 5e        ld   e,(hl)
a0b3: 6c        ld   l,h
a0b4: 68        ld   l,b
a0b5: 6c        ld   l,h
a0b6: 00        nop
a0b7: 6c        ld   l,h
a0b8: 00        nop
a0b9: 6c        ld   l,h
a0ba: 00        nop
a0bb: 6c        ld   l,h
a0bc: 65        ld   h,l
a0bd: 6c        ld   l,h
a0be: 66        ld   h,(hl)
a0bf: 6c        ld   l,h
a0c0: 2f        cpl
a0c1: 6c        ld   l,h
a0c2: 04        inc  b
a0c3: 06 32     ld   b,$32
a0c5: c6 00     add  a,$00
a0c7: c6 47     add  a,$47
a0c9: 6c        ld   l,h
a0ca: 00        nop
a0cb: c6 00     add  a,$00
a0cd: c6 48     add  a,$48
a0cf: 6c        ld   l,h
a0d0: 32 6c 32  ld   ($326C),a
a0d3: 6c        ld   l,h
a0d4: 45        ld   b,l
a0d5: 6c        ld   l,h
a0d6: 46        ld   b,(hl)
a0d7: 6c        ld   l,h
a0d8: 32 6c 49  ld   ($496C),a
a0db: 6c        ld   l,h
a0dc: 32 6c 3f  ld   ($3F6C),a
a0df: 6c        ld   l,h
a0e0: 41        ld   b,c
a0e1: 6c        ld   l,h
a0e2: 43        ld   b,e
a0e3: 6c        ld   l,h
a0e4: 32 6c 4a  ld   ($4A6C),a
a0e7: 6c        ld   l,h
a0e8: 30 6c     jr   nc,$A156
a0ea: 40        ld   b,b
a0eb: 6c        ld   l,h
a0ec: 42        ld   b,d
a0ed: 6c        ld   l,h
a0ee: 44        ld   b,h
a0ef: 6c        ld   l,h
a0f0: 2f        cpl
a0f1: 6c        ld   l,h
a0f2: 30 6c     jr   nc,$A160
a0f4: 02        ld   (bc),a
a0f5: 02        ld   (bc),a
a0f6: 69        ld   l,c
a0f7: 6c        ld   l,h
a0f8: 6b        ld   l,e
a0f9: 6c        ld   l,h
a0fa: 6a        ld   l,d
a0fb: 6c        ld   l,h
a0fc: 6c        ld   l,h
a0fd: 6c        ld   l,h
a0fe: 07        rlca
a0ff: 01 1d 6c  ld   bc,$6C1D
a102: 1d        dec  e
a103: 6c        ld   l,h
a104: 3c        inc  a
a105: 6c        ld   l,h
a106: 0a        ld   a,(bc)
a107: 6c        ld   l,h
a108: 0a        ld   a,(bc)
a109: 6c        ld   l,h
a10a: 0a        ld   a,(bc)
a10b: 6c        ld   l,h
a10c: 0a        ld   a,(bc)
a10d: 6c        ld   l,h
a10e: 0a        ld   a,(bc)
a10f: 03        inc  bc
a110: 16 c4     ld   d,$C4
a112: 10 c4     djnz $A0D8
a114: 2b        dec  hl
a115: c4 15 c4  call nz,$C415
a118: 19        add  hl,de
a119: c4 2c c4  call nz,$C42C
a11c: 19        add  hl,de
a11d: c4 15 c4  call nz,$C415
a120: 17        rla
a121: c4 15 c4  call nz,$C415
a124: 20 c4     jr   nz,$A0EA
a126: 22 c4 20  ld   ($20C4),hl
a129: c4 22 c4  call nz,$C422
a12c: 4d        ld   c,l
a12d: c4 4d c4  call nz,$C44D
a130: 50        ld   d,b
a131: c4 04 c4  call nz,$C404
a134: 04        inc  b
a135: c4 04 c4  call nz,$C404
a138: 04        inc  b
a139: c4 04 c4  call nz,$C404
a13c: 04        inc  b
a13d: c4 04 c4  call nz,$C404
a140: 04        inc  b
a141: c4 52 c4  call nz,$C452
a144: 53        ld   d,e
a145: c4 54 c4  call nz,$C454
a148: 00        nop
a149: c4 00 c4  call nz,$C400
a14c: 09        add  hl,bc
a14d: 06 18     ld   b,$18
a14f: c4 1a c4  call nz,$C41A
a152: 14        inc  d
a153: c4 16 c4  call nz,$C416
a156: 10 c4     djnz $A11C
a158: 2b        dec  hl
a159: c4 19 c4  call nz,$C419
a15c: 1b        dec  de
a15d: c4 15 c4  call nz,$C415
a160: 17        rla
a161: c4 11 c4  call nz,$C411
a164: 2c        inc  l
a165: c4 20 c4  call nz,$C420
a168: 22 c4 24  ld   ($24C4),hl
a16b: c4 22 c4  call nz,$C422
a16e: 1e c4     ld   e,$C4
a170: 24        inc  h
a171: c4 22 c4  call nz,$C422
a174: 20 c4     jr   nz,$A13A
a176: 1e c4     ld   e,$C4
a178: 20 c4     jr   nz,$A13E
a17a: 4d        ld   c,l
a17b: c4 4e c4  call nz,$C44E
a17e: 19        add  hl,de
a17f: c4 51 c4  call nz,$C451
a182: 4f        ld   c,a
a183: c4 50 c4  call nz,$C450
a186: 04        inc  b
a187: c4 04 c4  call nz,$C404
a18a: 4e        ld   c,(hl)
a18b: c4 04 c4  call nz,$C404
a18e: 04        inc  b
a18f: c4 04 c4  call nz,$C404
a192: 04        inc  b
a193: c4 04 c4  call nz,$C404
a196: 04        inc  b
a197: c4 04 c4  call nz,$C404
a19a: 04        inc  b
a19b: c4 04 c4  call nz,$C404
a19e: 04        inc  b
a19f: c4 04 c4  call nz,$C404
a1a2: 04        inc  b
a1a3: c4 04 c4  call nz,$C404
a1a6: 44        ld   b,h
a1a7: c4 46 c4  call nz,$C446
a1aa: 45        ld   b,l
a1ab: c4 47 c4  call nz,$C447
a1ae: 52        ld   d,d
a1af: c4 53 c4  call nz,$C453
a1b2: 00        nop
a1b3: c4 00 c4  call nz,$C400
a1b6: 00        nop
a1b7: c4 00 c4  call nz,$C400
a1ba: 07        rlca
a1bb: 06 00     ld   b,$00
a1bd: c4 18 c4  call nz,$C418
a1c0: 1a        ld   a,(de)
a1c1: c4 14 c4  call nz,$C414
a1c4: 16 c4     ld   d,$C4
a1c6: 10 c4     djnz $A18C
a1c8: 2b        dec  hl
a1c9: c4 19 c4  call nz,$C419
a1cc: 1b        dec  de
a1cd: c4 15 c4  call nz,$C415
a1d0: 17        rla
a1d1: c4 11 c4  call nz,$C411
a1d4: 2c        inc  l
a1d5: c4 1e c4  call nz,$C41E
a1d8: 20 c4     jr   nz,$A19E
a1da: 22 c4 24  ld   ($24C4),hl
a1dd: c4 26 c4  call nz,$C426
a1e0: 1d        dec  e
a1e1: c4 1f c4  call nz,$C41F
a1e4: 21 c4 23  ld   hl,$23C4
a1e7: c4 25 c4  call nz,$C425
a1ea: 27        daa
a1eb: c4 04 c4  call nz,$C404
a1ee: 04        inc  b
a1ef: c4 04 c4  call nz,$C404
a1f2: 04        inc  b
a1f3: c4 04 c4  call nz,$C404
a1f6: 04        inc  b
a1f7: c4 04 c4  call nz,$C404
a1fa: 04        inc  b
a1fb: c4 04 c4  call nz,$C404
a1fe: 04        inc  b
a1ff: c4 04 c4  call nz,$C404
a202: 04        inc  b
a203: c4 04 c4  call nz,$C404
a206: 04        inc  b
a207: c4 04 c4  call nz,$C404
a20a: 04        inc  b
a20b: c4 04 c4  call nz,$C404
a20e: 04        inc  b
a20f: c4 09 07  call nz,$0709
a212: 18 c4     jr   $A1D8
a214: 1a        ld   a,(de)
a215: c4 14 c4  call nz,$C414
a218: 16 c4     ld   d,$C4
a21a: 10 c4     djnz $A1E0
a21c: 12        ld   (de),a
a21d: c4 10 c6  call nz,$C610
a220: 19        add  hl,de
a221: c4 1b c4  call nz,$C41B
a224: 15        dec  d
a225: c4 17 c4  call nz,$C417
a228: 11 c4 13  ld   de,$13C4
a22b: c4 2a c4  call nz,$C42A
a22e: 1c        inc  e
a22f: c4 1e c4  call nz,$C41E
a232: 20 c4     jr   nz,$A1F8
a234: 22 c4 24  ld   ($24C4),hl
a237: c4 26 c4  call nz,$C426
a23a: 28 c4     jr   z,$A200
a23c: 1d        dec  e
a23d: c4 1f c4  call nz,$C41F
a240: 21 c4 23  ld   hl,$23C4
a243: c4 25 c4  call nz,$C425
a246: 27        daa
a247: c4 29 c4  call nz,$C429
a24a: 04        inc  b
a24b: c4 04 c4  call nz,$C404
a24e: 04        inc  b
a24f: c4 04 c4  call nz,$C404
a252: 04        inc  b
a253: c4 04 c4  call nz,$C404
a256: 2d        dec  l
a257: c4 04 c4  call nz,$C404
a25a: 04        inc  b
a25b: c4 04 c4  call nz,$C404
a25e: 04        inc  b
a25f: c4 04 c4  call nz,$C404
a262: 04        inc  b
a263: c4 2e c4  call nz,$C42E
a266: 04        inc  b
a267: c4 04 c4  call nz,$C404
a26a: 04        inc  b
a26b: c4 04 c4  call nz,$C404
a26e: 04        inc  b
a26f: c4 04 c4  call nz,$C404
a272: 2f        cpl
a273: c4 34 c4  call nz,$C434
a276: 35        dec  (hl)
a277: c4 36 c4  call nz,$C436
a27a: 31 c4 30  ld   sp,$30C4
a27d: c4 32 c4  call nz,$C432
a280: 17        rla
a281: c6 43     add  a,$43
a283: c4 42 c4  call nz,$C442
a286: 43        ld   b,e
a287: c4 42 c4  call nz,$C442
a28a: 43        ld   b,e
a28b: c4 33 c4  call nz,$C433
a28e: 12        ld   (de),a
a28f: c6 01     add  a,$01
a291: 05        dec  b
a292: 34        inc  (hl)
a293: c4 35 c4  call nz,$C435
a296: 36 c4     ld   (hl),$C4
a298: 30 c4     jr   nc,$A25E
a29a: 37        scf
a29b: c4 02 11  call nz,$1102
a29e: 04        inc  b
a29f: c4 44 c4  call nz,$C444
a2a2: 46        ld   b,(hl)
a2a3: c4 45 c4  call nz,$C445
a2a6: 47        ld   b,a
a2a7: c4 48 c4  call nz,$C448
a2aa: 49        ld   c,c
a2ab: c4 4b c4  call nz,$C44B
a2ae: 3e c4     ld   a,$C4
a2b0: 40        ld   b,b
a2b1: c4 3e c4  call nz,$C43E
a2b4: 40        ld   b,b
a2b5: c4 3e c4  call nz,$C43E
a2b8: 40        ld   b,b
a2b9: c4 3a c4  call nz,$C43A
a2bc: 3c        inc  a
a2bd: c4 38 c4  call nz,$C438
a2c0: 48        ld   c,b
a2c1: c4 00 c4  call nz,$C400
a2c4: 00        nop
a2c5: c4 00 c4  call nz,$C400
a2c8: 00        nop
a2c9: c4 00 c4  call nz,$C400
a2cc: 4a        ld   c,d
a2cd: c4 4c c4  call nz,$C44C
a2d0: 3f        ccf
a2d1: c4 41 c4  call nz,$C441
a2d4: 3f        ccf
a2d5: c4 41 c4  call nz,$C441
a2d8: 3f        ccf
a2d9: c4 41 c4  call nz,$C441
a2dc: 3b        dec  sp
a2dd: c4 3d c4  call nz,$C43D
a2e0: 39        add  hl,sp
a2e1: c4 07 05  call nz,$0507
a2e4: 18 c4     jr   $A2AA
a2e6: 1a        ld   a,(de)
a2e7: c4 14 c4  call nz,$C414
a2ea: 16 c4     ld   d,$C4
a2ec: 10 c4     djnz $A2B2
a2ee: 19        add  hl,de
a2ef: c4 1b c4  call nz,$C41B
a2f2: 15        dec  d
a2f3: c4 17 c4  call nz,$C417
a2f6: 11 c4 1e  ld   de,$1EC4
a2f9: c4 20 c4  call nz,$C420
a2fc: 22 c4 24  ld   ($24C4),hl
a2ff: c4 26 c4  call nz,$C426
a302: 1f        rra
a303: c4 21 c4  call nz,$C421
a306: 23        inc  hl
a307: c4 25 c4  call nz,$C425
a30a: 27        daa
a30b: c4 04 c4  call nz,$C404
a30e: 04        inc  b
a30f: c4 04 c4  call nz,$C404
a312: 04        inc  b
a313: c4 04 c4  call nz,$C404
a316: 04        inc  b
a317: c4 04 c4  call nz,$C404
a31a: 04        inc  b
a31b: c4 04 c4  call nz,$C404
a31e: 04        inc  b
a31f: c4 04 c4  call nz,$C404
a322: 04        inc  b
a323: c4 04 c4  call nz,$C404
a326: 04        inc  b
a327: c4 04 c4  call nz,$C404
a32a: 06 02     ld   b,$02
a32c: 56        ld   d,(hl)
a32d: c4 58 c4  call nz,$C458
a330: 57        ld   d,a
a331: c4 59 c4  call nz,$C459
a334: 56        ld   d,(hl)
a335: c4 58 c4  call nz,$C458
a338: 57        ld   d,a
a339: c4 59 c4  call nz,$C459
a33c: 56        ld   d,(hl)
a33d: c4 58 c4  call nz,$C458
a340: 57        ld   d,a
a341: c4 59 c4  call nz,$C459
a344: 02        ld   (bc),a
a345: 14        inc  d
a346: b2        or   d
a347: 81        add  a,c
a348: b4        or   h
a349: 81        add  a,c
a34a: b6        or   (hl)
a34b: 81        add  a,c
a34c: b8        cp   b
a34d: 81        add  a,c
a34e: ba        cp   d
a34f: 81        add  a,c
a350: bc        cp   h
a351: 81        add  a,c
a352: be        cp   (hl)
a353: 81        add  a,c
a354: c0        ret  nz
a355: 81        add  a,c
a356: c2 81 c4  jp   nz,$C481
a359: 81        add  a,c
a35a: c2 81 c4  jp   nz,$C481
a35d: 81        add  a,c
a35e: c2 81 c4  jp   nz,$C481
a361: 81        add  a,c
a362: c2 81 c4  jp   nz,$C481
a365: 81        add  a,c
a366: c2 81 c4  jp   nz,$C481
a369: 81        add  a,c
a36a: c2 81 c6  jp   nz,$C681
a36d: 81        add  a,c
a36e: b3        or   e
a36f: 81        add  a,c
a370: b5        or   l
a371: 81        add  a,c
a372: b7        or   a
a373: 81        add  a,c
a374: b9        cp   c
a375: 81        add  a,c
a376: bb        cp   e
a377: 81        add  a,c
a378: bd        cp   l
a379: 81        add  a,c
a37a: bf        cp   a
a37b: 81        add  a,c
a37c: c1        pop  bc
a37d: 81        add  a,c
a37e: c3 81 c5  jp   $C581
a381: 81        add  a,c
a382: c3 81 c5  jp   $C581
a385: 81        add  a,c
a386: c3 81 c5  jp   $C581
a389: 81        add  a,c
a38a: c3 81 c5  jp   $C581
a38d: 81        add  a,c
a38e: c3 81 c5  jp   $C581
a391: 81        add  a,c
a392: c3 81 c7  jp   $C781
a395: 81        add  a,c
a396: 0c        inc  c
a397: 02        ld   (bc),a
a398: 00        nop
a399: 6c        ld   l,h
a39a: 71        ld   (hl),c
a39b: 6c        ld   l,h
a39c: 00        nop
a39d: 6c        ld   l,h
a39e: 71        ld   (hl),c
a39f: 6c        ld   l,h
a3a0: 00        nop
a3a1: 6c        ld   l,h
a3a2: 71        ld   (hl),c
a3a3: 6c        ld   l,h
a3a4: 00        nop
a3a5: 6c        ld   l,h
a3a6: 71        ld   (hl),c
a3a7: 6c        ld   l,h
a3a8: 00        nop
a3a9: 6c        ld   l,h
a3aa: 71        ld   (hl),c
a3ab: 6c        ld   l,h
a3ac: 74        ld   (hl),h
a3ad: 6c        ld   l,h
a3ae: 72        ld   (hl),d
a3af: 6c        ld   l,h
a3b0: 00        nop
a3b1: 6c        ld   l,h
a3b2: 71        ld   (hl),c
a3b3: 6c        ld   l,h
a3b4: 00        nop
a3b5: 6c        ld   l,h
a3b6: 71        ld   (hl),c
a3b7: 6c        ld   l,h
a3b8: 00        nop
a3b9: 6c        ld   l,h
a3ba: 71        ld   (hl),c
a3bb: 6c        ld   l,h
a3bc: 75        ld   (hl),l
a3bd: 6c        ld   l,h
a3be: 76        halt
a3bf: 6c        ld   l,h
a3c0: 00        nop
a3c1: 6c        ld   l,h
a3c2: 71        ld   (hl),c
a3c3: 6c        ld   l,h
a3c4: 00        nop
a3c5: 6c        ld   l,h
a3c6: 73        ld   (hl),e
a3c7: 6c        ld   l,h
a3c8: 05        dec  b
a3c9: 02        ld   (bc),a
a3ca: 00        nop
a3cb: 6c        ld   l,h
a3cc: 71        ld   (hl),c
a3cd: 6c        ld   l,h
a3ce: 00        nop
a3cf: 6c        ld   l,h
a3d0: 71        ld   (hl),c
a3d1: 6c        ld   l,h
a3d2: 75        ld   (hl),l
a3d3: 6c        ld   l,h
a3d4: 76        halt
a3d5: 6c        ld   l,h
a3d6: 00        nop
a3d7: 6c        ld   l,h
a3d8: 71        ld   (hl),c
a3d9: 6c        ld   l,h
a3da: 00        nop
a3db: 6c        ld   l,h
a3dc: 73        ld   (hl),e
a3dd: 6c        ld   l,h
a3de: 06 02     ld   b,$02
a3e0: 00        nop
a3e1: 6c        ld   l,h
a3e2: 71        ld   (hl),c
a3e3: 6c        ld   l,h
a3e4: 00        nop
a3e5: 6c        ld   l,h
a3e6: 71        ld   (hl),c
a3e7: 6c        ld   l,h
a3e8: 00        nop
a3e9: 6c        ld   l,h
a3ea: 71        ld   (hl),c
a3eb: 6c        ld   l,h
a3ec: 74        ld   (hl),h
a3ed: 6c        ld   l,h
a3ee: 72        ld   (hl),d
a3ef: 6c        ld   l,h
a3f0: 00        nop
a3f1: 6c        ld   l,h
a3f2: 71        ld   (hl),c
a3f3: 6c        ld   l,h
a3f4: 00        nop
a3f5: 6c        ld   l,h
a3f6: 71        ld   (hl),c
a3f7: 6c        ld   l,h
a3f8: 01 02 6f  ld   bc,$6F02
a3fb: 6c        ld   l,h
a3fc: 70        ld   (hl),b
a3fd: 6c        ld   l,h
a3fe: 01 02 6d  ld   bc,$6D02
a401: 6c        ld   l,h
a402: 6e        ld   l,(hl)
a403: 6c        ld   l,h
a404: 04        inc  b
a405: 09        add  hl,bc
a406: 00        nop
a407: c4 00 c4  call nz,$C400
a40a: 30 c6     jr   nc,$A3D2
a40c: 00        nop
a40d: c4 00 c4  call nz,$C400
a410: c1        pop  bc
a411: c5        push bc
a412: c2 c5 ca  jp   nz,$CAC5
a415: c5        push bc
a416: cc c5 b5  call z,$B5C5
a419: c5        push bc
a41a: b7        or   a
a41b: c5        push bc
a41c: b9        cp   c
a41d: c5        push bc
a41e: bb        cp   e
a41f: c5        push bc
a420: bd        cp   l
a421: c5        push bc
a422: bf        cp   a
a423: c5        push bc
a424: c3 c5 cb  jp   $CBC5
a427: c5        push bc
a428: 01 c4 b6  ld   bc,$B6C4
a42b: c5        push bc
a42c: b8        cp   b
a42d: c5        push bc
a42e: ba        cp   d
a42f: c5        push bc
a430: bc        cp   h
a431: c5        push bc
a432: be        cp   (hl)
a433: c5        push bc
a434: c0        ret  nz
a435: c5        push bc
a436: c5        push bc
a437: c5        push bc
a438: dd        db   $dd
a439: c5        push bc
a43a: de c5     sbc  a,$C5
a43c: 00        nop
a43d: c4 00 c4  call nz,$C400
a440: 00        nop
a441: c4 c8 c5  call nz,$C5C8
a444: c9        ret
a445: c5        push bc
a446: c4 c5 c6  call nz,$C6C5
a449: c5        push bc
a44a: cd c5 df  call $DFC5
a44d: c5        push bc
a44e: 03        inc  bc
a44f: 0d        dec  c
a450: 00        nop
a451: c4 00 c4  call nz,$C400
a454: 00        nop
a455: c4 00 c4  call nz,$C400
a458: 00        nop
a459: c4 c1 c5  call nz,$C5C1
a45c: c2 c5 c7  jp   nz,$C7C5
a45f: c5        push bc
a460: e0        ret  po
a461: c5        push bc
a462: e1        pop  hl
a463: c5        push bc
a464: e2 c5 e3  jp   po,$E3C5
a467: c5        push bc
a468: e3        ex   (sp),hl
a469: c5        push bc
a46a: b5        or   l
a46b: c5        push bc
a46c: b7        or   a
a46d: c5        push bc
a46e: b9        cp   c
a46f: c5        push bc
a470: bb        cp   e
a471: c5        push bc
a472: bd        cp   l
a473: c5        push bc
a474: bf        cp   a
a475: c5        push bc
a476: c3 c5 d0  jp   $D0C5
a479: c5        push bc
a47a: d1        pop  de
a47b: c5        push bc
a47c: e6 c5     and  $C5
a47e: d1        pop  de
a47f: c5        push bc
a480: e6 c5     and  $C5
a482: d1        pop  de
a483: c5        push bc
a484: b6        or   (hl)
a485: c5        push bc
a486: b8        cp   b
a487: c5        push bc
a488: ba        cp   d
a489: c5        push bc
a48a: bc        cp   h
a48b: c5        push bc
a48c: be        cp   (hl)
a48d: c5        push bc
a48e: c0        ret  nz
a48f: c5        push bc
a490: cf        rst  $08
a491: c5        push bc
a492: e4 c5 e5  call po,$E5C5
a495: c5        push bc
a496: e4 c5 e5  call po,$E5C5
a499: c5        push bc
a49a: e4 c5 e5  call po,$E5C5
a49d: c5        push bc
a49e: 03        inc  bc
a49f: 0b        dec  bc
a4a0: 00        nop
a4a1: c4 00 c4  call nz,$C400
a4a4: d2 c5 ce  jp   nc,$CEC5
a4a7: c5        push bc
a4a8: d0        ret  nc
a4a9: c5        push bc
a4aa: d1        pop  de
a4ab: c5        push bc
a4ac: e6 c5     and  $C5
a4ae: d1        pop  de
a4af: c5        push bc
a4b0: e5        push hl
a4b1: c5        push bc
a4b2: e4 c5 d1  call po,$D1C5
a4b5: c5        push bc
a4b6: b5        or   l
a4b7: c5        push bc
a4b8: b7        or   a
a4b9: c5        push bc
a4ba: d3 c5     out  ($C5),a
a4bc: d4 c5 e4  call nc,$E4C5
a4bf: c5        push bc
a4c0: e5        push hl
a4c1: c5        push bc
a4c2: e4 c5 e5  call po,$E5C5
a4c5: c5        push bc
a4c6: e6 c5     and  $C5
a4c8: e4 c5 d1  call po,$D1C5
a4cb: c5        push bc
a4cc: b6        or   (hl)
a4cd: c5        push bc
a4ce: b8        cp   b
a4cf: c5        push bc
a4d0: ba        cp   d
a4d1: c5        push bc
a4d2: bc        cp   h
a4d3: c5        push bc
a4d4: be        cp   (hl)
a4d5: c5        push bc
a4d6: c0        ret  nz
a4d7: c5        push bc
a4d8: c5        push bc
a4d9: c5        push bc
a4da: e6 c5     and  $C5
a4dc: e7        rst  $20
a4dd: c5        push bc
a4de: e6 c5     and  $C5
a4e0: e4 c5 04  call po,$04C5
a4e3: 06 d5     ld   b,$D5
a4e5: c5        push bc
a4e6: d6 c5     sub  $C5
a4e8: d7        rst  $10
a4e9: c5        push bc
a4ea: d8        ret  c
a4eb: c5        push bc
a4ec: d9        exx
a4ed: c5        push bc
a4ee: db c5     in   a,($C5)
a4f0: 00        nop
a4f1: c4 00 c4  call nz,$C400
a4f4: 00        nop
a4f5: c4 00 c4  call nz,$C400
a4f8: da c5 dc  jp   c,$DCC5
a4fb: c5        push bc
a4fc: 00        nop
a4fd: c4 00 c4  call nz,$C400
a500: b5        or   l
a501: c5        push bc
a502: b7        or   a
a503: c5        push bc
a504: b9        cp   c
a505: c5        push bc
a506: bb        cp   e
a507: c5        push bc
a508: 00        nop
a509: c4 00 c4  call nz,$C400
a50c: b6        or   (hl)
a50d: c5        push bc
a50e: b8        cp   b
a50f: c5        push bc
a510: ba        cp   d
a511: c5        push bc
a512: bc        cp   h
a513: c5        push bc
a514: 05        dec  b
a515: 01 20 80  ld   bc,$8020
a518: ca 81 cb  jp   z,$CB81
a51b: 81        add  a,c
a51c: cc 81 cd  call z,$CD81
a51f: 81        add  a,c
a520: 08        ex   af,af'
a521: 03        inc  bc
a522: 1e a8     ld   e,$A8
a524: 10 a8     djnz $A4CE
a526: aa        xor  d
a527: a8        xor  b
a528: 1f        rra
a529: a8        xor  b
a52a: 11 a8 ab  ld   de,$ABA8
a52d: a8        xor  b
a52e: 22 a8 aa  ld   ($AAA8),hl
a531: a8        xor  b
a532: ae        xor  (hl)
a533: a8        xor  b
a534: 23        inc  hl
a535: a8        xor  b
a536: ab        xor  e
a537: a8        xor  b
a538: af        xor  a
a539: a8        xor  b
a53a: ac        xor  h
a53b: a8        xor  b
a53c: ae        xor  (hl)
a53d: a8        xor  b
a53e: b0        or   b
a53f: a8        xor  b
a540: ad        xor  l
a541: a8        xor  b
a542: af        xor  a
a543: a8        xor  b
a544: b1        or   c
a545: a8        xor  b
a546: b2        or   d
a547: a8        xor  b
a548: b4        or   h
a549: a8        xor  b
a54a: b6        or   (hl)
a54b: a8        xor  b
a54c: b3        or   e
a54d: a8        xor  b
a54e: b5        or   l
a54f: a8        xor  b
a550: b7        or   a
a551: a8        xor  b
a552: 08        ex   af,af'
a553: 03        inc  bc
a554: b8        cp   b
a555: a8        xor  b
a556: ba        cp   d
a557: a8        xor  b
a558: bc        cp   h
a559: a8        xor  b
a55a: b9        cp   c
a55b: a8        xor  b
a55c: bb        cp   e
a55d: a8        xor  b
a55e: bd        cp   l
a55f: a8        xor  b
a560: be        cp   (hl)
a561: a8        xor  b
a562: c0        ret  nz
a563: a8        xor  b
a564: c2 a8 bf  jp   nz,$BFA8
a567: a8        xor  b
a568: c1        pop  bc
a569: a8        xor  b
a56a: c3 a8 c4  jp   $C4A8
a56d: a8        xor  b
a56e: c6 a8     add  a,$A8
a570: c8        ret  z
a571: a8        xor  b
a572: c5        push bc
a573: a8        xor  b
a574: c7        rst  $00
a575: a8        xor  b
a576: c9        ret
a577: a8        xor  b
a578: ca a8 cc  jp   z,$CCA8
a57b: a8        xor  b
a57c: ce a8     adc  a,$A8
a57e: cb a8     res  5,b
a580: cd a8 cf  call $CFA8
a583: a8        xor  b
a584: 04        inc  b
a585: 03        inc  bc
a586: d0        ret  nc
a587: a8        xor  b
a588: d2 a8 bc  jp   nc,$BCA8
a58b: a8        xor  b
a58c: d1        pop  de
a58d: a8        xor  b
a58e: d3 a8     out  ($A8),a
a590: bd        cp   l
a591: a8        xor  b
a592: 22 a8 d4  ld   ($D4A8),hl
a595: a8        xor  b
a596: d6 a8     sub  $A8
a598: 23        inc  hl
a599: a8        xor  b
a59a: d5        push de
a59b: a8        xor  b
a59c: d7        rst  $10
a59d: a8        xor  b
a59e: 03        inc  bc
a59f: 09        add  hl,bc
a5a0: d0        ret  nc
a5a1: 81        add  a,c
a5a2: d2 81 d4  jp   nc,$D481
a5a5: 81        add  a,c
a5a6: d6 81     sub  $81
a5a8: d8        ret  c
a5a9: 81        add  a,c
a5aa: da 81 d4  jp   c,$D481
a5ad: 81        add  a,c
a5ae: d6 81     sub  $81
a5b0: dc 81 d1  call c,$D181
a5b3: 81        add  a,c
a5b4: d3 81     out  ($81),a
a5b6: d5        push de
a5b7: 81        add  a,c
a5b8: d7        rst  $10
a5b9: 81        add  a,c
a5ba: d9        exx
a5bb: 81        add  a,c
a5bc: db 81     in   a,($81)
a5be: d5        push de
a5bf: 81        add  a,c
a5c0: d7        rst  $10
a5c1: 81        add  a,c
a5c2: df        rst  $18
a5c3: 81        add  a,c
a5c4: e0        ret  po
a5c5: 81        add  a,c
a5c6: e1        pop  hl
a5c7: 81        add  a,c
a5c8: e2 81 e3  jp   po,$E381
a5cb: 81        add  a,c
a5cc: e2 81 e3  jp   po,$E381
a5cf: 81        add  a,c
a5d0: e2 81 e3  jp   po,$E381
a5d3: 81        add  a,c
a5d4: e4 81 02  call po,$0281
a5d7: 01 e5 81  ld   bc,$81E5
a5da: e6 81     and  $81
a5dc: 16 02     ld   d,$02
a5de: 00        nop
a5df: 81        add  a,c
a5e0: 00        nop
a5e1: 81        add  a,c
a5e2: e7        rst  $20
a5e3: 81        add  a,c
a5e4: e9        jp   (hl)
a5e5: 81        add  a,c
a5e6: e8        ret  pe
a5e7: 81        add  a,c
a5e8: ea 81 f5  jp   pe,$F581
a5eb: 81        add  a,c
a5ec: f6 81     or   $81
a5ee: fd        db   $fd
a5ef: 81        add  a,c
a5f0: ff        rst  $38
a5f1: 81        add  a,c
a5f2: fe 81     cp   $81
a5f4: 00        nop
a5f5: 82        add  a,d
a5f6: fd        db   $fd
a5f7: 81        add  a,c
a5f8: ff        rst  $38
a5f9: 81        add  a,c
a5fa: fe 81     cp   $81
a5fc: 00        nop
a5fd: 82        add  a,d
a5fe: 01 82 03  ld   bc,$0382
a601: 82        add  a,d
a602: 02        ld   (bc),a
a603: 82        add  a,d
a604: 04        inc  b
a605: 82        add  a,d
a606: 0f        rrca
a607: 82        add  a,d
a608: 11 82 10  ld   de,$1082
a60b: 82        add  a,d
a60c: 12        ld   (de),a
a60d: 82        add  a,d
a60e: 15        dec  d
a60f: 82        add  a,d
a610: 17        rla
a611: 82        add  a,d
a612: 16 82     ld   d,$82
a614: 18 82     jr   $A598
a616: 15        dec  d
a617: 82        add  a,d
a618: 17        rla
a619: 82        add  a,d
a61a: 16 82     ld   d,$82
a61c: 18 82     jr   $A5A0
a61e: 15        dec  d
a61f: 82        add  a,d
a620: 17        rla
a621: 82        add  a,d
a622: 16 82     ld   d,$82
a624: 18 82     jr   $A5A8
a626: 15        dec  d
a627: 82        add  a,d
a628: 17        rla
a629: 82        add  a,d
a62a: 19        add  hl,de
a62b: 82        add  a,d
a62c: 1b        dec  de
a62d: 82        add  a,d
a62e: 1a        ld   a,(de)
a62f: 82        add  a,d
a630: 1c        inc  e
a631: 82        add  a,d
a632: 1d        dec  e
a633: 82        add  a,d
a634: 1e 82     ld   e,$82
a636: 03        inc  bc
a637: 09        add  hl,bc
a638: eb        ex   de,hl
a639: 81        add  a,c
a63a: ed        db   $ed
a63b: 81        add  a,c
a63c: ef        rst  $28
a63d: 81        add  a,c
a63e: f1        pop  af
a63f: 81        add  a,c
a640: ef        rst  $28
a641: 81        add  a,c
a642: f1        pop  af
a643: 81        add  a,c
a644: ef        rst  $28
a645: 81        add  a,c
a646: f1        pop  af
a647: 81        add  a,c
a648: f3        di
a649: 81        add  a,c
a64a: ec 81 ee  call pe,$EE81
a64d: 81        add  a,c
a64e: f0        ret  p
a64f: 81        add  a,c
a650: f2 81 f0  jp   p,$F081
a653: 81        add  a,c
a654: f2 81 f0  jp   p,$F081
a657: 81        add  a,c
a658: f2 81 f4  jp   p,$F481
a65b: 81        add  a,c
a65c: f7        rst  $30
a65d: 81        add  a,c
a65e: f8        ret  m
a65f: 81        add  a,c
a660: f9        ld   sp,hl
a661: 81        add  a,c
a662: fa 81 f9  jp   m,$F981
a665: 81        add  a,c
a666: fa 81 f9  jp   m,$F981
a669: 81        add  a,c
a66a: fa 81 fb  jp   m,$FB81
a66d: 81        add  a,c
a66e: 02        ld   (bc),a
a66f: 01 fc 81  ld   bc,$81FC
a672: 29        add  hl,hl
a673: 82        add  a,d
a674: 06 09     ld   b,$09
a676: 05        dec  b
a677: 82        add  a,d
a678: 07        rlca
a679: 82        add  a,d
a67a: 09        add  hl,bc
a67b: 82        add  a,d
a67c: 0b        dec  bc
a67d: 82        add  a,d
a67e: 09        add  hl,bc
a67f: 82        add  a,d
a680: 0b        dec  bc
a681: 82        add  a,d
a682: 09        add  hl,bc
a683: 82        add  a,d
a684: 0b        dec  bc
a685: 82        add  a,d
a686: 0d        dec  c
a687: 82        add  a,d
a688: 06 82     ld   b,$82
a68a: 08        ex   af,af'
a68b: 82        add  a,d
a68c: 0a        ld   a,(bc)
a68d: 82        add  a,d
a68e: 0c        inc  c
a68f: 82        add  a,d
a690: 0a        ld   a,(bc)
a691: 82        add  a,d
a692: 0c        inc  c
a693: 82        add  a,d
a694: 0a        ld   a,(bc)
a695: 82        add  a,d
a696: 0c        inc  c
a697: 82        add  a,d
a698: 0e 82     ld   c,$82
a69a: 13        inc  de
a69b: 82        add  a,d
a69c: f8        ret  m
a69d: 81        add  a,c
a69e: fa 81 f8  jp   m,$F881
a6a1: 81        add  a,c
a6a2: fa 81 f8  jp   m,$F881
a6a5: 81        add  a,c
a6a6: fa 81 f8  jp   m,$F881
a6a9: 81        add  a,c
a6aa: 14        inc  d
a6ab: 82        add  a,d
a6ac: 00        nop
a6ad: 81        add  a,c
a6ae: 2a 82 2c  ld   hl,($2C82)
a6b1: 82        add  a,d
a6b2: 2e 82     ld   l,$82
a6b4: 30 82     jr   nc,$A638
a6b6: 2e 82     ld   l,$82
a6b8: 30 82     jr   nc,$A63C
a6ba: 2e 82     ld   l,$82
a6bc: 32 82 00  ld   ($0082),a
a6bf: 81        add  a,c
a6c0: 2b        dec  hl
a6c1: 82        add  a,d
a6c2: 2d        dec  l
a6c3: 82        add  a,d
a6c4: 2f        cpl
a6c5: 82        add  a,d
a6c6: 31 82 2f  ld   sp,$2F82
a6c9: 82        add  a,d
a6ca: 31 82 2f  ld   sp,$2F82
a6cd: 82        add  a,d
a6ce: 33        inc  sp
a6cf: 82        add  a,d
a6d0: 00        nop
a6d1: 81        add  a,c
a6d2: 34        inc  (hl)
a6d3: 82        add  a,d
a6d4: 35        dec  (hl)
a6d5: 82        add  a,d
a6d6: 36 82     ld   (hl),$82
a6d8: 37        scf
a6d9: 82        add  a,d
a6da: 36 82     ld   (hl),$82
a6dc: 37        scf
a6dd: 82        add  a,d
a6de: 36 82     ld   (hl),$82
a6e0: 38 82     jr   c,$A664
a6e2: 03        inc  bc
a6e3: 0a        ld   a,(bc)
a6e4: 07        rlca
a6e5: 82        add  a,d
a6e6: 09        add  hl,bc
a6e7: 82        add  a,d
a6e8: 07        rlca
a6e9: 82        add  a,d
a6ea: 09        add  hl,bc
a6eb: 82        add  a,d
a6ec: 07        rlca
a6ed: 82        add  a,d
a6ee: 09        add  hl,bc
a6ef: 82        add  a,d
a6f0: 07        rlca
a6f1: 82        add  a,d
a6f2: 09        add  hl,bc
a6f3: 82        add  a,d
a6f4: 1f        rra
a6f5: 82        add  a,d
a6f6: 21 82 08  ld   hl,$0882
a6f9: 82        add  a,d
a6fa: 0a        ld   a,(bc)
a6fb: 82        add  a,d
a6fc: 08        ex   af,af'
a6fd: 82        add  a,d
a6fe: 0a        ld   a,(bc)
a6ff: 82        add  a,d
a700: 08        ex   af,af'
a701: 82        add  a,d
a702: 0a        ld   a,(bc)
a703: 82        add  a,d
a704: 08        ex   af,af'
a705: 82        add  a,d
a706: 0a        ld   a,(bc)
a707: 82        add  a,d
a708: 20 82     jr   nz,$A68C
a70a: 22 82 f8  ld   ($F882),hl
a70d: 81        add  a,c
a70e: fa 81 f8  jp   m,$F881
a711: 81        add  a,c
a712: fa 81 f8  jp   m,$F881
a715: 81        add  a,c
a716: fa 81 f8  jp   m,$F881
a719: 81        add  a,c
a71a: fa 81 23  jp   m,$2381
a71d: 82        add  a,d
a71e: 25        dec  h
a71f: 82        add  a,d
a720: 03        inc  bc
a721: 02        ld   (bc),a
a722: 24        inc  h
a723: 82        add  a,d
a724: 26 82     ld   h,$82
a726: 28 80     jr   z,$A6A8
a728: 27        daa
a729: 82        add  a,d
a72a: 29        add  hl,hl
a72b: 80        add  a,b
a72c: 28 82     jr   z,$A6B0
a72e: 01 01 39  ld   bc,$3901
a731: 82        add  a,d
a732: 05        dec  b
a733: 06 d8     ld   b,$D8
a735: e8        ret  pe
a736: da e8 da  jp   c,$DAE8
a739: e8        ret  pe
a73a: da e8 e2  jp   c,$E2E8
a73d: e8        ret  pe
a73e: da e8 d9  jp   c,$D9E8
a741: e8        ret  pe
a742: db e8     in   a,($E8)
a744: db e8     in   a,($E8)
a746: db e8     in   a,($E8)
a748: db e8     in   a,($E8)
a74a: db e8     in   a,($E8)
a74c: dc e8 de  call c,$DEE8
a74f: e8        ret  pe
a750: de e8     sbc  a,$E8
a752: de e8     sbc  a,$E8
a754: de e8     sbc  a,$E8
a756: de e8     sbc  a,$E8
a758: dd        db   $dd
a759: e8        ret  pe
a75a: df        rst  $18
a75b: e8        ret  pe
a75c: df        rst  $18
a75d: e8        ret  pe
a75e: df        rst  $18
a75f: e8        ret  pe
a760: df        rst  $18
a761: e8        ret  pe
a762: df        rst  $18
a763: e8        ret  pe
a764: e0        ret  po
a765: e8        ret  pe
a766: e1        pop  hl
a767: e8        ret  pe
a768: e1        pop  hl
a769: e8        ret  pe
a76a: e1        pop  hl
a76b: e8        ret  pe
a76c: e3        ex   (sp),hl
a76d: e8        ret  pe
a76e: e1        pop  hl
a76f: e8        ret  pe
a770: 05        dec  b
a771: 0c        inc  c
a772: f1        pop  af
a773: e8        ret  pe
a774: f3        di
a775: e8        ret  pe
a776: f3        di
a777: e8        ret  pe
a778: f3        di
a779: e8        ret  pe
a77a: f3        di
a77b: e8        ret  pe
a77c: f5        push af
a77d: e8        ret  pe
a77e: 04        inc  b
a77f: e0        ret  po
a780: 04        inc  b
a781: e0        ret  po
a782: 04        inc  b
a783: e0        ret  po
a784: 04        inc  b
a785: e0        ret  po
a786: 04        inc  b
a787: e0        ret  po
a788: f7        rst  $30
a789: e8        ret  pe
a78a: da e8 da  jp   c,$DAE8
a78d: e8        ret  pe
a78e: da e8 da  jp   c,$DAE8
a791: e8        ret  pe
a792: da e8 da  jp   c,$DAE8
a795: e8        ret  pe
a796: da e8 da  jp   c,$DAE8
a799: e8        ret  pe
a79a: da e8 da  jp   c,$DAE8
a79d: e8        ret  pe
a79e: da e8 f8  jp   c,$F8E8
a7a1: e8        ret  pe
a7a2: e4 e8 e5  call po,$E5E8
a7a5: e8        ret  pe
a7a6: e7        rst  $20
a7a7: e8        ret  pe
a7a8: e9        jp   (hl)
a7a9: e8        ret  pe
a7aa: ee e8     xor  $E8
a7ac: e4 e8 04  call po,$04E8
a7af: e0        ret  po
a7b0: 04        inc  b
a7b1: e0        ret  po
a7b2: 04        inc  b
a7b3: e0        ret  po
a7b4: 04        inc  b
a7b5: e0        ret  po
a7b6: 04        inc  b
a7b7: e0        ret  po
a7b8: f7        rst  $30
a7b9: e8        ret  pe
a7ba: e4 e8 e6  call po,$E6E8
a7bd: e8        ret  pe
a7be: e8        ret  pe
a7bf: e8        ret  pe
a7c0: ea e8 ef  jp   pe,$EFE8
a7c3: e8        ret  pe
a7c4: e4 e8 04  call po,$04E8
a7c7: e0        ret  po
a7c8: 04        inc  b
a7c9: e0        ret  po
a7ca: 04        inc  b
a7cb: e0        ret  po
a7cc: 04        inc  b
a7cd: e0        ret  po
a7ce: 04        inc  b
a7cf: e0        ret  po
a7d0: f7        rst  $30
a7d1: e8        ret  pe
a7d2: e4 e8 eb  call po,$EBE8
a7d5: e8        ret  pe
a7d6: ec e8 ed  call pe,$EDE8
a7d9: e8        ret  pe
a7da: f0        ret  p
a7db: e8        ret  pe
a7dc: e4 e8 04  call po,$04E8
a7df: e0        ret  po
a7e0: 04        inc  b
a7e1: e0        ret  po
a7e2: 04        inc  b
a7e3: e0        ret  po
a7e4: 04        inc  b
a7e5: e0        ret  po
a7e6: 04        inc  b
a7e7: e0        ret  po
a7e8: f7        rst  $30
a7e9: e8        ret  pe
a7ea: 02        ld   (bc),a
a7eb: 0c        inc  c
a7ec: e1        pop  hl
a7ed: e8        ret  pe
a7ee: e1        pop  hl
a7ef: e8        ret  pe
a7f0: e1        pop  hl
a7f1: e8        ret  pe
a7f2: e1        pop  hl
a7f3: e8        ret  pe
a7f4: e1        pop  hl
a7f5: e8        ret  pe
a7f6: e1        pop  hl
a7f7: e8        ret  pe
a7f8: e1        pop  hl
a7f9: e8        ret  pe
a7fa: e1        pop  hl
a7fb: e8        ret  pe
a7fc: e1        pop  hl
a7fd: e8        ret  pe
a7fe: e1        pop  hl
a7ff: e8        ret  pe
a800: e1        pop  hl
a801: e8        ret  pe
a802: f9        ld   sp,hl
a803: e8        ret  pe
a804: f2 e8 f4  jp   p,$F4E8
a807: e8        ret  pe
a808: f4 e8 f4  call p,$F4E8
a80b: e8        ret  pe
a80c: f4 e8 f6  call p,$F6E8
a80f: e8        ret  pe
a810: 04        inc  b
a811: e0        ret  po
a812: 04        inc  b
a813: e0        ret  po
a814: 04        inc  b
a815: e0        ret  po
a816: 04        inc  b
a817: e0        ret  po
a818: 04        inc  b
a819: e0        ret  po
a81a: f7        rst  $30
a81b: e8        ret  pe
a81c: 06 08     ld   b,$08
a81e: 03        inc  bc
a81f: 70        ld   (hl),b
a820: 02        ld   (bc),a
a821: 79        ld   a,c
a822: 04        inc  b
a823: 79        ld   a,c
a824: 22 79 03  ld   ($0379),hl
a827: 70        ld   (hl),b
a828: 03        inc  bc
a829: 70        ld   (hl),b
a82a: 03        inc  bc
a82b: 70        ld   (hl),b
a82c: 03        inc  bc
a82d: 70        ld   (hl),b
a82e: 03        inc  bc
a82f: 70        ld   (hl),b
a830: 03        inc  bc
a831: 79        ld   a,c
a832: 05        dec  b
a833: 79        ld   a,c
a834: 22 79 0a  ld   ($0A79),hl
a837: 79        ld   a,c
a838: 0c        inc  c
a839: 79        ld   a,c
a83a: 0e 79     ld   c,$79
a83c: 03        inc  bc
a83d: 70        ld   (hl),b
a83e: fe 78     cp   $78
a840: 00        nop
a841: 79        ld   a,c
a842: 06 79     ld   b,$79
a844: 22 79 0b  ld   ($0B79),hl
a847: 79        ld   a,c
a848: 0d        dec  c
a849: 79        ld   a,c
a84a: 0f        rrca
a84b: 79        ld   a,c
a84c: 23        inc  hl
a84d: 79        ld   a,c
a84e: ff        rst  $38
a84f: 78        ld   a,b
a850: 01 79 07  ld   bc,$0779
a853: 79        ld   a,c
a854: 22 79 03  ld   ($0379),hl
a857: 70        ld   (hl),b
a858: 10 79     djnz $A8D3
a85a: 12        ld   (de),a
a85b: 79        ld   a,c
a85c: 24        inc  h
a85d: 79        ld   a,c
a85e: fa 78 fc  jp   m,$FC78
a861: 78        ld   a,b
a862: 08        ex   af,af'
a863: 79        ld   a,c
a864: 21 79 14  ld   hl,$1479
a867: 79        ld   a,c
a868: 11 79 13  ld   de,$1379
a86b: 79        ld   a,c
a86c: 25        dec  h
a86d: 79        ld   a,c
a86e: fb        ei
a86f: 78        ld   a,b
a870: fd        db   $fd
a871: 78        ld   a,b
a872: 09        add  hl,bc
a873: 79        ld   a,c
a874: 1e 79     ld   e,$79
a876: 15        dec  d
a877: 79        ld   a,c
a878: 16 79     ld   d,$79
a87a: 18 79     jr   $A8F5
a87c: 03        inc  bc
a87d: 70        ld   (hl),b
a87e: 03        inc  bc
a87f: 05        dec  b
a880: 1f        rra
a881: 79        ld   a,c
a882: 20 79     jr   nz,$A8FD
a884: 17        rla
a885: 79        ld   a,c
a886: 19        add  hl,de
a887: 79        ld   a,c
a888: 03        inc  bc
a889: 70        ld   (hl),b
a88a: 22 79 03  ld   ($0379),hl
a88d: 70        ld   (hl),b
a88e: 1a        ld   a,(de)
a88f: 79        ld   a,c
a890: 1b        dec  de
a891: 79        ld   a,c
a892: 23        inc  hl
a893: 79        ld   a,c
a894: 22 79 03  ld   ($0379),hl
a897: 70        ld   (hl),b
a898: 1c        inc  e
a899: 79        ld   a,c
a89a: 1d        dec  e
a89b: 79        ld   a,c
a89c: 03        inc  bc
a89d: 70        ld   (hl),b
a89e: 01 05 23  ld   bc,$2305
a8a1: 79        ld   a,c
a8a2: 23        inc  hl
a8a3: 79        ld   a,c
a8a4: 23        inc  hl
a8a5: 79        ld   a,c
a8a6: 23        inc  hl
a8a7: 79        ld   a,c
a8a8: 2d        dec  l
a8a9: e9        jp   (hl)
a8aa: 08        ex   af,af'
a8ab: 05        dec  b
a8ac: 26 e9     ld   h,$E9
a8ae: 28 e9     jr   z,$A899
a8b0: 28 e9     jr   z,$A89B
a8b2: 28 e9     jr   z,$A89D
a8b4: 2c        inc  l
a8b5: e9        jp   (hl)
a8b6: 27        daa
a8b7: e9        jp   (hl)
a8b8: 29        add  hl,hl
a8b9: e9        jp   (hl)
a8ba: 29        add  hl,hl
a8bb: e9        jp   (hl)
a8bc: 29        add  hl,hl
a8bd: e9        jp   (hl)
a8be: f7        rst  $30
a8bf: e8        ret  pe
a8c0: 27        daa
a8c1: e9        jp   (hl)
a8c2: 29        add  hl,hl
a8c3: e9        jp   (hl)
a8c4: 2a e9 29  ld   hl,($29E9)
a8c7: e9        jp   (hl)
a8c8: f7        rst  $30
a8c9: e8        ret  pe
a8ca: 27        daa
a8cb: e9        jp   (hl)
a8cc: 29        add  hl,hl
a8cd: e9        jp   (hl)
a8ce: 29        add  hl,hl
a8cf: e9        jp   (hl)
a8d0: 29        add  hl,hl
a8d1: e9        jp   (hl)
a8d2: f7        rst  $30
a8d3: e8        ret  pe
a8d4: 27        daa
a8d5: e9        jp   (hl)
a8d6: 29        add  hl,hl
a8d7: e9        jp   (hl)
a8d8: 29        add  hl,hl
a8d9: e9        jp   (hl)
a8da: 2b        dec  hl
a8db: e9        jp   (hl)
a8dc: f7        rst  $30
a8dd: e8        ret  pe
a8de: 27        daa
a8df: e9        jp   (hl)
a8e0: 29        add  hl,hl
a8e1: e9        jp   (hl)
a8e2: 29        add  hl,hl
a8e3: e9        jp   (hl)
a8e4: 29        add  hl,hl
a8e5: e9        jp   (hl)
a8e6: f7        rst  $30
a8e7: e8        ret  pe
a8e8: 27        daa
a8e9: e9        jp   (hl)
a8ea: 29        add  hl,hl
a8eb: e9        jp   (hl)
a8ec: 29        add  hl,hl
a8ed: e9        jp   (hl)
a8ee: 29        add  hl,hl
a8ef: e9        jp   (hl)
a8f0: f7        rst  $30
a8f1: e8        ret  pe
a8f2: 27        daa
a8f3: e9        jp   (hl)
a8f4: 29        add  hl,hl
a8f5: e9        jp   (hl)
a8f6: 29        add  hl,hl
a8f7: e9        jp   (hl)
a8f8: 29        add  hl,hl
a8f9: e9        jp   (hl)
a8fa: f7        rst  $30
a8fb: e8        ret  pe
a8fc: 03        inc  bc
a8fd: 02        ld   (bc),a
a8fe: 03        inc  bc
a8ff: 70        ld   (hl),b
a900: 0c        inc  c
a901: 7b        ld   a,e
a902: 0c        inc  c
a903: 7b        ld   a,e
a904: 03        inc  bc
a905: 70        ld   (hl),b
a906: 03        inc  bc
a907: 70        ld   (hl),b
a908: 0c        inc  c
a909: 7b        ld   a,e
a90a: 03        inc  bc
a90b: 10 e8     djnz $A8F5
a90d: c5        push bc
a90e: ea c5 f1  jp   pe,$F1C5
a911: c5        push bc
a912: fa c5 eb  jp   m,$EBC5
a915: c5        push bc
a916: eb        ex   de,hl
a917: c5        push bc
a918: eb        ex   de,hl
a919: c5        push bc
a91a: f1        pop  af
a91b: c5        push bc
a91c: fa c5 fa  jp   m,$FAC5
a91f: c5        push bc
a920: eb        ex   de,hl
a921: c5        push bc
a922: fa c5 f1  jp   m,$F1C5
a925: c5        push bc
a926: f1        pop  af
a927: c5        push bc
a928: fa c5 f4  jp   m,$F4C5
a92b: c5        push bc
a92c: e9        jp   (hl)
a92d: c5        push bc
a92e: eb        ex   de,hl
a92f: c5        push bc
a930: eb        ex   de,hl
a931: c5        push bc
a932: eb        ex   de,hl
a933: c5        push bc
a934: eb        ex   de,hl
a935: c5        push bc
a936: eb        ex   de,hl
a937: c5        push bc
a938: eb        ex   de,hl
a939: c5        push bc
a93a: eb        ex   de,hl
a93b: c5        push bc
a93c: eb        ex   de,hl
a93d: c5        push bc
a93e: eb        ex   de,hl
a93f: c5        push bc
a940: eb        ex   de,hl
a941: c5        push bc
a942: eb        ex   de,hl
a943: c5        push bc
a944: eb        ex   de,hl
a945: c5        push bc
a946: eb        ex   de,hl
a947: c5        push bc
a948: eb        ex   de,hl
a949: c5        push bc
a94a: f5        push af
a94b: c5        push bc
a94c: ec c5 fb  call pe,$FBC5
a94f: c5        push bc
a950: eb        ex   de,hl
a951: c5        push bc
a952: eb        ex   de,hl
a953: c5        push bc
a954: eb        ex   de,hl
a955: c5        push bc
a956: eb        ex   de,hl
a957: c5        push bc
a958: eb        ex   de,hl
a959: c5        push bc
a95a: eb        ex   de,hl
a95b: c5        push bc
a95c: eb        ex   de,hl
a95d: c5        push bc
a95e: eb        ex   de,hl
a95f: c5        push bc
a960: eb        ex   de,hl
a961: c5        push bc
a962: eb        ex   de,hl
a963: c5        push bc
a964: eb        ex   de,hl
a965: c5        push bc
a966: eb        ex   de,hl
a967: c5        push bc
a968: eb        ex   de,hl
a969: c5        push bc
a96a: f6 c5     or   $C5
a96c: 03        inc  bc
a96d: 10 ed     djnz $A95C
a96f: c5        push bc
a970: fc c5 eb  call m,$EBC5
a973: c5        push bc
a974: eb        ex   de,hl
a975: c5        push bc
a976: eb        ex   de,hl
a977: c5        push bc
a978: eb        ex   de,hl
a979: c5        push bc
a97a: eb        ex   de,hl
a97b: c5        push bc
a97c: eb        ex   de,hl
a97d: c5        push bc
a97e: eb        ex   de,hl
a97f: c5        push bc
a980: eb        ex   de,hl
a981: c5        push bc
a982: eb        ex   de,hl
a983: c5        push bc
a984: eb        ex   de,hl
a985: c5        push bc
a986: eb        ex   de,hl
a987: c5        push bc
a988: eb        ex   de,hl
a989: c5        push bc
a98a: eb        ex   de,hl
a98b: c5        push bc
a98c: f7        rst  $30
a98d: c5        push bc
a98e: ee c5     xor  $C5
a990: f2 c5 fd  jp   p,$FDC5
a993: c5        push bc
a994: fd        db   $fd
a995: c5        push bc
a996: fd        db   $fd
a997: c5        push bc
a998: fd        db   $fd
a999: c5        push bc
a99a: fd        db   $fd
a99b: c5        push bc
a99c: fd        db   $fd
a99d: c5        push bc
a99e: fd        db   $fd
a99f: c5        push bc
a9a0: fd        db   $fd
a9a1: c5        push bc
a9a2: fd        db   $fd
a9a3: c5        push bc
a9a4: fd        db   $fd
a9a5: c5        push bc
a9a6: fd        db   $fd
a9a7: c5        push bc
a9a8: fd        db   $fd
a9a9: c5        push bc
a9aa: fd        db   $fd
a9ab: c5        push bc
a9ac: f8        ret  m
a9ad: c5        push bc
a9ae: ef        rst  $28
a9af: c5        push bc
a9b0: f0        ret  p
a9b1: c5        push bc
a9b2: f0        ret  p
a9b3: c5        push bc
a9b4: f0        ret  p
a9b5: c5        push bc
a9b6: f0        ret  p
a9b7: c5        push bc
a9b8: f0        ret  p
a9b9: c5        push bc
a9ba: f0        ret  p
a9bb: c5        push bc
a9bc: f0        ret  p
a9bd: c5        push bc
a9be: f0        ret  p
a9bf: c5        push bc
a9c0: f0        ret  p
a9c1: c5        push bc
a9c2: f0        ret  p
a9c3: c5        push bc
a9c4: f0        ret  p
a9c5: c5        push bc
a9c6: f0        ret  p
a9c7: c5        push bc
a9c8: f0        ret  p
a9c9: c5        push bc
a9ca: f3        di
a9cb: c5        push bc
a9cc: f9        ld   sp,hl
a9cd: c5        push bc
a9ce: 01 01 fe  ld   bc,$FE01
a9d1: c5        push bc
a9d2: 02        ld   (bc),a
a9d3: 01 9f 6c  ld   bc,$6C9F
a9d6: a0        and  b
a9d7: 6c        ld   l,h
a9d8: 08        ex   af,af'
a9d9: 03        inc  bc
a9da: 00        nop
a9db: 6c        ld   l,h
a9dc: 00        nop
a9dd: 6c        ld   l,h
a9de: b7        or   a
a9df: 6c        ld   l,h
a9e0: 00        nop
a9e1: 6c        ld   l,h
a9e2: 00        nop
a9e3: 6c        ld   l,h
a9e4: b7        or   a
a9e5: 6c        ld   l,h
a9e6: 00        nop
a9e7: 6c        ld   l,h
a9e8: bc        cp   h
a9e9: 6c        ld   l,h
a9ea: b8        cp   b
a9eb: 6c        ld   l,h
a9ec: 00        nop
a9ed: 6c        ld   l,h
a9ee: bd        cp   l
a9ef: 6c        ld   l,h
a9f0: b9        cp   c
a9f1: 6c        ld   l,h
a9f2: 00        nop
a9f3: 6c        ld   l,h
a9f4: ba        cp   d
a9f5: 6c        ld   l,h
a9f6: 0a        ld   a,(bc)
a9f7: 6c        ld   l,h
a9f8: 00        nop
a9f9: 6c        ld   l,h
a9fa: bb        cp   e
a9fb: 6c        ld   l,h
a9fc: 0a        ld   a,(bc)
a9fd: 6c        ld   l,h
a9fe: be        cp   (hl)
a9ff: 6c        ld   l,h
aa00: b8        cp   b
aa01: 6c        ld   l,h
aa02: 0a        ld   a,(bc)
aa03: 6c        ld   l,h
aa04: bf        cp   a
aa05: 6c        ld   l,h
aa06: b9        cp   c
aa07: 6c        ld   l,h
aa08: 0a        ld   a,(bc)
aa09: 6c        ld   l,h
aa0a: 02        ld   (bc),a
aa0b: 01 ac 6c  ld   bc,$6CAC
aa0e: ad        xor  l
aa0f: 6c        ld   l,h
aa10: 06 03     ld   b,$03
aa12: d9        exx
aa13: 6c        ld   l,h
aa14: db 6c     in   a,($6C)
aa16: 0a        ld   a,(bc)
aa17: 6c        ld   l,h
aa18: da 6c dc  jp   c,$DC6C
aa1b: 6c        ld   l,h
aa1c: 0a        ld   a,(bc)
aa1d: 6c        ld   l,h
aa1e: 00        nop
aa1f: 6c        ld   l,h
aa20: dd 6c     ld   ixl,ixh
aa22: 0a        ld   a,(bc)
aa23: 6c        ld   l,h
aa24: 00        nop
aa25: 6c        ld   l,h
aa26: de 6c     sbc  a,$6C
aa28: 0a        ld   a,(bc)
aa29: 6c        ld   l,h
aa2a: 00        nop
aa2b: 6c        ld   l,h
aa2c: df        rst  $18
aa2d: 6c        ld   l,h
aa2e: e1        pop  hl
aa2f: 6c        ld   l,h
aa30: 00        nop
aa31: 6c        ld   l,h
aa32: e0        ret  po
aa33: 6c        ld   l,h
aa34: e2 6c 03  jp   po,$036C
aa37: 03        inc  bc
aa38: ce 6c     adc  a,$6C
aa3a: d0        ret  nc
aa3b: 6c        ld   l,h
aa3c: d2 6c cf  jp   nc,$CF6C
aa3f: 6c        ld   l,h
aa40: d1        pop  de
aa41: 6c        ld   l,h
aa42: d3 6c     out  ($6C),a
aa44: d4 6c d5  call nc,$D56C
aa47: 6c        ld   l,h
aa48: d6 6c     sub  $6C
aa4a: 0b        dec  bc
aa4b: 02        ld   (bc),a
aa4c: 60        ld   h,b
aa4d: c5        push bc
aa4e: 61        ld   h,c
aa4f: c5        push bc
aa50: 59        ld   e,c
aa51: c5        push bc
aa52: 5b        ld   e,e
aa53: c5        push bc
aa54: 5a        ld   e,d
aa55: c5        push bc
aa56: 5c        ld   e,h
aa57: c5        push bc
aa58: 5f        ld   e,a
aa59: c5        push bc
aa5a: 00        nop
aa5b: c0        ret  nz
aa5c: 00        nop
aa5d: c0        ret  nz
aa5e: 00        nop
aa5f: c0        ret  nz
aa60: 41        ld   b,c
aa61: c5        push bc
aa62: 43        ld   b,e
aa63: c5        push bc
aa64: 42        ld   b,d
aa65: c5        push bc
aa66: 44        ld   b,h
aa67: c5        push bc
aa68: 00        nop
aa69: c0        ret  nz
aa6a: 00        nop
aa6b: c0        ret  nz
aa6c: 64        ld   h,h
aa6d: c5        push bc
aa6e: 66        ld   h,(hl)
aa6f: c5        push bc
aa70: 65        ld   h,l
aa71: c5        push bc
aa72: 67        ld   h,a
aa73: c5        push bc
aa74: 68        ld   l,b
aa75: c5        push bc
aa76: 69        ld   l,c
aa77: c5        push bc
aa78: 06 04     ld   b,$04
aa7a: 5d        ld   e,l
aa7b: c5        push bc
aa7c: 62        ld   h,d
aa7d: c5        push bc
aa7e: 00        nop
aa7f: c0        ret  nz
aa80: 00        nop
aa81: c0        ret  nz
aa82: 5e        ld   e,(hl)
aa83: c5        push bc
aa84: 63        ld   h,e
aa85: c5        push bc
aa86: 00        nop
aa87: c0        ret  nz
aa88: 00        nop
aa89: c0        ret  nz
aa8a: 4b        ld   c,e
aa8b: c5        push bc
aa8c: 4d        ld   c,l
aa8d: c5        push bc
aa8e: 4f        ld   c,a
aa8f: c5        push bc
aa90: 51        ld   d,c
aa91: c5        push bc
aa92: 4c        ld   c,h
aa93: c5        push bc
aa94: 4e        ld   c,(hl)
aa95: c5        push bc
aa96: 50        ld   d,b
aa97: c5        push bc
aa98: 52        ld   d,d
aa99: c5        push bc
aa9a: 45        ld   b,l
aa9b: c5        push bc
aa9c: 47        ld   b,a
aa9d: c5        push bc
aa9e: 49        ld   c,c
aa9f: c5        push bc
aaa0: 00        nop
aaa1: c0        ret  nz
aaa2: 46        ld   b,(hl)
aaa3: c5        push bc
aaa4: 48        ld   c,b
aaa5: c5        push bc
aaa6: 4a        ld   c,d
aaa7: c5        push bc
aaa8: 00        nop
aaa9: c0        ret  nz
aaaa: 03        inc  bc
aaab: 03        inc  bc
aaac: ee e8     xor  $E8
aaae: 2e e9     ld   l,$E9
aab0: 2e e9     ld   l,$E9
aab2: ef        rst  $28
aab3: e8        ret  pe
aab4: 2f        cpl
aab5: e9        jp   (hl)
aab6: 2f        cpl
aab7: e9        jp   (hl)
aab8: f0        ret  p
aab9: e8        ret  pe
aaba: 2e e9     ld   l,$E9
aabc: 2e e9     ld   l,$E9
aabe: 03        inc  bc
aabf: 03        inc  bc
aac0: 30 e9     jr   nc,$AAAB
aac2: 30 e9     jr   nc,$AAAD
aac4: 30 e9     jr   nc,$AAAF
aac6: 30 e9     jr   nc,$AAB1
aac8: 31 e9 33  ld   sp,$33E9
aacb: e9        jp   (hl)
aacc: 30 e9     jr   nc,$AAB7
aace: 30 e9     jr   nc,$AAB9
aad0: 30 e9     jr   nc,$AABB
aad2: 06 02     ld   b,$02
aad4: 39        add  hl,sp
aad5: e9        jp   (hl)
aad6: 3b        dec  sp
aad7: e9        jp   (hl)
aad8: 3a e9 3c  ld   a,($3CE9)
aadb: e9        jp   (hl)
aadc: 41        ld   b,c
aadd: e9        jp   (hl)
aade: 43        ld   b,e
aadf: e9        jp   (hl)
aae0: 42        ld   b,d
aae1: e9        jp   (hl)
aae2: 44        ld   b,h
aae3: e9        jp   (hl)
aae4: 3d        dec  a
aae5: e9        jp   (hl)
aae6: 3f        ccf
aae7: e9        jp   (hl)
aae8: 3e e9     ld   a,$E9
aaea: 40        ld   b,b
aaeb: e9        jp   (hl)
aaec: 01 0c 38  ld   bc,$380C
aaef: e9        jp   (hl)
aaf0: 38 e9     jr   c,$AADB
aaf2: 38 e9     jr   c,$AADD
aaf4: 38 e9     jr   c,$AADF
aaf6: 38 e9     jr   c,$AAE1
aaf8: 38 e9     jr   c,$AAE3
aafa: 38 e9     jr   c,$AAE5
aafc: 38 e9     jr   c,$AAE7
aafe: 36 e9     ld   (hl),$E9
ab00: 37        scf
ab01: e9        jp   (hl)
ab02: 34        inc  (hl)
ab03: e9        jp   (hl)
ab04: 35        dec  (hl)
ab05: e9        jp   (hl)
ab06: 0e 02     ld   c,$02
ab08: 50        ld   d,b
ab09: e9        jp   (hl)
ab0a: 52        ld   d,d
ab0b: e9        jp   (hl)
ab0c: 48        ld   c,b
ab0d: e9        jp   (hl)
ab0e: 4a        ld   c,d
ab0f: e9        jp   (hl)
ab10: 49        ld   c,c
ab11: e9        jp   (hl)
ab12: 4b        ld   c,e
ab13: e9        jp   (hl)
ab14: 45        ld   b,l
ab15: e9        jp   (hl)
ab16: 54        ld   d,h
ab17: e9        jp   (hl)
ab18: 46        ld   b,(hl)
ab19: e9        jp   (hl)
ab1a: 55        ld   d,l
ab1b: e9        jp   (hl)
ab1c: 46        ld   b,(hl)
ab1d: e9        jp   (hl)
ab1e: 55        ld   d,l
ab1f: e9        jp   (hl)
ab20: 46        ld   b,(hl)
ab21: e9        jp   (hl)
ab22: 55        ld   d,l
ab23: e9        jp   (hl)
ab24: 46        ld   b,(hl)
ab25: e9        jp   (hl)
ab26: 55        ld   d,l
ab27: e9        jp   (hl)
ab28: 46        ld   b,(hl)
ab29: e9        jp   (hl)
ab2a: 55        ld   d,l
ab2b: e9        jp   (hl)
ab2c: 46        ld   b,(hl)
ab2d: e9        jp   (hl)
ab2e: 55        ld   d,l
ab2f: e9        jp   (hl)
ab30: 47        ld   b,a
ab31: e9        jp   (hl)
ab32: 55        ld   d,l
ab33: e9        jp   (hl)
ab34: 4c        ld   c,h
ab35: e9        jp   (hl)
ab36: 4e        ld   c,(hl)
ab37: e9        jp   (hl)
ab38: 4d        ld   c,l
ab39: e9        jp   (hl)
ab3a: 4f        ld   c,a
ab3b: e9        jp   (hl)
ab3c: 51        ld   d,c
ab3d: e9        jp   (hl)
ab3e: 53        ld   d,e
ab3f: e9        jp   (hl)
ab40: 06 06     ld   b,$06
ab42: f3        di
ab43: c7        rst  $00
ab44: f5        push af
ab45: c7        rst  $00
ab46: e5        push hl
ab47: c7        rst  $00
ab48: e7        rst  $20
ab49: c7        rst  $00
ab4a: 00        nop
ab4b: c0        ret  nz
ab4c: bd        cp   l
ab4d: c7        rst  $00
ab4e: f4 c7 f6  call p,$F6C7
ab51: c7        rst  $00
ab52: e6 c7     and  $C7
ab54: e8        ret  pe
ab55: c7        rst  $00
ab56: ed        db   $ed
ab57: c7        rst  $00
ab58: be        cp   (hl)
ab59: c7        rst  $00
ab5a: ef        rst  $28
ab5b: c7        rst  $00
ab5c: f1        pop  af
ab5d: c7        rst  $00
ab5e: f9        ld   sp,hl
ab5f: c7        rst  $00
ab60: fb        ei
ab61: c7        rst  $00
ab62: ee c7     xor  $C7
ab64: bf        cp   a
ab65: c7        rst  $00
ab66: f0        ret  p
ab67: c7        rst  $00
ab68: f2 c7 ea  jp   p,$EAC7
ab6b: c7        rst  $00
ab6c: ec c7 00  call pe,$00C7
ab6f: c0        ret  nz
ab70: c0        ret  nz
ab71: c7        rst  $00
ab72: 00        nop
ab73: c0        ret  nz
ab74: f7        rst  $30
ab75: c7        rst  $00
ab76: f9        ld   sp,hl
ab77: c7        rst  $00
ab78: 00        nop
ab79: c0        ret  nz
ab7a: 00        nop
ab7b: c0        ret  nz
ab7c: 00        nop
ab7d: c0        ret  nz
ab7e: 00        nop
ab7f: c0        ret  nz
ab80: f8        ret  m
ab81: c7        rst  $00
ab82: fa c7 00  jp   m,$00C7
ab85: c0        ret  nz
ab86: 00        nop
ab87: c0        ret  nz
ab88: 00        nop
ab89: c0        ret  nz
ab8a: 07        rlca
ab8b: 04        inc  b
ab8c: 00        nop
ab8d: c0        ret  nz
ab8e: 00        nop
ab8f: c0        ret  nz
ab90: 00        nop
ab91: c0        ret  nz
ab92: a7        and  a
ab93: c7        rst  $00
ab94: 00        nop
ab95: c0        ret  nz
ab96: 00        nop
ab97: c0        ret  nz
ab98: 00        nop
ab99: c0        ret  nz
ab9a: a8        xor  b
ab9b: c7        rst  $00
ab9c: 00        nop
ab9d: c0        ret  nz
ab9e: 00        nop
ab9f: c0        ret  nz
aba0: aa        xor  d
aba1: c7        rst  $00
aba2: a9        xor  c
aba3: c7        rst  $00
aba4: 00        nop
aba5: c0        ret  nz
aba6: 00        nop
aba7: c0        ret  nz
aba8: ab        xor  e
aba9: c7        rst  $00
abaa: b8        cp   b
abab: c7        rst  $00
abac: 00        nop
abad: c0        ret  nz
abae: ac        xor  h
abaf: c7        rst  $00
abb0: ae        xor  (hl)
abb1: c7        rst  $00
abb2: b9        cp   c
abb3: c7        rst  $00
abb4: 00        nop
abb5: c0        ret  nz
abb6: ad        xor  l
abb7: c7        rst  $00
abb8: af        xor  a
abb9: c7        rst  $00
abba: b9        cp   c
abbb: c7        rst  $00
abbc: b0        or   b
abbd: c7        rst  $00
abbe: b2        or   d
abbf: c7        rst  $00
abc0: b9        cp   c
abc1: c7        rst  $00
abc2: cb c7     set  0,a
abc4: 09        add  hl,bc
abc5: 07        rlca
abc6: 00        nop
abc7: c0        ret  nz
abc8: 00        nop
abc9: c0        ret  nz
abca: b4        or   h
abcb: c7        rst  $00
abcc: b1        or   c
abcd: c7        rst  $00
abce: b3        or   e
abcf: c7        rst  $00
abd0: cc c7 cd  call z,$CDC7
abd3: c7        rst  $00
abd4: 00        nop
abd5: c0        ret  nz
abd6: 00        nop
abd7: c0        ret  nz
abd8: b5        or   l
abd9: c7        rst  $00
abda: cb c7     set  0,a
abdc: cd c7 cc  call $CCC7
abdf: c7        rst  $00
abe0: ce c7     adc  a,$C7
abe2: 00        nop
abe3: c0        ret  nz
abe4: b6        or   (hl)
abe5: c7        rst  $00
abe6: b7        or   a
abe7: c7        rst  $00
abe8: cc c7 ce  call z,$CEC7
abeb: c7        rst  $00
abec: d9        exx
abed: c7        rst  $00
abee: db c7     in   a,($C7)
abf0: ba        cp   d
abf1: c7        rst  $00
abf2: bc        cp   h
abf3: c7        rst  $00
abf4: b9        cp   c
abf5: c7        rst  $00
abf6: d9        exx
abf7: c7        rst  $00
abf8: db c7     in   a,($C7)
abfa: da c7 dc  jp   c,$DCC7
abfd: c7        rst  $00
abfe: bb        cp   e
abff: c7        rst  $00
ac00: d9        exx
ac01: c7        rst  $00
ac02: db c7     in   a,($C7)
ac04: da c7 dc  jp   c,$DCC7
ac07: c7        rst  $00
ac08: da c7 dc  jp   c,$DCC7
ac0b: c7        rst  $00
ac0c: c3 c7 da  jp   $DAC7
ac0f: c7        rst  $00
ac10: dc c7 da  call c,$DAC7
ac13: c7        rst  $00
ac14: dc c7 da  call c,$DAC7
ac17: c7        rst  $00
ac18: dc c7 c1  call c,$C1C7
ac1b: c7        rst  $00
ac1c: d5        push de
ac1d: c7        rst  $00
ac1e: d7        rst  $10
ac1f: c7        rst  $00
ac20: d5        push de
ac21: c7        rst  $00
ac22: d7        rst  $10
ac23: c7        rst  $00
ac24: d5        push de
ac25: c7        rst  $00
ac26: d7        rst  $10
ac27: c7        rst  $00
ac28: c2 c7 d6  jp   nz,$D6C7
ac2b: c7        rst  $00
ac2c: d8        ret  c
ac2d: c7        rst  $00
ac2e: dd        db   $dd
ac2f: c7        rst  $00
ac30: df        rst  $18
ac31: c7        rst  $00
ac32: dd        db   $dd
ac33: c7        rst  $00
ac34: df        rst  $18
ac35: c7        rst  $00
ac36: c4 c7 c5  call nz,$C5C7
ac39: c7        rst  $00
ac3a: c7        rst  $00
ac3b: c7        rst  $00
ac3c: de c7     sbc  a,$C7
ac3e: e0        ret  po
ac3f: c7        rst  $00
ac40: de c7     sbc  a,$C7
ac42: e0        ret  po
ac43: c7        rst  $00
ac44: 03        inc  bc
ac45: 06 c6     ld   b,$C6
ac47: c7        rst  $00
ac48: c8        ret  z
ac49: c7        rst  $00
ac4a: de c7     sbc  a,$C7
ac4c: e1        pop  hl
ac4d: c7        rst  $00
ac4e: e3        ex   (sp),hl
ac4f: c7        rst  $00
ac50: e1        pop  hl
ac51: c7        rst  $00
ac52: 00        nop
ac53: c0        ret  nz
ac54: c6 c7     add  a,$C7
ac56: c9        ret
ac57: c7        rst  $00
ac58: e2 c7 e4  jp   po,$E4C7
ac5b: c7        rst  $00
ac5c: e2 c7 00  jp   po,$00C7
ac5f: c0        ret  nz
ac60: 00        nop
ac61: c0        ret  nz
ac62: ca c7 c8  jp   z,$C8C7
ac65: c7        rst  $00
ac66: e4 c7 e3  call po,$E3C7
ac69: c7        rst  $00
ac6a: 05        dec  b
ac6b: 03        inc  bc
ac6c: c6 c7     add  a,$C7
ac6e: cf        rst  $08
ac6f: c7        rst  $00
ac70: e4 c7 00  call po,$00C7
ac73: c0        ret  nz
ac74: d0        ret  nc
ac75: c7        rst  $00
ac76: e4 c7 00  call po,$00C7
ac79: c0        ret  nz
ac7a: d1        pop  de
ac7b: c7        rst  $00
ac7c: d2 c7 00  jp   nc,$00C7
ac7f: c0        ret  nz
ac80: 00        nop
ac81: c0        ret  nz
ac82: d3 c7     out  ($C7),a
ac84: 00        nop
ac85: c0        ret  nz
ac86: 00        nop
ac87: c0        ret  nz
ac88: d4 c7 04  call nc,$04C7
ac8b: 05        dec  b
ac8c: 00        nop
ac8d: d0        ret  nc
ac8e: 00        nop
ac8f: d0        ret  nc
ac90: 00        nop
ac91: d0        ret  nc
ac92: d2 d2 d3  jp   nc,$D3D2
ac95: d2 00 d0  jp   nc,$D000
ac98: 00        nop
ac99: d0        ret  nc
ac9a: c0        ret  nz
ac9b: d2 c2 d2  jp   nc,$D2C2
ac9e: d4 d2 00  call nc,$00D2
aca1: d0        ret  nc
aca2: bf        cp   a
aca3: d2 c1 d2  jp   nc,$D2C1
aca6: c3 d2 26  jp   $26D2
aca9: d3 a7     out  ($A7),a
acab: d2 a9 d2  jp   nc,$D2A9
acae: c4 d2 c6  call nz,$C6D2
acb1: d2 27 d3  jp   nc,$D327
acb4: 04        inc  b
acb5: 0e 16     ld   c,$16
acb7: d3 01     out  ($01),a
acb9: d0        ret  nc
acba: 01 d0 01  ld   bc,$01D0
acbd: d0        ret  nc
acbe: 60        ld   h,b
acbf: d2 62 d2  jp   nc,$D262
acc2: 78        ld   a,b
acc3: d2 7a d2  jp   nc,$D27A
acc6: 90        sub  b
acc7: d2 92 d2  jp   nc,$D292
acca: a8        xor  b
accb: d2 aa d2  jp   nc,$D2AA
acce: c5        push bc
accf: d2 c7 d2  jp   nc,$D2C7
acd2: 17        rla
acd3: d3 01     out  ($01),a
acd5: d0        ret  nc
acd6: 5d        ld   e,l
acd7: d2 5e d2  jp   nc,$D25E
acda: 61        ld   h,c
acdb: d2 63 d2  jp   nc,$D263
acde: 79        ld   a,c
acdf: d2 7b d2  jp   nc,$D27B
ace2: 91        sub  c
ace3: d2 93 d2  jp   nc,$D293
ace6: ab        xor  e
ace7: d2 ad d2  jp   nc,$D2AD
acea: c8        ret  z
aceb: d2 ca d2  jp   nc,$D2CA
acee: 42        ld   b,d
acef: d2 44 d2  jp   nc,$D244
acf2: 47        ld   b,a
acf3: d2 49 d2  jp   nc,$D249
acf6: 64        ld   h,h
acf7: d2 66 d2  jp   nc,$D266
acfa: 7c        ld   a,h
acfb: d2 7e d2  jp   nc,$D27E
acfe: 94        sub  h
acff: d2 96 d2  jp   nc,$D296
ad02: ac        xor  h
ad03: d2 ae d2  jp   nc,$D2AE
ad06: c9        ret
ad07: d2 cb d2  jp   nc,$D2CB
ad0a: 43        ld   b,e
ad0b: d2 45 d2  jp   nc,$D245
ad0e: 48        ld   c,b
ad0f: d2 4a d2  jp   nc,$D24A
ad12: 65        ld   h,l
ad13: d2 67 d2  jp   nc,$D267
ad16: 7d        ld   a,l
ad17: d2 7f d2  jp   nc,$D27F
ad1a: 95        sub  l
ad1b: d2 97 d2  jp   nc,$D297
ad1e: af        xor  a
ad1f: d2 b1 d2  jp   nc,$D2B1
ad22: c8        ret  z
ad23: d2 ca d2  jp   nc,$D2CA
ad26: 04        inc  b
ad27: 0f        rrca
ad28: 3a d2 3c  ld   a,($3CD2)
ad2b: d2 4b d2  jp   nc,$D24B
ad2e: 4d        ld   c,l
ad2f: d2 57 d2  jp   nc,$D257
ad32: 68        ld   l,b
ad33: d2 6a d2  jp   nc,$D26A
ad36: 80        add  a,b
ad37: d2 82 d2  jp   nc,$D282
ad3a: 98        sbc  a,b
ad3b: d2 9a d2  jp   nc,$D29A
ad3e: b0        or   b
ad3f: d2 b2 d2  jp   nc,$D2B2
ad42: c9        ret
ad43: d2 d5 d2  jp   nc,$D2D5
ad46: 3b        dec  sp
ad47: d2 3d d2  jp   nc,$D23D
ad4a: 4c        ld   c,h
ad4b: d2 4e d2  jp   nc,$D24E
ad4e: 58        ld   e,b
ad4f: d2 69 d2  jp   nc,$D269
ad52: 6b        ld   l,e
ad53: d2 81 d2  jp   nc,$D281
ad56: 83        add  a,e
ad57: d2 99 d2  jp   nc,$D299
ad5a: 9b        sbc  a,e
ad5b: d2 b3 d2  jp   nc,$D2B3
ad5e: b5        or   l
ad5f: d2 c8 d2  jp   nc,$D2C8
ad62: d6 d2     sub  $D2
ad64: 3e d2     ld   a,$D2
ad66: 40        ld   b,b
ad67: d2 4f d2  jp   nc,$D24F
ad6a: 51        ld   d,c
ad6b: d2 59 d2  jp   nc,$D259
ad6e: 6c        ld   l,h
ad6f: d2 6e d2  jp   nc,$D26E
ad72: 84        add  a,h
ad73: d2 86 d2  jp   nc,$D286
ad76: 9c        sbc  a,h
ad77: d2 9e d2  jp   nc,$D29E
ad7a: b4        or   h
ad7b: d2 b6 d2  jp   nc,$D2B6
ad7e: c9        ret
ad7f: d2 d7 d2  jp   nc,$D2D7
ad82: 3f        ccf
ad83: d2 41 d2  jp   nc,$D241
ad86: 50        ld   d,b
ad87: d2 52 d2  jp   nc,$D252
ad8a: 5a        ld   e,d
ad8b: d2 6d d2  jp   nc,$D26D
ad8e: 6f        ld   l,a
ad8f: d2 85 d2  jp   nc,$D285
ad92: 87        add  a,a
ad93: d2 9d d2  jp   nc,$D29D
ad96: 9f        sbc  a,a
ad97: d2 b7 d2  jp   nc,$D2B7
ad9a: b9        cp   c
ad9b: d2 c8 d2  jp   nc,$D2C8
ad9e: ca d2 02  jp   z,$02D2
ada1: 10 dc     djnz $AD7F
ada3: d2 de d2  jp   nc,$D2DE
ada6: 46        ld   b,(hl)
ada7: d2 53 d2  jp   nc,$D253
adaa: 55        ld   d,l
adab: d2 5b d2  jp   nc,$D25B
adae: 70        ld   (hl),b
adaf: d2 72 d2  jp   nc,$D272
adb2: 88        adc  a,b
adb3: d2 8a d2  jp   nc,$D28A
adb6: a0        and  b
adb7: d2 a2 d2  jp   nc,$D2A2
adba: b8        cp   b
adbb: d2 ba d2  jp   nc,$D2BA
adbe: c9        ret
adbf: d2 cb d2  jp   nc,$D2CB
adc2: 02        ld   (bc),a
adc3: d3 02     out  ($02),a
adc5: d3 16     out  ($16),a
adc7: d3 54     out  ($54),a
adc9: d2 56 d2  jp   nc,$D256
adcc: 5c        ld   e,h
adcd: d2 71 d2  jp   nc,$D271
add0: 73        ld   (hl),e
add1: d2 89 d2  jp   nc,$D289
add4: 8b        adc  a,e
add5: d2 a1 d2  jp   nc,$D2A1
add8: a3        and  e
add9: d2 bb d2  jp   nc,$D2BB
addc: bd        cp   l
addd: d2 c8 d2  jp   nc,$D2C8
ade0: ca d2 02  jp   z,$02D2
ade3: 0b        dec  bc
ade4: 5f        ld   e,a
ade5: d2 74 d2  jp   nc,$D274
ade8: 76        halt
ade9: d2 8c d2  jp   nc,$D28C
adec: 8e        adc  a,(hl)
aded: d2 a4 d2  jp   nc,$D2A4
adf0: a6        and  (hl)
adf1: d2 bc d2  jp   nc,$D2BC
adf4: be        cp   (hl)
adf5: d2 c9 d2  jp   nc,$D2C9
adf8: cb d2     set  2,d
adfa: 01 d0 75  ld   bc,$75D0
adfd: d2 77 d2  jp   nc,$D277
ae00: 8d        adc  a,l
ae01: d2 8f d2  jp   nc,$D28F
ae04: a5        and  l
ae05: d2 00 d0  jp   nc,$D000
ae08: 00        nop
ae09: d0        ret  nc
ae0a: cc d2 ce  call z,$CED2
ae0d: d2 d0 d2  jp   nc,$D2D0
ae10: 01 03 cd  ld   bc,$CD03
ae13: d2 cf d2  jp   nc,$D2CF
ae16: d1        pop  de
ae17: d2 06 05  jp   nc,$0506
ae1a: 00        nop
ae1b: 80        add  a,b
ae1c: 56        ld   d,(hl)
ae1d: 80        add  a,b
ae1e: 50        ld   d,b
ae1f: 80        add  a,b
ae20: 52        ld   d,d
ae21: 80        add  a,b
ae22: 54        ld   d,h
ae23: 80        add  a,b
ae24: ab        xor  e
ae25: 80        add  a,b
ae26: 57        ld   d,a
ae27: 80        add  a,b
ae28: 51        ld   d,c
ae29: 80        add  a,b
ae2a: 53        ld   d,e
ae2b: 80        add  a,b
ae2c: 55        ld   d,l
ae2d: 80        add  a,b
ae2e: ac        xor  h
ae2f: 80        add  a,b
ae30: 58        ld   e,b
ae31: 80        add  a,b
ae32: 5a        ld   e,d
ae33: 80        add  a,b
ae34: 5c        ld   e,h
ae35: 80        add  a,b
ae36: 5e        ld   e,(hl)
ae37: 80        add  a,b
ae38: ad        xor  l
ae39: 80        add  a,b
ae3a: 59        ld   e,c
ae3b: 80        add  a,b
ae3c: 5b        ld   e,e
ae3d: 80        add  a,b
ae3e: 5d        ld   e,l
ae3f: 80        add  a,b
ae40: 5f        ld   e,a
ae41: 80        add  a,b
ae42: 5d        ld   e,l
ae43: 83        add  a,e
ae44: ae        xor  (hl)
ae45: 80        add  a,b
ae46: 5b        ld   e,e
ae47: 83        add  a,e
ae48: 5e        ld   e,(hl)
ae49: 83        add  a,e
ae4a: ae        xor  (hl)
ae4b: 83        add  a,e
ae4c: 00        nop
ae4d: 80        add  a,b
ae4e: af        xor  a
ae4f: 80        add  a,b
ae50: 5c        ld   e,h
ae51: 83        add  a,e
ae52: 5f        ld   e,a
ae53: 83        add  a,e
ae54: af        xor  a
ae55: 83        add  a,e
ae56: 02        ld   (bc),a
ae57: 02        ld   (bc),a
ae58: d8        ret  c
ae59: d2 14 d3  jp   nc,$D314
ae5c: d9        exx
ae5d: d2 da d2  jp   nc,$D2DA
ae60: 04        inc  b
ae61: 03        inc  bc
ae62: 51        ld   d,c
ae63: a8        xor  b
ae64: 56        ld   d,(hl)
ae65: a9        xor  c
ae66: 58        ld   e,b
ae67: a9        xor  c
ae68: 44        ld   b,h
ae69: a8        xor  b
ae6a: 57        ld   d,a
ae6b: a9        xor  c
ae6c: 59        ld   e,c
ae6d: a9        xor  c
ae6e: 5a        ld   e,d
ae6f: a9        xor  c
ae70: 5c        ld   e,h
ae71: a9        xor  c
ae72: 2d        dec  l
ae73: a8        xor  b
ae74: 5b        ld   e,e
ae75: a9        xor  c
ae76: 5d        ld   e,l
ae77: a9        xor  c
ae78: 3c        inc  a
ae79: a8        xor  b
ae7a: 01 06 5e  ld   bc,$5E06
ae7d: a9        xor  c
ae7e: 5f        ld   e,a
ae7f: a9        xor  c
ae80: 60        ld   h,b
ae81: a9        xor  c
ae82: 61        ld   h,c
ae83: a9        xor  c
ae84: 62        ld   h,d
ae85: a9        xor  c
ae86: 63        ld   h,e
ae87: a9        xor  c
ae88: 01 07 5e  ld   bc,$5E07
ae8b: a9        xor  c
ae8c: 5f        ld   e,a
ae8d: a9        xor  c
ae8e: 60        ld   h,b
ae8f: a9        xor  c
ae90: 61        ld   h,c
ae91: a9        xor  c
ae92: 63        ld   h,e
ae93: a9        xor  c
ae94: 62        ld   h,d
ae95: a9        xor  c
ae96: 63        ld   h,e
ae97: a9        xor  c
ae98: 02        ld   (bc),a
ae99: 01 1d 6c  ld   bc,$6C1D
ae9c: 1d        dec  e
ae9d: 6c        ld   l,h
ae9e: 01 01 83  ld   bc,$8301
aea1: a8        xor  b
aea2: 06 05     ld   b,$05
aea4: 48        ld   c,b
aea5: a8        xor  b
aea6: 8c        adc  a,h
aea7: a9        xor  c
aea8: 8e        adc  a,(hl)
aea9: a9        xor  c
aeaa: 4a        ld   c,d
aeab: a8        xor  b
aeac: 48        ld   c,b
aead: a8        xor  b
aeae: 6c        ld   l,h
aeaf: a8        xor  b
aeb0: 8d        adc  a,l
aeb1: a9        xor  c
aeb2: 5c        ld   e,h
aeb3: a8        xor  b
aeb4: 9c        sbc  a,h
aeb5: a9        xor  c
aeb6: 9e        sbc  a,(hl)
aeb7: a9        xor  c
aeb8: 98        sbc  a,b
aeb9: a9        xor  c
aeba: 9a        sbc  a,d
aebb: a9        xor  c
aebc: 9c        sbc  a,h
aebd: a8        xor  b
aebe: 9d        sbc  a,l
aebf: a9        xor  c
aec0: 9f        sbc  a,a
aec1: a9        xor  c
aec2: 99        sbc  a,c
aec3: a9        xor  c
aec4: 9b        sbc  a,e
aec5: a9        xor  c
aec6: 5c        ld   e,h
aec7: a8        xor  b
aec8: 5e        ld   e,(hl)
aec9: a8        xor  b
aeca: 45        ld   b,l
aecb: a8        xor  b
aecc: 6c        ld   l,h
aecd: a8        xor  b
aece: 6f        ld   l,a
aecf: a8        xor  b
aed0: 5d        ld   e,l
aed1: a8        xor  b
aed2: 5e        ld   e,(hl)
aed3: a8        xor  b
aed4: 44        ld   b,h
aed5: a8        xor  b
aed6: 6c        ld   l,h
aed7: a8        xor  b
aed8: 6e        ld   l,(hl)
aed9: a8        xor  b
aeda: 5c        ld   e,h
aedb: a8        xor  b
aedc: 5e        ld   e,(hl)
aedd: a8        xor  b
aede: 45        ld   b,l
aedf: a8        xor  b
aee0: 01 01 80  ld   bc,$8001
aee3: a8        xor  b
aee4: 02        ld   (bc),a
aee5: 03        inc  bc
aee6: 80        add  a,b
aee7: a9        xor  c
aee8: 82        add  a,d
aee9: a9        xor  c
aeea: 36 a8     ld   (hl),$A8
aeec: 81        add  a,c
aeed: a9        xor  c
aeee: 83        add  a,e
aeef: a9        xor  c
aef0: 33        inc  sp
aef1: a8        xor  b
aef2: 01 0a 6d  ld   bc,$6D0A
aef5: a8        xor  b
aef6: 6f        ld   l,a
aef7: a8        xor  b
aef8: 6d        ld   l,l
aef9: a8        xor  b
aefa: 6f        ld   l,a
aefb: a8        xor  b
aefc: 5c        ld   e,h
aefd: a8        xor  b
aefe: 5f        ld   e,a
aeff: a8        xor  b
af00: 51        ld   d,c
af01: a8        xor  b
af02: 53        ld   d,e
af03: a8        xor  b
af04: 39        add  hl,sp
af05: a8        xor  b
af06: 3b        dec  sp
af07: a8        xor  b
af08: 02        ld   (bc),a
af09: 05        dec  b
af0a: 90        sub  b
af0b: a9        xor  c
af0c: 92        sub  d
af0d: a9        xor  c
af0e: 94        sub  h
af0f: a9        xor  c
af10: 53        ld   d,e
af11: a8        xor  b
af12: 39        add  hl,sp
af13: a8        xor  b
af14: 91        sub  c
af15: a9        xor  c
af16: 93        sub  e
af17: a9        xor  c
af18: 95        sub  l
af19: a9        xor  c
af1a: 95        sub  l
af1b: a9        xor  c
af1c: 75        ld   (hl),l
af1d: a9        xor  c
af1e: 04        inc  b
af1f: 02        ld   (bc),a
af20: 71        ld   (hl),c
af21: a9        xor  c
af22: 73        ld   (hl),e
af23: a9        xor  c
af24: 72        ld   (hl),d
af25: a9        xor  c
af26: 74        ld   (hl),h
af27: a9        xor  c
af28: 86        add  a,(hl)
af29: a9        xor  c
af2a: 84        add  a,h
af2b: a9        xor  c
af2c: 5a        ld   e,d
af2d: a8        xor  b
af2e: 85        add  a,l
af2f: a9        xor  c
af30: 05        dec  b
af31: 02        ld   (bc),a
af32: 6c        ld   l,h
af33: a8        xor  b
af34: 6e        ld   l,(hl)
af35: a8        xor  b
af36: 6d        ld   l,l
af37: a8        xor  b
af38: 6f        ld   l,a
af39: a8        xor  b
af3a: 88        adc  a,b
af3b: a9        xor  c
af3c: 8a        adc  a,d
af3d: a9        xor  c
af3e: 89        adc  a,c
af3f: a9        xor  c
af40: 8b        adc  a,e
af41: a9        xor  c
af42: 6c        ld   l,h
af43: a8        xor  b
af44: 8d        adc  a,l
af45: a9        xor  c
af46: 02        ld   (bc),a
af47: 05        dec  b
af48: e4 c6 e6  call po,$E6C6
af4b: c6 e8     add  a,$E8
af4d: c6 ec     add  a,$EC
af4f: c6 ee     add  a,$EE
af51: c6 e5     add  a,$E5
af53: c6 e7     add  a,$E7
af55: c6 e9     add  a,$E9
af57: c6 ed     add  a,$ED
af59: c6 ef     add  a,$EF
af5b: c6 02     add  a,$02
af5d: 0a        ld   a,(bc)
af5e: e4 c6 e6  call po,$E6C6
af61: c6 e8     add  a,$E8
af63: c6 ea     add  a,$EA
af65: c6 e8     add  a,$E8
af67: c6 ea     add  a,$EA
af69: c6 e8     add  a,$E8
af6b: c6 ea     add  a,$EA
af6d: c6 ec     add  a,$EC
af6f: c6 ee     add  a,$EE
af71: c6 e5     add  a,$E5
af73: c6 e7     add  a,$E7
af75: c6 e9     add  a,$E9
af77: c6 eb     add  a,$EB
af79: c6 e9     add  a,$E9
af7b: c6 eb     add  a,$EB
af7d: c6 e9     add  a,$E9
af7f: c6 eb     add  a,$EB
af81: c6 ed     add  a,$ED
af83: c6 ef     add  a,$EF
af85: c6 02     add  a,$02
af87: 0b        dec  bc
af88: e4 c6 e6  call po,$E6C6
af8b: c6 e8     add  a,$E8
af8d: c6 ea     add  a,$EA
af8f: c6 e8     add  a,$E8
af91: c6 ea     add  a,$EA
af93: c6 e8     add  a,$E8
af95: c6 ea     add  a,$EA
af97: c6 e8     add  a,$E8
af99: c6 ec     add  a,$EC
af9b: c6 ee     add  a,$EE
af9d: c6 e5     add  a,$E5
af9f: c6 e7     add  a,$E7
afa1: c6 e9     add  a,$E9
afa3: c6 eb     add  a,$EB
afa5: c6 e9     add  a,$E9
afa7: c6 eb     add  a,$EB
afa9: c6 e9     add  a,$E9
afab: c6 eb     add  a,$EB
afad: c6 e9     add  a,$E9
afaf: c6 ed     add  a,$ED
afb1: c6 ef     add  a,$EF
afb3: c6 03     add  a,$03
afb5: 03        inc  bc
afb6: f0        ret  p
afb7: c6 f2     add  a,$F2
afb9: c6 f6     add  a,$F6
afbb: c6 f1     add  a,$F1
afbd: c6 f3     add  a,$F3
afbf: c6 f7     add  a,$F7
afc1: c6 f4     add  a,$F4
afc3: c6 f5     add  a,$F5
afc5: c6 f8     add  a,$F8
afc7: c6 05     add  a,$05
afc9: 01 f9 c6  ld   bc,$C6F9
afcc: fa c6 fb  jp   m,$FBC6
afcf: c6 fc     add  a,$FC
afd1: c6 fd     add  a,$FD
afd3: c6 01     add  a,$01
afd5: 04        inc  b
afd6: 6e        ld   l,(hl)
afd7: a8        xor  b
afd8: 60        ld   h,b
afd9: a8        xor  b
afda: 62        ld   h,d
afdb: a8        xor  b
afdc: 45        ld   b,l
afdd: a8        xor  b
afde: 05        dec  b
afdf: 02        ld   (bc),a
afe0: f5        push af
afe1: 6c        ld   l,h
afe2: 00        nop
afe3: 6c        ld   l,h
afe4: f6 6c     or   $6C
afe6: f8        ret  m
afe7: 6c        ld   l,h
afe8: f7        rst  $30
afe9: 6c        ld   l,h
afea: f9        ld   sp,hl
afeb: 6c        ld   l,h
afec: ed 6c     neg  *
afee: 00        nop
afef: 6c        ld   l,h
aff0: ee 6c     xor  $6C
aff2: 00        nop
aff3: 6c        ld   l,h
aff4: 02        ld   (bc),a
aff5: 03        inc  bc
aff6: fa 6c fc  jp   m,$FC6C
aff9: 6c        ld   l,h
affa: fe 6c     cp   $6C
affc: fb        ei
affd: 6c        ld   l,h
affe: fd 6c     ld   iyl,iyh
b000: ff        rst  $38
b001: 6c        ld   l,h
b002: 02        ld   (bc),a
b003: 06 0a     ld   b,$0A
b005: 6d        ld   l,l
b006: 0b        dec  bc
b007: 6d        ld   l,l
b008: 06 6d     ld   b,$6D
b00a: 07        rlca
b00b: 6d        ld   l,l
b00c: 00        nop
b00d: 6d        ld   l,l
b00e: 01 6d 00  ld   bc,$006D
b011: 6c        ld   l,h
b012: 00        nop
b013: 6c        ld   l,h
b014: 08        ex   af,af'
b015: 6d        ld   l,l
b016: 09        add  hl,bc
b017: 6d        ld   l,l
b018: 02        ld   (bc),a
b019: 6d        ld   l,l
b01a: 00        nop
b01b: 6c        ld   l,h
b01c: 04        inc  b
b01d: 01 02 6d  ld   bc,$6D02
b020: 03        inc  bc
b021: 6d        ld   l,l
b022: 04        inc  b
b023: 6d        ld   l,l
b024: 05        dec  b
b025: 6d        ld   l,l
b026: 03        inc  bc
b027: 02        ld   (bc),a
b028: 0c        inc  c
b029: 6d        ld   l,l
b02a: 0e 6d     ld   c,$6D
b02c: 0d        dec  c
b02d: 6d        ld   l,l
b02e: 0f        rrca
b02f: 6d        ld   l,l
b030: 10 6d     djnz $B09F
b032: 12        ld   (de),a
b033: 6d        ld   l,l
b034: 02        ld   (bc),a
b035: 06 0a     ld   b,$0A
b037: 6d        ld   l,l
b038: 0b        dec  bc
b039: 6d        ld   l,l
b03a: 06 6d     ld   b,$6D
b03c: 07        rlca
b03d: 6d        ld   l,l
b03e: 11 6d 13  ld   de,$136D
b041: 6d        ld   l,l
b042: 00        nop
b043: 6c        ld   l,h
b044: 00        nop
b045: 6c        ld   l,h
b046: 08        ex   af,af'
b047: 6d        ld   l,l
b048: 09        add  hl,bc
b049: 6d        ld   l,l
b04a: ec 6c 00  call pe,$006C
b04d: 6c        ld   l,h
b04e: 0b        dec  bc
b04f: 03        inc  bc
b050: 14        inc  d
b051: ed        db   $ed
b052: 16 ed     ld   d,$ED
b054: 20 6d     jr   nz,$B0C3
b056: 15        dec  d
b057: ed        db   $ed
b058: 17        rla
b059: ed        db   $ed
b05a: 21 6d 18  ld   hl,$186D
b05d: ed        db   $ed
b05e: 1a        ld   a,(de)
b05f: ed        db   $ed
b060: 21 6d 19  ld   hl,$196D
b063: ed        db   $ed
b064: 1b        dec  de
b065: ed        db   $ed
b066: 21 6d 18  ld   hl,$186D
b069: ed        db   $ed
b06a: 1a        ld   a,(de)
b06b: ed        db   $ed
b06c: 21 6d 19  ld   hl,$196D
b06f: ed        db   $ed
b070: 1b        dec  de
b071: ed        db   $ed
b072: 21 6d 18  ld   hl,$186D
b075: ed        db   $ed
b076: 1a        ld   a,(de)
b077: ed        db   $ed
b078: 21 6d 19  ld   hl,$196D
b07b: ed        db   $ed
b07c: 1b        dec  de
b07d: ed        db   $ed
b07e: 21 6d 1c  ld   hl,$1C6D
b081: ed        db   $ed
b082: 1e ed     ld   e,$ED
b084: 21 6d 1d  ld   hl,$1D6D
b087: ed        db   $ed
b088: 1f        rra
b089: ed        db   $ed
b08a: 21 6d 22  ld   hl,$226D
b08d: 6d        ld   l,l
b08e: 23        inc  hl
b08f: 6d        ld   l,l
b090: 24        inc  h
b091: 6d        ld   l,l
b092: 06 06     ld   b,$06
b094: 25        dec  h
b095: 6d        ld   l,l
b096: 27        daa
b097: 6d        ld   l,l
b098: 29        add  hl,hl
b099: 6d        ld   l,l
b09a: 00        nop
b09b: 6c        ld   l,h
b09c: 00        nop
b09d: 6c        ld   l,h
b09e: 1d        dec  e
b09f: 6c        ld   l,h
b0a0: 26 6d     ld   h,$6D
b0a2: 28 6d     jr   z,$B111
b0a4: 2a 6d 37  ld   hl,($376D)
b0a7: 6d        ld   l,l
b0a8: 37        scf
b0a9: 6d        ld   l,l
b0aa: 3b        dec  sp
b0ab: 6d        ld   l,l
b0ac: 2b        dec  hl
b0ad: 6d        ld   l,l
b0ae: 2d        dec  l
b0af: 6d        ld   l,l
b0b0: 2f        cpl
b0b1: 6d        ld   l,l
b0b2: 38 6d     jr   c,$B121
b0b4: 38 6d     jr   c,$B123
b0b6: 3c        inc  a
b0b7: 6d        ld   l,l
b0b8: 2c        inc  l
b0b9: 6d        ld   l,l
b0ba: 2e 6d     ld   l,$6D
b0bc: 30 6d     jr   nc,$B12B
b0be: 39        add  hl,sp
b0bf: 6d        ld   l,l
b0c0: 39        add  hl,sp
b0c1: 6d        ld   l,l
b0c2: 3d        dec  a
b0c3: 6d        ld   l,l
b0c4: 31 6d 33  ld   sp,$336D
b0c7: 6d        ld   l,l
b0c8: 35        dec  (hl)
b0c9: 6d        ld   l,l
b0ca: 3a 6d 3a  ld   a,($3A6D)
b0cd: 6d        ld   l,l
b0ce: 3e 6d     ld   a,$6D
b0d0: 32 6d 34  ld   ($346D),a
b0d3: 6d        ld   l,l
b0d4: 36 6d     ld   (hl),$6D
b0d6: 00        nop
b0d7: 6c        ld   l,h
b0d8: 00        nop
b0d9: 6c        ld   l,h
b0da: 1d        dec  e
b0db: 6c        ld   l,h
b0dc: 01 06 5a  ld   bc,$5A06
b0df: c4 5b c4  call nz,$C45B
b0e2: 5c        ld   e,h
b0e3: c4 5d c4  call nz,$C45D
b0e6: 5e        ld   e,(hl)
b0e7: c4 5f c4  call nz,$C45F
b0ea: 02        ld   (bc),a
b0eb: 0a        ld   a,(bc)
b0ec: 0b        dec  bc
b0ed: c5        push bc
b0ee: 0d        dec  c
b0ef: c5        push bc
b0f0: 0f        rrca
b0f1: c5        push bc
b0f2: 11 c5 13  ld   de,$13C5
b0f5: c5        push bc
b0f6: 15        dec  d
b0f7: c5        push bc
b0f8: 17        rla
b0f9: c5        push bc
b0fa: 19        add  hl,de
b0fb: c5        push bc
b0fc: 1b        dec  de
b0fd: c5        push bc
b0fe: 1d        dec  e
b0ff: c5        push bc
b100: 0c        inc  c
b101: c5        push bc
b102: 0e c5     ld   c,$C5
b104: 10 c5     djnz $B0CB
b106: 12        ld   (de),a
b107: c5        push bc
b108: 14        inc  d
b109: c5        push bc
b10a: 16 c5     ld   d,$C5
b10c: 18 c5     jr   $B0D3
b10e: 1a        ld   a,(de)
b10f: c5        push bc
b110: 1c        inc  e
b111: c5        push bc
b112: 1e c5     ld   e,$C5
b114: 02        ld   (bc),a
b115: 05        dec  b
b116: 15        dec  d
b117: c5        push bc
b118: 17        rla
b119: c5        push bc
b11a: 19        add  hl,de
b11b: c5        push bc
b11c: 1b        dec  de
b11d: c5        push bc
b11e: 1d        dec  e
b11f: c5        push bc
b120: 16 c5     ld   d,$C5
b122: 18 c5     jr   $B0E9
b124: 1a        ld   a,(de)
b125: c5        push bc
b126: 1c        inc  e
b127: c5        push bc
b128: 1e c5     ld   e,$C5
b12a: 02        ld   (bc),a
b12b: 03        inc  bc
b12c: 40        ld   b,b
b12d: 6d        ld   l,l
b12e: 42        ld   b,d
b12f: 6d        ld   l,l
b130: 44        ld   b,h
b131: 6d        ld   l,l
b132: 41        ld   b,c
b133: 6d        ld   l,l
b134: 43        ld   b,e
b135: 6d        ld   l,l
b136: 45        ld   b,l
b137: 6d        ld   l,l
b138: 02        ld   (bc),a
b139: 03        inc  bc
b13a: 46        ld   b,(hl)
b13b: 6d        ld   l,l
b13c: 48        ld   c,b
b13d: 6d        ld   l,l
b13e: 4a        ld   c,d
b13f: 6d        ld   l,l
b140: 47        ld   b,a
b141: 6d        ld   l,l
b142: 49        ld   c,c
b143: 6d        ld   l,l
b144: 4b        ld   c,e
b145: 6d        ld   l,l
b146: 02        ld   (bc),a
b147: 03        inc  bc
b148: 4c        ld   c,h
b149: 6d        ld   l,l
b14a: 4e        ld   c,(hl)
b14b: 6d        ld   l,l
b14c: 50        ld   d,b
b14d: 6d        ld   l,l
b14e: 4d        ld   c,l
b14f: 6d        ld   l,l
b150: 4f        ld   c,a
b151: 6d        ld   l,l
b152: 51        ld   d,c
b153: 6d        ld   l,l
b154: 03        inc  bc
b155: 03        inc  bc
b156: 52        ld   d,d
b157: 6d        ld   l,l
b158: 54        ld   d,h
b159: 6d        ld   l,l
b15a: 56        ld   d,(hl)
b15b: 6d        ld   l,l
b15c: 53        ld   d,e
b15d: 6d        ld   l,l
b15e: 55        ld   d,l
b15f: 6d        ld   l,l
b160: 57        ld   d,a
b161: 6d        ld   l,l
b162: 58        ld   e,b
b163: 6d        ld   l,l
b164: 59        ld   e,c
b165: 6d        ld   l,l
b166: 5a        ld   e,d
b167: 6d        ld   l,l
b168: 03        inc  bc
b169: 03        inc  bc
b16a: 5b        ld   e,e
b16b: 6d        ld   l,l
b16c: 5d        ld   e,l
b16d: 6d        ld   l,l
b16e: 5f        ld   e,a
b16f: 6d        ld   l,l
b170: 5c        ld   e,h
b171: 6d        ld   l,l
b172: 5e        ld   e,(hl)
b173: 6d        ld   l,l
b174: 60        ld   h,b
b175: 6d        ld   l,l
b176: 61        ld   h,c
b177: 6d        ld   l,l
b178: 62        ld   h,d
b179: 6d        ld   l,l
b17a: 63        ld   h,e
b17b: 6d        ld   l,l
b17c: 03        inc  bc
b17d: 03        inc  bc
b17e: 64        ld   h,h
b17f: 6d        ld   l,l
b180: 66        ld   h,(hl)
b181: 6d        ld   l,l
b182: 68        ld   l,b
b183: 6d        ld   l,l
b184: 65        ld   h,l
b185: 6d        ld   l,l
b186: 67        ld   h,a
b187: 6d        ld   l,l
b188: 69        ld   l,c
b189: 6d        ld   l,l
b18a: 6a        ld   l,d
b18b: 6d        ld   l,l
b18c: 6b        ld   l,e
b18d: 6d        ld   l,l
b18e: 6c        ld   l,h
b18f: 6d        ld   l,l
b190: 04        inc  b
b191: 03        inc  bc
b192: 64        ld   h,h
b193: 6d        ld   l,l
b194: 66        ld   h,(hl)
b195: 6d        ld   l,l
b196: 68        ld   l,b
b197: 6d        ld   l,l
b198: 65        ld   h,l
b199: 6d        ld   l,l
b19a: 67        ld   h,a
b19b: 6d        ld   l,l
b19c: 69        ld   l,c
b19d: 6d        ld   l,l
b19e: 6d        ld   l,l
b19f: 6d        ld   l,l
b1a0: 6f        ld   l,a
b1a1: 6d        ld   l,l
b1a2: 71        ld   (hl),c
b1a3: 6d        ld   l,l
b1a4: 6e        ld   l,(hl)
b1a5: 6d        ld   l,l
b1a6: 70        ld   (hl),b
b1a7: 6d        ld   l,l
b1a8: 72        ld   (hl),d
b1a9: 6d        ld   l,l
b1aa: 04        inc  b
b1ab: 03        inc  bc
b1ac: 64        ld   h,h
b1ad: 6d        ld   l,l
b1ae: 66        ld   h,(hl)
b1af: 6d        ld   l,l
b1b0: 68        ld   l,b
b1b1: 6d        ld   l,l
b1b2: 65        ld   h,l
b1b3: 6d        ld   l,l
b1b4: 67        ld   h,a
b1b5: 6d        ld   l,l
b1b6: 69        ld   l,c
b1b7: 6d        ld   l,l
b1b8: 6d        ld   l,l
b1b9: 6d        ld   l,l
b1ba: 6f        ld   l,a
b1bb: 6d        ld   l,l
b1bc: 71        ld   (hl),c
b1bd: 6d        ld   l,l
b1be: 73        ld   (hl),e
b1bf: 6d        ld   l,l
b1c0: 74        ld   (hl),h
b1c1: 6d        ld   l,l
b1c2: 75        ld   (hl),l
b1c3: 6d        ld   l,l
b1c4: 03        inc  bc
b1c5: 03        inc  bc
b1c6: 76        halt
b1c7: 6d        ld   l,l
b1c8: 78        ld   a,b
b1c9: 6d        ld   l,l
b1ca: 7a        ld   a,d
b1cb: 6d        ld   l,l
b1cc: 77        ld   (hl),a
b1cd: 6d        ld   l,l
b1ce: 79        ld   a,c
b1cf: 6d        ld   l,l
b1d0: 7b        ld   a,e
b1d1: 6d        ld   l,l
b1d2: 7c        ld   a,h
b1d3: 6d        ld   l,l
b1d4: 7d        ld   a,l
b1d5: 6d        ld   l,l
b1d6: 7e        ld   a,(hl)
b1d7: 6d        ld   l,l
b1d8: 03        inc  bc
b1d9: 03        inc  bc
b1da: 7f        ld   a,a
b1db: 6d        ld   l,l
b1dc: 81        add  a,c
b1dd: 6d        ld   l,l
b1de: 83        add  a,e
b1df: 6d        ld   l,l
b1e0: 80        add  a,b
b1e1: 6d        ld   l,l
b1e2: 82        add  a,d
b1e3: 6d        ld   l,l
b1e4: 84        add  a,h
b1e5: 6d        ld   l,l
b1e6: 85        add  a,l
b1e7: 6d        ld   l,l
b1e8: 86        add  a,(hl)
b1e9: 6d        ld   l,l
b1ea: 87        add  a,a
b1eb: 6d        ld   l,l
b1ec: 05        dec  b
b1ed: 0a        ld   a,(bc)
b1ee: 13        inc  de
b1ef: 80        add  a,b
b1f0: 00        nop
b1f1: 80        add  a,b
b1f2: bb        cp   e
b1f3: 80        add  a,b
b1f4: bd        cp   l
b1f5: 80        add  a,b
b1f6: c0        ret  nz
b1f7: 80        add  a,b
b1f8: f4 80 f6  call p,$F680
b1fb: 80        add  a,b
b1fc: f8        ret  m
b1fd: 80        add  a,b
b1fe: fa 80 00  jp   m,$0080
b201: 80        add  a,b
b202: 13        inc  de
b203: 80        add  a,b
b204: ba        cp   d
b205: 80        add  a,b
b206: bc        cp   h
b207: 80        add  a,b
b208: be        cp   (hl)
b209: 80        add  a,b
b20a: c1        pop  bc
b20b: 80        add  a,b
b20c: c3 80 c5  jp   $C580
b20f: 80        add  a,b
b210: f9        ld   sp,hl
b211: 80        add  a,b
b212: fb        ei
b213: 80        add  a,b
b214: 00        nop
b215: 80        add  a,b
b216: e0        ret  po
b217: 82        add  a,d
b218: b6        or   (hl)
b219: 80        add  a,b
b21a: bf        cp   a
b21b: 80        add  a,b
b21c: b0        or   b
b21d: 80        add  a,b
b21e: c2 80 b0  jp   nz,$B080
b221: 80        add  a,b
b222: b2        or   d
b223: 80        add  a,b
b224: fc 80 fe  call m,$FE80
b227: 80        add  a,b
b228: 00        nop
b229: 80        add  a,b
b22a: e1        pop  hl
b22b: 82        add  a,d
b22c: b7        or   a
b22d: 80        add  a,b
b22e: b3        or   e
b22f: 80        add  a,b
b230: b1        or   c
b231: 80        add  a,b
b232: d5        push de
b233: 80        add  a,b
b234: d7        rst  $10
b235: 80        add  a,b
b236: e4 80 fd  call po,$FD80
b239: 80        add  a,b
b23a: ff        rst  $38
b23b: 80        add  a,b
b23c: 7e        ld   a,(hl)
b23d: 81        add  a,c
b23e: e2 82 b0  jp   po,$B082
b241: 80        add  a,b
b242: b2        or   d
b243: 80        add  a,b
b244: b0        or   b
b245: 80        add  a,b
b246: d6 80     sub  $80
b248: d8        ret  c
b249: 80        add  a,b
b24a: e5        push hl
b24b: 80        add  a,b
b24c: 72        ld   (hl),d
b24d: 81        add  a,c
b24e: 74        ld   (hl),h
b24f: 81        add  a,c
b250: 7f        ld   a,a
b251: 81        add  a,c
b252: 05        dec  b
b253: 0a        ld   a,(bc)
b254: e3        ex   (sp),hl
b255: 82        add  a,d
b256: b1        or   c
b257: 80        add  a,b
b258: b3        or   e
b259: 80        add  a,b
b25a: b1        or   c
b25b: 80        add  a,b
b25c: d9        exx
b25d: 80        add  a,b
b25e: db 80     in   a,($80)
b260: e8        ret  pe
b261: 80        add  a,b
b262: 73        ld   (hl),e
b263: 81        add  a,c
b264: 75        ld   (hl),l
b265: 81        add  a,c
b266: 80        add  a,b
b267: 81        add  a,c
b268: e4 82 ca  call po,$CA82
b26b: 80        add  a,b
b26c: cc 80 ce  call z,$CE80
b26f: 80        add  a,b
b270: da 80 dc  jp   c,$DC80
b273: 80        add  a,b
b274: e9        jp   (hl)
b275: 80        add  a,b
b276: 76        halt
b277: 81        add  a,c
b278: 78        ld   a,b
b279: 81        add  a,c
b27a: 81        add  a,c
b27b: 81        add  a,c
b27c: e5        push hl
b27d: 82        add  a,d
b27e: cb 80     res  0,b
b280: cd 80 cf  call $CF80
b283: 80        add  a,b
b284: dd        db   $dd
b285: 80        add  a,b
b286: df        rst  $18
b287: 80        add  a,b
b288: ec 80 77  call pe,$7780
b28b: 81        add  a,c
b28c: 79        ld   a,c
b28d: 81        add  a,c
b28e: 00        nop
b28f: 80        add  a,b
b290: 13        inc  de
b291: 80        add  a,b
b292: d0        ret  nc
b293: 80        add  a,b
b294: d1        pop  de
b295: 80        add  a,b
b296: d3 80     out  ($80),a
b298: de 80     sbc  a,$80
b29a: e0        ret  po
b29b: 80        add  a,b
b29c: ed        db   $ed
b29d: 80        add  a,b
b29e: 7a        ld   a,d
b29f: 81        add  a,c
b2a0: 7c        ld   a,h
b2a1: 81        add  a,c
b2a2: 00        nop
b2a3: 80        add  a,b
b2a4: 13        inc  de
b2a5: 80        add  a,b
b2a6: 00        nop
b2a7: 80        add  a,b
b2a8: d2 80 d4  jp   nc,$D480
b2ab: 80        add  a,b
b2ac: e1        pop  hl
b2ad: 80        add  a,b
b2ae: f5        push af
b2af: 80        add  a,b
b2b0: f7        rst  $30
b2b1: 80        add  a,b
b2b2: 7b        ld   a,e
b2b3: 81        add  a,c
b2b4: 7d        ld   a,l
b2b5: 81        add  a,c
b2b6: 00        nop
b2b7: 80        add  a,b
b2b8: 04        inc  b
b2b9: 0f        rrca
b2ba: 60        ld   h,b
b2bb: e9        jp   (hl)
b2bc: 62        ld   h,d
b2bd: e9        jp   (hl)
b2be: 68        ld   l,b
b2bf: e9        jp   (hl)
b2c0: 6a        ld   l,d
b2c1: e9        jp   (hl)
b2c2: a0        and  b
b2c3: e9        jp   (hl)
b2c4: a2        and  d
b2c5: e9        jp   (hl)
b2c6: a8        xor  b
b2c7: e9        jp   (hl)
b2c8: aa        xor  d
b2c9: e9        jp   (hl)
b2ca: b0        or   b
b2cb: e9        jp   (hl)
b2cc: b2        or   d
b2cd: e9        jp   (hl)
b2ce: b8        cp   b
b2cf: e9        jp   (hl)
b2d0: ba        cp   d
b2d1: e9        jp   (hl)
b2d2: c0        ret  nz
b2d3: e9        jp   (hl)
b2d4: c2 e9 d0  jp   nz,$D0E9
b2d7: e9        jp   (hl)
b2d8: 61        ld   h,c
b2d9: e9        jp   (hl)
b2da: 63        ld   h,e
b2db: e9        jp   (hl)
b2dc: 69        ld   l,c
b2dd: e9        jp   (hl)
b2de: 6b        ld   l,e
b2df: e9        jp   (hl)
b2e0: a1        and  c
b2e1: e9        jp   (hl)
b2e2: a3        and  e
b2e3: e9        jp   (hl)
b2e4: a9        xor  c
b2e5: e9        jp   (hl)
b2e6: ab        xor  e
b2e7: e9        jp   (hl)
b2e8: b1        or   c
b2e9: e9        jp   (hl)
b2ea: b3        or   e
b2eb: e9        jp   (hl)
b2ec: b9        cp   c
b2ed: e9        jp   (hl)
b2ee: bb        cp   e
b2ef: e9        jp   (hl)
b2f0: c1        pop  bc
b2f1: e9        jp   (hl)
b2f2: c3 e9 d1  jp   $D1E9
b2f5: e9        jp   (hl)
b2f6: 64        ld   h,h
b2f7: e9        jp   (hl)
b2f8: 66        ld   h,(hl)
b2f9: e9        jp   (hl)
b2fa: 6c        ld   l,h
b2fb: e9        jp   (hl)
b2fc: 6e        ld   l,(hl)
b2fd: e9        jp   (hl)
b2fe: a4        and  h
b2ff: e9        jp   (hl)
b300: a6        and  (hl)
b301: e9        jp   (hl)
b302: ac        xor  h
b303: e9        jp   (hl)
b304: ae        xor  (hl)
b305: e9        jp   (hl)
b306: b4        or   h
b307: e9        jp   (hl)
b308: b6        or   (hl)
b309: e9        jp   (hl)
b30a: bc        cp   h
b30b: e9        jp   (hl)
b30c: be        cp   (hl)
b30d: e9        jp   (hl)
b30e: c4 e9 c6  call nz,$C6E9
b311: e9        jp   (hl)
b312: d2 e9 65  jp   nc,$65E9
b315: e9        jp   (hl)
b316: 67        ld   h,a
b317: e9        jp   (hl)
b318: 6d        ld   l,l
b319: e9        jp   (hl)
b31a: 6f        ld   l,a
b31b: e9        jp   (hl)
b31c: a5        and  l
b31d: e9        jp   (hl)
b31e: a7        and  a
b31f: e9        jp   (hl)
b320: ad        xor  l
b321: e9        jp   (hl)
b322: af        xor  a
b323: e9        jp   (hl)
b324: b5        or   l
b325: e9        jp   (hl)
b326: b7        or   a
b327: e9        jp   (hl)
b328: bd        cp   l
b329: e9        jp   (hl)
b32a: bf        cp   a
b32b: e9        jp   (hl)
b32c: c5        push bc
b32d: e9        jp   (hl)
b32e: c7        rst  $00
b32f: e9        jp   (hl)
b330: d3 e9     out  ($E9),a
b332: 02        ld   (bc),a
b333: 03        inc  bc
b334: dd e9     jp   (ix)
b336: df        rst  $18
b337: e9        jp   (hl)
b338: 05        dec  b
b339: e0        ret  po
b33a: de e9     sbc  a,$E9
b33c: e0        ret  po
b33d: e9        jp   (hl)
b33e: e1        pop  hl
b33f: e9        jp   (hl)
b340: 01 12 c8  ld   bc,$C812
b343: e9        jp   (hl)
b344: ca e9 05  jp   z,$05E9
b347: e0        ret  po
b348: 05        dec  b
b349: e0        ret  po
b34a: 05        dec  b
b34b: e0        ret  po
b34c: 05        dec  b
b34d: e0        ret  po
b34e: 05        dec  b
b34f: e0        ret  po
b350: 05        dec  b
b351: e0        ret  po
b352: 05        dec  b
b353: e0        ret  po
b354: 05        dec  b
b355: e0        ret  po
b356: 05        dec  b
b357: e0        ret  po
b358: 05        dec  b
b359: e0        ret  po
b35a: 05        dec  b
b35b: e0        ret  po
b35c: 05        dec  b
b35d: e0        ret  po
b35e: 05        dec  b
b35f: e0        ret  po
b360: 05        dec  b
b361: e0        ret  po
b362: 05        dec  b
b363: e0        ret  po
b364: 05        dec  b
b365: e0        ret  po
b366: 03        inc  bc
b367: 12        ld   (de),a
b368: c9        ret
b369: e9        jp   (hl)
b36a: cb e9     set  5,c
b36c: d4 e9 d4  call nc,$D4E9
b36f: e9        jp   (hl)
b370: d4 e9 d4  call nc,$D4E9
b373: e9        jp   (hl)
b374: d4 e9 d4  call nc,$D4E9
b377: e9        jp   (hl)
b378: d5        push de
b379: e9        jp   (hl)
b37a: d7        rst  $10
b37b: e9        jp   (hl)
b37c: d9        exx
b37d: e9        jp   (hl)
b37e: da e9 da  jp   c,$DAE9
b381: e9        jp   (hl)
b382: d5        push de
b383: e9        jp   (hl)
b384: d7        rst  $10
b385: e9        jp   (hl)
b386: dc e9 05  call c,$05E9
b389: e0        ret  po
b38a: 05        dec  b
b38b: e0        ret  po
b38c: cc e9 ce  call z,$CEE9
b38f: e9        jp   (hl)
b390: 05        dec  b
b391: e0        ret  po
b392: 05        dec  b
b393: e0        ret  po
b394: 05        dec  b
b395: e0        ret  po
b396: 05        dec  b
b397: e0        ret  po
b398: 05        dec  b
b399: e0        ret  po
b39a: 05        dec  b
b39b: e0        ret  po
b39c: d6 e9     sub  $E9
b39e: d8        ret  c
b39f: e9        jp   (hl)
b3a0: db e9     in   a,($E9)
b3a2: 05        dec  b
b3a3: e0        ret  po
b3a4: 05        dec  b
b3a5: e0        ret  po
b3a6: d6 e9     sub  $E9
b3a8: d8        ret  c
b3a9: e9        jp   (hl)
b3aa: db e9     in   a,($E9)
b3ac: 05        dec  b
b3ad: e0        ret  po
b3ae: 05        dec  b
b3af: e0        ret  po
b3b0: cd e9 cf  call $CFE9
b3b3: e9        jp   (hl)
b3b4: 05        dec  b
b3b5: e0        ret  po
b3b6: 05        dec  b
b3b7: e0        ret  po
b3b8: 05        dec  b
b3b9: e0        ret  po
b3ba: 05        dec  b
b3bb: e0        ret  po
b3bc: 05        dec  b
b3bd: e0        ret  po
b3be: 05        dec  b
b3bf: e0        ret  po
b3c0: d6 e9     sub  $E9
b3c2: d8        ret  c
b3c3: e9        jp   (hl)
b3c4: db e9     in   a,($E9)
b3c6: 05        dec  b
b3c7: e0        ret  po
b3c8: 05        dec  b
b3c9: e0        ret  po
b3ca: d6 e9     sub  $E9
b3cc: d8        ret  c
b3cd: e9        jp   (hl)
b3ce: db e9     in   a,($E9)
b3d0: 05        dec  b
b3d1: e0        ret  po
b3d2: 05        dec  b
b3d3: e0        ret  po
b3d4: 04        inc  b
b3d5: 0a        ld   a,(bc)
b3d6: 00        nop
b3d7: e0        ret  po
b3d8: fc ed 90  call m,$90ED
b3db: ef        rst  $28
b3dc: ff        rst  $38
b3dd: ed        db   $ed
b3de: 00        nop
b3df: e0        ret  po
b3e0: 84        add  a,h
b3e1: ef        rst  $28
b3e2: 86        add  a,(hl)
b3e3: ef        rst  $28
b3e4: 00        nop
b3e5: e0        ret  po
b3e6: 00        nop
b3e7: e0        ret  po
b3e8: f8        ret  m
b3e9: ed        db   $ed
b3ea: 00        nop
b3eb: e0        ret  po
b3ec: fd        db   $fd
b3ed: ed        db   $ed
b3ee: 91        sub  c
b3ef: ef        rst  $28
b3f0: 88        adc  a,b
b3f1: ef        rst  $28
b3f2: 8a        adc  a,d
b3f3: ef        rst  $28
b3f4: 85        add  a,l
b3f5: ef        rst  $28
b3f6: 87        add  a,a
b3f7: ef        rst  $28
b3f8: 00        nop
b3f9: e0        ret  po
b3fa: 00        nop
b3fb: e0        ret  po
b3fc: f9        ld   sp,hl
b3fd: ed        db   $ed
b3fe: 00        nop
b3ff: e0        ret  po
b400: fc ed 00  call m,$00ED
b403: e0        ret  po
b404: 89        adc  a,c
b405: ef        rst  $28
b406: 8b        adc  a,e
b407: ef        rst  $28
b408: 00        nop
b409: e0        ret  po
b40a: 8c        adc  a,h
b40b: ef        rst  $28
b40c: 00        nop
b40d: e0        ret  po
b40e: 00        nop
b40f: e0        ret  po
b410: f8        ret  m
b411: ed        db   $ed
b412: 00        nop
b413: e0        ret  po
b414: fd        db   $fd
b415: ed        db   $ed
b416: 00        nop
b417: e0        ret  po
b418: 00        nop
b419: e0        ret  po
b41a: 00        nop
b41b: e0        ret  po
b41c: 00        nop
b41d: e0        ret  po
b41e: 8d        adc  a,l
b41f: ef        rst  $28
b420: 00        nop
b421: e0        ret  po
b422: 00        nop
b423: e0        ret  po
b424: f8        ret  m
b425: ed        db   $ed
b426: 18 01     jr   $B429
b428: 89        adc  a,c
b429: ed        db   $ed
b42a: 05        dec  b
b42b: ec 05 ec  call pe,$EC05
b42e: 05        dec  b
b42f: ec 05 ec  call pe,$EC05
b432: 05        dec  b
b433: ec 05 ec  call pe,$EC05
b436: 05        dec  b
b437: ec 05 ec  call pe,$EC05
b43a: 05        dec  b
b43b: ec 05 ec  call pe,$EC05
b43e: 92        sub  d
b43f: ef        rst  $28
b440: 05        dec  b
b441: ec 05 ec  call pe,$EC05
b444: 05        dec  b
b445: ec 05 ec  call pe,$EC05
b448: 05        dec  b
b449: ec 05 ec  call pe,$EC05
b44c: 05        dec  b
b44d: ec 05 ec  call pe,$EC05
b450: 93        sub  e
b451: ef        rst  $28
b452: 00        nop
b453: e0        ret  po
b454: 00        nop
b455: e0        ret  po
b456: 94        sub  h
b457: ef        rst  $28
b458: 03        inc  bc
b459: 12        ld   (de),a
b45a: b8        cp   b
b45b: e9        jp   (hl)
b45c: ac        xor  h
b45d: e9        jp   (hl)
b45e: ae        xor  (hl)
b45f: e9        jp   (hl)
b460: b0        or   b
b461: e9        jp   (hl)
b462: b2        or   d
b463: e9        jp   (hl)
b464: b0        or   b
b465: e9        jp   (hl)
b466: b2        or   d
b467: e9        jp   (hl)
b468: b0        or   b
b469: e9        jp   (hl)
b46a: b2        or   d
b46b: e9        jp   (hl)
b46c: b0        or   b
b46d: e9        jp   (hl)
b46e: b2        or   d
b46f: e9        jp   (hl)
b470: b4        or   h
b471: e9        jp   (hl)
b472: b6        or   (hl)
b473: e9        jp   (hl)
b474: a8        xor  b
b475: e9        jp   (hl)
b476: aa        xor  d
b477: e9        jp   (hl)
b478: a0        and  b
b479: e9        jp   (hl)
b47a: a2        and  d
b47b: e9        jp   (hl)
b47c: 05        dec  b
b47d: e4 b9 e9  call po,$E9B9
b480: ad        xor  l
b481: e9        jp   (hl)
b482: af        xor  a
b483: e9        jp   (hl)
b484: b1        or   c
b485: e9        jp   (hl)
b486: b3        or   e
b487: e9        jp   (hl)
b488: b1        or   c
b489: e9        jp   (hl)
b48a: b3        or   e
b48b: e9        jp   (hl)
b48c: b1        or   c
b48d: e9        jp   (hl)
b48e: b3        or   e
b48f: e9        jp   (hl)
b490: b1        or   c
b491: e9        jp   (hl)
b492: b3        or   e
b493: e9        jp   (hl)
b494: b5        or   l
b495: e9        jp   (hl)
b496: b7        or   a
b497: e9        jp   (hl)
b498: a9        xor  c
b499: e9        jp   (hl)
b49a: ab        xor  e
b49b: e9        jp   (hl)
b49c: a1        and  c
b49d: e9        jp   (hl)
b49e: a3        and  e
b49f: e9        jp   (hl)
b4a0: a6        and  (hl)
b4a1: e9        jp   (hl)
b4a2: ba        cp   d
b4a3: e9        jp   (hl)
b4a4: bc        cp   h
b4a5: e9        jp   (hl)
b4a6: a4        and  h
b4a7: e9        jp   (hl)
b4a8: a4        and  h
b4a9: e9        jp   (hl)
b4aa: a4        and  h
b4ab: e9        jp   (hl)
b4ac: a4        and  h
b4ad: e9        jp   (hl)
b4ae: a4        and  h
b4af: e9        jp   (hl)
b4b0: a4        and  h
b4b1: e9        jp   (hl)
b4b2: a4        and  h
b4b3: e9        jp   (hl)
b4b4: a4        and  h
b4b5: e9        jp   (hl)
b4b6: a4        and  h
b4b7: e9        jp   (hl)
b4b8: a4        and  h
b4b9: e9        jp   (hl)
b4ba: a4        and  h
b4bb: e9        jp   (hl)
b4bc: a4        and  h
b4bd: e9        jp   (hl)
b4be: a4        and  h
b4bf: e9        jp   (hl)
b4c0: a4        and  h
b4c1: e9        jp   (hl)
b4c2: a5        and  l
b4c3: e9        jp   (hl)
b4c4: a7        and  a
b4c5: e9        jp   (hl)
b4c6: 03        inc  bc
b4c7: 12        ld   (de),a
b4c8: bb        cp   e
b4c9: e9        jp   (hl)
b4ca: bd        cp   l
b4cb: e9        jp   (hl)
b4cc: a4        and  h
b4cd: e9        jp   (hl)
b4ce: a4        and  h
b4cf: e9        jp   (hl)
b4d0: a4        and  h
b4d1: e9        jp   (hl)
b4d2: a4        and  h
b4d3: e9        jp   (hl)
b4d4: a4        and  h
b4d5: e9        jp   (hl)
b4d6: a4        and  h
b4d7: e9        jp   (hl)
b4d8: a4        and  h
b4d9: e9        jp   (hl)
b4da: a4        and  h
b4db: e9        jp   (hl)
b4dc: a4        and  h
b4dd: e9        jp   (hl)
b4de: a4        and  h
b4df: e9        jp   (hl)
b4e0: a4        and  h
b4e1: e9        jp   (hl)
b4e2: a4        and  h
b4e3: e9        jp   (hl)
b4e4: a4        and  h
b4e5: e9        jp   (hl)
b4e6: a4        and  h
b4e7: e9        jp   (hl)
b4e8: a4        and  h
b4e9: e9        jp   (hl)
b4ea: a7        and  a
b4eb: e9        jp   (hl)
b4ec: be        cp   (hl)
b4ed: e9        jp   (hl)
b4ee: c0        ret  nz
b4ef: e9        jp   (hl)
b4f0: a4        and  h
b4f1: e9        jp   (hl)
b4f2: a4        and  h
b4f3: e9        jp   (hl)
b4f4: a4        and  h
b4f5: e9        jp   (hl)
b4f6: a4        and  h
b4f7: e9        jp   (hl)
b4f8: a4        and  h
b4f9: e9        jp   (hl)
b4fa: a4        and  h
b4fb: e9        jp   (hl)
b4fc: a4        and  h
b4fd: e9        jp   (hl)
b4fe: a4        and  h
b4ff: e9        jp   (hl)
b500: a4        and  h
b501: e9        jp   (hl)
b502: a4        and  h
b503: e9        jp   (hl)
b504: a4        and  h
b505: e9        jp   (hl)
b506: a4        and  h
b507: e9        jp   (hl)
b508: a4        and  h
b509: e9        jp   (hl)
b50a: a4        and  h
b50b: e9        jp   (hl)
b50c: a4        and  h
b50d: e9        jp   (hl)
b50e: a7        and  a
b50f: e9        jp   (hl)
b510: bf        cp   a
b511: e9        jp   (hl)
b512: c1        pop  bc
b513: e9        jp   (hl)
b514: a4        and  h
b515: e9        jp   (hl)
b516: a4        and  h
b517: e9        jp   (hl)
b518: a4        and  h
b519: e9        jp   (hl)
b51a: a4        and  h
b51b: e9        jp   (hl)
b51c: a4        and  h
b51d: e9        jp   (hl)
b51e: a4        and  h
b51f: e9        jp   (hl)
b520: a4        and  h
b521: e9        jp   (hl)
b522: a4        and  h
b523: e9        jp   (hl)
b524: a4        and  h
b525: e9        jp   (hl)
b526: a4        and  h
b527: e9        jp   (hl)
b528: a4        and  h
b529: e9        jp   (hl)
b52a: a4        and  h
b52b: e9        jp   (hl)
b52c: a4        and  h
b52d: e9        jp   (hl)
b52e: a4        and  h
b52f: e9        jp   (hl)
b530: a4        and  h
b531: e9        jp   (hl)
b532: a7        and  a
b533: e9        jp   (hl)
b534: 15        dec  d
b535: 01 00 e0  ld   bc,$E000
b538: b7        or   a
b539: ed b8     lddr
b53b: ed        db   $ed
b53c: c0        ret  nz
b53d: ed        db   $ed
b53e: c1        pop  bc
b53f: ed        db   $ed
b540: c4 ed c5  call nz,$C5ED
b543: ed        db   $ed
b544: cf        rst  $08
b545: ed        db   $ed
b546: d0        ret  nc
b547: ed        db   $ed
b548: df        rst  $18
b549: ed        db   $ed
b54a: e0        ret  po
b54b: ed        db   $ed
b54c: f2 ed f3  jp   p,$F3ED
b54f: ed        db   $ed
b550: 82        add  a,d
b551: ef        rst  $28
b552: 83        add  a,e
b553: ef        rst  $28
b554: 86        add  a,(hl)
b555: ef        rst  $28
b556: 87        add  a,a
b557: ef        rst  $28
b558: 8c        adc  a,h
b559: ef        rst  $28
b55a: 8d        adc  a,l
b55b: ef        rst  $28
b55c: 82        add  a,d
b55d: ef        rst  $28
b55e: 83        add  a,e
b55f: ef        rst  $28
b560: 02        ld   (bc),a
b561: 03        inc  bc
b562: f4 ed f5  call p,$F5ED
b565: ed        db   $ed
b566: 00        nop
b567: e0        ret  po
b568: 95        sub  l
b569: ef        rst  $28
b56a: f6 ed     or   $ED
b56c: f7        rst  $30
b56d: ed        db   $ed
b56e: 09        add  hl,bc
b56f: 01 f7 ed  ld   bc,$EDF7
b572: f8        ret  m
b573: ed        db   $ed
b574: f8        ret  m
b575: ed        db   $ed
b576: f9        ld   sp,hl
b577: ed        db   $ed
b578: f8        ret  m
b579: ed        db   $ed
b57a: f8        ret  m
b57b: ed        db   $ed
b57c: f9        ld   sp,hl
b57d: ed        db   $ed
b57e: f8        ret  m
b57f: ed        db   $ed
b580: f8        ret  m
b581: ed        db   $ed
b582: 02        ld   (bc),a
b583: 02        ld   (bc),a
b584: f4 ed f5  call p,$F5ED
b587: ed        db   $ed
b588: 95        sub  l
b589: ef        rst  $28
b58a: f6 ed     or   $ED
b58c: 02        ld   (bc),a
b58d: 01 f5 ed  ld   bc,$EDF5
b590: f6 ed     or   $ED
b592: cb 00     rlc  b
b594: 00        nop
b595: 00        nop
b596: 00        nop
b597: 00        nop
b598: 00        nop
b599: 00        nop
b59a: 00        nop
b59b: 00        nop
b59c: 00        nop
b59d: 00        nop
b59e: 00        nop
b59f: 00        nop
b5a0: 00        nop
b5a1: 00        nop
b5a2: 00        nop
b5a3: 00        nop
b5a4: 00        nop
b5a5: 00        nop
b5a6: 00        nop
b5a7: 00        nop
b5a8: 00        nop
b5a9: 00        nop
b5aa: 00        nop
b5ab: 00        nop
b5ac: 00        nop
b5ad: 00        nop
b5ae: 00        nop
b5af: 00        nop
b5b0: 00        nop
b5b1: 00        nop
b5b2: 00        nop
b5b3: 00        nop
b5b4: 00        nop
b5b5: 00        nop
b5b6: 00        nop
b5b7: 00        nop
b5b8: 00        nop
b5b9: 00        nop
b5ba: 00        nop
b5bb: 00        nop
b5bc: 00        nop
b5bd: 00        nop
b5be: 00        nop
b5bf: 00        nop
b5c0: 00        nop
b5c1: 00        nop
b5c2: 00        nop
b5c3: 00        nop
b5c4: 00        nop
b5c5: 00        nop
b5c6: 00        nop
b5c7: 00        nop
b5c8: 00        nop
b5c9: 00        nop
b5ca: 00        nop
b5cb: 00        nop
b5cc: 00        nop
b5cd: 00        nop
b5ce: 00        nop
b5cf: 00        nop
b5d0: 00        nop
b5d1: 00        nop
b5d2: 00        nop
b5d3: 00        nop
b5d4: 00        nop
b5d5: 00        nop
b5d6: 00        nop
b5d7: 00        nop
b5d8: 00        nop
b5d9: 00        nop
b5da: 00        nop
b5db: 00        nop
b5dc: 00        nop
b5dd: 00        nop
b5de: 00        nop
b5df: 00        nop
b5e0: 00        nop
b5e1: 00        nop
b5e2: 00        nop
b5e3: 00        nop
b5e4: 00        nop
b5e5: 00        nop
b5e6: 00        nop
b5e7: 00        nop
b5e8: 00        nop
b5e9: 00        nop
b5ea: 00        nop
b5eb: 00        nop
b5ec: 00        nop
b5ed: 00        nop
b5ee: 00        nop
b5ef: 00        nop
b5f0: 00        nop
b5f1: 00        nop
b5f2: 00        nop
b5f3: 00        nop
b5f4: 00        nop
b5f5: 00        nop
b5f6: 00        nop
b5f7: 00        nop
b5f8: 00        nop
b5f9: 00        nop
b5fa: 00        nop
b5fb: 00        nop
b5fc: 00        nop
b5fd: 00        nop
b5fe: 00        nop
b5ff: 00        nop
b600: 00        nop
b601: 00        nop
b602: 00        nop
b603: 00        nop
b604: 00        nop
b605: 00        nop
b606: 00        nop
b607: 00        nop
b608: 00        nop
b609: 00        nop
b60a: 00        nop
b60b: 00        nop
b60c: 00        nop
b60d: 00        nop
b60e: 00        nop
b60f: 00        nop
b610: 00        nop
b611: 00        nop
b612: 00        nop
b613: 00        nop
b614: 00        nop
b615: 00        nop
b616: 00        nop
b617: 00        nop
b618: 00        nop
b619: 00        nop
b61a: 00        nop
b61b: 00        nop
b61c: 00        nop
b61d: 00        nop
b61e: 00        nop
b61f: 00        nop
b620: 00        nop
b621: 00        nop
b622: 00        nop
b623: 00        nop
b624: 00        nop
b625: 00        nop
b626: 00        nop
b627: 00        nop
b628: 00        nop
b629: 00        nop
b62a: 00        nop
b62b: 00        nop
b62c: 00        nop
b62d: 00        nop
b62e: 00        nop
b62f: 00        nop
b630: 00        nop
b631: 00        nop
b632: 00        nop
b633: 00        nop
b634: 00        nop
b635: 00        nop
b636: 00        nop
b637: 00        nop
b638: 00        nop
b639: 00        nop
b63a: 00        nop
b63b: 00        nop
b63c: 00        nop
b63d: 00        nop
b63e: 00        nop
b63f: 00        nop
b640: 00        nop
b641: 00        nop
b642: 00        nop
b643: 00        nop
b644: 00        nop
b645: 00        nop
b646: 00        nop
b647: 00        nop
b648: 00        nop
b649: 00        nop
b64a: 00        nop
b64b: 00        nop
b64c: 00        nop
b64d: 00        nop
b64e: 00        nop
b64f: 00        nop
b650: 00        nop
b651: 00        nop
b652: 00        nop
b653: 00        nop
b654: 00        nop
b655: 00        nop
b656: 00        nop
b657: 00        nop
b658: 00        nop
b659: 00        nop
b65a: 00        nop
b65b: 00        nop
b65c: 00        nop
b65d: 00        nop
b65e: 00        nop
b65f: 00        nop
b660: 00        nop
b661: 00        nop
b662: 00        nop
b663: 00        nop
b664: 00        nop
b665: 00        nop
b666: 00        nop
b667: 00        nop
b668: 00        nop
b669: 00        nop
b66a: 00        nop
b66b: 00        nop
b66c: 00        nop
b66d: 00        nop
b66e: 00        nop
b66f: 00        nop
b670: 00        nop
b671: 00        nop
b672: 00        nop
b673: 00        nop
b674: 00        nop
b675: 00        nop
b676: 00        nop
b677: 00        nop
b678: 00        nop
b679: 00        nop
b67a: 00        nop
b67b: 00        nop
b67c: 00        nop
b67d: 00        nop
b67e: 00        nop
b67f: 00        nop
b680: 00        nop
b681: 00        nop
b682: 00        nop
b683: 00        nop
b684: 00        nop
b685: 00        nop
b686: 00        nop
b687: 00        nop
b688: 00        nop
b689: 00        nop
b68a: 00        nop
b68b: 00        nop
b68c: 00        nop
b68d: 00        nop
b68e: 00        nop
b68f: 00        nop
b690: 00        nop
b691: 00        nop
b692: 00        nop
b693: 00        nop
b694: 00        nop
b695: 00        nop
b696: 00        nop
b697: 00        nop
b698: 00        nop
b699: 00        nop
b69a: 00        nop
b69b: 00        nop
b69c: 00        nop
b69d: 00        nop
b69e: 00        nop
b69f: 00        nop
b6a0: 00        nop
b6a1: 00        nop
b6a2: 00        nop
b6a3: 00        nop
b6a4: 00        nop
b6a5: 00        nop
b6a6: 00        nop
b6a7: 00        nop
b6a8: 00        nop
b6a9: 00        nop
b6aa: 00        nop
b6ab: 00        nop
b6ac: 00        nop
b6ad: 00        nop
b6ae: 00        nop
b6af: 00        nop
b6b0: 00        nop
b6b1: 00        nop
b6b2: 00        nop
b6b3: 00        nop
b6b4: 00        nop
b6b5: 00        nop
b6b6: 00        nop
b6b7: 00        nop
b6b8: 00        nop
b6b9: 00        nop
b6ba: 00        nop
b6bb: 00        nop
b6bc: 00        nop
b6bd: 00        nop
b6be: 00        nop
b6bf: 00        nop
b6c0: 00        nop
b6c1: 00        nop
b6c2: 00        nop
b6c3: 00        nop
b6c4: 00        nop
b6c5: 00        nop
b6c6: 00        nop
b6c7: 00        nop
b6c8: 00        nop
b6c9: 00        nop
b6ca: 00        nop
b6cb: 00        nop
b6cc: 00        nop
b6cd: 00        nop
b6ce: 00        nop
b6cf: 00        nop
b6d0: 00        nop
b6d1: 00        nop
b6d2: 00        nop
b6d3: 00        nop
b6d4: 00        nop
b6d5: 00        nop
b6d6: 00        nop
b6d7: 00        nop
b6d8: 00        nop
b6d9: 00        nop
b6da: 00        nop
b6db: 00        nop
b6dc: 00        nop
b6dd: 00        nop
b6de: 00        nop
b6df: 00        nop
b6e0: 00        nop
b6e1: 00        nop
b6e2: 00        nop
b6e3: 00        nop
b6e4: 00        nop
b6e5: 00        nop
b6e6: 00        nop
b6e7: 00        nop
b6e8: 00        nop
b6e9: 00        nop
b6ea: 00        nop
b6eb: 00        nop
b6ec: 00        nop
b6ed: 00        nop
b6ee: 00        nop
b6ef: 00        nop
b6f0: 00        nop
b6f1: 00        nop
b6f2: 00        nop
b6f3: 00        nop
b6f4: 00        nop
b6f5: 00        nop
b6f6: 00        nop
b6f7: 00        nop
b6f8: 00        nop
b6f9: 00        nop
b6fa: 00        nop
b6fb: 00        nop
b6fc: 00        nop
b6fd: 00        nop
b6fe: 00        nop
b6ff: 00        nop
b700: 00        nop
b701: 00        nop
b702: 00        nop
b703: 00        nop
b704: 00        nop
b705: 00        nop
b706: 00        nop
b707: 00        nop
b708: 00        nop
b709: 00        nop
b70a: 00        nop
b70b: 00        nop
b70c: 00        nop
b70d: 00        nop
b70e: 00        nop
b70f: 00        nop
b710: 00        nop
b711: 00        nop
b712: 00        nop
b713: 00        nop
b714: 00        nop
b715: 00        nop
b716: 00        nop
b717: 00        nop
b718: 00        nop
b719: 00        nop
b71a: 00        nop
b71b: 00        nop
b71c: 00        nop
b71d: 00        nop
b71e: 00        nop
b71f: 00        nop
b720: 00        nop
b721: 00        nop
b722: 00        nop
b723: 00        nop
b724: 00        nop
b725: 00        nop
b726: 00        nop
b727: 00        nop
b728: 00        nop
b729: 00        nop
b72a: 00        nop
b72b: 00        nop
b72c: 00        nop
b72d: 00        nop
b72e: 00        nop
b72f: 00        nop
b730: 00        nop
b731: 00        nop
b732: 00        nop
b733: 00        nop
b734: 00        nop
b735: 00        nop
b736: 00        nop
b737: 00        nop
b738: 00        nop
b739: 00        nop
b73a: 00        nop
b73b: 00        nop
b73c: 00        nop
b73d: 00        nop
b73e: 00        nop
b73f: 00        nop
b740: 00        nop
b741: 00        nop
b742: 00        nop
b743: 00        nop
b744: 00        nop
b745: 00        nop
b746: 00        nop
b747: 00        nop
b748: 00        nop
b749: 00        nop
b74a: 00        nop
b74b: 00        nop
b74c: 00        nop
b74d: 00        nop
b74e: 00        nop
b74f: 00        nop
b750: 00        nop
b751: 00        nop
b752: 00        nop
b753: 00        nop
b754: 00        nop
b755: 00        nop
b756: 00        nop
b757: 00        nop
b758: 00        nop
b759: 00        nop
b75a: 00        nop
b75b: 00        nop
b75c: 00        nop
b75d: 00        nop
b75e: 00        nop
b75f: 00        nop
b760: 00        nop
b761: 00        nop
b762: 00        nop
b763: 00        nop
b764: 00        nop
b765: 00        nop
b766: 00        nop
b767: 00        nop
b768: 00        nop
b769: 00        nop
b76a: 00        nop
b76b: 00        nop
b76c: 00        nop
b76d: 00        nop
b76e: 00        nop
b76f: 00        nop
b770: 00        nop
b771: 00        nop
b772: 00        nop
b773: 00        nop
b774: 00        nop
b775: 00        nop
b776: 00        nop
b777: 00        nop
b778: 00        nop
b779: 00        nop
b77a: 00        nop
b77b: 00        nop
b77c: 00        nop
b77d: 00        nop
b77e: 00        nop
b77f: 00        nop
b780: 00        nop
b781: 00        nop
b782: 00        nop
b783: 00        nop
b784: 00        nop
b785: 00        nop
b786: 00        nop
b787: 00        nop
b788: 00        nop
b789: 00        nop
b78a: 00        nop
b78b: 00        nop
b78c: 00        nop
b78d: 00        nop
b78e: 00        nop
b78f: 00        nop
b790: 00        nop
b791: 00        nop
b792: 00        nop
b793: 00        nop
b794: 00        nop
b795: 00        nop
b796: 00        nop
b797: 00        nop
b798: 00        nop
b799: 00        nop
b79a: 00        nop
b79b: 00        nop
b79c: 00        nop
b79d: 00        nop
b79e: 00        nop
b79f: 00        nop
b7a0: 00        nop
b7a1: 00        nop
b7a2: 00        nop
b7a3: 00        nop
b7a4: 00        nop
b7a5: 00        nop
b7a6: 00        nop
b7a7: 00        nop
b7a8: 00        nop
b7a9: 00        nop
b7aa: 00        nop
b7ab: 00        nop
b7ac: 00        nop
b7ad: 00        nop
b7ae: 00        nop
b7af: 00        nop
b7b0: 00        nop
b7b1: 00        nop
b7b2: 00        nop
b7b3: 00        nop
b7b4: 00        nop
b7b5: 00        nop
b7b6: 00        nop
b7b7: 00        nop
b7b8: 00        nop
b7b9: 00        nop
b7ba: 00        nop
b7bb: 00        nop
b7bc: 00        nop
b7bd: 00        nop
b7be: 00        nop
b7bf: 00        nop
b7c0: 00        nop
b7c1: 00        nop
b7c2: 00        nop
b7c3: 00        nop
b7c4: 00        nop
b7c5: 00        nop
b7c6: 00        nop
b7c7: 00        nop
b7c8: 00        nop
b7c9: 00        nop
b7ca: 00        nop
b7cb: 00        nop
b7cc: 00        nop
b7cd: 00        nop
b7ce: 00        nop
b7cf: 00        nop
b7d0: 00        nop
b7d1: 00        nop
b7d2: 00        nop
b7d3: 00        nop
b7d4: 00        nop
b7d5: 00        nop
b7d6: 00        nop
b7d7: 00        nop
b7d8: 00        nop
b7d9: 00        nop
b7da: 00        nop
b7db: 00        nop
b7dc: 00        nop
b7dd: 00        nop
b7de: 00        nop
b7df: 00        nop
b7e0: 00        nop
b7e1: 00        nop
b7e2: 00        nop
b7e3: 00        nop
b7e4: 00        nop
b7e5: 00        nop
b7e6: 00        nop
b7e7: 00        nop
b7e8: 00        nop
b7e9: 00        nop
b7ea: 00        nop
b7eb: 00        nop
b7ec: 00        nop
b7ed: 00        nop
b7ee: 00        nop
b7ef: 00        nop
b7f0: 00        nop
b7f1: 00        nop
b7f2: 00        nop
b7f3: 00        nop
b7f4: 00        nop
b7f5: 00        nop
b7f6: 00        nop
b7f7: 00        nop
b7f8: 00        nop
b7f9: 00        nop
b7fa: 00        nop
b7fb: 00        nop
b7fc: 00        nop
b7fd: 00        nop
b7fe: 00        nop
b7ff: 00        nop
b800: 00        nop
b801: 00        nop
b802: 00        nop
b803: 00        nop
b804: 00        nop
b805: 00        nop
b806: 00        nop
b807: 00        nop
b808: 00        nop
b809: 00        nop
b80a: 00        nop
b80b: 00        nop
b80c: 00        nop
b80d: 00        nop
b80e: 00        nop
b80f: 00        nop
b810: 00        nop
b811: 00        nop
b812: 00        nop
b813: 00        nop
b814: 00        nop
b815: 00        nop
b816: 00        nop
b817: 00        nop
b818: 00        nop
b819: 00        nop
b81a: 00        nop
b81b: 00        nop
b81c: 00        nop
b81d: 00        nop
b81e: 00        nop
b81f: 00        nop
b820: 00        nop
b821: 00        nop
b822: 00        nop
b823: 00        nop
b824: 00        nop
b825: 00        nop
b826: 00        nop
b827: 00        nop
b828: 00        nop
b829: 00        nop
b82a: 00        nop
b82b: 00        nop
b82c: 00        nop
b82d: 00        nop
b82e: 00        nop
b82f: 00        nop
b830: 00        nop
b831: 00        nop
b832: 00        nop
b833: 00        nop
b834: 00        nop
b835: 00        nop
b836: 00        nop
b837: 00        nop
b838: 00        nop
b839: 00        nop
b83a: 00        nop
b83b: 00        nop
b83c: 00        nop
b83d: 00        nop
b83e: 00        nop
b83f: 00        nop
b840: 00        nop
b841: 00        nop
b842: 00        nop
b843: 00        nop
b844: 00        nop
b845: 00        nop
b846: 00        nop
b847: 00        nop
b848: 00        nop
b849: 00        nop
b84a: 00        nop
b84b: 00        nop
b84c: 00        nop
b84d: 00        nop
b84e: 00        nop
b84f: 00        nop
b850: 00        nop
b851: 00        nop
b852: 00        nop
b853: 00        nop
b854: 00        nop
b855: 00        nop
b856: 00        nop
b857: 00        nop
b858: 00        nop
b859: 00        nop
b85a: 00        nop
b85b: 00        nop
b85c: 00        nop
b85d: 00        nop
b85e: 00        nop
b85f: 00        nop
b860: 00        nop
b861: 00        nop
b862: 00        nop
b863: 00        nop
b864: 00        nop
b865: 00        nop
b866: 00        nop
b867: 00        nop
b868: 00        nop
b869: 00        nop
b86a: 00        nop
b86b: 00        nop
b86c: 00        nop
b86d: 00        nop
b86e: 00        nop
b86f: 00        nop
b870: 00        nop
b871: 00        nop
b872: 00        nop
b873: 00        nop
b874: 00        nop
b875: 00        nop
b876: 00        nop
b877: 00        nop
b878: 00        nop
b879: 00        nop
b87a: 00        nop
b87b: 00        nop
b87c: 00        nop
b87d: 00        nop
b87e: 00        nop
b87f: 00        nop
b880: 00        nop
b881: 00        nop
b882: 00        nop
b883: 00        nop
b884: 00        nop
b885: 00        nop
b886: 00        nop
b887: 00        nop
b888: 00        nop
b889: 00        nop
b88a: 00        nop
b88b: 00        nop
b88c: 00        nop
b88d: 00        nop
b88e: 00        nop
b88f: 00        nop
b890: 00        nop
b891: 00        nop
b892: 00        nop
b893: 00        nop
b894: 00        nop
b895: 00        nop
b896: 00        nop
b897: 00        nop
b898: 00        nop
b899: 00        nop
b89a: 00        nop
b89b: 00        nop
b89c: 00        nop
b89d: 00        nop
b89e: 00        nop
b89f: 00        nop
b8a0: 00        nop
b8a1: 00        nop
b8a2: 00        nop
b8a3: 00        nop
b8a4: 00        nop
b8a5: 00        nop
b8a6: 00        nop
b8a7: 00        nop
b8a8: 00        nop
b8a9: 00        nop
b8aa: 00        nop
b8ab: 00        nop
b8ac: 00        nop
b8ad: 00        nop
b8ae: 00        nop
b8af: 00        nop
b8b0: 00        nop
b8b1: 00        nop
b8b2: 00        nop
b8b3: 00        nop
b8b4: 00        nop
b8b5: 00        nop
b8b6: 00        nop
b8b7: 00        nop
b8b8: 00        nop
b8b9: 00        nop
b8ba: 00        nop
b8bb: 00        nop
b8bc: 00        nop
b8bd: 00        nop
b8be: 00        nop
b8bf: 00        nop
b8c0: 00        nop
b8c1: 00        nop
b8c2: 00        nop
b8c3: 00        nop
b8c4: 00        nop
b8c5: 00        nop
b8c6: 00        nop
b8c7: 00        nop
b8c8: 00        nop
b8c9: 00        nop
b8ca: 00        nop
b8cb: 00        nop
b8cc: 00        nop
b8cd: 00        nop
b8ce: 00        nop
b8cf: 00        nop
b8d0: 00        nop
b8d1: 00        nop
b8d2: 00        nop
b8d3: 00        nop
b8d4: 00        nop
b8d5: 00        nop
b8d6: 00        nop
b8d7: 00        nop
b8d8: 00        nop
b8d9: 00        nop
b8da: 00        nop
b8db: 00        nop
b8dc: 00        nop
b8dd: 00        nop
b8de: 00        nop
b8df: 00        nop
b8e0: 00        nop
b8e1: 00        nop
b8e2: 00        nop
b8e3: 00        nop
b8e4: 00        nop
b8e5: 00        nop
b8e6: 00        nop
b8e7: 00        nop
b8e8: 00        nop
b8e9: 00        nop
b8ea: 00        nop
b8eb: 00        nop
b8ec: 00        nop
b8ed: 00        nop
b8ee: 00        nop
b8ef: 00        nop
b8f0: 00        nop
b8f1: 00        nop
b8f2: 00        nop
b8f3: 00        nop
b8f4: 00        nop
b8f5: 00        nop
b8f6: 00        nop
b8f7: 00        nop
b8f8: 00        nop
b8f9: 00        nop
b8fa: 00        nop
b8fb: 00        nop
b8fc: 00        nop
b8fd: 00        nop
b8fe: 00        nop
b8ff: 00        nop
b900: 00        nop
b901: 00        nop
b902: 00        nop
b903: 00        nop
b904: 00        nop
b905: 00        nop
b906: 00        nop
b907: 00        nop
b908: 00        nop
b909: 00        nop
b90a: 00        nop
b90b: 00        nop
b90c: 00        nop
b90d: 00        nop
b90e: 00        nop
b90f: 00        nop
b910: 00        nop
b911: 00        nop
b912: 00        nop
b913: 00        nop
b914: 00        nop
b915: 00        nop
b916: 00        nop
b917: 00        nop
b918: 00        nop
b919: 00        nop
b91a: 00        nop
b91b: 00        nop
b91c: 00        nop
b91d: 00        nop
b91e: 00        nop
b91f: 00        nop
b920: 00        nop
b921: 00        nop
b922: 00        nop
b923: 00        nop
b924: 00        nop
b925: 00        nop
b926: 00        nop
b927: 00        nop
b928: 00        nop
b929: 00        nop
b92a: 00        nop
b92b: 00        nop
b92c: 00        nop
b92d: 00        nop
b92e: 00        nop
b92f: 00        nop
b930: 00        nop
b931: 00        nop
b932: 00        nop
b933: 00        nop
b934: 00        nop
b935: 00        nop
b936: 00        nop
b937: 00        nop
b938: 00        nop
b939: 00        nop
b93a: 00        nop
b93b: 00        nop
b93c: 00        nop
b93d: 00        nop
b93e: 00        nop
b93f: 00        nop
b940: 00        nop
b941: 00        nop
b942: 00        nop
b943: 00        nop
b944: 00        nop
b945: 00        nop
b946: 00        nop
b947: 00        nop
b948: 00        nop
b949: 00        nop
b94a: 00        nop
b94b: 00        nop
b94c: 00        nop
b94d: 00        nop
b94e: 00        nop
b94f: 00        nop
b950: 00        nop
b951: 00        nop
b952: 00        nop
b953: 00        nop
b954: 00        nop
b955: 00        nop
b956: 00        nop
b957: 00        nop
b958: 00        nop
b959: 00        nop
b95a: 00        nop
b95b: 00        nop
b95c: 00        nop
b95d: 00        nop
b95e: 00        nop
b95f: 00        nop
b960: 00        nop
b961: 00        nop
b962: 00        nop
b963: 00        nop
b964: 00        nop
b965: 00        nop
b966: 00        nop
b967: 00        nop
b968: 00        nop
b969: 00        nop
b96a: 00        nop
b96b: 00        nop
b96c: 00        nop
b96d: 00        nop
b96e: 00        nop
b96f: 00        nop
b970: 00        nop
b971: 00        nop
b972: 00        nop
b973: 00        nop
b974: 00        nop
b975: 00        nop
b976: 00        nop
b977: 00        nop
b978: 00        nop
b979: 00        nop
b97a: 00        nop
b97b: 00        nop
b97c: 00        nop
b97d: 00        nop
b97e: 00        nop
b97f: 00        nop
b980: 00        nop
b981: 00        nop
b982: 00        nop
b983: 00        nop
b984: 00        nop
b985: 00        nop
b986: 00        nop
b987: 00        nop
b988: 00        nop
b989: 00        nop
b98a: 00        nop
b98b: 00        nop
b98c: 00        nop
b98d: 00        nop
b98e: 00        nop
b98f: 00        nop
b990: 00        nop
b991: 00        nop
b992: 00        nop
b993: 00        nop
b994: 00        nop
b995: 00        nop
b996: 00        nop
b997: 00        nop
b998: 00        nop
b999: 00        nop
b99a: 00        nop
b99b: 00        nop
b99c: 00        nop
b99d: 00        nop
b99e: 00        nop
b99f: 00        nop
b9a0: 00        nop
b9a1: 00        nop
b9a2: 00        nop
b9a3: 00        nop
b9a4: 00        nop
b9a5: 00        nop
b9a6: 00        nop
b9a7: 00        nop
b9a8: 00        nop
b9a9: 00        nop
b9aa: 00        nop
b9ab: 00        nop
b9ac: 00        nop
b9ad: 00        nop
b9ae: 00        nop
b9af: 00        nop
b9b0: 00        nop
b9b1: 00        nop
b9b2: 00        nop
b9b3: 00        nop
b9b4: 00        nop
b9b5: 00        nop
b9b6: 00        nop
b9b7: 00        nop
b9b8: 00        nop
b9b9: 00        nop
b9ba: 00        nop
b9bb: 00        nop
b9bc: 00        nop
b9bd: 00        nop
b9be: 00        nop
b9bf: 00        nop
b9c0: 00        nop
b9c1: 00        nop
b9c2: 00        nop
b9c3: 00        nop
b9c4: 00        nop
b9c5: 00        nop
b9c6: 00        nop
b9c7: 00        nop
b9c8: 00        nop
b9c9: 00        nop
b9ca: 00        nop
b9cb: 00        nop
b9cc: 00        nop
b9cd: 00        nop
b9ce: 00        nop
b9cf: 00        nop
b9d0: 00        nop
b9d1: 00        nop
b9d2: 00        nop
b9d3: 00        nop
b9d4: 00        nop
b9d5: 00        nop
b9d6: 00        nop
b9d7: 00        nop
b9d8: 00        nop
b9d9: 00        nop
b9da: 00        nop
b9db: 00        nop
b9dc: 00        nop
b9dd: 00        nop
b9de: 00        nop
b9df: 00        nop
b9e0: 00        nop
b9e1: 00        nop
b9e2: 00        nop
b9e3: 00        nop
b9e4: 00        nop
b9e5: 00        nop
b9e6: 00        nop
b9e7: 00        nop
b9e8: 00        nop
b9e9: 00        nop
b9ea: 00        nop
b9eb: 00        nop
b9ec: 00        nop
b9ed: 00        nop
b9ee: 00        nop
b9ef: 00        nop
b9f0: 00        nop
b9f1: 00        nop
b9f2: 00        nop
b9f3: 00        nop
b9f4: 00        nop
b9f5: 00        nop
b9f6: 00        nop
b9f7: 00        nop
b9f8: 00        nop
b9f9: 00        nop
b9fa: 00        nop
b9fb: 00        nop
b9fc: 00        nop
b9fd: 00        nop
b9fe: 00        nop
b9ff: 00        nop
ba00: 00        nop
ba01: 00        nop
ba02: 00        nop
ba03: 00        nop
ba04: 00        nop
ba05: 00        nop
ba06: 00        nop
ba07: 00        nop
ba08: 00        nop
ba09: 00        nop
ba0a: 00        nop
ba0b: 00        nop
ba0c: 00        nop
ba0d: 00        nop
ba0e: 00        nop
ba0f: 00        nop
ba10: 00        nop
ba11: 00        nop
ba12: 00        nop
ba13: 00        nop
ba14: 00        nop
ba15: 00        nop
ba16: 00        nop
ba17: 00        nop
ba18: 00        nop
ba19: 00        nop
ba1a: 00        nop
ba1b: 00        nop
ba1c: 00        nop
ba1d: 00        nop
ba1e: 00        nop
ba1f: 00        nop
ba20: 00        nop
ba21: 00        nop
ba22: 00        nop
ba23: 00        nop
ba24: 00        nop
ba25: 00        nop
ba26: 00        nop
ba27: 00        nop
ba28: 00        nop
ba29: 00        nop
ba2a: 00        nop
ba2b: 00        nop
ba2c: 00        nop
ba2d: 00        nop
ba2e: 00        nop
ba2f: 00        nop
ba30: 00        nop
ba31: 00        nop
ba32: 00        nop
ba33: 00        nop
ba34: 00        nop
ba35: 00        nop
ba36: 00        nop
ba37: 00        nop
ba38: 00        nop
ba39: 00        nop
ba3a: 00        nop
ba3b: 00        nop
ba3c: 00        nop
ba3d: 00        nop
ba3e: 00        nop
ba3f: 00        nop
ba40: 00        nop
ba41: 00        nop
ba42: 00        nop
ba43: 00        nop
ba44: 00        nop
ba45: 00        nop
ba46: 00        nop
ba47: 00        nop
ba48: 00        nop
ba49: 00        nop
ba4a: 00        nop
ba4b: 00        nop
ba4c: 00        nop
ba4d: 00        nop
ba4e: 00        nop
ba4f: 00        nop
ba50: 00        nop
ba51: 00        nop
ba52: 00        nop
ba53: 00        nop
ba54: 00        nop
ba55: 00        nop
ba56: 00        nop
ba57: 00        nop
ba58: 00        nop
ba59: 00        nop
ba5a: 00        nop
ba5b: 00        nop
ba5c: 00        nop
ba5d: 00        nop
ba5e: 00        nop
ba5f: 00        nop
ba60: 00        nop
ba61: 00        nop
ba62: 00        nop
ba63: 00        nop
ba64: 00        nop
ba65: 00        nop
ba66: 00        nop
ba67: 00        nop
ba68: 00        nop
ba69: 00        nop
ba6a: 00        nop
ba6b: 00        nop
ba6c: 00        nop
ba6d: 00        nop
ba6e: 00        nop
ba6f: 00        nop
ba70: 00        nop
ba71: 00        nop
ba72: 00        nop
ba73: 00        nop
ba74: 00        nop
ba75: 00        nop
ba76: 00        nop
ba77: 00        nop
ba78: 00        nop
ba79: 00        nop
ba7a: 00        nop
ba7b: 00        nop
ba7c: 00        nop
ba7d: 00        nop
ba7e: 00        nop
ba7f: 00        nop
ba80: 00        nop
ba81: 00        nop
ba82: 00        nop
ba83: 00        nop
ba84: 00        nop
ba85: 00        nop
ba86: 00        nop
ba87: 00        nop
ba88: 00        nop
ba89: 00        nop
ba8a: 00        nop
ba8b: 00        nop
ba8c: 00        nop
ba8d: 00        nop
ba8e: 00        nop
ba8f: 00        nop
ba90: 00        nop
ba91: 00        nop
ba92: 00        nop
ba93: 00        nop
ba94: 00        nop
ba95: 00        nop
ba96: 00        nop
ba97: 00        nop
ba98: 00        nop
ba99: 00        nop
ba9a: 00        nop
ba9b: 00        nop
ba9c: 00        nop
ba9d: 00        nop
ba9e: 00        nop
ba9f: 00        nop
baa0: 00        nop
baa1: 00        nop
baa2: 00        nop
baa3: 00        nop
baa4: 00        nop
baa5: 00        nop
baa6: 00        nop
baa7: 00        nop
baa8: 00        nop
baa9: 00        nop
baaa: 00        nop
baab: 00        nop
baac: 00        nop
baad: 00        nop
baae: 00        nop
baaf: 00        nop
bab0: 00        nop
bab1: 00        nop
bab2: 00        nop
bab3: 00        nop
bab4: 00        nop
bab5: 00        nop
bab6: 00        nop
bab7: 00        nop
bab8: 00        nop
bab9: 00        nop
baba: 00        nop
babb: 00        nop
babc: 00        nop
babd: 00        nop
babe: 00        nop
babf: 00        nop
bac0: 00        nop
bac1: 00        nop
bac2: 00        nop
bac3: 00        nop
bac4: 00        nop
bac5: 00        nop
bac6: 00        nop
bac7: 00        nop
bac8: 00        nop
bac9: 00        nop
baca: 00        nop
bacb: 00        nop
bacc: 00        nop
bacd: 00        nop
bace: 00        nop
bacf: 00        nop
bad0: 00        nop
bad1: 00        nop
bad2: 00        nop
bad3: 00        nop
bad4: 00        nop
bad5: 00        nop
bad6: 00        nop
bad7: 00        nop
bad8: 00        nop
bad9: 00        nop
bada: 00        nop
badb: 00        nop
badc: 00        nop
badd: 00        nop
bade: 00        nop
badf: 00        nop
bae0: 00        nop
bae1: 00        nop
bae2: 00        nop
bae3: 00        nop
bae4: 00        nop
bae5: 00        nop
bae6: 00        nop
bae7: 00        nop
bae8: 00        nop
bae9: 00        nop
baea: 00        nop
baeb: 00        nop
baec: 00        nop
baed: 00        nop
baee: 00        nop
baef: 00        nop
baf0: 00        nop
baf1: 00        nop
baf2: 00        nop
baf3: 00        nop
baf4: 00        nop
baf5: 00        nop
baf6: 00        nop
baf7: 00        nop
baf8: 00        nop
baf9: 00        nop
bafa: 00        nop
bafb: 00        nop
bafc: 00        nop
bafd: 00        nop
bafe: 00        nop
baff: 00        nop
bb00: 00        nop
bb01: 00        nop
bb02: 00        nop
bb03: 00        nop
bb04: 00        nop
bb05: 00        nop
bb06: 00        nop
bb07: 00        nop
bb08: 00        nop
bb09: 00        nop
bb0a: 00        nop
bb0b: 00        nop
bb0c: 00        nop
bb0d: 00        nop
bb0e: 00        nop
bb0f: 00        nop
bb10: 00        nop
bb11: 00        nop
bb12: 00        nop
bb13: 00        nop
bb14: 00        nop
bb15: 00        nop
bb16: 00        nop
bb17: 00        nop
bb18: 00        nop
bb19: 00        nop
bb1a: 00        nop
bb1b: 00        nop
bb1c: 00        nop
bb1d: 00        nop
bb1e: 00        nop
bb1f: 00        nop
bb20: 00        nop
bb21: 00        nop
bb22: 00        nop
bb23: 00        nop
bb24: 00        nop
bb25: 00        nop
bb26: 00        nop
bb27: 00        nop
bb28: 00        nop
bb29: 00        nop
bb2a: 00        nop
bb2b: 00        nop
bb2c: 00        nop
bb2d: 00        nop
bb2e: 00        nop
bb2f: 00        nop
bb30: 00        nop
bb31: 00        nop
bb32: 00        nop
bb33: 00        nop
bb34: 00        nop
bb35: 00        nop
bb36: 00        nop
bb37: 00        nop
bb38: 00        nop
bb39: 00        nop
bb3a: 00        nop
bb3b: 00        nop
bb3c: 00        nop
bb3d: 00        nop
bb3e: 00        nop
bb3f: 00        nop
bb40: 00        nop
bb41: 00        nop
bb42: 00        nop
bb43: 00        nop
bb44: 00        nop
bb45: 00        nop
bb46: 00        nop
bb47: 00        nop
bb48: 00        nop
bb49: 00        nop
bb4a: 00        nop
bb4b: 00        nop
bb4c: 00        nop
bb4d: 00        nop
bb4e: 00        nop
bb4f: 00        nop
bb50: 00        nop
bb51: 00        nop
bb52: 00        nop
bb53: 00        nop
bb54: 00        nop
bb55: 00        nop
bb56: 00        nop
bb57: 00        nop
bb58: 00        nop
bb59: 00        nop
bb5a: 00        nop
bb5b: 00        nop
bb5c: 00        nop
bb5d: 00        nop
bb5e: 00        nop
bb5f: 00        nop
bb60: 00        nop
bb61: 00        nop
bb62: 00        nop
bb63: 00        nop
bb64: 00        nop
bb65: 00        nop
bb66: 00        nop
bb67: 00        nop
bb68: 00        nop
bb69: 00        nop
bb6a: 00        nop
bb6b: 00        nop
bb6c: 00        nop
bb6d: 00        nop
bb6e: 00        nop
bb6f: 00        nop
bb70: 00        nop
bb71: 00        nop
bb72: 00        nop
bb73: 00        nop
bb74: 00        nop
bb75: 00        nop
bb76: 00        nop
bb77: 00        nop
bb78: 00        nop
bb79: 00        nop
bb7a: 00        nop
bb7b: 00        nop
bb7c: 00        nop
bb7d: 00        nop
bb7e: 00        nop
bb7f: 00        nop
bb80: 00        nop
bb81: 00        nop
bb82: 00        nop
bb83: 00        nop
bb84: 00        nop
bb85: 00        nop
bb86: 00        nop
bb87: 00        nop
bb88: 00        nop
bb89: 00        nop
bb8a: 00        nop
bb8b: 00        nop
bb8c: 00        nop
bb8d: 00        nop
bb8e: 00        nop
bb8f: 00        nop
bb90: 00        nop
bb91: 00        nop
bb92: 00        nop
bb93: 00        nop
bb94: 00        nop
bb95: 00        nop
bb96: 00        nop
bb97: 00        nop
bb98: 00        nop
bb99: 00        nop
bb9a: 00        nop
bb9b: 00        nop
bb9c: 00        nop
bb9d: 00        nop
bb9e: 00        nop
bb9f: 00        nop
bba0: 00        nop
bba1: 00        nop
bba2: 00        nop
bba3: 00        nop
bba4: 00        nop
bba5: 00        nop
bba6: 00        nop
bba7: 00        nop
bba8: 00        nop
bba9: 00        nop
bbaa: 00        nop
bbab: 00        nop
bbac: 00        nop
bbad: 00        nop
bbae: 00        nop
bbaf: 00        nop
bbb0: 00        nop
bbb1: 00        nop
bbb2: 00        nop
bbb3: 00        nop
bbb4: 00        nop
bbb5: 00        nop
bbb6: 00        nop
bbb7: 00        nop
bbb8: 00        nop
bbb9: 00        nop
bbba: 00        nop
bbbb: 00        nop
bbbc: 00        nop
bbbd: 00        nop
bbbe: 00        nop
bbbf: 00        nop
bbc0: 00        nop
bbc1: 00        nop
bbc2: 00        nop
bbc3: 00        nop
bbc4: 00        nop
bbc5: 00        nop
bbc6: 00        nop
bbc7: 00        nop
bbc8: 00        nop
bbc9: 00        nop
bbca: 00        nop
bbcb: 00        nop
bbcc: 00        nop
bbcd: 00        nop
bbce: 00        nop
bbcf: 00        nop
bbd0: 00        nop
bbd1: 00        nop
bbd2: 00        nop
bbd3: 00        nop
bbd4: 00        nop
bbd5: 00        nop
bbd6: 00        nop
bbd7: 00        nop
bbd8: 00        nop
bbd9: 00        nop
bbda: 00        nop
bbdb: 00        nop
bbdc: 00        nop
bbdd: 00        nop
bbde: 00        nop
bbdf: 00        nop
bbe0: 00        nop
bbe1: 00        nop
bbe2: 00        nop
bbe3: 00        nop
bbe4: 00        nop
bbe5: 00        nop
bbe6: 00        nop
bbe7: 00        nop
bbe8: 00        nop
bbe9: 00        nop
bbea: 00        nop
bbeb: 00        nop
bbec: 00        nop
bbed: 00        nop
bbee: 00        nop
bbef: 00        nop
bbf0: 00        nop
bbf1: 00        nop
bbf2: 00        nop
bbf3: 00        nop
bbf4: 00        nop
bbf5: 00        nop
bbf6: 00        nop
bbf7: 00        nop
bbf8: 00        nop
bbf9: 00        nop
bbfa: 00        nop
bbfb: 00        nop
bbfc: 00        nop
bbfd: 00        nop
bbfe: 00        nop
bbff: 00        nop
bc00: 00        nop
bc01: 00        nop
bc02: 00        nop
bc03: 00        nop
bc04: 00        nop
bc05: 00        nop
bc06: 00        nop
bc07: 00        nop
bc08: 00        nop
bc09: 00        nop
bc0a: 00        nop
bc0b: 00        nop
bc0c: 00        nop
bc0d: 00        nop
bc0e: 00        nop
bc0f: 00        nop
bc10: 00        nop
bc11: 00        nop
bc12: 00        nop
bc13: 00        nop
bc14: 00        nop
bc15: 00        nop
bc16: 00        nop
bc17: 00        nop
bc18: 00        nop
bc19: 00        nop
bc1a: 00        nop
bc1b: 00        nop
bc1c: 00        nop
bc1d: 00        nop
bc1e: 00        nop
bc1f: 00        nop
bc20: 00        nop
bc21: 00        nop
bc22: 00        nop
bc23: 00        nop
bc24: 00        nop
bc25: 00        nop
bc26: 00        nop
bc27: 00        nop
bc28: 00        nop
bc29: 00        nop
bc2a: 00        nop
bc2b: 00        nop
bc2c: 00        nop
bc2d: 00        nop
bc2e: 00        nop
bc2f: 00        nop
bc30: 00        nop
bc31: 00        nop
bc32: 00        nop
bc33: 00        nop
bc34: 00        nop
bc35: 00        nop
bc36: 00        nop
bc37: 00        nop
bc38: 00        nop
bc39: 00        nop
bc3a: 00        nop
bc3b: 00        nop
bc3c: 00        nop
bc3d: 00        nop
bc3e: 00        nop
bc3f: 00        nop
bc40: 00        nop
bc41: 00        nop
bc42: 00        nop
bc43: 00        nop
bc44: 00        nop
bc45: 00        nop
bc46: 00        nop
bc47: 00        nop
bc48: 00        nop
bc49: 00        nop
bc4a: 00        nop
bc4b: 00        nop
bc4c: 00        nop
bc4d: 00        nop
bc4e: 00        nop
bc4f: 00        nop
bc50: 00        nop
bc51: 00        nop
bc52: 00        nop
bc53: 00        nop
bc54: 00        nop
bc55: 00        nop
bc56: 00        nop
bc57: 00        nop
bc58: 00        nop
bc59: 00        nop
bc5a: 00        nop
bc5b: 00        nop
bc5c: 00        nop
bc5d: 00        nop
bc5e: 00        nop
bc5f: 00        nop
bc60: 00        nop
bc61: 00        nop
bc62: 00        nop
bc63: 00        nop
bc64: 00        nop
bc65: 00        nop
bc66: 00        nop
bc67: 00        nop
bc68: 00        nop
bc69: 00        nop
bc6a: 00        nop
bc6b: 00        nop
bc6c: 00        nop
bc6d: 00        nop
bc6e: 00        nop
bc6f: 00        nop
bc70: 00        nop
bc71: 00        nop
bc72: 00        nop
bc73: 00        nop
bc74: 00        nop
bc75: 00        nop
bc76: 00        nop
bc77: 00        nop
bc78: 00        nop
bc79: 00        nop
bc7a: 00        nop
bc7b: 00        nop
bc7c: 00        nop
bc7d: 00        nop
bc7e: 00        nop
bc7f: 00        nop
bc80: 00        nop
bc81: 00        nop
bc82: 00        nop
bc83: 00        nop
bc84: 00        nop
bc85: 00        nop
bc86: 00        nop
bc87: 00        nop
bc88: 00        nop
bc89: 00        nop
bc8a: 00        nop
bc8b: 00        nop
bc8c: 00        nop
bc8d: 00        nop
bc8e: 00        nop
bc8f: 00        nop
bc90: 00        nop
bc91: 00        nop
bc92: 00        nop
bc93: 00        nop
bc94: 00        nop
bc95: 00        nop
bc96: 00        nop
bc97: 00        nop
bc98: 00        nop
bc99: 00        nop
bc9a: 00        nop
bc9b: 00        nop
bc9c: 00        nop
bc9d: 00        nop
bc9e: 00        nop
bc9f: 00        nop
bca0: 00        nop
bca1: 00        nop
bca2: 00        nop
bca3: 00        nop
bca4: 00        nop
bca5: 00        nop
bca6: 00        nop
bca7: 00        nop
bca8: 00        nop
bca9: 00        nop
bcaa: 00        nop
bcab: 00        nop
bcac: 00        nop
bcad: 00        nop
bcae: 00        nop
bcaf: 00        nop
bcb0: 00        nop
bcb1: 00        nop
bcb2: 00        nop
bcb3: 00        nop
bcb4: 00        nop
bcb5: 00        nop
bcb6: 00        nop
bcb7: 00        nop
bcb8: 00        nop
bcb9: 00        nop
bcba: 00        nop
bcbb: 00        nop
bcbc: 00        nop
bcbd: 00        nop
bcbe: 00        nop
bcbf: 00        nop
bcc0: 00        nop
bcc1: 00        nop
bcc2: 00        nop
bcc3: 00        nop
bcc4: 00        nop
bcc5: 00        nop
bcc6: 00        nop
bcc7: 00        nop
bcc8: 00        nop
bcc9: 00        nop
bcca: 00        nop
bccb: 00        nop
bccc: 00        nop
bccd: 00        nop
bcce: 00        nop
bccf: 00        nop
bcd0: 00        nop
bcd1: 00        nop
bcd2: 00        nop
bcd3: 00        nop
bcd4: 00        nop
bcd5: 00        nop
bcd6: 00        nop
bcd7: 00        nop
bcd8: 00        nop
bcd9: 00        nop
bcda: 00        nop
bcdb: 00        nop
bcdc: 00        nop
bcdd: 00        nop
bcde: 00        nop
bcdf: 00        nop
bce0: 00        nop
bce1: 00        nop
bce2: 00        nop
bce3: 00        nop
bce4: 00        nop
bce5: 00        nop
bce6: 00        nop
bce7: 00        nop
bce8: 00        nop
bce9: 00        nop
bcea: 00        nop
bceb: 00        nop
bcec: 00        nop
bced: 00        nop
bcee: 00        nop
bcef: 00        nop
bcf0: 00        nop
bcf1: 00        nop
bcf2: 00        nop
bcf3: 00        nop
bcf4: 00        nop
bcf5: 00        nop
bcf6: 00        nop
bcf7: 00        nop
bcf8: 00        nop
bcf9: 00        nop
bcfa: 00        nop
bcfb: 00        nop
bcfc: 00        nop
bcfd: 00        nop
bcfe: 00        nop
bcff: 00        nop
bd00: 00        nop
bd01: 00        nop
bd02: 00        nop
bd03: 00        nop
bd04: 00        nop
bd05: 00        nop
bd06: 00        nop
bd07: 00        nop
bd08: 00        nop
bd09: 00        nop
bd0a: 00        nop
bd0b: 00        nop
bd0c: 00        nop
bd0d: 00        nop
bd0e: 00        nop
bd0f: 00        nop
bd10: 00        nop
bd11: 00        nop
bd12: 00        nop
bd13: 00        nop
bd14: 00        nop
bd15: 00        nop
bd16: 00        nop
bd17: 00        nop
bd18: 00        nop
bd19: 00        nop
bd1a: 00        nop
bd1b: 00        nop
bd1c: 00        nop
bd1d: 00        nop
bd1e: 00        nop
bd1f: 00        nop
bd20: 00        nop
bd21: 00        nop
bd22: 00        nop
bd23: 00        nop
bd24: 00        nop
bd25: 00        nop
bd26: 00        nop
bd27: 00        nop
bd28: 00        nop
bd29: 00        nop
bd2a: 00        nop
bd2b: 00        nop
bd2c: 00        nop
bd2d: 00        nop
bd2e: 00        nop
bd2f: 00        nop
bd30: 00        nop
bd31: 00        nop
bd32: 00        nop
bd33: 00        nop
bd34: 00        nop
bd35: 00        nop
bd36: 00        nop
bd37: 00        nop
bd38: 00        nop
bd39: 00        nop
bd3a: 00        nop
bd3b: 00        nop
bd3c: 00        nop
bd3d: 00        nop
bd3e: 00        nop
bd3f: 00        nop
bd40: 00        nop
bd41: 00        nop
bd42: 00        nop
bd43: 00        nop
bd44: 00        nop
bd45: 00        nop
bd46: 00        nop
bd47: 00        nop
bd48: 00        nop
bd49: 00        nop
bd4a: 00        nop
bd4b: 00        nop
bd4c: 00        nop
bd4d: 00        nop
bd4e: 00        nop
bd4f: 00        nop
bd50: 00        nop
bd51: 00        nop
bd52: 00        nop
bd53: 00        nop
bd54: 00        nop
bd55: 00        nop
bd56: 00        nop
bd57: 00        nop
bd58: 00        nop
bd59: 00        nop
bd5a: 00        nop
bd5b: 00        nop
bd5c: 00        nop
bd5d: 00        nop
bd5e: 00        nop
bd5f: 00        nop
bd60: 00        nop
bd61: 00        nop
bd62: 00        nop
bd63: 00        nop
bd64: 00        nop
bd65: 00        nop
bd66: 00        nop
bd67: 00        nop
bd68: 00        nop
bd69: 00        nop
bd6a: 00        nop
bd6b: 00        nop
bd6c: 00        nop
bd6d: 00        nop
bd6e: 00        nop
bd6f: 00        nop
bd70: 00        nop
bd71: 00        nop
bd72: 00        nop
bd73: 00        nop
bd74: 00        nop
bd75: 00        nop
bd76: 00        nop
bd77: 00        nop
bd78: 00        nop
bd79: 00        nop
bd7a: 00        nop
bd7b: 00        nop
bd7c: 00        nop
bd7d: 00        nop
bd7e: 00        nop
bd7f: 00        nop
bd80: 00        nop
bd81: 00        nop
bd82: 00        nop
bd83: 00        nop
bd84: 00        nop
bd85: 00        nop
bd86: 00        nop
bd87: 00        nop
bd88: 00        nop
bd89: 00        nop
bd8a: 00        nop
bd8b: 00        nop
bd8c: 00        nop
bd8d: 00        nop
bd8e: 00        nop
bd8f: 00        nop
bd90: 00        nop
bd91: 00        nop
bd92: 00        nop
bd93: 00        nop
bd94: 00        nop
bd95: 00        nop
bd96: 00        nop
bd97: 00        nop
bd98: 00        nop
bd99: 00        nop
bd9a: 00        nop
bd9b: 00        nop
bd9c: 00        nop
bd9d: 00        nop
bd9e: 00        nop
bd9f: 00        nop
bda0: 00        nop
bda1: 00        nop
bda2: 00        nop
bda3: 00        nop
bda4: 00        nop
bda5: 00        nop
bda6: 00        nop
bda7: 00        nop
bda8: 00        nop
bda9: 00        nop
bdaa: 00        nop
bdab: 00        nop
bdac: 00        nop
bdad: 00        nop
bdae: 00        nop
bdaf: 00        nop
bdb0: 00        nop
bdb1: 00        nop
bdb2: 00        nop
bdb3: 00        nop
bdb4: 00        nop
bdb5: 00        nop
bdb6: 00        nop
bdb7: 00        nop
bdb8: 00        nop
bdb9: 00        nop
bdba: 00        nop
bdbb: 00        nop
bdbc: 00        nop
bdbd: 00        nop
bdbe: 00        nop
bdbf: 00        nop
bdc0: 00        nop
bdc1: 00        nop
bdc2: 00        nop
bdc3: 00        nop
bdc4: 00        nop
bdc5: 00        nop
bdc6: 00        nop
bdc7: 00        nop
bdc8: 00        nop
bdc9: 00        nop
bdca: 00        nop
bdcb: 00        nop
bdcc: 00        nop
bdcd: 00        nop
bdce: 00        nop
bdcf: 00        nop
bdd0: 00        nop
bdd1: 00        nop
bdd2: 00        nop
bdd3: 00        nop
bdd4: 00        nop
bdd5: 00        nop
bdd6: 00        nop
bdd7: 00        nop
bdd8: 00        nop
bdd9: 00        nop
bdda: 00        nop
bddb: 00        nop
bddc: 00        nop
bddd: 00        nop
bdde: 00        nop
bddf: 00        nop
bde0: 00        nop
bde1: 00        nop
bde2: 00        nop
bde3: 00        nop
bde4: 00        nop
bde5: 00        nop
bde6: 00        nop
bde7: 00        nop
bde8: 00        nop
bde9: 00        nop
bdea: 00        nop
bdeb: 00        nop
bdec: 00        nop
bded: 00        nop
bdee: 00        nop
bdef: 00        nop
bdf0: 00        nop
bdf1: 00        nop
bdf2: 00        nop
bdf3: 00        nop
bdf4: 00        nop
bdf5: 00        nop
bdf6: 00        nop
bdf7: 00        nop
bdf8: 00        nop
bdf9: 00        nop
bdfa: 00        nop
bdfb: 00        nop
bdfc: 00        nop
bdfd: 00        nop
bdfe: 00        nop
bdff: 00        nop
be00: 00        nop
be01: 00        nop
be02: 00        nop
be03: 00        nop
be04: 00        nop
be05: 00        nop
be06: 00        nop
be07: 00        nop
be08: 00        nop
be09: 00        nop
be0a: 00        nop
be0b: 00        nop
be0c: 00        nop
be0d: 00        nop
be0e: 00        nop
be0f: 00        nop
be10: 00        nop
be11: 00        nop
be12: 00        nop
be13: 00        nop
be14: 00        nop
be15: 00        nop
be16: 00        nop
be17: 00        nop
be18: 00        nop
be19: 00        nop
be1a: 00        nop
be1b: 00        nop
be1c: 00        nop
be1d: 00        nop
be1e: 00        nop
be1f: 00        nop
be20: 00        nop
be21: 00        nop
be22: 00        nop
be23: 00        nop
be24: 00        nop
be25: 00        nop
be26: 00        nop
be27: 00        nop
be28: 00        nop
be29: 00        nop
be2a: 00        nop
be2b: 00        nop
be2c: 00        nop
be2d: 00        nop
be2e: 00        nop
be2f: 00        nop
be30: 00        nop
be31: 00        nop
be32: 00        nop
be33: 00        nop
be34: 00        nop
be35: 00        nop
be36: 00        nop
be37: 00        nop
be38: 00        nop
be39: 00        nop
be3a: 00        nop
be3b: 00        nop
be3c: 00        nop
be3d: 00        nop
be3e: 00        nop
be3f: 00        nop
be40: 00        nop
be41: 00        nop
be42: 00        nop
be43: 00        nop
be44: 00        nop
be45: 00        nop
be46: 00        nop
be47: 00        nop
be48: 00        nop
be49: 00        nop
be4a: 00        nop
be4b: 00        nop
be4c: 00        nop
be4d: 00        nop
be4e: 00        nop
be4f: 00        nop
be50: 00        nop
be51: 00        nop
be52: 00        nop
be53: 00        nop
be54: 00        nop
be55: 00        nop
be56: 00        nop
be57: 00        nop
be58: 00        nop
be59: 00        nop
be5a: 00        nop
be5b: 00        nop
be5c: 00        nop
be5d: 00        nop
be5e: 00        nop
be5f: 00        nop
be60: 00        nop
be61: 00        nop
be62: 00        nop
be63: 00        nop
be64: 00        nop
be65: 00        nop
be66: 00        nop
be67: 00        nop
be68: 00        nop
be69: 00        nop
be6a: 00        nop
be6b: 00        nop
be6c: 00        nop
be6d: 00        nop
be6e: 00        nop
be6f: 00        nop
be70: 00        nop
be71: 00        nop
be72: 00        nop
be73: 00        nop
be74: 00        nop
be75: 00        nop
be76: 00        nop
be77: 00        nop
be78: 00        nop
be79: 00        nop
be7a: 00        nop
be7b: 00        nop
be7c: 00        nop
be7d: 00        nop
be7e: 00        nop
be7f: 00        nop
be80: 00        nop
be81: 00        nop
be82: 00        nop
be83: 00        nop
be84: 00        nop
be85: 00        nop
be86: 00        nop
be87: 00        nop
be88: 00        nop
be89: 00        nop
be8a: 00        nop
be8b: 00        nop
be8c: 00        nop
be8d: 00        nop
be8e: 00        nop
be8f: 00        nop
be90: 00        nop
be91: 00        nop
be92: 00        nop
be93: 00        nop
be94: 00        nop
be95: 00        nop
be96: 00        nop
be97: 00        nop
be98: 00        nop
be99: 00        nop
be9a: 00        nop
be9b: 00        nop
be9c: 00        nop
be9d: 00        nop
be9e: 00        nop
be9f: 00        nop
bea0: 00        nop
bea1: 00        nop
bea2: 00        nop
bea3: 00        nop
bea4: 00        nop
bea5: 00        nop
bea6: 00        nop
bea7: 00        nop
bea8: 00        nop
bea9: 00        nop
beaa: 00        nop
beab: 00        nop
beac: 00        nop
bead: 00        nop
beae: 00        nop
beaf: 00        nop
beb0: 00        nop
beb1: 00        nop
beb2: 00        nop
beb3: 00        nop
beb4: 00        nop
beb5: 00        nop
beb6: 00        nop
beb7: 00        nop
beb8: 00        nop
beb9: 00        nop
beba: 00        nop
bebb: 00        nop
bebc: 00        nop
bebd: 00        nop
bebe: 00        nop
bebf: 00        nop
bec0: 00        nop
bec1: 00        nop
bec2: 00        nop
bec3: 00        nop
bec4: 00        nop
bec5: 00        nop
bec6: 00        nop
bec7: 00        nop
bec8: 00        nop
bec9: 00        nop
beca: 00        nop
becb: 00        nop
becc: 00        nop
becd: 00        nop
bece: 00        nop
becf: 00        nop
bed0: 00        nop
bed1: 00        nop
bed2: 00        nop
bed3: 00        nop
bed4: 00        nop
bed5: 00        nop
bed6: 00        nop
bed7: 00        nop
bed8: 00        nop
bed9: 00        nop
beda: 00        nop
bedb: 00        nop
bedc: 00        nop
bedd: 00        nop
bede: 00        nop
bedf: 00        nop
bee0: 00        nop
bee1: 00        nop
bee2: 00        nop
bee3: 00        nop
bee4: 00        nop
bee5: 00        nop
bee6: 00        nop
bee7: 00        nop
bee8: 00        nop
bee9: 00        nop
beea: 00        nop
beeb: 00        nop
beec: 00        nop
beed: 00        nop
beee: 00        nop
beef: 00        nop
bef0: 00        nop
bef1: 00        nop
bef2: 00        nop
bef3: 00        nop
bef4: 00        nop
bef5: 00        nop
bef6: 00        nop
bef7: 00        nop
bef8: 00        nop
bef9: 00        nop
befa: 00        nop
befb: 00        nop
befc: 00        nop
befd: 00        nop
befe: 00        nop
beff: 00        nop
bf00: 00        nop
bf01: 00        nop
bf02: 00        nop
bf03: 00        nop
bf04: 00        nop
bf05: 00        nop
bf06: 00        nop
bf07: 00        nop
bf08: 00        nop
bf09: 00        nop
bf0a: 00        nop
bf0b: 00        nop
bf0c: 00        nop
bf0d: 00        nop
bf0e: 00        nop
bf0f: 00        nop
bf10: 00        nop
bf11: 00        nop
bf12: 00        nop
bf13: 00        nop
bf14: 00        nop
bf15: 00        nop
bf16: 00        nop
bf17: 00        nop
bf18: 00        nop
bf19: 00        nop
bf1a: 00        nop
bf1b: 00        nop
bf1c: 00        nop
bf1d: 00        nop
bf1e: 00        nop
bf1f: 00        nop
bf20: 00        nop
bf21: 00        nop
bf22: 00        nop
bf23: 00        nop
bf24: 00        nop
bf25: 00        nop
bf26: 00        nop
bf27: 00        nop
bf28: 00        nop
bf29: 00        nop
bf2a: 00        nop
bf2b: 00        nop
bf2c: 00        nop
bf2d: 00        nop
bf2e: 00        nop
bf2f: 00        nop
bf30: 00        nop
bf31: 00        nop
bf32: 00        nop
bf33: 00        nop
bf34: 00        nop
bf35: 00        nop
bf36: 00        nop
bf37: 00        nop
bf38: 00        nop
bf39: 00        nop
bf3a: 00        nop
bf3b: 00        nop
bf3c: 00        nop
bf3d: 00        nop
bf3e: 00        nop
bf3f: 00        nop
bf40: 00        nop
bf41: 00        nop
bf42: 00        nop
bf43: 00        nop
bf44: 00        nop
bf45: 00        nop
bf46: 00        nop
bf47: 00        nop
bf48: 00        nop
bf49: 00        nop
bf4a: 00        nop
bf4b: 00        nop
bf4c: 00        nop
bf4d: 00        nop
bf4e: 00        nop
bf4f: 00        nop
bf50: 00        nop
bf51: 00        nop
bf52: 00        nop
bf53: 00        nop
bf54: 00        nop
bf55: 00        nop
bf56: 00        nop
bf57: 00        nop
bf58: 00        nop
bf59: 00        nop
bf5a: 00        nop
bf5b: 00        nop
bf5c: 00        nop
bf5d: 00        nop
bf5e: 00        nop
bf5f: 00        nop
bf60: 00        nop
bf61: 00        nop
bf62: 00        nop
bf63: 00        nop
bf64: 00        nop
bf65: 00        nop
bf66: 00        nop
bf67: 00        nop
bf68: 00        nop
bf69: 00        nop
bf6a: 00        nop
bf6b: 00        nop
bf6c: 00        nop
bf6d: 00        nop
bf6e: 00        nop
bf6f: 00        nop
bf70: 00        nop
bf71: 00        nop
bf72: 00        nop
bf73: 00        nop
bf74: 00        nop
bf75: 00        nop
bf76: 00        nop
bf77: 00        nop
bf78: 00        nop
bf79: 00        nop
bf7a: 00        nop
bf7b: 00        nop
bf7c: 00        nop
bf7d: 00        nop
bf7e: 00        nop
bf7f: 00        nop
bf80: 00        nop
bf81: 00        nop
bf82: 00        nop
bf83: 00        nop
bf84: 00        nop
bf85: 00        nop
bf86: 00        nop
bf87: 00        nop
bf88: 00        nop
bf89: 00        nop
bf8a: 00        nop
bf8b: 00        nop
bf8c: 00        nop
bf8d: 00        nop
bf8e: 00        nop
bf8f: 00        nop
bf90: 00        nop
bf91: 00        nop
bf92: 00        nop
bf93: 00        nop
bf94: 00        nop
bf95: 00        nop
bf96: 00        nop
bf97: 00        nop
bf98: 00        nop
bf99: 00        nop
bf9a: 00        nop
bf9b: 00        nop
bf9c: 00        nop
bf9d: 00        nop
bf9e: 00        nop
bf9f: 00        nop
bfa0: 00        nop
bfa1: 00        nop
bfa2: 00        nop
bfa3: 00        nop
bfa4: 00        nop
bfa5: 00        nop
bfa6: 00        nop
bfa7: 00        nop
bfa8: 00        nop
bfa9: 00        nop
bfaa: 00        nop
bfab: 00        nop
bfac: 00        nop
bfad: 00        nop
bfae: 00        nop
bfaf: 00        nop
bfb0: 00        nop
bfb1: 00        nop
bfb2: 00        nop
bfb3: 00        nop
bfb4: 00        nop
bfb5: 00        nop
bfb6: 00        nop
bfb7: 00        nop
bfb8: 00        nop
bfb9: 00        nop
bfba: 00        nop
bfbb: 00        nop
bfbc: 00        nop
bfbd: 00        nop
bfbe: 00        nop
bfbf: 00        nop
bfc0: 00        nop
bfc1: 00        nop
bfc2: 00        nop
bfc3: 00        nop
bfc4: 00        nop
bfc5: 00        nop
bfc6: 00        nop
bfc7: 00        nop
bfc8: 00        nop
bfc9: 00        nop
bfca: 00        nop
bfcb: 00        nop
bfcc: 00        nop
bfcd: 00        nop
bfce: 00        nop
bfcf: 00        nop
bfd0: 00        nop
bfd1: 00        nop
bfd2: 00        nop
bfd3: 00        nop
bfd4: 00        nop
bfd5: 00        nop
bfd6: 00        nop
bfd7: 00        nop
bfd8: 00        nop
bfd9: 00        nop
bfda: 00        nop
bfdb: 00        nop
bfdc: 00        nop
bfdd: 00        nop
bfde: 00        nop
bfdf: 00        nop
bfe0: 00        nop
bfe1: 00        nop
bfe2: 00        nop
bfe3: 00        nop
bfe4: 00        nop
bfe5: 00        nop
bfe6: 00        nop
bfe7: 00        nop
bfe8: 00        nop
bfe9: 00        nop
bfea: 00        nop
bfeb: 00        nop
bfec: 00        nop
bfed: 00        nop
bfee: 00        nop
bfef: 00        nop
bff0: 00        nop
bff1: 00        nop
bff2: 00        nop
bff3: 00        nop
bff4: 00        nop
bff5: 00        nop
bff6: 00        nop
bff7: 00        nop
bff8: 00        nop
bff9: c1        pop  bc
bffa: a2        and  d
bffb: a2        and  d
bffc: e4 b8 98  call po,$98B8
bfff: 0a        ld   a,(bc)
