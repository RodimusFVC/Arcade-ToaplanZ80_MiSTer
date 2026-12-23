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
07e: 00 00 9b  brset 0, $00, $01C
081: 9c        rsp   
082: cc 01 48  jmp   $0148
085: 9c        rsp   
086: 9a        cli   
087: 3d 24     tst   $24
089: 27 05     beq   $090
08b: cd 00 c9  jsr   $00C9
08e: 20 f7     bra   $087
090: 3d 16     tst   $16
092: 27 f3     beq   $087
094: cd 00 99  jsr   $0099
097: 20 ee     bra   $087
099: 9b        sei   
09a: ce 00 18  ldx   $0018
09d: d6 00 19  lda   $0019,x
0a0: c7 00 23  sta   $0023
0a3: cd 00 fd  jsr   $00FD
0a6: cf 00 18  stx   $0018
0a9: 3a 16     dec   $16
0ab: 9a        cli   
0ac: a6 ff     lda   #$FF
0ae: c7 00 24  sta   $0024
0b1: c6 00 23  lda   $0023
0b4: a4 0f     anda  #$0F
0b6: c7 00 25  sta   $0025
0b9: c6 00 23  lda   $0023
0bc: 47        asra  
0bd: 47        asra  
0be: 47        asra  
0bf: 47        asra  
0c0: a4 0f     anda  #$0F
0c2: 4a        deca  
0c3: c7 00 26  sta   $0026
0c6: 3f 27     clr   $27
0c8: 81        rts   
0c9: c6 00 26  lda   $0026
0cc: 27 29     beq   $0F7
0ce: c6 00 16  lda   $0016
0d1: 26 01     bne   $0D4
0d3: 81        rts   
0d4: 9b        sei   
0d5: ce 00 18  ldx   $0018
0d8: d6 00 19  lda   $0019,x
0db: c7 00 23  sta   $0023
0de: cd 00 fd  jsr   $00FD
0e1: cf 00 18  stx   $0018
0e4: 3a 16     dec   $16
0e6: 9a        cli   
0e7: c6 00 23  lda   $0023
0ea: ce 00 27  ldx   $0027
0ed: d7 00 28  sta   $0028,x
0f0: 5c        incx  
0f1: cf 00 27  stx   $0027
0f4: 3a 26     dec   $26
0f6: 81        rts   
0f7: cd 02 3c  jsr   $023C
0fa: 3f 24     clr   $24
0fc: 81        rts   
0fd: 9f        txa   
0fe: 4c        inca  
0ff: a1 08     cmpa  #$08
101: 26 01     bne   $104
103: 4f        clra  
104: 97        tax   
105: 81        rts   
106: 9b        sei   
107: 03 02 fd  brclr 1, $02, $107
10a: ae ff     ldx   #$FF
10c: bf 04     stx   $04
10e: b7 00     sta   $00
110: 15 01     bclr  2, $01
112: 14 01     bset  2, $01
114: 9a        cli   
115: 81        rts   
116: c6 00 30  lda   $0030
119: cb 00 32  adda  $0032
11c: c7 00 30  sta   $0030
11f: c6 00 31  lda   $0031
122: c9 00 33  adca  $0033
125: c7 00 31  sta   $0031
128: 81        rts   
129: c6 00 30  lda   $0030
12c: c0 00 32  suba  $0032
12f: c7 00 30  sta   $0030
132: c6 00 31  lda   $0031
135: c2 00 33  sbca  $0033
138: c7 00 31  sta   $0031
13b: 81        rts   
13c: 44        lsra  
13d: 24 02     bcc   $141
13f: aa 80     ora   #$80
141: 81        rts   
142: 48        asla  
143: 24 fc     bcc   $141
145: aa 01     ora   #$01
147: 81        rts   
148: ae 70     ldx   #$70
14a: 6f 10     clr   $10,x
14c: 5a        decx  
14d: 26 fb     bne   $14A
14f: a6 ff     lda   #$FF
151: b7 01     sta   $01
153: b7 05     sta   $05
155: 3f 04     clr   $04
157: 3f 06     clr   $06
159: cd 01 79  jsr   $0179
15c: 3f 10     clr   $10
15e: 9a        cli   
15f: 3d 10     tst   $10
161: 27 fc     beq   $15F
163: 9b        sei   
164: a6 ff     lda   #$FF
166: c7 00 14  sta   $0014
169: a6 18     lda   #$18
16b: c7 00 15  sta   $0015
16e: a6 47     lda   #$47
170: b7 09     sta   $09
172: 3f 08     clr   $08
174: 1d 09     bclr  6, $09
176: cc 00 85  jmp   $0085
179: a6 00     lda   #$00
17b: ae 80     ldx   #$80
17d: fb        adda  ,x
17e: 5c        incx  
17f: 26 fc     bne   $17D
181: db 01 00  adda  $0100,x
184: 5c        incx  
185: 26 fa     bne   $181
187: db 02 00  adda  $0200,x
18a: 5c        incx  
18b: 26 fa     bne   $187
18d: db 03 00  adda  $0300,x
190: 5c        incx  
191: 26 fa     bne   $18D
193: db 04 00  adda  $0400,x
196: 5c        incx  
197: 26 fa     bne   $193
199: db 05 00  adda  $0500,x
19c: 5c        incx  
19d: 26 fa     bne   $199
19f: db 06 00  adda  $0600,x
1a2: 5c        incx  
1a3: 26 fa     bne   $19F
1a5: c7 00 12  sta   $0012
1a8: 81        rts   
1a9: 2f 4c     bih   $1F7
1ab: 3d 10     tst   $10
1ad: 27 59     beq   $208
1af: a6 18     lda   #$18
1b1: c7 00 15  sta   $0015
1b4: 3f 04     clr   $04
1b6: 13 01     bclr  1, $01
1b8: b6 00     lda   $00
1ba: 12 01     bset  1, $01
1bc: ce 00 21  ldx   $0021
1bf: d8 01 f8  eora  $01F8,x
1c2: c7 00 22  sta   $0022
1c5: 5c        incx  
1c6: 9f        txa   
1c7: a1 10     cmpa  #$10
1c9: 26 01     bne   $1CC
1cb: 4f        clra  
1cc: c7 00 21  sta   $0021
1cf: c6 00 22  lda   $0022
1d2: ce 00 17  ldx   $0017
1d5: d7 00 19  sta   $0019,x
1d8: 9f        txa   
1d9: 4c        inca  
1da: a1 08     cmpa  #$08
1dc: 26 01     bne   $1DF
1de: 4f        clra  
1df: c7 00 17  sta   $0017
1e2: c1 00 18  cmpa  $0018
1e5: 27 04     beq   $1EB
1e7: 3c 16     inc   $16
1e9: 20 0c     bra   $1F7
1eb: c6 00 18  lda   $0018
1ee: 4c        inca  
1ef: a1 08     cmpa  #$08
1f1: 26 01     bne   $1F4
1f3: 4f        clra  
1f4: c7 00 18  sta   $0018
1f7: 80        rti   
1f8: 01 09 08  brclr 0, $09, $203
1fb: 06 ff 58  brset 3, $FF, $256
1fe: 60 44     neg   $44,x
200: 72        fcb   $72
201: 03 b2 21  brclr 1, $B2, $225
204: a0 72     suba  #$72
206: 64 d0     lsr   $D0,x
208: 3f 04     clr   $04
20a: 13 01     bclr  1, $01
20c: b6 00     lda   $00
20e: 12 01     bset  1, $01
210: 03 02 fd  brclr 1, $02, $210
213: ae ff     ldx   #$FF
215: bf 04     stx   $04
217: c6 00 12  lda   $0012
21a: b7 00     sta   $00
21c: 15 01     bclr  2, $01
21e: 14 01     bset  2, $01
220: cf 00 10  stx   $0010
223: 80        rti   
224: 3d 14     tst   $14
226: 27 0e     beq   $236
228: 3a 15     dec   $15
22a: 27 03     beq   $22F
22c: 1f 09     bclr  7, $09
22e: 80        rti   
22f: a6 ff     lda   #$FF
231: c7 00 11  sta   $0011
234: 20 f6     bra   $22C
236: 11 01     bclr  0, $01
238: 10 01     bset  0, $01
23a: 20 f0     bra   $22C
23c: c6 00 25  lda   $0025
23f: cb 00 25  adda  $0025
242: cb 00 25  adda  $0025
245: 97        tax   
246: dc 02 49  jmp   $0249,x
249: cc 03 00  jmp   $0300
24c: cc 03 24  jmp   $0324
24f: cc 03 41  jmp   $0341
252: cc 03 56  jmp   $0356
255: cc 03 73  jmp   $0373
258: cc 03 a8  jmp   $03A8
25b: cc 03 d4  jmp   $03D4
25e: cc 04 28  jmp   $0428
261: cc 04 7c  jmp   $047C
264: cc 04 d9  jmp   $04D9
267: cc 04 f0  jmp   $04F0
26a: cc 02 79  jmp   $0279
26d: cc 02 79  jmp   $0279
270: cc 02 81  jmp   $0281
273: cc 02 80  jmp   $0280
276: cc 02 7a  jmp   $027A
279: 81        rts   
27a: a6 ff     lda   #$FF
27c: c7 00 11  sta   $0011
27f: 81        rts   
280: 83        swi   
281: 3f 13     clr   $13
283: ce 00 13  ldx   $0013
286: d6 02 9b  lda   $029B,x
289: 5c        incx  
28a: cf 00 13  stx   $0013
28d: cd 01 06  jsr   $0106
290: c6 00 13  lda   $0013
293: a1 05     cmpa  #$05
295: 26 01     bne   $298
297: 4f        clra  
298: 97        tax   
299: 20 eb     bra   $286
29b: 54        lsrx  
29c: 41        fcb   $41
29d: 49        rola  
29e: 54        lsrx  
29f: 4f        clra  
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
300: 3f 29     clr   $29
302: c6 00 28  lda   $0028
305: a4 30     anda  #$30
307: a1 30     cmpa  #$30
309: 24 02     bcc   $30D
30b: 1e 29     bset  7, $29
30d: 26 02     bne   $311
30f: 1a 29     bset  5, $29
311: 3d 11     tst   $11
313: 26 07     bne   $31C
315: c6 00 29  lda   $0029
318: cd 01 06  jsr   $0106
31b: 81        rts   
31c: c6 00 29  lda   $0029
31f: 43        coma  
320: cd 01 06  jsr   $0106
323: 81        rts   
324: 3f 29     clr   $29
326: c6 00 28  lda   $0028
329: 44        lsra  
32a: 24 02     bcc   $32E
32c: 12 29     bset  1, $29
32e: 3d 11     tst   $11
330: 26 07     bne   $339
332: c6 00 29  lda   $0029
335: cd 01 06  jsr   $0106
338: 81        rts   
339: c6 00 29  lda   $0029
33c: 43        coma  
33d: cd 01 06  jsr   $0106
340: 81        rts   
341: c6 00 28  lda   $0028
344: a4 0c     anda  #$0C
346: 44        lsra  
347: 44        lsra  
348: 3d 11     tst   $11
34a: 26 05     bne   $351
34c: 4c        inca  
34d: cd 01 06  jsr   $0106
350: 81        rts   
351: 4a        deca  
352: cd 01 06  jsr   $0106
355: 81        rts   
356: ce 00 28  ldx   $0028
359: 3d 11     tst   $11
35b: 26 07     bne   $364
35d: d6 03 6b  lda   $036B,x
360: cd 01 06  jsr   $0106
363: 81        rts   
364: d6 03 6f  lda   $036F,x
367: cd 01 06  jsr   $0106
36a: 81        rts   
36b: 03 05 01  brclr 1, $05, $36F
36e: 02 02 01  brset 1, $02, $372
371: 05 03 c6  brclr 2, $03, $33A
374: 00 28 a4  brset 0, $28, $31B
377: 3f c7     clr   $C7
379: 00 29 c6  brset 0, $29, $342
37c: 00 28 a4  brset 0, $28, $323
37f: c0 c7 00  suba  $C700
382: 2a a1     bpl   $325
384: 40        nega  
385: 27 0c     beq   $393
387: 3a 29     dec   $29
389: a1 80     cmpa  #$80
38b: 27 04     beq   $391
38d: 3a 29     dec   $29
38f: 36 29     ror   $29
391: 36 29     ror   $29
393: 36 29     ror   $29
395: 3d 11     tst   $11
397: 26 07     bne   $3A0
399: c6 00 29  lda   $0029
39c: cd 01 06  jsr   $0106
39f: 81        rts   
3a0: c6 00 29  lda   $0029
3a3: 43        coma  
3a4: cd 01 06  jsr   $0106
3a7: 81        rts   
3a8: 4f        clra  
3a9: 01 28 02  brclr 0, $28, $3AE
3ac: aa 10     ora   #$10
3ae: 03 28 02  brclr 1, $28, $3B3
3b1: aa 20     ora   #$20
3b3: 09 28 02  brclr 4, $28, $3B8
3b6: aa 01     ora   #$01
3b8: 0b 28 02  brclr 5, $28, $3BD
3bb: aa 04     ora   #$04
3bd: 0d 28 02  brclr 6, $28, $3C2
3c0: aa 02     ora   #$02
3c2: 0f 28 02  brclr 7, $28, $3C7
3c5: aa 08     ora   #$08
3c7: 3d 11     tst   $11
3c9: 26 04     bne   $3CF
3cb: cd 01 06  jsr   $0106
3ce: 81        rts   
3cf: 43        coma  
3d0: cd 01 06  jsr   $0106
3d3: 81        rts   
3d4: c6 00 28  lda   $0028
3d7: c7 00 30  sta   $0030
3da: 3f 31     clr   $31
3dc: c7 00 32  sta   $0032
3df: 3f 33     clr   $33
3e1: ae 05     ldx   #$05
3e3: cd 01 16  jsr   $0116
3e6: c6 00 30  lda   $0030
3e9: c7 00 32  sta   $0032
3ec: c6 00 31  lda   $0031
3ef: c7 00 33  sta   $0033
3f2: 5a        decx  
3f3: 26 ee     bne   $3E3
3f5: c6 00 28  lda   $0028
3f8: c7 00 32  sta   $0032
3fb: 3f 33     clr   $33
3fd: cd 01 29  jsr   $0129
400: 3f 32     clr   $32
402: a6 88     lda   #$88
404: c7 00 33  sta   $0033
407: cd 01 16  jsr   $0116
40a: 3d 11     tst   $11
40c: 26 0d     bne   $41B
40e: c6 00 30  lda   $0030
411: cd 01 06  jsr   $0106
414: c6 00 31  lda   $0031
417: cd 01 06  jsr   $0106
41a: 81        rts   
41b: c6 00 31  lda   $0031
41e: cd 01 06  jsr   $0106
421: c6 00 30  lda   $0030
424: cd 01 06  jsr   $0106
427: 81        rts   
428: c6 00 28  lda   $0028
42b: c7 00 30  sta   $0030
42e: 3f 31     clr   $31
430: c7 00 32  sta   $0032
433: 3f 33     clr   $33
435: ae 06     ldx   #$06
437: cd 01 16  jsr   $0116
43a: c6 00 30  lda   $0030
43d: c7 00 32  sta   $0032
440: c6 00 31  lda   $0031
443: c7 00 33  sta   $0033
446: 5a        decx  
447: 26 ee     bne   $437
449: c6 00 29  lda   $0029
44c: c7 00 32  sta   $0032
44f: 3f 33     clr   $33
451: cd 01 16  jsr   $0116
454: 3f 32     clr   $32
456: a6 d0     lda   #$D0
458: c7 00 33  sta   $0033
45b: cd 01 16  jsr   $0116
45e: 3d 11     tst   $11
460: 26 0d     bne   $46F
462: c6 00 30  lda   $0030
465: cd 01 06  jsr   $0106
468: c6 00 31  lda   $0031
46b: cd 01 06  jsr   $0106
46e: 81        rts   
46f: c6 00 31  lda   $0031
472: cd 01 06  jsr   $0106
475: c6 00 30  lda   $0030
478: cd 01 06  jsr   $0106
47b: 81        rts   
47c: c6 00 28  lda   $0028
47f: a4 fc     anda  #$FC
481: ab 0c     adda  #$0C
483: 40        nega  
484: a4 7c     anda  #$7C
486: 3f 30     clr   $30
488: cd 01 3c  jsr   $013C
48b: cd 01 3c  jsr   $013C
48e: cd 01 3c  jsr   $013C
491: 36 30     ror   $30
493: cd 01 3c  jsr   $013C
496: 36 30     ror   $30
498: a4 0f     anda  #$0F
49a: c7 00 31  sta   $0031
49d: c6 00 29  lda   $0029
4a0: ab 04     adda  #$04
4a2: a4 fc     anda  #$FC
4a4: cd 01 3c  jsr   $013C
4a7: cd 01 3c  jsr   $013C
4aa: cb 00 30  adda  $0030
4ad: 4c        inca  
4ae: c7 00 30  sta   $0030
4b1: 3f 32     clr   $32
4b3: a6 f0     lda   #$F0
4b5: c7 00 33  sta   $0033
4b8: cd 01 16  jsr   $0116
4bb: 3d 11     tst   $11
4bd: 26 0d     bne   $4CC
4bf: c6 00 30  lda   $0030
4c2: cd 01 06  jsr   $0106
4c5: c6 00 31  lda   $0031
4c8: cd 01 06  jsr   $0106
4cb: 81        rts   
4cc: c6 00 31  lda   $0031
4cf: cd 01 06  jsr   $0106
4d2: c6 00 30  lda   $0030
4d5: cd 01 06  jsr   $0106
4d8: 81        rts   
4d9: 3d 11     tst   $11
4db: 26 0b     bne   $4E8
4dd: 15 28     bclr  2, $28
4df: 1d 28     bclr  6, $28
4e1: c6 00 28  lda   $0028
4e4: cd 01 06  jsr   $0106
4e7: 81        rts   
4e8: c6 00 28  lda   $0028
4eb: 43        coma  
4ec: cd 01 06  jsr   $0106
4ef: 81        rts   
4f0: 3d 11     tst   $11
4f2: 26 09     bne   $4FD
4f4: c6 00 28  lda   $0028
4f7: a8 40     eora  #$40
4f9: cd 01 06  jsr   $0106
4fc: 81        rts   
4fd: c6 00 28  lda   $0028
500: 43        coma  
501: cd 01 06  jsr   $0106
504: 81        rts   
505: ff        stx   ,x
506: ff        stx   ,x
507: ff        stx   ,x
508: ff        stx   ,x
509: ff        stx   ,x
50a: ff        stx   ,x
50b: ff        stx   ,x
50c: ff        stx   ,x
50d: ff        stx   ,x
50e: ff        stx   ,x
50f: ff        stx   ,x
510: ff        stx   ,x
511: ff        stx   ,x
512: ff        stx   ,x
513: ff        stx   ,x
514: ff        stx   ,x
515: ff        stx   ,x
516: ff        stx   ,x
517: ff        stx   ,x
518: ff        stx   ,x
519: ff        stx   ,x
51a: ff        stx   ,x
51b: ff        stx   ,x
51c: ff        stx   ,x
51d: ff        stx   ,x
51e: ff        stx   ,x
51f: ff        stx   ,x
520: ff        stx   ,x
521: ff        stx   ,x
522: ff        stx   ,x
523: ff        stx   ,x
524: ff        stx   ,x
525: ff        stx   ,x
526: ff        stx   ,x
527: ff        stx   ,x
528: ff        stx   ,x
529: ff        stx   ,x
52a: ff        stx   ,x
52b: ff        stx   ,x
52c: ff        stx   ,x
52d: ff        stx   ,x
52e: ff        stx   ,x
52f: ff        stx   ,x
530: ff        stx   ,x
531: ff        stx   ,x
532: ff        stx   ,x
533: ff        stx   ,x
534: ff        stx   ,x
535: ff        stx   ,x
536: ff        stx   ,x
537: ff        stx   ,x
538: ff        stx   ,x
539: ff        stx   ,x
53a: ff        stx   ,x
53b: ff        stx   ,x
53c: ff        stx   ,x
53d: ff        stx   ,x
53e: ff        stx   ,x
53f: ff        stx   ,x
540: ff        stx   ,x
541: ff        stx   ,x
542: ff        stx   ,x
543: ff        stx   ,x
544: ff        stx   ,x
545: ff        stx   ,x
546: ff        stx   ,x
547: ff        stx   ,x
548: ff        stx   ,x
549: ff        stx   ,x
54a: ff        stx   ,x
54b: ff        stx   ,x
54c: ff        stx   ,x
54d: ff        stx   ,x
54e: ff        stx   ,x
54f: ff        stx   ,x
550: ff        stx   ,x
551: ff        stx   ,x
552: ff        stx   ,x
553: ff        stx   ,x
554: ff        stx   ,x
555: ff        stx   ,x
556: ff        stx   ,x
557: ff        stx   ,x
558: ff        stx   ,x
559: ff        stx   ,x
55a: ff        stx   ,x
55b: ff        stx   ,x
55c: ff        stx   ,x
55d: ff        stx   ,x
55e: ff        stx   ,x
55f: ff        stx   ,x
560: ff        stx   ,x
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
570: ff        stx   ,x
571: ff        stx   ,x
572: ff        stx   ,x
573: ff        stx   ,x
574: ff        stx   ,x
575: ff        stx   ,x
576: ff        stx   ,x
577: ff        stx   ,x
578: ff        stx   ,x
579: ff        stx   ,x
57a: ff        stx   ,x
57b: ff        stx   ,x
57c: ff        stx   ,x
57d: ff        stx   ,x
57e: ff        stx   ,x
57f: ff        stx   ,x
580: ff        stx   ,x
581: ff        stx   ,x
582: ff        stx   ,x
583: ff        stx   ,x
584: ff        stx   ,x
585: ff        stx   ,x
586: ff        stx   ,x
587: ff        stx   ,x
588: ff        stx   ,x
589: ff        stx   ,x
58a: ff        stx   ,x
58b: ff        stx   ,x
58c: ff        stx   ,x
58d: ff        stx   ,x
58e: ff        stx   ,x
58f: ff        stx   ,x
590: ff        stx   ,x
591: ff        stx   ,x
592: ff        stx   ,x
593: ff        stx   ,x
594: ff        stx   ,x
595: ff        stx   ,x
596: ff        stx   ,x
597: ff        stx   ,x
598: ff        stx   ,x
599: ff        stx   ,x
59a: ff        stx   ,x
59b: ff        stx   ,x
59c: ff        stx   ,x
59d: ff        stx   ,x
59e: ff        stx   ,x
59f: ff        stx   ,x
5a0: ff        stx   ,x
5a1: ff        stx   ,x
5a2: ff        stx   ,x
5a3: ff        stx   ,x
5a4: ff        stx   ,x
5a5: ff        stx   ,x
5a6: ff        stx   ,x
5a7: ff        stx   ,x
5a8: ff        stx   ,x
5a9: ff        stx   ,x
5aa: ff        stx   ,x
5ab: ff        stx   ,x
5ac: ff        stx   ,x
5ad: ff        stx   ,x
5ae: ff        stx   ,x
5af: ff        stx   ,x
5b0: ff        stx   ,x
5b1: ff        stx   ,x
5b2: ff        stx   ,x
5b3: ff        stx   ,x
5b4: ff        stx   ,x
5b5: ff        stx   ,x
5b6: ff        stx   ,x
5b7: ff        stx   ,x
5b8: ff        stx   ,x
5b9: ff        stx   ,x
5ba: ff        stx   ,x
5bb: ff        stx   ,x
5bc: ff        stx   ,x
5bd: ff        stx   ,x
5be: ff        stx   ,x
5bf: ff        stx   ,x
5c0: ff        stx   ,x
5c1: ff        stx   ,x
5c2: ff        stx   ,x
5c3: ff        stx   ,x
5c4: ff        stx   ,x
5c5: ff        stx   ,x
5c6: ff        stx   ,x
5c7: ff        stx   ,x
5c8: ff        stx   ,x
5c9: ff        stx   ,x
5ca: ff        stx   ,x
5cb: ff        stx   ,x
5cc: ff        stx   ,x
5cd: ff        stx   ,x
5ce: ff        stx   ,x
5cf: ff        stx   ,x
5d0: ff        stx   ,x
5d1: ff        stx   ,x
5d2: ff        stx   ,x
5d3: ff        stx   ,x
5d4: ff        stx   ,x
5d5: ff        stx   ,x
5d6: ff        stx   ,x
5d7: ff        stx   ,x
5d8: ff        stx   ,x
5d9: ff        stx   ,x
5da: ff        stx   ,x
5db: ff        stx   ,x
5dc: ff        stx   ,x
5dd: ff        stx   ,x
5de: ff        stx   ,x
5df: ff        stx   ,x
5e0: ff        stx   ,x
5e1: ff        stx   ,x
5e2: ff        stx   ,x
5e3: ff        stx   ,x
5e4: ff        stx   ,x
5e5: ff        stx   ,x
5e6: ff        stx   ,x
5e7: ff        stx   ,x
5e8: ff        stx   ,x
5e9: ff        stx   ,x
5ea: ff        stx   ,x
5eb: ff        stx   ,x
5ec: ff        stx   ,x
5ed: ff        stx   ,x
5ee: ff        stx   ,x
5ef: ff        stx   ,x
5f0: ff        stx   ,x
5f1: ff        stx   ,x
5f2: ff        stx   ,x
5f3: ff        stx   ,x
5f4: ff        stx   ,x
5f5: ff        stx   ,x
5f6: ff        stx   ,x
5f7: ff        stx   ,x
5f8: ff        stx   ,x
5f9: ff        stx   ,x
5fa: ff        stx   ,x
5fb: ff        stx   ,x
5fc: ff        stx   ,x
5fd: ff        stx   ,x
5fe: ff        stx   ,x
5ff: ff        stx   ,x
600: ff        stx   ,x
601: ff        stx   ,x
602: ff        stx   ,x
603: ff        stx   ,x
604: ff        stx   ,x
605: ff        stx   ,x
606: ff        stx   ,x
607: ff        stx   ,x
608: ff        stx   ,x
609: ff        stx   ,x
60a: ff        stx   ,x
60b: ff        stx   ,x
60c: ff        stx   ,x
60d: ff        stx   ,x
60e: ff        stx   ,x
60f: ff        stx   ,x
610: ff        stx   ,x
611: ff        stx   ,x
612: ff        stx   ,x
613: ff        stx   ,x
614: ff        stx   ,x
615: ff        stx   ,x
616: ff        stx   ,x
617: ff        stx   ,x
618: ff        stx   ,x
619: ff        stx   ,x
61a: ff        stx   ,x
61b: ff        stx   ,x
61c: ff        stx   ,x
61d: ff        stx   ,x
61e: ff        stx   ,x
61f: ff        stx   ,x
620: ff        stx   ,x
621: ff        stx   ,x
622: ff        stx   ,x
623: ff        stx   ,x
624: ff        stx   ,x
625: ff        stx   ,x
626: ff        stx   ,x
627: ff        stx   ,x
628: ff        stx   ,x
629: ff        stx   ,x
62a: ff        stx   ,x
62b: ff        stx   ,x
62c: ff        stx   ,x
62d: ff        stx   ,x
62e: ff        stx   ,x
62f: ff        stx   ,x
630: ff        stx   ,x
631: ff        stx   ,x
632: ff        stx   ,x
633: ff        stx   ,x
634: ff        stx   ,x
635: ff        stx   ,x
636: ff        stx   ,x
637: ff        stx   ,x
638: ff        stx   ,x
639: ff        stx   ,x
63a: ff        stx   ,x
63b: ff        stx   ,x
63c: ff        stx   ,x
63d: ff        stx   ,x
63e: ff        stx   ,x
63f: ff        stx   ,x
640: ff        stx   ,x
641: ff        stx   ,x
642: ff        stx   ,x
643: ff        stx   ,x
644: ff        stx   ,x
645: ff        stx   ,x
646: ff        stx   ,x
647: ff        stx   ,x
648: ff        stx   ,x
649: ff        stx   ,x
64a: ff        stx   ,x
64b: ff        stx   ,x
64c: ff        stx   ,x
64d: ff        stx   ,x
64e: ff        stx   ,x
64f: ff        stx   ,x
650: ff        stx   ,x
651: ff        stx   ,x
652: ff        stx   ,x
653: ff        stx   ,x
654: ff        stx   ,x
655: ff        stx   ,x
656: ff        stx   ,x
657: ff        stx   ,x
658: ff        stx   ,x
659: ff        stx   ,x
65a: ff        stx   ,x
65b: ff        stx   ,x
65c: ff        stx   ,x
65d: ff        stx   ,x
65e: ff        stx   ,x
65f: ff        stx   ,x
660: ff        stx   ,x
661: ff        stx   ,x
662: ff        stx   ,x
663: ff        stx   ,x
664: ff        stx   ,x
665: ff        stx   ,x
666: ff        stx   ,x
667: ff        stx   ,x
668: ff        stx   ,x
669: ff        stx   ,x
66a: ff        stx   ,x
66b: ff        stx   ,x
66c: ff        stx   ,x
66d: ff        stx   ,x
66e: ff        stx   ,x
66f: ff        stx   ,x
670: ff        stx   ,x
671: ff        stx   ,x
672: ff        stx   ,x
673: ff        stx   ,x
674: ff        stx   ,x
675: ff        stx   ,x
676: ff        stx   ,x
677: ff        stx   ,x
678: ff        stx   ,x
679: ff        stx   ,x
67a: ff        stx   ,x
67b: ff        stx   ,x
67c: ff        stx   ,x
67d: ff        stx   ,x
67e: ff        stx   ,x
67f: ff        stx   ,x
680: ff        stx   ,x
681: ff        stx   ,x
682: ff        stx   ,x
683: ff        stx   ,x
684: ff        stx   ,x
685: ff        stx   ,x
686: ff        stx   ,x
687: ff        stx   ,x
688: ff        stx   ,x
689: ff        stx   ,x
68a: ff        stx   ,x
68b: ff        stx   ,x
68c: ff        stx   ,x
68d: ff        stx   ,x
68e: ff        stx   ,x
68f: ff        stx   ,x
690: ff        stx   ,x
691: ff        stx   ,x
692: ff        stx   ,x
693: ff        stx   ,x
694: ff        stx   ,x
695: ff        stx   ,x
696: ff        stx   ,x
697: ff        stx   ,x
698: ff        stx   ,x
699: ff        stx   ,x
69a: ff        stx   ,x
69b: ff        stx   ,x
69c: ff        stx   ,x
69d: ff        stx   ,x
69e: ff        stx   ,x
69f: ff        stx   ,x
6a0: ff        stx   ,x
6a1: ff        stx   ,x
6a2: ff        stx   ,x
6a3: ff        stx   ,x
6a4: ff        stx   ,x
6a5: ff        stx   ,x
6a6: ff        stx   ,x
6a7: ff        stx   ,x
6a8: ff        stx   ,x
6a9: ff        stx   ,x
6aa: ff        stx   ,x
6ab: ff        stx   ,x
6ac: ff        stx   ,x
6ad: ff        stx   ,x
6ae: ff        stx   ,x
6af: ff        stx   ,x
6b0: ff        stx   ,x
6b1: ff        stx   ,x
6b2: ff        stx   ,x
6b3: ff        stx   ,x
6b4: ff        stx   ,x
6b5: ff        stx   ,x
6b6: ff        stx   ,x
6b7: ff        stx   ,x
6b8: ff        stx   ,x
6b9: ff        stx   ,x
6ba: ff        stx   ,x
6bb: ff        stx   ,x
6bc: ff        stx   ,x
6bd: ff        stx   ,x
6be: ff        stx   ,x
6bf: ff        stx   ,x
6c0: ff        stx   ,x
6c1: ff        stx   ,x
6c2: ff        stx   ,x
6c3: ff        stx   ,x
6c4: ff        stx   ,x
6c5: ff        stx   ,x
6c6: ff        stx   ,x
6c7: ff        stx   ,x
6c8: ff        stx   ,x
6c9: ff        stx   ,x
6ca: ff        stx   ,x
6cb: ff        stx   ,x
6cc: ff        stx   ,x
6cd: ff        stx   ,x
6ce: ff        stx   ,x
6cf: ff        stx   ,x
6d0: ff        stx   ,x
6d1: ff        stx   ,x
6d2: ff        stx   ,x
6d3: ff        stx   ,x
6d4: ff        stx   ,x
6d5: ff        stx   ,x
6d6: ff        stx   ,x
6d7: ff        stx   ,x
6d8: ff        stx   ,x
6d9: ff        stx   ,x
6da: ff        stx   ,x
6db: ff        stx   ,x
6dc: ff        stx   ,x
6dd: ff        stx   ,x
6de: ff        stx   ,x
6df: ff        stx   ,x
6e0: ff        stx   ,x
6e1: ff        stx   ,x
6e2: ff        stx   ,x
6e3: ff        stx   ,x
6e4: ff        stx   ,x
6e5: ff        stx   ,x
6e6: ff        stx   ,x
6e7: ff        stx   ,x
6e8: ff        stx   ,x
6e9: ff        stx   ,x
6ea: ff        stx   ,x
6eb: ff        stx   ,x
6ec: ff        stx   ,x
6ed: ff        stx   ,x
6ee: ff        stx   ,x
6ef: ff        stx   ,x
6f0: ff        stx   ,x
6f1: ff        stx   ,x
6f2: ff        stx   ,x
6f3: ff        stx   ,x
6f4: ff        stx   ,x
6f5: ff        stx   ,x
6f6: ff        stx   ,x
6f7: ff        stx   ,x
6f8: ff        stx   ,x
6f9: ff        stx   ,x
6fa: ff        stx   ,x
6fb: ff        stx   ,x
6fc: ff        stx   ,x
6fd: ff        stx   ,x
6fe: ff        stx   ,x
6ff: ff        stx   ,x
700: ff        stx   ,x
701: ff        stx   ,x
702: ff        stx   ,x
703: ff        stx   ,x
704: ff        stx   ,x
705: ff        stx   ,x
706: ff        stx   ,x
707: ff        stx   ,x
708: ff        stx   ,x
709: ff        stx   ,x
70a: ff        stx   ,x
70b: ff        stx   ,x
70c: ff        stx   ,x
70d: ff        stx   ,x
70e: ff        stx   ,x
70f: ff        stx   ,x
710: ff        stx   ,x
711: ff        stx   ,x
712: ff        stx   ,x
713: ff        stx   ,x
714: ff        stx   ,x
715: ff        stx   ,x
716: ff        stx   ,x
717: ff        stx   ,x
718: ff        stx   ,x
719: ff        stx   ,x
71a: ff        stx   ,x
71b: ff        stx   ,x
71c: ff        stx   ,x
71d: ff        stx   ,x
71e: ff        stx   ,x
71f: ff        stx   ,x
720: ff        stx   ,x
721: ff        stx   ,x
722: ff        stx   ,x
723: ff        stx   ,x
724: ff        stx   ,x
725: ff        stx   ,x
726: ff        stx   ,x
727: ff        stx   ,x
728: ff        stx   ,x
729: ff        stx   ,x
72a: ff        stx   ,x
72b: ff        stx   ,x
72c: ff        stx   ,x
72d: ff        stx   ,x
72e: ff        stx   ,x
72f: ff        stx   ,x
730: ff        stx   ,x
731: ff        stx   ,x
732: ff        stx   ,x
733: ff        stx   ,x
734: ff        stx   ,x
735: ff        stx   ,x
736: ff        stx   ,x
737: ff        stx   ,x
738: ff        stx   ,x
739: ff        stx   ,x
73a: ff        stx   ,x
73b: ff        stx   ,x
73c: ff        stx   ,x
73d: ff        stx   ,x
73e: ff        stx   ,x
73f: ff        stx   ,x
740: ff        stx   ,x
741: ff        stx   ,x
742: ff        stx   ,x
743: ff        stx   ,x
744: ff        stx   ,x
745: ff        stx   ,x
746: ff        stx   ,x
747: ff        stx   ,x
748: ff        stx   ,x
749: ff        stx   ,x
74a: ff        stx   ,x
74b: ff        stx   ,x
74c: ff        stx   ,x
74d: ff        stx   ,x
74e: ff        stx   ,x
74f: ff        stx   ,x
750: ff        stx   ,x
751: ff        stx   ,x
752: ff        stx   ,x
753: ff        stx   ,x
754: ff        stx   ,x
755: ff        stx   ,x
756: ff        stx   ,x
757: ff        stx   ,x
758: ff        stx   ,x
759: ff        stx   ,x
75a: ff        stx   ,x
75b: ff        stx   ,x
75c: ff        stx   ,x
75d: ff        stx   ,x
75e: ff        stx   ,x
75f: ff        stx   ,x
760: ff        stx   ,x
761: ff        stx   ,x
762: ff        stx   ,x
763: ff        stx   ,x
764: ff        stx   ,x
765: ff        stx   ,x
766: ff        stx   ,x
767: ff        stx   ,x
768: ff        stx   ,x
769: ff        stx   ,x
76a: ff        stx   ,x
76b: ff        stx   ,x
76c: ff        stx   ,x
76d: ff        stx   ,x
76e: ff        stx   ,x
76f: ff        stx   ,x
770: ff        stx   ,x
771: ff        stx   ,x
772: ff        stx   ,x
773: ff        stx   ,x
774: ff        stx   ,x
775: ff        stx   ,x
776: ff        stx   ,x
777: ff        stx   ,x
778: ff        stx   ,x
779: ff        stx   ,x
77a: ff        stx   ,x
77b: ff        stx   ,x
77c: ff        stx   ,x
77d: ff        stx   ,x
77e: ff        stx   ,x
77f: ff        stx   ,x
780: ff        stx   ,x
781: ff        stx   ,x
782: 20 fe     bra   $782
784: 08 ae 65  brset 4, $AE, $7EC
787: d6 07 90  lda   $0790,x
78a: e7 0e     sta   $0E,x
78c: 5a        decx  
78d: 26 f8     bne   $787
78f: bc 19     jmp   $19
791: 36 16     ror   $16
793: 01 2f fe  brclr 0, $2F, $794
796: b6 00     lda   $00
798: 17 01     bclr  3, $01
79a: 81        rts   
79b: b7 01     sta   $01
79d: a6 3f     lda   #$3F
79f: b7 05     sta   $05
7a1: 19 01     bclr  4, $01
7a3: ad ed     bsr   $792
7a5: 5c        incx  
7a6: 2a fb     bpl   $7A3
7a8: ae fe     ldx   #$FE
7aa: bf 0b     stx   $0B
7ac: 3c 46     inc   $46
7ae: 26 04     bne   $7B4
7b0: 3c 45     inc   $45
7b2: 27 1d     beq   $7D1
7b4: ad dc     bsr   $792
7b6: be 45     ldx   $45
7b8: a3 ff     cpx   #$FF
7ba: 26 0a     bne   $7C6
7bc: be 46     ldx   $46
7be: a3 85     cpx   #$85
7c0: 25 04     bcs   $7C6
7c2: a3 f8     cpx   #$F8
7c4: 25 e2     bcs   $7A8
7c6: c7 f8 7f  sta   $F87F
7c9: 27 04     beq   $7CF
7cb: 3f 0b     clr   $0B
7cd: ad 1e     bsr   $7ED
7cf: 20 d7     bra   $7A8
7d1: 03 01 0d  brclr 1, $01, $7E1
7d4: 5f        clrx  
7d5: e6 63     lda   $63,x
7d7: e7 44     sta   $44,x
7d9: 5c        incx  
7da: a3 08     cpx   #$08
7dc: 26 f7     bne   $7D5
7de: 5f        clrx  
7df: 20 ba     bra   $79B
7e1: 15 01     bclr  2, $01
7e3: 20 fe     bra   $7E3
7e5: c1 f8 7f  cmpa  $F87F
7e8: 26 fe     bne   $7E8
7ea: bc 26     jmp   $26
7ec: 15 5f     bclr  2, $5F
7ee: ad a8     bsr   $798
7f0: ad a6     bsr   $798
7f2: 5a        decx  
7f3: 26 f9     bne   $7EE
7f5: 81        rts   
7f6: 07 82 02  brclr 3, $82, $7FB
7f9: 24 01     bcc   $7FC
7fb: a9 00     adca  #$00
7fd: 80        rti   
7fe: 00 80 00  brset 0, $80, $801
