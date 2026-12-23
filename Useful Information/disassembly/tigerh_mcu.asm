000: 00 00 00  brset 0, $00, $003
003: 00 00 00  brset 0, $00, $006
006: 00 00 00  brset 0, $00, $009
009: 00 00 00  brset 0, $00, $00C
00c: 00 00 00  brset 0, $00, $00F
00f: 00 00 00  brset 0, $00, $012
012: 00 00 00  brset 0, $00, $015
015: 00 00 00  brset 0, $00, $018
018: 00 00 00  brset 0, $00, $01B
01b: 00 00 00  brset 0, $00, $01E
01e: 00 00 00  brset 0, $00, $021
021: 00 00 00  brset 0, $00, $024
024: 00 00 00  brset 0, $00, $027
027: 00 00 00  brset 0, $00, $02A
02a: 00 00 00  brset 0, $00, $02D
02d: 00 00 00  brset 0, $00, $030
030: 00 00 00  brset 0, $00, $033
033: 00 00 00  brset 0, $00, $036
036: 00 00 00  brset 0, $00, $039
039: 00 00 00  brset 0, $00, $03C
03c: 00 00 00  brset 0, $00, $03F
03f: 00 00 00  brset 0, $00, $042
042: 00 00 00  brset 0, $00, $045
045: 00 00 00  brset 0, $00, $048
048: 00 00 00  brset 0, $00, $04B
04b: 00 00 00  brset 0, $00, $04E
04e: 00 00 00  brset 0, $00, $051
051: 00 00 00  brset 0, $00, $054
054: 00 00 00  brset 0, $00, $057
057: 00 00 00  brset 0, $00, $05A
05a: 00 00 00  brset 0, $00, $05D
05d: 00 00 00  brset 0, $00, $060
060: 00 00 00  brset 0, $00, $063
063: 00 00 00  brset 0, $00, $066
066: 00 00 00  brset 0, $00, $069
069: 00 00 00  brset 0, $00, $06C
06c: 00 00 00  brset 0, $00, $06F
06f: 00 00 00  brset 0, $00, $072
072: 00 00 00  brset 0, $00, $075
075: 00 00 00  brset 0, $00, $078
078: 00 00 00  brset 0, $00, $07B
07b: 00 00 00  brset 0, $00, $07E
07e: 00 00 ae  brset 0, $00, $02F
081: 30 f6     neg   $F6
083: 4c        inca  
084: 48        asla  
085: 48        asla  
086: 48        asla  
087: 48        asla  
088: a4 f0     anda  #$F0
08a: 4c        inca  
08b: fb        adda  ,x
08c: f7        sta   ,x
08d: 81        rts   
08e: ae 30     ldx   #$30
090: 6d 03     tst   $03,x
092: 26 12     bne   $0A6
094: f6        lda   ,x
095: 4a        deca  
096: a4 03     anda  #$03
098: 48        asla  
099: 48        asla  
09a: 48        asla  
09b: eb 01     adda  $01,x
09d: e7 01     sta   $01,x
09f: 4f        clra  
0a0: e9 02     adca  $02,x
0a2: e7 02     sta   $02,x
0a4: 20 06     bra   $0AC
0a6: a6 0c     lda   #$0C
0a8: e7 01     sta   $01,x
0aa: 6f 02     clr   $02,x
0ac: 81        rts   
0ad: b6 30     lda   $30
0af: a4 07     anda  #$07
0b1: 48        asla  
0b2: 48        asla  
0b3: 48        asla  
0b4: ab 07     adda  #$07
0b6: 97        tax   
0b7: a6 07     lda   #$07
0b9: b7 30     sta   $30
0bb: 3d 31     tst   $31
0bd: 26 15     bne   $0D4
0bf: 3d 32     tst   $32
0c1: 26 11     bne   $0D4
0c3: d6 00 e5  lda   $00E5,x
0c6: 5a        decx  
0c7: bf 31     stx   $31
0c9: be 30     ldx   $30
0cb: e7 32     sta   $32,x
0cd: be 31     ldx   $31
0cf: 3a 30     dec   $30
0d1: 2a f0     bpl   $0C3
0d3: 81        rts   
0d4: d6 01 25  lda   $0125,x
0d7: 5a        decx  
0d8: bf 31     stx   $31
0da: be 30     ldx   $30
0dc: e7 32     sta   $32,x
0de: be 31     ldx   $31
0e0: 3a 30     dec   $30
0e2: 2a f0     bpl   $0D4
0e4: 81        rts   
0e5: 15 0a     bclr  2, $0A
0e7: 08 0f 07  brset 4, $0F, $0F1
0ea: 06 05 04  brset 3, $05, $0F1
0ed: 00 0a 0b  brset 0, $0A, $0FB
0f0: 15 02     bclr  2, $02
0f2: 03 15 0a  brclr 1, $15, $0FF
0f5: 08 0f 07  brset 4, $0F, $0FF
0f8: 06 05 04  brset 3, $05, $0FF
0fb: 0c 01 0c  brset 6, $01, $10A
0fe: 01 15 0b  brclr 0, $15, $10C
101: 0a 00 0d  brset 5, $00, $111
104: 0e 15 0a  brset 7, $15, $111
107: 08 0f 07  brset 4, $0F, $111
10a: 06 05 04  brset 3, $05, $111
10d: 0b 09 0c  brclr 5, $09, $11C
110: 01 0c 01  brclr 0, $0C, $114
113: 15 0a     bclr  2, $0A
115: 08 0f 07  brset 4, $0F, $11F
118: 06 05 04  brset 3, $05, $11F
11b: 0c 0c 01  brset 6, $0C, $11F
11e: 0c 0c ff  brset 6, $0C, $120
121: e1 23     cmpa  $23,x
123: c5 c9 c5  bit   $C9C5
126: 3e        fcb   $3E
127: 4a        deca  
128: cd 2b 00  jsr   $2B00
12b: 4e        fcb   $4E
12c: 79        rol   ,x
12d: f6        lda   ,x
12e: a0 e6     suba  #$E6
130: a2 cb     sbca  #$CB
132: cf f5 0e  stx   $F50E
135: 62        fcb   $62
136: cd 35 00  jsr   $3500
139: cb c9 79  adda  $C979
13c: e6 02     lda   $02,x
13e: 5f        clrx  
13f: e1 4b     cmpa  $4B,x
141: 69 3e     rol   $3E,x
143: 00 2e 38  brset 0, $2E, $17E
146: b5 6f     bit   $6F
148: 06 23 11  brset 3, $23, $15C
14b: fe        ldx   ,x
14c: df 1a 27  stx   $1A27,x
14f: 77        asr   ,x
150: e6 01     lda   $01,x
152: 5f        clrx  
153: 16 00     bset  3, $00
155: cb fe 19  adda  $FE19
158: 05 78 20  brclr 2, $78, $17B
15b: ee c1     ldx   $C1,x
15d: e1 23     cmpa  $23,x
15f: c5 c9 ee  bit   $C9EE
162: 37 28     asr   $28
164: c0 ae 30  suba  $AE30
167: a6 0f     lda   #$0F
169: f4        anda  ,x
16a: 48        asla  
16b: 48        asla  
16c: 48        asla  
16d: 48        asla  
16e: f7        sta   ,x
16f: a6 0f     lda   #$0F
171: e4 01     anda  $01,x
173: fb        adda  ,x
174: f7        sta   ,x
175: a6 0f     lda   #$0F
177: e4 02     anda  $02,x
179: 48        asla  
17a: 48        asla  
17b: 48        asla  
17c: 48        asla  
17d: e7 01     sta   $01,x
17f: a6 0f     lda   #$0F
181: e4 03     anda  $03,x
183: eb 01     adda  $01,x
185: e7 01     sta   $01,x
187: 81        rts   
188: be 30     ldx   $30
18a: 58        aslx  
18b: d6 01 97  lda   $0197,x
18e: b7 31     sta   $31
190: 5c        incx  
191: d6 01 97  lda   $0197,x
194: b7 30     sta   $30
196: 81        rts   
197: 00 00 04  brset 0, $00, $19E
19a: 78        asl   ,x
19b: 08 ef 0d  brset 4, $EF, $1AB
19e: 66 11     ror   $11,x
1a0: dc 16 50  jmp   $1650,x
1a3: 1a c2     bset  5, $C2
1a5: 1f 33     bclr  7, $33
1a7: 23 a1     bls   $14A
1a9: 28 0c     bhcc  $1B7
1ab: 2c 74     bmc   $221
1ad: 30 d9     neg   $D9
1af: 35        fcb   $35
1b0: 3a 39     dec   $39
1b2: 96        fcb   $96
1b3: 3d ef     tst   $EF
1b5: 42        fcb   $42
1b6: 42        fcb   $42
1b7: 46        rora  
1b8: 90        fcb   $90
1b9: 4a        deca  
1ba: d9 4f 1c  adca  $4F1C,x
1bd: 53        comx  
1be: 58        aslx  
1bf: 57        asrx  
1c0: 8f        fcb   $8F
1c1: 5b        fcb   $5B
1c2: be 5f     ldx   $5F
1c4: e6 64     lda   $64,x
1c6: 07 68 20  brclr 3, $68, $1E9
1c9: 6c 31     inc   $31,x
1cb: 70        neg   ,x
1cc: 39 74     rol   $74
1ce: 39 78     rol   $78
1d0: 2f 7c     bih   $24E
1d2: 1c 80     bset  6, $80
1d4: 00 83 da  brset 0, $83, $1B1
1d7: 87        fcb   $87
1d8: a9 8b     adca  #$8B
1da: 6d 8f     tst   $8F,x
1dc: 27 92     beq   $170
1de: d6 96 79  lda   $9679,x
1e1: 9a        cli   
1e2: 11 9d     bclr  0, $9D
1e4: 9c        rsp   
1e5: a1 1b     cmpa  #$1B
1e7: a4 8e     anda  #$8E
1e9: a7        fcb   $A7
1ea: f3        cpx   ,x
1eb: ab 4c     adda  #$4C
1ed: ae 97     ldx   #$97
1ef: b1 d5     cmpa  $D5
1f1: b5 05     bit   $05
1f3: b8 27     eora  $27
1f5: bb 3a     adda  $3A
1f7: be 3f     ldx   $3F
1f9: c1 35 c4  cmpa  $35C4
1fc: 1b c6     bclr  5, $C6
1fe: f3        cpx   ,x
1ff: c9 bb cc  adca  $BBCC
202: 73        com   ,x
203: cf 1c d1  stx   $1CD1
206: b4 d4     anda  $D4
208: 3c d6     inc   $D6
20a: b3 d9     cpx   $D9
20c: 1a db     bset  5, $DB
20e: 6f dd     clr   $DD,x
210: b4 df     anda  $DF
212: e7 e2     sta   $E2,x
214: 09 e4 19  brclr 4, $E4, $230
217: e6 17     lda   $17,x
219: e8 04     eora  $04,x
21b: e9 de     adca  $DE,x
21d: eb a6     adda  $A6,x
21f: ed 5c     jsr   $5C,x
221: ee ff     ldx   $FF,x
223: f0        suba  ,x
224: 90        fcb   $90
225: f2        sbca  ,x
226: 0e f3 78  brset 7, $F3, $2A1
229: f4        anda  ,x
22a: d0 f6 15  suba  $F615,x
22d: f7        sta   ,x
22e: 47        asra  
22f: f8        eora  ,x
230: 65        fcb   $65
231: f9        adca  ,x
232: 70        neg   ,x
233: fa        ora   ,x
234: 68 fb     asl   $FB,x
236: 4c        inca  
237: fc        jmp   ,x
238: 1c fc     bset  6, $FC
23a: d9 fd 82  adca  $FD82,x
23d: fe        ldx   ,x
23e: 18 fe     bset  4, $FE
240: 99        sec   
241: ff        stx   ,x
242: 07 ff 60  brclr 3, $FF, $2A5
245: ff        stx   ,x
246: a6 ff     lda   #$FF
248: d8 ff f6  eora  $FFF6,x
24b: 00 00 3d  brset 0, $00, $28B
24e: 30 26     neg   $26
250: 08 be 31  brset 4, $BE, $284
253: d6 02 5e  lda   $025E,x
256: b7 30     sta   $30
258: 81        rts   
259: a6 fa     lda   #$FA
25b: b7 30     sta   $30
25d: 81        rts   
25e: 02 01 01  brset 1, $01, $262
261: 04 01 14  brset 2, $01, $278
264: 14 b6     bset  2, $B6
266: 30 a4     neg   $A4
268: 07 97 d6  brclr 3, $97, $241
26b: 02 70 b7  brset 1, $70, $225
26e: 30 81     neg   $81
270: 1d 1b     bclr  6, $1B
272: 15 13     bclr  2, $13
274: 25 23     bcs   $299
276: ff        stx   ,x
277: ff        stx   ,x
278: ff        stx   ,x
279: ff        stx   ,x
27a: ff        stx   ,x
27b: ff        stx   ,x
27c: ff        stx   ,x
27d: ff        stx   ,x
27e: ff        stx   ,x
27f: ff        stx   ,x
280: ff        stx   ,x
281: ff        stx   ,x
282: ff        stx   ,x
283: ff        stx   ,x
284: ff        stx   ,x
285: ff        stx   ,x
286: ff        stx   ,x
287: ff        stx   ,x
288: ff        stx   ,x
289: ff        stx   ,x
28a: ff        stx   ,x
28b: ff        stx   ,x
28c: ff        stx   ,x
28d: ff        stx   ,x
28e: ff        stx   ,x
28f: ff        stx   ,x
290: ff        stx   ,x
291: ff        stx   ,x
292: ff        stx   ,x
293: ff        stx   ,x
294: ff        stx   ,x
295: ff        stx   ,x
296: ff        stx   ,x
297: ff        stx   ,x
298: ff        stx   ,x
299: ff        stx   ,x
29a: ff        stx   ,x
29b: ff        stx   ,x
29c: ff        stx   ,x
29d: ff        stx   ,x
29e: ff        stx   ,x
29f: ff        stx   ,x
2a0: ff        stx   ,x
2a1: ff        stx   ,x
2a2: ff        stx   ,x
2a3: ff        stx   ,x
2a4: ff        stx   ,x
2a5: ff        stx   ,x
2a6: ff        stx   ,x
2a7: ff        stx   ,x
2a8: ff        stx   ,x
2a9: ff        stx   ,x
2aa: ff        stx   ,x
2ab: ff        stx   ,x
2ac: ff        stx   ,x
2ad: ff        stx   ,x
2ae: ff        stx   ,x
2af: ff        stx   ,x
2b0: ff        stx   ,x
2b1: ff        stx   ,x
2b2: ff        stx   ,x
2b3: ff        stx   ,x
2b4: ff        stx   ,x
2b5: ff        stx   ,x
2b6: ff        stx   ,x
2b7: ff        stx   ,x
2b8: ff        stx   ,x
2b9: ff        stx   ,x
2ba: ff        stx   ,x
2bb: ff        stx   ,x
2bc: ff        stx   ,x
2bd: ff        stx   ,x
2be: ff        stx   ,x
2bf: ff        stx   ,x
2c0: ff        stx   ,x
2c1: ff        stx   ,x
2c2: ff        stx   ,x
2c3: ff        stx   ,x
2c4: ff        stx   ,x
2c5: ff        stx   ,x
2c6: ff        stx   ,x
2c7: ff        stx   ,x
2c8: ff        stx   ,x
2c9: ff        stx   ,x
2ca: ff        stx   ,x
2cb: ff        stx   ,x
2cc: ff        stx   ,x
2cd: ff        stx   ,x
2ce: ff        stx   ,x
2cf: ff        stx   ,x
2d0: ff        stx   ,x
2d1: ff        stx   ,x
2d2: ff        stx   ,x
2d3: ff        stx   ,x
2d4: ff        stx   ,x
2d5: ff        stx   ,x
2d6: ff        stx   ,x
2d7: ff        stx   ,x
2d8: ff        stx   ,x
2d9: ff        stx   ,x
2da: ff        stx   ,x
2db: ff        stx   ,x
2dc: ff        stx   ,x
2dd: ff        stx   ,x
2de: ff        stx   ,x
2df: ff        stx   ,x
2e0: ff        stx   ,x
2e1: ff        stx   ,x
2e2: ff        stx   ,x
2e3: ff        stx   ,x
2e4: ff        stx   ,x
2e5: ff        stx   ,x
2e6: ff        stx   ,x
2e7: ff        stx   ,x
2e8: ff        stx   ,x
2e9: ff        stx   ,x
2ea: ff        stx   ,x
2eb: ff        stx   ,x
2ec: ff        stx   ,x
2ed: ff        stx   ,x
2ee: ff        stx   ,x
2ef: ff        stx   ,x
2f0: ff        stx   ,x
2f1: ff        stx   ,x
2f2: ff        stx   ,x
2f3: ff        stx   ,x
2f4: ff        stx   ,x
2f5: ff        stx   ,x
2f6: ff        stx   ,x
2f7: ff        stx   ,x
2f8: ff        stx   ,x
2f9: ff        stx   ,x
2fa: ff        stx   ,x
2fb: ff        stx   ,x
2fc: ff        stx   ,x
2fd: ff        stx   ,x
2fe: ff        stx   ,x
2ff: ff        stx   ,x
300: ff        stx   ,x
301: ff        stx   ,x
302: ff        stx   ,x
303: ff        stx   ,x
304: ff        stx   ,x
305: ff        stx   ,x
306: ff        stx   ,x
307: ff        stx   ,x
308: ff        stx   ,x
309: ff        stx   ,x
30a: ff        stx   ,x
30b: ff        stx   ,x
30c: ff        stx   ,x
30d: ff        stx   ,x
30e: ff        stx   ,x
30f: ff        stx   ,x
310: ff        stx   ,x
311: ff        stx   ,x
312: ff        stx   ,x
313: ff        stx   ,x
314: ff        stx   ,x
315: ff        stx   ,x
316: ff        stx   ,x
317: ff        stx   ,x
318: ff        stx   ,x
319: ff        stx   ,x
31a: ff        stx   ,x
31b: ff        stx   ,x
31c: ff        stx   ,x
31d: ff        stx   ,x
31e: ff        stx   ,x
31f: ff        stx   ,x
320: ff        stx   ,x
321: ff        stx   ,x
322: ff        stx   ,x
323: ff        stx   ,x
324: ff        stx   ,x
325: ff        stx   ,x
326: ff        stx   ,x
327: ff        stx   ,x
328: ff        stx   ,x
329: ff        stx   ,x
32a: ff        stx   ,x
32b: ff        stx   ,x
32c: ff        stx   ,x
32d: ff        stx   ,x
32e: ff        stx   ,x
32f: ff        stx   ,x
330: ff        stx   ,x
331: ff        stx   ,x
332: ff        stx   ,x
333: ff        stx   ,x
334: ff        stx   ,x
335: ff        stx   ,x
336: ff        stx   ,x
337: ff        stx   ,x
338: ff        stx   ,x
339: ff        stx   ,x
33a: ff        stx   ,x
33b: ff        stx   ,x
33c: ff        stx   ,x
33d: ff        stx   ,x
33e: ff        stx   ,x
33f: ff        stx   ,x
340: ff        stx   ,x
341: ff        stx   ,x
342: ff        stx   ,x
343: ff        stx   ,x
344: ff        stx   ,x
345: ff        stx   ,x
346: ff        stx   ,x
347: ff        stx   ,x
348: ff        stx   ,x
349: ff        stx   ,x
34a: ff        stx   ,x
34b: ff        stx   ,x
34c: ff        stx   ,x
34d: ff        stx   ,x
34e: ff        stx   ,x
34f: ff        stx   ,x
350: 40        nega  
351: 87        fcb   $87
352: 02 00 00  brset 1, $00, $355
355: 00 00 00  brset 0, $00, $358
358: 90        fcb   $90
359: ea 0d     ora   $0D,x
35b: 00 00 00  brset 0, $00, $35E
35e: 00 00 7b  brset 0, $00, $3DC
361: d1 24 00  cmpa  $2400,x
364: 00 00 00  brset 0, $00, $367
367: 00 e1 45  brset 0, $E1, $3AF
36a: 4f        clra  
36b: 00 00 00  brset 0, $00, $36E
36e: 00 00 82  brset 0, $00, $2F3
371: 50        negx  
372: 97        tax   
373: 00 00 00  brset 0, $00, $376
376: 00 00 5f  brset 0, $00, $3D8
379: 0b 3e 01  brclr 5, $3E, $37D
37c: 00 00 00  brset 0, $00, $37F
37f: 00 09 a3  brset 0, $09, $325
382: 7f        clr   ,x
383: 02 00 00  brset 1, $00, $386
386: 00 00 32  brset 0, $00, $3BB
389: 7a        dec   ,x
38a: f9        adca  ,x
38b: 04 00 00  brset 2, $00, $38E
38e: 00 00 bf  brset 0, $00, $350
391: 48        asla  
392: fd        jsr   ,x
393: 09 00 00  brclr 4, $00, $396
396: 00 00 89  brset 0, $00, $322
399: 8c        fcb   $8C
39a: 07 14 00  brclr 3, $14, $39D
39d: 00 00 00  brset 0, $00, $3A0
3a0: f2        sbca  ,x
3a1: 35        fcb   $35
3a2: 0f 28 00  brclr 7, $28, $3A5
3a5: 00 00 00  brset 0, $00, $3A8
3a8: 3f 2e     clr   $2E
3aa: 2d 50     bms   $3FC
3ac: 00 00 00  brset 0, $00, $3AF
3af: 00 09 42  brset 0, $09, $3F4
3b2: 5d        tstx  
3b3: a0 00     suba  #$00
3b5: 00 00 00  brset 0, $00, $3B8
3b8: 72        fcb   $72
3b9: 0e b7 40  brset 7, $B7, $3FC
3bc: 01 00 00  brclr 0, $00, $3BF
3bf: 00 3f c9  brset 0, $3F, $38B
3c2: 6f 81     clr   $81,x
3c4: 02 00 00  brset 1, $00, $3C7
3c7: 00 09 e7  brset 0, $09, $3B1
3ca: eb 02     adda  $02,x
3cc: 05 00 00  brclr 2, $00, $3CF
3cf: 00 72 41  brset 0, $72, $413
3d2: e6 05     lda   $05,x
3d4: 0a 00 00  brset 5, $00, $3D7
3d7: 00 3f 9e  brset 0, $3F, $378
3da: c7 0b 14  sta   $0B14
3dd: 00 00 00  brset 0, $00, $3E0
3e0: 09 7a 98  brclr 4, $7A, $37B
3e3: 17 28     bclr  3, $28
3e5: 00 00 00  brset 0, $00, $3E8
3e8: 72        fcb   $72
3e9: d6 37 2f  lda   $372F,x
3ec: 50        negx  
3ed: 00 00 00  brset 0, $00, $3F0
3f0: 80        rti   
3f1: 91        fcb   $91
3f2: 7c        inc   ,x
3f3: 5e        fcb   $5E
3f4: a0 00     suba  #$00
3f6: 00 00 25  brset 0, $00, $41E
3f9: 77        asr   ,x
3fa: 97        tax   
3fb: b2 e2     sbca  $E2
3fd: 55        fcb   $55
3fe: 00 00 f1  brset 0, $00, $3F2
401: 15 56     bclr  2, $56
403: aa 56     ora   #$56
405: bf 43     stx   $43
407: 00 69 b1  brset 0, $69, $3BB
40a: f2        sbca  ,x
40b: dd 18 00  jsr   $1800,x
40e: 00 00 63  brset 0, $00, $474
411: 14 0b     bset  2, $0B
413: 99        sec   
414: 6c 1e     inc   $1E,x
416: 00 00 a5  brset 0, $00, $3BE
419: be dd     ldx   $DD
41b: 63 c2     com   $C2,x
41d: 10 1e     bset  0, $1E
41f: 00 a6 03  brset 0, $A6, $425
422: c7 00 60  sta   $0060
425: a6 17     lda   #$17
427: ad 4f     bsr   $478
429: cd 04 fc  jsr   $04FC
42c: a6 14     lda   #$14
42e: ad 48     bsr   $478
430: cd 04 af  jsr   $04AF
433: ae 07     ldx   #$07
435: d6 00 50  lda   $0050,x
438: d7 00 40  sta   $0040,x
43b: 5a        decx  
43c: 2a f7     bpl   $435
43e: 3a 60     dec   $60
440: 26 e3     bne   $425
442: ae 07     ldx   #$07
444: 6f 40     clr   $40,x
446: 5a        decx  
447: 2a fb     bpl   $444
449: a6 14     lda   #$14
44b: c7 00 60  sta   $0060
44e: 38 40     asl   $40
450: 39 41     rol   $41
452: 39 42     rol   $42
454: 39 43     rol   $43
456: a6 00     lda   #$00
458: ad 1e     bsr   $478
45a: cd 04 99  jsr   $0499
45d: 25 0d     bcs   $46C
45f: 10 40     bset  0, $40
461: ae 07     ldx   #$07
463: d6 00 58  lda   $0058,x
466: d7 00 50  sta   $0050,x
469: 5a        decx  
46a: 2a f7     bpl   $463
46c: 3a 60     dec   $60
46e: 26 de     bne   $44E
470: ae 1f     ldx   #$1F
472: 6f 47     clr   $47,x
474: 5a        decx  
475: 26 fb     bne   $472
477: 81        rts   
478: cb 00 60  adda  $0060
47b: 48        asla  
47c: 48        asla  
47d: 48        asla  
47e: c7 00 63  sta   $0063
481: 5f        clrx  
482: cf 00 4f  stx   $004F
485: 9f        txa   
486: cb 00 63  adda  $0063
489: 97        tax   
48a: d6 03 48  lda   $0348,x
48d: ce 00 4f  ldx   $004F
490: d7 00 48  sta   $0048,x
493: 5c        incx  
494: a3 08     cpx   #$08
496: 26 ea     bne   $482
498: 81        rts   
499: 5f        clrx  
49a: a6 08     lda   #$08
49c: c7 00 63  sta   $0063
49f: 98        clc   
4a0: d6 00 50  lda   $0050,x
4a3: d2 00 48  sbca  $0048,x
4a6: d7 00 58  sta   $0058,x
4a9: 5c        incx  
4aa: 3a 63     dec   $63
4ac: 26 f2     bne   $4A0
4ae: 81        rts   
4af: ae 07     ldx   #$07
4b1: 6f 40     clr   $40,x
4b3: 5a        decx  
4b4: 2a fb     bpl   $4B1
4b6: ae 0f     ldx   #$0F
4b8: cf 00 66  stx   $0066
4bb: a6 08     lda   #$08
4bd: c7 00 65  sta   $0065
4c0: a6 09     lda   #$09
4c2: 98        clc   
4c3: 66 40     ror   $40,x
4c5: 5a        decx  
4c6: 4a        deca  
4c7: 26 fa     bne   $4C3
4c9: ce 00 66  ldx   $0066
4cc: d6 00 50  lda   $0050,x
4cf: d1 00 40  cmpa  $0040,x
4d2: 26 03     bne   $4D7
4d4: 5a        decx  
4d5: 2a f5     bpl   $4CC
4d7: 25 16     bcs   $4EF
4d9: a6 09     lda   #$09
4db: c7 00 64  sta   $0064
4de: ce 00 66  ldx   $0066
4e1: d6 00 48  lda   $0048,x
4e4: d2 00 38  sbca  $0038,x
4e7: d7 00 48  sta   $0048,x
4ea: 5c        incx  
4eb: 3a 64     dec   $64
4ed: 26 f2     bne   $4E1
4ef: ce 00 66  ldx   $0066
4f2: 3a 65     dec   $65
4f4: 26 ca     bne   $4C0
4f6: 5a        decx  
4f7: a3 08     cpx   #$08
4f9: 24 bd     bcc   $4B8
4fb: 81        rts   
4fc: ae 0f     ldx   #$0F
4fe: 6f 50     clr   $50,x
500: 5a        decx  
501: 2a fb     bpl   $4FE
503: 5c        incx  
504: cf 00 64  stx   $0064
507: d6 00 48  lda   $0048,x
50a: c7 00 62  sta   $0062
50d: cf 00 66  stx   $0066
510: ae ff     ldx   #$FF
512: 5c        incx  
513: cf 00 65  stx   $0065
516: d6 00 40  lda   $0040,x
519: c7 00 61  sta   $0061
51c: a6 08     lda   #$08
51e: c7 00 63  sta   $0063
521: ae 00     ldx   #$00
523: 9f        txa   
524: 48        asla  
525: 59        rolx  
526: 38 61     asl   $61
528: 24 06     bcc   $530
52a: cb 00 62  adda  $0062
52d: 24 01     bcc   $530
52f: 5c        incx  
530: 3a 63     dec   $63
532: 26 f0     bne   $524
534: cf 00 63  stx   $0063
537: ce 00 66  ldx   $0066
53a: db 00 50  adda  $0050,x
53d: d7 00 50  sta   $0050,x
540: c6 00 63  lda   $0063
543: d9 00 51  adca  $0051,x
546: d7 00 51  sta   $0051,x
549: 24 05     bcc   $550
54b: 5c        incx  
54c: 6c 51     inc   $51,x
54e: 27 fb     beq   $54B
550: 3c 66     inc   $66
552: ce 00 65  ldx   $0065
555: a3 07     cpx   #$07
557: 26 b9     bne   $512
559: ce 00 64  ldx   $0064
55c: a3 07     cpx   #$07
55e: 26 a3     bne   $503
560: 81        rts   
561: ff        stx   ,x
562: ff        stx   ,x
563: ff        stx   ,x
564: ff        stx   ,x
565: ff        stx   ,x
566: ff        stx   ,x
567: ff        stx   ,x
568: ff        stx   ,x
569: ff        stx   ,x
56a: ff        stx   ,x
56b: ff        stx   ,x
56c: ff        stx   ,x
56d: ff        stx   ,x
56e: ff        stx   ,x
56f: ff        stx   ,x
570: 9b        sei   
571: 9c        rsp   
572: cc 06 6f  jmp   $066F
575: ae 70     ldx   #$70
577: 6f 0f     clr   $0F,x
579: 5a        decx  
57a: 26 fb     bne   $577
57c: 9a        cli   
57d: 9d        nop   
57e: 3d 18     tst   $18
580: 27 fb     beq   $57D
582: 03 12 0e  brclr 1, $12, $593
585: a6 7d     lda   #$7D
587: b7 13     sta   $13
589: 3f 11     clr   $11
58b: 3f 10     clr   $10
58d: a6 0e     lda   #$0E
58f: b7 08     sta   $08
591: 3f 09     clr   $09
593: bd 18     jsr   $18
595: 9b        sei   
596: 02 02 fd  brset 1, $02, $596
599: ae ff     ldx   #$FF
59b: bf 04     stx   $04
59d: b7 00     sta   $00
59f: 15 01     bclr  2, $01
5a1: 14 01     bset  2, $01
5a3: 3f 18     clr   $18
5a5: 9a        cli   
5a6: 20 d5     bra   $57D
5a8: 00 12 1d  brset 0, $12, $5C8
5ab: a4 07     anda  #$07
5ad: 97        tax   
5ae: 4f        clra  
5af: 99        sec   
5b0: 49        rola  
5b1: 5a        decx  
5b2: 2a fc     bpl   $5B0
5b4: be 1f     ldx   $1F
5b6: 54        lsrx  
5b7: 54        lsrx  
5b8: 54        lsrx  
5b9: d4 07 60  anda  $0760,x
5bc: 26 0a     bne   $5C8
5be: 12 1b     bset  1, $1B
5c0: 3d 1f     tst   $1F
5c2: 2a 48     bpl   $60C
5c4: a6 9f     lda   #$9F
5c6: b7 1f     sta   $1F
5c8: b6 1f     lda   $1F
5ca: a1 1c     cmpa  #$1C
5cc: 26 35     bne   $603
5ce: 00 12 1a  brset 0, $12, $5EB
5d1: b6 1e     lda   $1E
5d3: be 1d     ldx   $1D
5d5: c3 07 60  cpx   $0760
5d8: 25 27     bcs   $601
5da: 22 05     bhi   $5E1
5dc: c1 07 61  cmpa  $0761
5df: 25 20     bcs   $601
5e1: a3 03     cpx   #$03
5e3: 22 1c     bhi   $601
5e5: 25 04     bcs   $5EB
5e7: a1 4f     cmpa  #$4F
5e9: 24 16     bcc   $601
5eb: a6 c6     lda   #$C6
5ed: ae 1c     ldx   #$1C
5ef: f7        sta   ,x
5f0: a6 81     lda   #$81
5f2: b7 1f     sta   $1F
5f4: fd        jsr   ,x
5f5: f7        sta   ,x
5f6: 5a        decx  
5f7: 6c 03     inc   $03,x
5f9: 27 fb     beq   $5F6
5fb: ae 1c     ldx   #$1C
5fd: 20 08     bra   $607
5ff: 20 a7     bra   $5A8
601: 14 1b     bset  2, $1B
603: be 1f     ldx   $1F
605: 2b 10     bmi   $617
607: a6 ff     lda   #$FF
609: b7 04     sta   $04
60b: f6        lda   ,x
60c: 02 02 fd  brset 1, $02, $60C
60f: b7 00     sta   $00
611: 15 01     bclr  2, $01
613: 14 01     bset  2, $01
615: 3f 1f     clr   $1F
617: 80        rti   
618: 2f fd     bih   $617
61a: 3f 04     clr   $04
61c: 13 01     bclr  1, $01
61e: b6 00     lda   $00
620: 12 01     bset  1, $01
622: be 1f     ldx   $1F
624: 27 12     beq   $638
626: b7 1f     sta   $1F
628: 58        aslx  
629: 54        lsrx  
62a: c6 07 80  lda   $0780
62d: 27 04     beq   $633
62f: a3 1d     cpx   #$1D
631: 25 e2     bcs   $615
633: b6 1f     lda   $1F
635: f7        sta   ,x
636: 20 dd     bra   $615
638: 4d        tsta  
639: 2a 03     bpl   $63E
63b: c8 07 81  eora  $0781
63e: b7 1f     sta   $1F
640: a1 0f     cmpa  #$0F
642: 22 bb     bhi   $5FF
644: 97        tax   
645: 58        aslx  
646: d6 07 40  lda   $0740,x
649: b7 19     sta   $19
64b: d6 07 41  lda   $0741,x
64e: b7 1a     sta   $1A
650: a6 cc     lda   #$CC
652: b7 18     sta   $18
654: 20 bf     bra   $615
656: db 07 00  adda  $0700,x
659: 5c        incx  
65a: 26 02     bne   $65E
65c: 3c 11     inc   $11
65e: a3 00     cpx   #$00
660: 26 f4     bne   $656
662: ce 00 11  ldx   $0011
665: a3 08     cpx   #$08
667: 27 05     beq   $66E
669: ce 00 19  ldx   $0019
66c: 20 e8     bra   $656
66e: 81        rts   
66f: a6 ff     lda   #$FF
671: b7 01     sta   $01
673: b7 05     sta   $05
675: 3f 04     clr   $04
677: ae 19     ldx   #$19
679: d6 06 55  lda   $0655,x
67c: e7 0f     sta   $0F,x
67e: 5a        decx  
67f: 26 f8     bne   $679
681: 4f        clra  
682: ae f8     ldx   #$F8
684: bd 10     jsr   $10
686: ae 07     ldx   #$07
688: bf 20     stx   $20
68a: ae 38     ldx   #$38
68c: bf 19     stx   $19
68e: ae 00     ldx   #$00
690: bf 11     stx   $11
692: ae 80     ldx   #$80
694: bd 10     jsr   $10
696: 97        tax   
697: ad 3a     bsr   $6D3
699: 9f        txa   
69a: ad 42     bsr   $6DE
69c: b6 10     lda   $10
69e: 27 03     beq   $6A3
6a0: cc 05 75  jmp   $0575
6a3: ae 06     ldx   #$06
6a5: d6 07 38  lda   $0738,x
6a8: ad 34     bsr   $6DE
6aa: 5a        decx  
6ab: 26 f8     bne   $6A5
6ad: ad 24     bsr   $6D3
6af: 9f        txa   
6b0: b8 10     eora  $10
6b2: 43        coma  
6b3: 26 fe     bne   $6B3
6b5: 9f        txa   
6b6: ad 26     bsr   $6DE
6b8: 5c        incx  
6b9: 26 f2     bne   $6AD
6bb: 20 02     bra   $6BF
6bd: ad 06     bsr   $6C5
6bf: ad 12     bsr   $6D3
6c1: 26 fa     bne   $6BD
6c3: 20 aa     bra   $66F
6c5: 4a        deca  
6c6: 27 26     beq   $6EE
6c8: 4a        deca  
6c9: 27 2f     beq   $6FA
6cb: 4a        deca  
6cc: 27 3d     beq   $70B
6ce: 4a        deca  
6cf: 27 55     beq   $726
6d1: 20 fe     bra   $6D1
6d3: 2f fe     bih   $6D3
6d5: 13 01     bclr  1, $01
6d7: b6 00     lda   $00
6d9: 12 01     bset  1, $01
6db: b7 10     sta   $10
6dd: 81        rts   
6de: b7 00     sta   $00
6e0: a6 ff     lda   #$FF
6e2: b7 04     sta   $04
6e4: 02 02 fd  brset 1, $02, $6E4
6e7: 15 01     bclr  2, $01
6e9: 14 01     bset  2, $01
6eb: 3f 04     clr   $04
6ed: 81        rts   
6ee: ae ff     ldx   #$FF
6f0: ad 2e     bsr   $720
6f2: 1b 01     bclr  5, $01
6f4: b6 00     lda   $00
6f6: bf 01     stx   $01
6f8: 20 e4     bra   $6DE
6fa: ad d7     bsr   $6D3
6fc: ae ff     ldx   #$FF
6fe: bf 04     stx   $04
700: b7 00     sta   $00
702: ad 1c     bsr   $720
704: 19 01     bclr  4, $01
706: bf 01     stx   $01
708: 3f 04     clr   $04
70a: 81        rts   
70b: ae bf     ldx   #$BF
70d: ad c4     bsr   $6D3
70f: b7 00     sta   $00
711: a6 ff     lda   #$FF
713: b7 04     sta   $04
715: bf 01     stx   $01
717: b7 01     sta   $01
719: 3f 04     clr   $04
71b: 99        sec   
71c: 59        rolx  
71d: 25 ee     bcs   $70D
71f: 81        rts   
720: 17 01     bclr  3, $01
722: 04 02 fd  brset 2, $02, $722
725: 81        rts   
726: ad ab     bsr   $6D3
728: ae ff     ldx   #$FF
72a: bf 04     stx   $04
72c: b7 00     sta   $00
72e: 11 01     bclr  0, $01
730: bf 01     stx   $01
732: 07 02 fd  brclr 3, $02, $732
735: 3f 04     clr   $04
737: 81        rts   
738: 00 00 00  brset 0, $00, $73B
73b: 00 00 00  brset 0, $00, $73E
73e: 00 ff 05  brset 0, $FF, $746
741: 70        neg   ,x
742: 00 80 02  brset 0, $80, $747
745: 6f 02     clr   $02,x
747: 6f 02     clr   $02,x
749: 6f 02     clr   $02,x
74b: 6f 02     clr   $02,x
74d: 6f 02     clr   $02,x
74f: 6f 02     clr   $02,x
751: 6f 02     clr   $02,x
753: 6f 02     clr   $02,x
755: 6f 02     clr   $02,x
757: 6f 02     clr   $02,x
759: 6f 02     clr   $02,x
75b: 6f 04     clr   $04,x
75d: 20 02     bra   $761
75f: 6f ff     clr   $FF,x
761: ff        stx   ,x
762: 00 00 00  brset 0, $00, $765
765: 00 ff ff  brset 0, $FF, $767
768: ff        stx   ,x
769: 03 00 00  brclr 1, $00, $76C
76c: 00 00 00  brset 0, $00, $76F
76f: 00 00 00  brset 0, $00, $772
772: 00 00 00  brset 0, $00, $775
775: 00 ff ff  brset 0, $FF, $777
778: ff        stx   ,x
779: 03 00 00  brclr 1, $00, $77C
77c: 00 00 00  brset 0, $00, $77F
77f: 00 ff 00  brset 0, $FF, $782
782: 20 fe     bra   $782
784: 00 00 00  brset 0, $00, $787
787: 00 00 00  brset 0, $00, $78A
78a: 00 00 00  brset 0, $00, $78D
78d: 00 00 00  brset 0, $00, $790
790: 00 00 00  brset 0, $00, $793
793: 00 00 00  brset 0, $00, $796
796: 00 00 00  brset 0, $00, $799
799: 00 00 00  brset 0, $00, $79C
79c: 00 00 00  brset 0, $00, $79F
79f: 00 00 00  brset 0, $00, $7A2
7a2: 00 00 00  brset 0, $00, $7A5
7a5: 00 00 00  brset 0, $00, $7A8
7a8: 00 00 00  brset 0, $00, $7AB
7ab: 00 00 00  brset 0, $00, $7AE
7ae: 00 00 00  brset 0, $00, $7B1
7b1: 00 00 00  brset 0, $00, $7B4
7b4: 00 00 00  brset 0, $00, $7B7
7b7: 00 00 00  brset 0, $00, $7BA
7ba: 00 00 00  brset 0, $00, $7BD
7bd: 00 00 00  brset 0, $00, $7C0
7c0: 00 00 00  brset 0, $00, $7C3
7c3: 00 00 00  brset 0, $00, $7C6
7c6: 00 00 00  brset 0, $00, $7C9
7c9: 00 00 00  brset 0, $00, $7CC
7cc: 00 00 00  brset 0, $00, $7CF
7cf: 00 00 00  brset 0, $00, $7D2
7d2: 00 00 00  brset 0, $00, $7D5
7d5: 00 00 00  brset 0, $00, $7D8
7d8: 00 00 00  brset 0, $00, $7DB
7db: 00 00 00  brset 0, $00, $7DE
7de: 00 00 00  brset 0, $00, $7E1
7e1: 00 00 00  brset 0, $00, $7E4
7e4: 00 00 00  brset 0, $00, $7E7
7e7: 00 00 00  brset 0, $00, $7EA
7ea: 00 00 00  brset 0, $00, $7ED
7ed: 00 00 00  brset 0, $00, $7F0
7f0: 00 00 00  brset 0, $00, $7F3
7f3: 00 00 00  brset 0, $00, $7F6
7f6: 00 00 00  brset 0, $00, $7F9
7f9: 00 06 18  brset 0, $06, $814
7fc: 00 00 05  brset 0, $00, $804
7ff: 70        neg   ,x
