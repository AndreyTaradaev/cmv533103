
Arcelik ALASKA_V0_R6.bin:     file format binary


Disassembly of section .data:

00000000 <.data>:
       0:	0c 94 11 1d 	jmp	0x3a22	;  0x3a22
       4:	18 95       	reti
       6:	18 95       	reti
       8:	18 95       	reti
       a:	18 95       	reti
       c:	18 95       	reti
       e:	18 95       	reti
      10:	0c 94 36 18 	jmp	0x306c	;  0x306c
      14:	18 95       	reti
      16:	18 95       	reti
      18:	18 95       	reti
      1a:	18 95       	reti
      1c:	18 95       	reti
      1e:	18 95       	reti
      20:	18 95       	reti
      22:	18 95       	reti
      24:	18 95       	reti
      26:	18 95       	reti
      28:	18 95       	reti
      2a:	18 95       	reti
      2c:	0c 94 64 17 	jmp	0x2ec8	;  0x2ec8
      30:	0c 94 e8 17 	jmp	0x2fd0	;  0x2fd0
      34:	18 95       	reti
      36:	18 95       	reti
      38:	18 95       	reti
      3a:	18 95       	reti
      3c:	18 95       	reti
      3e:	18 95       	reti
      40:	18 95       	reti
      42:	18 95       	reti
      44:	18 95       	reti
      46:	18 95       	reti
      48:	18 95       	reti
      4a:	18 95       	reti
      4c:	18 95       	reti
      4e:	18 95       	reti
      50:	18 95       	reti
      52:	18 95       	reti
      54:	e0 ef       	ldi	r30, 0xF0	; 240
      56:	ff e3       	ldi	r31, 0x3F	; 63
      58:	05 91       	lpm	r16, Z+
      5a:	01 bf       	out	0x31, r16	; 49
      5c:	0e 94 31 08 	call	0x1062	;  0x1062
      60:	13 c0       	rjmp	.+38     	;  0x88
      62:	01 60       	ori	r16, 0x01	; 1
      64:	07 8f       	std	Z+31, r16	; 0x1f
      66:	0e e1       	ldi	r16, 0x1E	; 30
      68:	07 a7       	std	Z+47, r16	; 0x2f
      6a:	00 e0       	ldi	r16, 0x00	; 0
      6c:	01 ab       	std	Z+49, r16	; 0x31
      6e:	01 e0       	ldi	r16, 0x01	; 1
      70:	00 ab       	std	Z+48, r16	; 0x30
      72:	2f ef       	ldi	r18, 0xFF	; 255
      74:	0f e7       	ldi	r16, 0x7F	; 127
      76:	10 e0       	ldi	r17, 0x00	; 0
      78:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
      7c:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
      80:	00 ff       	sbrs	r16, 0
      82:	02 c0       	rjmp	.+4      	;  0x88
      84:	0e 94 79 06 	call	0xcf2	;  0xcf2
      88:	00 91 ce 00 	lds	r16, 0x00CE	;  0x8000ce
      8c:	00 23       	and	r16, r16
      8e:	d9 f0       	breq	.+54     	;  0xc6
      90:	00 e0       	ldi	r16, 0x00	; 0
      92:	e0 ea       	ldi	r30, 0xA0	; 160
      94:	f0 e0       	ldi	r31, 0x00	; 0
      96:	00 83       	st	Z, r16
      98:	01 83       	std	Z+1, r16	; 0x01
      9a:	02 83       	std	Z+2, r16	; 0x02
      9c:	03 83       	std	Z+3, r16	; 0x03
      9e:	04 83       	std	Z+4, r16	; 0x04
      a0:	05 83       	std	Z+5, r16	; 0x05
      a2:	06 83       	std	Z+6, r16	; 0x06
      a4:	07 83       	std	Z+7, r16	; 0x07
      a6:	00 87       	std	Z+8, r16	; 0x08
      a8:	01 87       	std	Z+9, r16	; 0x09
      aa:	02 87       	std	Z+10, r16	; 0x0a
      ac:	03 87       	std	Z+11, r16	; 0x0b
      ae:	04 87       	std	Z+12, r16	; 0x0c
      b0:	05 87       	std	Z+13, r16	; 0x0d
      b2:	06 87       	std	Z+14, r16	; 0x0e
      b4:	07 87       	std	Z+15, r16	; 0x0f
      b6:	00 8b       	std	Z+16, r16	; 0x10
      b8:	01 8b       	std	Z+17, r16	; 0x11
      ba:	02 8b       	std	Z+18, r16	; 0x12
      bc:	03 8b       	std	Z+19, r16	; 0x13
      be:	04 8b       	std	Z+20, r16	; 0x14
      c0:	05 8b       	std	Z+21, r16	; 0x15
      c2:	06 8b       	std	Z+22, r16	; 0x16
      c4:	07 8b       	std	Z+23, r16	; 0x17
      c6:	e0 ea       	ldi	r30, 0xA0	; 160
      c8:	f0 e0       	ldi	r31, 0x00	; 0
      ca:	07 8d       	ldd	r16, Z+31	; 0x1f
      cc:	00 fd       	sbrc	r16, 0
      ce:	dd c0       	rjmp	.+442    	;  0x28a
      d0:	05 8d       	ldd	r16, Z+29	; 0x1d
      d2:	06 fd       	sbrc	r16, 6
      d4:	4c c0       	rjmp	.+152    	;  0x16e
      d6:	01 8d       	ldd	r16, Z+25	; 0x19
      d8:	04 fd       	sbrc	r16, 4
      da:	03 c0       	rjmp	.+6      	;  0xe2
      dc:	0e 94 95 0e 	call	0x1d2a	;  0x1d2a
      e0:	29 c0       	rjmp	.+82     	;  0x134
      e2:	06 8d       	ldd	r16, Z+30	; 0x1e
      e4:	02 fd       	sbrc	r16, 2
      e6:	12 c0       	rjmp	.+36     	;  0x10c
      e8:	04 8d       	ldd	r16, Z+28	; 0x1c
      ea:	09 70       	andi	r16, 0x09	; 9
      ec:	19 f0       	breq	.+6      	;  0xf4
      ee:	0e 94 11 0e 	call	0x1c22	;  0x1c22
      f2:	06 c0       	rjmp	.+12     	;  0x100
      f4:	0e 94 17 09 	call	0x122e	;  0x122e
      f8:	0e 94 78 09 	call	0x12f0	;  0x12f0
      fc:	0e 94 08 0a 	call	0x1410	;  0x1410
     100:	0e 94 a6 0d 	call	0x1b4c	;  0x1b4c
     104:	0e 94 c9 0d 	call	0x1b92	;  0x1b92
     108:	0e 94 43 0d 	call	0x1a86	;  0x1a86
     10c:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     110:	02 ff       	sbrs	r16, 2
     112:	06 c0       	rjmp	.+12     	;  0x120
     114:	0e 94 5e 0b 	call	0x16bc	;  0x16bc
     118:	0e 94 40 0c 	call	0x1880	;  0x1880
     11c:	0e 94 e6 0c 	call	0x19cc	;  0x19cc
     120:	0e 94 ec 0d 	call	0x1bd8	;  0x1bd8
     124:	0e 94 fb 0d 	call	0x1bf6	;  0x1bf6
     128:	00 91 c9 00 	lds	r16, 0x00C9	;  0x8000c9
     12c:	08 30       	cpi	r16, 0x08	; 8
     12e:	10 f0       	brcs	.+4      	;  0x134
     130:	0e 94 34 0f 	call	0x1e68	;  0x1e68
     134:	e0 ea       	ldi	r30, 0xA0	; 160
     136:	f0 e0       	ldi	r31, 0x00	; 0
     138:	02 8d       	ldd	r16, Z+26	; 0x1a
     13a:	07 ff       	sbrs	r16, 7
     13c:	18 c0       	rjmp	.+48     	;  0x16e
     13e:	0f 77       	andi	r16, 0x7F	; 127
     140:	02 8f       	std	Z+26, r16	; 0x1a
     142:	20 91 cd 00 	lds	r18, 0x00CD	;  0x8000cd
     146:	0f e0       	ldi	r16, 0x0F	; 15
     148:	10 e0       	ldi	r17, 0x00	; 0
     14a:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     14e:	20 91 cb 00 	lds	r18, 0x00CB	;  0x8000cb
     152:	0d e2       	ldi	r16, 0x2D	; 45
     154:	10 e0       	ldi	r17, 0x00	; 0
     156:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     15a:	e0 ea       	ldi	r30, 0xA0	; 160
     15c:	f0 e0       	ldi	r31, 0x00	; 0
     15e:	02 8d       	ldd	r16, Z+26	; 0x1a
     160:	0f 77       	andi	r16, 0x7F	; 127
     162:	02 8f       	std	Z+26, r16	; 0x1a
     164:	02 a5       	ldd	r16, Z+42	; 0x2a
     166:	08 31       	cpi	r16, 0x18	; 24
     168:	10 f4       	brcc	.+4      	;  0x16e
     16a:	03 95       	inc	r16
     16c:	02 a7       	std	Z+42, r16	; 0x2a
     16e:	0e 94 2d 06 	call	0xc5a	;  0xc5a
     172:	0e 94 14 02 	call	0x428	;  0x428
     176:	00 91 cb 00 	lds	r16, 0x00CB	;  0x8000cb
     17a:	04 30       	cpi	r16, 0x04	; 4
     17c:	e0 ea       	ldi	r30, 0xA0	; 160
     17e:	f0 e0       	ldi	r31, 0x00	; 0
     180:	04 8d       	ldd	r16, Z+28	; 0x1c
     182:	28 f0       	brcs	.+10     	;  0x18e
     184:	00 68       	ori	r16, 0x80	; 128
     186:	04 8f       	std	Z+28, r16	; 0x1c
     188:	04 e0       	ldi	r16, 0x04	; 4
     18a:	03 a7       	std	Z+43, r16	; 0x2b
     18c:	02 c0       	rjmp	.+4      	;  0x192
     18e:	0f 77       	andi	r16, 0x7F	; 127
     190:	04 8f       	std	Z+28, r16	; 0x1c
     192:	01 8d       	ldd	r16, Z+25	; 0x19
     194:	03 ff       	sbrs	r16, 3
     196:	79 c0       	rjmp	.+242    	;  0x28a
     198:	03 8d       	ldd	r16, Z+27	; 0x1b
     19a:	01 fd       	sbrc	r16, 1
     19c:	76 c0       	rjmp	.+236    	;  0x28a
     19e:	02 60       	ori	r16, 0x02	; 2
     1a0:	03 8f       	std	Z+27, r16	; 0x1b
     1a2:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
     1a6:	0f 39       	cpi	r16, 0x9F	; 159
     1a8:	f0 f0       	brcs	.+60     	;  0x1e6
     1aa:	20 e0       	ldi	r18, 0x00	; 0
     1ac:	09 e1       	ldi	r16, 0x19	; 25
     1ae:	10 e0       	ldi	r17, 0x00	; 0
     1b0:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1b4:	20 e0       	ldi	r18, 0x00	; 0
     1b6:	0b e4       	ldi	r16, 0x4B	; 75
     1b8:	10 e0       	ldi	r17, 0x00	; 0
     1ba:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1be:	20 e0       	ldi	r18, 0x00	; 0
     1c0:	05 e0       	ldi	r16, 0x05	; 5
     1c2:	10 e0       	ldi	r17, 0x00	; 0
     1c4:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1c8:	22 e0       	ldi	r18, 0x02	; 2
     1ca:	01 e4       	ldi	r16, 0x41	; 65
     1cc:	10 e0       	ldi	r17, 0x00	; 0
     1ce:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1d2:	2d e0       	ldi	r18, 0x0D	; 13
     1d4:	0f e0       	ldi	r16, 0x0F	; 15
     1d6:	10 e0       	ldi	r17, 0x00	; 0
     1d8:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1dc:	20 e0       	ldi	r18, 0x00	; 0
     1de:	07 e3       	ldi	r16, 0x37	; 55
     1e0:	10 e0       	ldi	r17, 0x00	; 0
     1e2:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
     1e6:	0b e4       	ldi	r16, 0x4B	; 75
     1e8:	10 e0       	ldi	r17, 0x00	; 0
     1ea:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     1ee:	e0 ea       	ldi	r30, 0xA0	; 160
     1f0:	f0 e0       	ldi	r31, 0x00	; 0
     1f2:	20 a1       	ldd	r18, Z+32	; 0x20
     1f4:	2d 7f       	andi	r18, 0xFD	; 253
     1f6:	10 2f       	mov	r17, r16
     1f8:	11 70       	andi	r17, 0x01	; 1
     1fa:	02 e0       	ldi	r16, 0x02	; 2
     1fc:	10 9f       	mul	r17, r16
     1fe:	02 2a       	or	r0, r18
     200:	00 a2       	std	Z+32, r0	; 0x20
     202:	00 2d       	mov	r16, r0
     204:	01 fe       	sbrs	r0, 1
     206:	02 c0       	rjmp	.+4      	;  0x20c
     208:	04 60       	ori	r16, 0x04	; 4
     20a:	01 c0       	rjmp	.+2      	;  0x20e
     20c:	0b 7f       	andi	r16, 0xFB	; 251
     20e:	00 a3       	std	Z+32, r16	; 0x20
     210:	09 e1       	ldi	r16, 0x19	; 25
     212:	10 e0       	ldi	r17, 0x00	; 0
     214:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     218:	00 93 cc 00 	sts	0x00CC, r16	;  0x8000cc
     21c:	01 30       	cpi	r16, 0x01	; 1
     21e:	e0 ea       	ldi	r30, 0xA0	; 160
     220:	f0 e0       	ldi	r31, 0x00	; 0
     222:	05 8d       	ldd	r16, Z+29	; 0x1d
     224:	11 f4       	brne	.+4      	;  0x22a
     226:	01 60       	ori	r16, 0x01	; 1
     228:	01 c0       	rjmp	.+2      	;  0x22c
     22a:	0e 7f       	andi	r16, 0xFE	; 254
     22c:	05 8f       	std	Z+29, r16	; 0x1d
     22e:	05 e0       	ldi	r16, 0x05	; 5
     230:	10 e0       	ldi	r17, 0x00	; 0
     232:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     236:	00 93 c2 00 	sts	0x00C2, r16	;  0x8000c2
     23a:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
     23e:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
     242:	01 e4       	ldi	r16, 0x41	; 65
     244:	10 e0       	ldi	r17, 0x00	; 0
     246:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     24a:	00 93 c3 00 	sts	0x00C3, r16	;  0x8000c3
     24e:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
     252:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
     256:	0f e0       	ldi	r16, 0x0F	; 15
     258:	10 e0       	ldi	r17, 0x00	; 0
     25a:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     25e:	00 93 cd 00 	sts	0x00CD, r16	;  0x8000cd
     262:	0d e2       	ldi	r16, 0x2D	; 45
     264:	10 e0       	ldi	r17, 0x00	; 0
     266:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     26a:	00 93 cb 00 	sts	0x00CB, r16	;  0x8000cb
     26e:	07 e3       	ldi	r16, 0x37	; 55
     270:	10 e0       	ldi	r17, 0x00	; 0
     272:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
     276:	e0 ea       	ldi	r30, 0xA0	; 160
     278:	f0 e0       	ldi	r31, 0x00	; 0
     27a:	25 8d       	ldd	r18, Z+29	; 0x1d
     27c:	2d 7f       	andi	r18, 0xFD	; 253
     27e:	10 2f       	mov	r17, r16
     280:	11 70       	andi	r17, 0x01	; 1
     282:	02 e0       	ldi	r16, 0x02	; 2
     284:	10 9f       	mul	r17, r16
     286:	02 2a       	or	r0, r18
     288:	05 8e       	std	Z+29, r0	; 0x1d
     28a:	0e 94 06 13 	call	0x260c	;  0x260c
     28e:	e0 ea       	ldi	r30, 0xA0	; 160
     290:	f0 e0       	ldi	r31, 0x00	; 0
     292:	00 8d       	ldd	r16, Z+24	; 0x18
     294:	00 ff       	sbrs	r16, 0
     296:	07 c0       	rjmp	.+14     	;  0x2a6
     298:	0e 94 a1 02 	call	0x542	;  0x542
     29c:	e0 ea       	ldi	r30, 0xA0	; 160
     29e:	f0 e0       	ldi	r31, 0x00	; 0
     2a0:	00 8d       	ldd	r16, Z+24	; 0x18
     2a2:	0e 7f       	andi	r16, 0xFE	; 254
     2a4:	00 8f       	std	Z+24, r16	; 0x18
     2a6:	01 8d       	ldd	r16, Z+25	; 0x19
     2a8:	06 ff       	sbrs	r16, 6
     2aa:	07 c0       	rjmp	.+14     	;  0x2ba
     2ac:	0e 94 94 05 	call	0xb28	;  0xb28
     2b0:	e0 ea       	ldi	r30, 0xA0	; 160
     2b2:	f0 e0       	ldi	r31, 0x00	; 0
     2b4:	01 8d       	ldd	r16, Z+25	; 0x19
     2b6:	0f 7b       	andi	r16, 0xBF	; 191
     2b8:	01 8f       	std	Z+25, r16	; 0x19
     2ba:	01 8d       	ldd	r16, Z+25	; 0x19
     2bc:	05 ff       	sbrs	r16, 5
     2be:	07 c0       	rjmp	.+14     	;  0x2ce
     2c0:	0e 94 2b 10 	call	0x2056	;  0x2056
     2c4:	e0 ea       	ldi	r30, 0xA0	; 160
     2c6:	f0 e0       	ldi	r31, 0x00	; 0
     2c8:	01 8d       	ldd	r16, Z+25	; 0x19
     2ca:	0f 7d       	andi	r16, 0xDF	; 223
     2cc:	01 8f       	std	Z+25, r16	; 0x19
     2ce:	0e 94 07 10 	call	0x200e	;  0x200e
     2d2:	e0 ea       	ldi	r30, 0xA0	; 160
     2d4:	f0 e0       	ldi	r31, 0x00	; 0
     2d6:	02 a9       	ldd	r16, Z+50	; 0x32
     2d8:	03 95       	inc	r16
     2da:	02 ab       	std	Z+50, r16	; 0x32
     2dc:	03 a9       	ldd	r16, Z+51	; 0x33
     2de:	00 23       	and	r16, r16
     2e0:	19 f0       	breq	.+6      	;  0x2e8
     2e2:	a8 95       	wdr
     2e4:	00 e0       	ldi	r16, 0x00	; 0
     2e6:	03 ab       	std	Z+51, r16	; 0x33
     2e8:	0e 94 f5 16 	call	0x2dea	;  0x2dea
     2ec:	0f e3       	ldi	r16, 0x3F	; 63
     2ee:	07 bb       	out	0x17, r16	; 23
     2f0:	02 e6       	ldi	r16, 0x62	; 98
     2f2:	01 bb       	out	0x11, r16	; 17
     2f4:	0f e0       	ldi	r16, 0x0F	; 15
     2f6:	01 bd       	out	0x21, r16	; 33
     2f8:	04 e0       	ldi	r16, 0x04	; 4
     2fa:	05 bd       	out	0x25, r16	; 37
     2fc:	00 e4       	ldi	r16, 0x40	; 64
     2fe:	09 bf       	out	0x39, r16	; 57
     300:	78 94       	sei
     302:	e0 ea       	ldi	r30, 0xA0	; 160
     304:	f0 e0       	ldi	r31, 0x00	; 0
     306:	07 8d       	ldd	r16, Z+31	; 0x1f
     308:	03 ff       	sbrs	r16, 3
     30a:	b8 ce       	rjmp	.-656    	;  0x7c
     30c:	07 7f       	andi	r16, 0xF7	; 247
     30e:	07 8f       	std	Z+31, r16	; 0x1f
     310:	00 ff       	sbrs	r16, 0
     312:	a7 ce       	rjmp	.-690    	;  0x62
     314:	f8 94       	cli
     316:	fe cf       	rjmp	.-4      	;  0x314
     318:	0e 31       	cpi	r16, 0x1E	; 30
     31a:	08 f0       	brcs	.+2      	;  0x31e
     31c:	40 c0       	rjmp	.+128    	;  0x39e
     31e:	e9 ed       	ldi	r30, 0xD9	; 217
     320:	f0 e0       	ldi	r31, 0x00	; 0
     322:	10 81       	ld	r17, Z
     324:	18 60       	ori	r17, 0x08	; 8
     326:	10 83       	st	Z, r17
     328:	e7 ed       	ldi	r30, 0xD7	; 215
     32a:	f0 e0       	ldi	r31, 0x00	; 0
     32c:	20 81       	ld	r18, Z
     32e:	2c 60       	ori	r18, 0x0C	; 12
     330:	20 83       	st	Z, r18
     332:	e8 ed       	ldi	r30, 0xD8	; 216
     334:	f0 e0       	ldi	r31, 0x00	; 0
     336:	10 81       	ld	r17, Z
     338:	18 60       	ori	r17, 0x08	; 8
     33a:	10 83       	st	Z, r17
     33c:	ea ed       	ldi	r30, 0xDA	; 218
     33e:	f0 e0       	ldi	r31, 0x00	; 0
     340:	10 81       	ld	r17, Z
     342:	18 60       	ori	r17, 0x08	; 8
     344:	10 83       	st	Z, r17
     346:	00 fb       	bst	r16, 0
     348:	ee ed       	ldi	r30, 0xDE	; 222
     34a:	f0 e0       	ldi	r31, 0x00	; 0
     34c:	10 81       	ld	r17, Z
     34e:	16 f4       	brtc	.+4      	;  0x354
     350:	18 60       	ori	r17, 0x08	; 8
     352:	01 c0       	rjmp	.+2      	;  0x356
     354:	17 7f       	andi	r17, 0xF7	; 247
     356:	10 83       	st	Z, r17
     358:	01 fb       	bst	r16, 1
     35a:	ec ed       	ldi	r30, 0xDC	; 220
     35c:	f0 e0       	ldi	r31, 0x00	; 0
     35e:	10 81       	ld	r17, Z
     360:	16 f4       	brtc	.+4      	;  0x366
     362:	18 60       	ori	r17, 0x08	; 8
     364:	01 c0       	rjmp	.+2      	;  0x368
     366:	17 7f       	andi	r17, 0xF7	; 247
     368:	10 83       	st	Z, r17
     36a:	02 fb       	bst	r16, 2
     36c:	e8 ed       	ldi	r30, 0xD8	; 216
     36e:	f0 e0       	ldi	r31, 0x00	; 0
     370:	10 81       	ld	r17, Z
     372:	16 f4       	brtc	.+4      	;  0x378
     374:	14 60       	ori	r17, 0x04	; 4
     376:	01 c0       	rjmp	.+2      	;  0x37a
     378:	1b 7f       	andi	r17, 0xFB	; 251
     37a:	10 83       	st	Z, r17
     37c:	03 fb       	bst	r16, 3
     37e:	eb ed       	ldi	r30, 0xDB	; 219
     380:	f0 e0       	ldi	r31, 0x00	; 0
     382:	10 81       	ld	r17, Z
     384:	16 f4       	brtc	.+4      	;  0x38a
     386:	18 60       	ori	r17, 0x08	; 8
     388:	01 c0       	rjmp	.+2      	;  0x38c
     38a:	17 7f       	andi	r17, 0xF7	; 247
     38c:	10 83       	st	Z, r17
     38e:	04 fb       	bst	r16, 4
     390:	ed ed       	ldi	r30, 0xDD	; 221
     392:	f0 e0       	ldi	r31, 0x00	; 0
     394:	00 81       	ld	r16, Z
     396:	0e f4       	brtc	.+2      	;  0x39a
     398:	44 c0       	rjmp	.+136    	;  0x422
     39a:	07 7f       	andi	r16, 0xF7	; 247
     39c:	43 c0       	rjmp	.+134    	;  0x424
     39e:	0e 51       	subi	r16, 0x1E	; 30
     3a0:	ed ed       	ldi	r30, 0xDD	; 221
     3a2:	f0 e0       	ldi	r31, 0x00	; 0
     3a4:	10 81       	ld	r17, Z
     3a6:	18 60       	ori	r17, 0x08	; 8
     3a8:	10 83       	st	Z, r17
     3aa:	eb ed       	ldi	r30, 0xDB	; 219
     3ac:	f0 e0       	ldi	r31, 0x00	; 0
     3ae:	10 81       	ld	r17, Z
     3b0:	18 60       	ori	r17, 0x08	; 8
     3b2:	10 83       	st	Z, r17
     3b4:	e8 ed       	ldi	r30, 0xD8	; 216
     3b6:	f0 e0       	ldi	r31, 0x00	; 0
     3b8:	10 81       	ld	r17, Z
     3ba:	14 60       	ori	r17, 0x04	; 4
     3bc:	10 83       	st	Z, r17
     3be:	ec ed       	ldi	r30, 0xDC	; 220
     3c0:	f0 e0       	ldi	r31, 0x00	; 0
     3c2:	10 81       	ld	r17, Z
     3c4:	18 60       	ori	r17, 0x08	; 8
     3c6:	10 83       	st	Z, r17
     3c8:	ee ed       	ldi	r30, 0xDE	; 222
     3ca:	f0 e0       	ldi	r31, 0x00	; 0
     3cc:	10 81       	ld	r17, Z
     3ce:	18 60       	ori	r17, 0x08	; 8
     3d0:	10 83       	st	Z, r17
     3d2:	00 fb       	bst	r16, 0
     3d4:	ea ed       	ldi	r30, 0xDA	; 218
     3d6:	f0 e0       	ldi	r31, 0x00	; 0
     3d8:	10 81       	ld	r17, Z
     3da:	16 f4       	brtc	.+4      	;  0x3e0
     3dc:	17 7f       	andi	r17, 0xF7	; 247
     3de:	01 c0       	rjmp	.+2      	;  0x3e2
     3e0:	18 60       	ori	r17, 0x08	; 8
     3e2:	10 83       	st	Z, r17
     3e4:	01 fb       	bst	r16, 1
     3e6:	e8 ed       	ldi	r30, 0xD8	; 216
     3e8:	f0 e0       	ldi	r31, 0x00	; 0
     3ea:	10 81       	ld	r17, Z
     3ec:	16 f4       	brtc	.+4      	;  0x3f2
     3ee:	17 7f       	andi	r17, 0xF7	; 247
     3f0:	01 c0       	rjmp	.+2      	;  0x3f4
     3f2:	18 60       	ori	r17, 0x08	; 8
     3f4:	10 83       	st	Z, r17
     3f6:	02 fb       	bst	r16, 2
     3f8:	e7 ed       	ldi	r30, 0xD7	; 215
     3fa:	f0 e0       	ldi	r31, 0x00	; 0
     3fc:	10 81       	ld	r17, Z
     3fe:	16 f4       	brtc	.+4      	;  0x404
     400:	1b 7f       	andi	r17, 0xFB	; 251
     402:	01 c0       	rjmp	.+2      	;  0x406
     404:	14 60       	ori	r17, 0x04	; 4
     406:	10 83       	st	Z, r17
     408:	03 fb       	bst	r16, 3
     40a:	10 81       	ld	r17, Z
     40c:	16 f4       	brtc	.+4      	;  0x412
     40e:	17 7f       	andi	r17, 0xF7	; 247
     410:	01 c0       	rjmp	.+2      	;  0x414
     412:	18 60       	ori	r17, 0x08	; 8
     414:	10 83       	st	Z, r17
     416:	04 fb       	bst	r16, 4
     418:	e9 ed       	ldi	r30, 0xD9	; 217
     41a:	f0 e0       	ldi	r31, 0x00	; 0
     41c:	00 81       	ld	r16, Z
     41e:	0e f4       	brtc	.+2      	;  0x422
     420:	bc cf       	rjmp	.-136    	;  0x39a
     422:	08 60       	ori	r16, 0x08	; 8
     424:	00 83       	st	Z, r16
     426:	08 95       	ret
     428:	00 91 b9 00 	lds	r16, 0x00B9	;  0x8000b9
     42c:	03 ff       	sbrs	r16, 3
     42e:	34 c0       	rjmp	.+104    	;  0x498
     430:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
     434:	0b 3f       	cpi	r16, 0xFB	; 251
     436:	10 f4       	brcc	.+4      	;  0x43c
     438:	05 30       	cpi	r16, 0x05	; 5
     43a:	28 f4       	brcc	.+10     	;  0x446
     43c:	ec eb       	ldi	r30, 0xBC	; 188
     43e:	f0 e0       	ldi	r31, 0x00	; 0
     440:	00 81       	ld	r16, Z
     442:	01 60       	ori	r16, 0x01	; 1
     444:	04 c0       	rjmp	.+8      	;  0x44e
     446:	ec eb       	ldi	r30, 0xBC	; 188
     448:	f0 e0       	ldi	r31, 0x00	; 0
     44a:	00 81       	ld	r16, Z
     44c:	0e 7f       	andi	r16, 0xFE	; 254
     44e:	00 83       	st	Z, r16
     450:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
     454:	0b 3f       	cpi	r16, 0xFB	; 251
     456:	10 f4       	brcc	.+4      	;  0x45c
     458:	05 30       	cpi	r16, 0x05	; 5
     45a:	18 f4       	brcc	.+6      	;  0x462
     45c:	00 81       	ld	r16, Z
     45e:	04 60       	ori	r16, 0x04	; 4
     460:	02 c0       	rjmp	.+4      	;  0x466
     462:	00 81       	ld	r16, Z
     464:	0b 7f       	andi	r16, 0xFB	; 251
     466:	00 83       	st	Z, r16
     468:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
     46c:	0b 3f       	cpi	r16, 0xFB	; 251
     46e:	10 f4       	brcc	.+4      	;  0x474
     470:	05 30       	cpi	r16, 0x05	; 5
     472:	18 f4       	brcc	.+6      	;  0x47a
     474:	00 81       	ld	r16, Z
     476:	08 60       	ori	r16, 0x08	; 8
     478:	02 c0       	rjmp	.+4      	;  0x47e
     47a:	00 81       	ld	r16, Z
     47c:	07 7f       	andi	r16, 0xF7	; 247
     47e:	00 83       	st	Z, r16
     480:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
     484:	0b 3f       	cpi	r16, 0xFB	; 251
     486:	10 f4       	brcc	.+4      	;  0x48c
     488:	05 30       	cpi	r16, 0x05	; 5
     48a:	18 f4       	brcc	.+6      	;  0x492
     48c:	00 81       	ld	r16, Z
     48e:	00 61       	ori	r16, 0x10	; 16
     490:	02 c0       	rjmp	.+4      	;  0x496
     492:	00 81       	ld	r16, Z
     494:	0f 7e       	andi	r16, 0xEF	; 239
     496:	00 83       	st	Z, r16
     498:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
     49c:	0f 36       	cpi	r16, 0x6F	; 111
     49e:	90 f0       	brcs	.+36     	;  0x4c4
     4a0:	00 91 a9 01 	lds	r16, 0x01A9	;  0x8001a9
     4a4:	08 31       	cpi	r16, 0x18	; 24
     4a6:	80 f0       	brcs	.+32     	;  0x4c8
     4a8:	00 91 01 02 	lds	r16, 0x0201	;  0x800201
     4ac:	00 23       	and	r16, r16
     4ae:	61 f4       	brne	.+24     	;  0x4c8
     4b0:	00 91 f9 01 	lds	r16, 0x01F9	;  0x8001f9
     4b4:	0c 33       	cpi	r16, 0x3C	; 60
     4b6:	40 f0       	brcs	.+16     	;  0x4c8
     4b8:	ec eb       	ldi	r30, 0xBC	; 188
     4ba:	f0 e0       	ldi	r31, 0x00	; 0
     4bc:	00 81       	ld	r16, Z
     4be:	00 64       	ori	r16, 0x40	; 64
     4c0:	00 83       	st	Z, r16
     4c2:	02 c0       	rjmp	.+4      	;  0x4c8
     4c4:	03 36       	cpi	r16, 0x63	; 99
     4c6:	20 f0       	brcs	.+8      	;  0x4d0
     4c8:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     4cc:	00 ff       	sbrs	r16, 0
     4ce:	08 c0       	rjmp	.+16     	;  0x4e0
     4d0:	ec eb       	ldi	r30, 0xBC	; 188
     4d2:	f0 e0       	ldi	r31, 0x00	; 0
     4d4:	00 81       	ld	r16, Z
     4d6:	0f 7b       	andi	r16, 0xBF	; 191
     4d8:	00 83       	st	Z, r16
     4da:	0c e3       	ldi	r16, 0x3C	; 60
     4dc:	00 93 01 02 	sts	0x0201, r16	;  0x800201
     4e0:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     4e4:	00 93 a2 01 	sts	0x01A2, r16	;  0x8001a2
     4e8:	00 23       	and	r16, r16
     4ea:	51 f1       	breq	.+84     	;  0x540
     4ec:	00 91 b8 00 	lds	r16, 0x00B8	;  0x8000b8
     4f0:	04 fd       	sbrc	r16, 4
     4f2:	1f c0       	rjmp	.+62     	;  0x532
     4f4:	08 95       	ret
     4f6:	ea ef       	ldi	r30, 0xFA	; 250
     4f8:	f1 e0       	ldi	r31, 0x01	; 1
     4fa:	00 81       	ld	r16, Z
     4fc:	03 95       	inc	r16
     4fe:	00 83       	st	Z, r16
     500:	08 30       	cpi	r16, 0x08	; 8
     502:	10 f0       	brcs	.+4      	;  0x508
     504:	00 e0       	ldi	r16, 0x00	; 0
     506:	00 83       	st	Z, r16
     508:	20 91 a2 01 	lds	r18, 0x01A2	;  0x8001a2
     50c:	00 91 fa 01 	lds	r16, 0x01FA	;  0x8001fa
     510:	10 e0       	ldi	r17, 0x00	; 0
     512:	f8 01       	movw	r30, r16
     514:	e1 5c       	subi	r30, 0xC1	; 193
     516:	fe 4f       	sbci	r31, 0xFE	; 254
     518:	00 81       	ld	r16, Z
     51a:	02 23       	and	r16, r18
     51c:	29 f0       	breq	.+10     	;  0x528
     51e:	ed eb       	ldi	r30, 0xBD	; 189
     520:	f1 e0       	ldi	r31, 0x01	; 1
     522:	00 81       	ld	r16, Z
     524:	04 60       	ori	r16, 0x04	; 4
     526:	00 83       	st	Z, r16
     528:	e8 eb       	ldi	r30, 0xB8	; 184
     52a:	f0 e0       	ldi	r31, 0x00	; 0
     52c:	00 81       	ld	r16, Z
     52e:	0f 7e       	andi	r16, 0xEF	; 239
     530:	00 83       	st	Z, r16
     532:	ed eb       	ldi	r30, 0xBD	; 189
     534:	f1 e0       	ldi	r31, 0x01	; 1
     536:	00 81       	ld	r16, Z
     538:	02 ff       	sbrs	r16, 2
     53a:	dd cf       	rjmp	.-70     	;  0x4f6
     53c:	0b 7f       	andi	r16, 0xFB	; 251
     53e:	00 83       	st	Z, r16
     540:	08 95       	ret
     542:	3b 2f       	mov	r19, r27
     544:	4a 2f       	mov	r20, r26
     546:	e7 ea       	ldi	r30, 0xA7	; 167
     548:	f1 e0       	ldi	r31, 0x01	; 1
     54a:	00 81       	ld	r16, Z
     54c:	03 95       	inc	r16
     54e:	00 83       	st	Z, r16
     550:	00 91 ce 00 	lds	r16, 0x00CE	;  0x8000ce
     554:	00 23       	and	r16, r16
     556:	21 f0       	breq	.+8      	;  0x560
     558:	ee ec       	ldi	r30, 0xCE	; 206
     55a:	f0 e0       	ldi	r31, 0x00	; 0
     55c:	0a 95       	dec	r16
     55e:	00 83       	st	Z, r16
     560:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
     564:	00 23       	and	r16, r16
     566:	29 f0       	breq	.+10     	;  0x572
     568:	eb ee       	ldi	r30, 0xEB	; 235
     56a:	f1 e0       	ldi	r31, 0x01	; 1
     56c:	0a 95       	dec	r16
     56e:	00 83       	st	Z, r16
     570:	07 c0       	rjmp	.+14     	;  0x580
     572:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     576:	01 72       	andi	r16, 0x21	; 33
     578:	19 f0       	breq	.+6      	;  0x580
     57a:	02 e0       	ldi	r16, 0x02	; 2
     57c:	00 93 eb 01 	sts	0x01EB, r16	;  0x8001eb
     580:	00 91 1f 02 	lds	r16, 0x021F	;  0x80021f
     584:	00 23       	and	r16, r16
     586:	29 f0       	breq	.+10     	;  0x592
     588:	ef e1       	ldi	r30, 0x1F	; 31
     58a:	f2 e0       	ldi	r31, 0x02	; 2
     58c:	0a 95       	dec	r16
     58e:	00 83       	st	Z, r16
     590:	03 c0       	rjmp	.+6      	;  0x598
     592:	01 e0       	ldi	r16, 0x01	; 1
     594:	00 93 1f 02 	sts	0x021F, r16	;  0x80021f
     598:	e7 ec       	ldi	r30, 0xC7	; 199
     59a:	f1 e0       	ldi	r31, 0x01	; 1
     59c:	00 81       	ld	r16, Z
     59e:	11 81       	ldd	r17, Z+1	; 0x01
     5a0:	01 2b       	or	r16, r17
     5a2:	29 f0       	breq	.+10     	;  0x5ae
     5a4:	00 81       	ld	r16, Z
     5a6:	01 50       	subi	r16, 0x01	; 1
     5a8:	10 40       	sbci	r17, 0x00	; 0
     5aa:	00 83       	st	Z, r16
     5ac:	11 83       	std	Z+1, r17	; 0x01
     5ae:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
     5b2:	00 ff       	sbrs	r16, 0
     5b4:	09 c0       	rjmp	.+18     	;  0x5c8
     5b6:	00 91 aa 01 	lds	r16, 0x01AA	;  0x8001aa
     5ba:	0f 3f       	cpi	r16, 0xFF	; 255
     5bc:	29 f0       	breq	.+10     	;  0x5c8
     5be:	ea ea       	ldi	r30, 0xAA	; 170
     5c0:	f1 e0       	ldi	r31, 0x01	; 1
     5c2:	03 95       	inc	r16
     5c4:	00 83       	st	Z, r16
     5c6:	03 c0       	rjmp	.+6      	;  0x5ce
     5c8:	00 e0       	ldi	r16, 0x00	; 0
     5ca:	00 93 aa 01 	sts	0x01AA, r16	;  0x8001aa
     5ce:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
     5d2:	01 ff       	sbrs	r16, 1
     5d4:	09 c0       	rjmp	.+18     	;  0x5e8
     5d6:	00 91 ab 01 	lds	r16, 0x01AB	;  0x8001ab
     5da:	0f 3f       	cpi	r16, 0xFF	; 255
     5dc:	29 f0       	breq	.+10     	;  0x5e8
     5de:	eb ea       	ldi	r30, 0xAB	; 171
     5e0:	f1 e0       	ldi	r31, 0x01	; 1
     5e2:	03 95       	inc	r16
     5e4:	00 83       	st	Z, r16
     5e6:	03 c0       	rjmp	.+6      	;  0x5ee
     5e8:	00 e0       	ldi	r16, 0x00	; 0
     5ea:	00 93 ab 01 	sts	0x01AB, r16	;  0x8001ab
     5ee:	00 91 ce 01 	lds	r16, 0x01CE	;  0x8001ce
     5f2:	00 23       	and	r16, r16
     5f4:	21 f0       	breq	.+8      	;  0x5fe
     5f6:	ee ec       	ldi	r30, 0xCE	; 206
     5f8:	f1 e0       	ldi	r31, 0x01	; 1
     5fa:	0a 95       	dec	r16
     5fc:	00 83       	st	Z, r16
     5fe:	00 91 06 02 	lds	r16, 0x0206	;  0x800206
     602:	0f 3f       	cpi	r16, 0xFF	; 255
     604:	21 f0       	breq	.+8      	;  0x60e
     606:	e6 e0       	ldi	r30, 0x06	; 6
     608:	f2 e0       	ldi	r31, 0x02	; 2
     60a:	03 95       	inc	r16
     60c:	00 83       	st	Z, r16
     60e:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
     612:	00 ff       	sbrs	r16, 0
     614:	05 c0       	rjmp	.+10     	;  0x620
     616:	e5 e0       	ldi	r30, 0x05	; 5
     618:	f2 e0       	ldi	r31, 0x02	; 2
     61a:	00 81       	ld	r16, Z
     61c:	03 95       	inc	r16
     61e:	00 83       	st	Z, r16
     620:	ec eb       	ldi	r30, 0xBC	; 188
     622:	f1 e0       	ldi	r31, 0x01	; 1
     624:	00 81       	ld	r16, Z
     626:	06 70       	andi	r16, 0x06	; 6
     628:	02 30       	cpi	r16, 0x02	; 2
     62a:	31 f4       	brne	.+12     	;  0x638
     62c:	00 81       	ld	r16, Z
     62e:	04 60       	ori	r16, 0x04	; 4
     630:	00 83       	st	Z, r16
     632:	00 e0       	ldi	r16, 0x00	; 0
     634:	00 93 e7 01 	sts	0x01E7, r16	;  0x8001e7
     638:	00 81       	ld	r16, Z
     63a:	02 fd       	sbrc	r16, 2
     63c:	1e c0       	rjmp	.+60     	;  0x67a
     63e:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
     642:	00 ff       	sbrs	r16, 0
     644:	1a c0       	rjmp	.+52     	;  0x67a
     646:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     64a:	02 fd       	sbrc	r16, 2
     64c:	16 c0       	rjmp	.+44     	;  0x67a
     64e:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     652:	02 fd       	sbrc	r16, 2
     654:	06 c0       	rjmp	.+12     	;  0x662
     656:	ad ed       	ldi	r26, 0xDD	; 221
     658:	b1 e0       	ldi	r27, 0x01	; 1
     65a:	ed 91       	ld	r30, X+
     65c:	fc 91       	ld	r31, X
     65e:	37 97       	sbiw	r30, 0x07	; 7
     660:	60 f0       	brcs	.+24     	;  0x67a
     662:	ec eb       	ldi	r30, 0xBC	; 188
     664:	f1 e0       	ldi	r31, 0x01	; 1
     666:	00 81       	ld	r16, Z
     668:	04 60       	ori	r16, 0x04	; 4
     66a:	00 83       	st	Z, r16
     66c:	00 e0       	ldi	r16, 0x00	; 0
     66e:	00 93 e7 01 	sts	0x01E7, r16	;  0x8001e7
     672:	ed ed       	ldi	r30, 0xDD	; 221
     674:	f1 e0       	ldi	r31, 0x01	; 1
     676:	00 83       	st	Z, r16
     678:	01 83       	std	Z+1, r16	; 0x01
     67a:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     67e:	02 fd       	sbrc	r16, 2
     680:	10 c0       	rjmp	.+32     	;  0x6a2
     682:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
     686:	00 ff       	sbrs	r16, 0
     688:	0c c0       	rjmp	.+24     	;  0x6a2
     68a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     68e:	02 fd       	sbrc	r16, 2
     690:	08 c0       	rjmp	.+16     	;  0x6a2
     692:	02 e3       	ldi	r16, 0x32	; 50
     694:	00 93 e3 01 	sts	0x01E3, r16	;  0x8001e3
     698:	04 e0       	ldi	r16, 0x04	; 4
     69a:	00 93 d4 00 	sts	0x00D4, r16	;  0x8000d4
     69e:	08 e0       	ldi	r16, 0x08	; 8
     6a0:	07 c0       	rjmp	.+14     	;  0x6b0
     6a2:	09 e1       	ldi	r16, 0x19	; 25
     6a4:	00 93 e3 01 	sts	0x01E3, r16	;  0x8001e3
     6a8:	03 e0       	ldi	r16, 0x03	; 3
     6aa:	00 93 d4 00 	sts	0x00D4, r16	;  0x8000d4
     6ae:	04 e0       	ldi	r16, 0x04	; 4
     6b0:	00 93 d5 00 	sts	0x00D5, r16	;  0x8000d5
     6b4:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     6b8:	02 ff       	sbrs	r16, 2
     6ba:	10 c0       	rjmp	.+32     	;  0x6dc
     6bc:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
     6c0:	00 ff       	sbrs	r16, 0
     6c2:	0c c0       	rjmp	.+24     	;  0x6dc
     6c4:	00 91 cd 00 	lds	r16, 0x00CD	;  0x8000cd
     6c8:	09 31       	cpi	r16, 0x19	; 25
     6ca:	40 f0       	brcs	.+16     	;  0x6dc
     6cc:	02 e0       	ldi	r16, 0x02	; 2
     6ce:	00 93 d6 00 	sts	0x00D6, r16	;  0x8000d6
     6d2:	ee eb       	ldi	r30, 0xBE	; 190
     6d4:	f0 e0       	ldi	r31, 0x00	; 0
     6d6:	00 81       	ld	r16, Z
     6d8:	08 60       	ori	r16, 0x08	; 8
     6da:	00 83       	st	Z, r16
     6dc:	ef ed       	ldi	r30, 0xDF	; 223
     6de:	f1 e0       	ldi	r31, 0x01	; 1
     6e0:	00 81       	ld	r16, Z
     6e2:	11 81       	ldd	r17, Z+1	; 0x01
     6e4:	01 2b       	or	r16, r17
     6e6:	49 f0       	breq	.+18     	;  0x6fa
     6e8:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     6ec:	00 ff       	sbrs	r16, 0
     6ee:	05 c0       	rjmp	.+10     	;  0x6fa
     6f0:	00 81       	ld	r16, Z
     6f2:	01 50       	subi	r16, 0x01	; 1
     6f4:	10 40       	sbci	r17, 0x00	; 0
     6f6:	00 83       	st	Z, r16
     6f8:	11 83       	std	Z+1, r17	; 0x01
     6fa:	e1 ee       	ldi	r30, 0xE1	; 225
     6fc:	f1 e0       	ldi	r31, 0x01	; 1
     6fe:	00 81       	ld	r16, Z
     700:	11 81       	ldd	r17, Z+1	; 0x01
     702:	01 2b       	or	r16, r17
     704:	29 f0       	breq	.+10     	;  0x710
     706:	00 81       	ld	r16, Z
     708:	01 50       	subi	r16, 0x01	; 1
     70a:	10 40       	sbci	r17, 0x00	; 0
     70c:	00 83       	st	Z, r16
     70e:	11 83       	std	Z+1, r17	; 0x01
     710:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     714:	00 ff       	sbrs	r16, 0
     716:	04 c0       	rjmp	.+8      	;  0x720
     718:	06 e0       	ldi	r16, 0x06	; 6
     71a:	00 93 db 01 	sts	0x01DB, r16	;  0x8001db
     71e:	03 c0       	rjmp	.+6      	;  0x726
     720:	0a e0       	ldi	r16, 0x0A	; 10
     722:	00 93 d9 01 	sts	0x01D9, r16	;  0x8001d9
     726:	00 91 dc 01 	lds	r16, 0x01DC	;  0x8001dc
     72a:	00 23       	and	r16, r16
     72c:	ee eb       	ldi	r30, 0xBE	; 190
     72e:	f0 e0       	ldi	r31, 0x00	; 0
     730:	00 81       	ld	r16, Z
     732:	11 f0       	breq	.+4      	;  0x738
     734:	0f 7b       	andi	r16, 0xBF	; 191
     736:	01 c0       	rjmp	.+2      	;  0x73a
     738:	00 64       	ori	r16, 0x40	; 64
     73a:	00 83       	st	Z, r16
     73c:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     740:	01 ff       	sbrs	r16, 1
     742:	10 c0       	rjmp	.+32     	;  0x764
     744:	00 91 fb 01 	lds	r16, 0x01FB	;  0x8001fb
     748:	0c 33       	cpi	r16, 0x3C	; 60
     74a:	20 f4       	brcc	.+8      	;  0x754
     74c:	eb ef       	ldi	r30, 0xFB	; 251
     74e:	f1 e0       	ldi	r31, 0x01	; 1
     750:	03 95       	inc	r16
     752:	00 83       	st	Z, r16
     754:	00 e0       	ldi	r16, 0x00	; 0
     756:	e3 ec       	ldi	r30, 0xC3	; 195
     758:	f1 e0       	ldi	r31, 0x01	; 1
     75a:	00 83       	st	Z, r16
     75c:	01 83       	std	Z+1, r16	; 0x01
     75e:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
     762:	11 c0       	rjmp	.+34     	;  0x786
     764:	e3 ec       	ldi	r30, 0xC3	; 195
     766:	f1 e0       	ldi	r31, 0x01	; 1
     768:	00 81       	ld	r16, Z
     76a:	11 81       	ldd	r17, Z+1	; 0x01
     76c:	00 36       	cpi	r16, 0x60	; 96
     76e:	24 e5       	ldi	r18, 0x54	; 84
     770:	12 07       	cpc	r17, r18
     772:	48 f4       	brcc	.+18     	;  0x786
     774:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     778:	02 fd       	sbrc	r16, 2
     77a:	05 c0       	rjmp	.+10     	;  0x786
     77c:	00 81       	ld	r16, Z
     77e:	0f 5f       	subi	r16, 0xFF	; 255
     780:	1f 4f       	sbci	r17, 0xFF	; 255
     782:	00 83       	st	Z, r16
     784:	11 83       	std	Z+1, r17	; 0x01
     786:	00 91 a7 01 	lds	r16, 0x01A7	;  0x8001a7
     78a:	00 ff       	sbrs	r16, 0
     78c:	05 c0       	rjmp	.+10     	;  0x798
     78e:	e8 eb       	ldi	r30, 0xB8	; 184
     790:	f0 e0       	ldi	r31, 0x00	; 0
     792:	00 81       	ld	r16, Z
     794:	00 61       	ori	r16, 0x10	; 16
     796:	00 83       	st	Z, r16
     798:	00 91 04 02 	lds	r16, 0x0204	;  0x800204
     79c:	00 23       	and	r16, r16
     79e:	21 f0       	breq	.+8      	;  0x7a8
     7a0:	e4 e0       	ldi	r30, 0x04	; 4
     7a2:	f2 e0       	ldi	r31, 0x02	; 2
     7a4:	0a 95       	dec	r16
     7a6:	04 c0       	rjmp	.+8      	;  0x7b0
     7a8:	e2 e0       	ldi	r30, 0x02	; 2
     7aa:	f2 e0       	ldi	r31, 0x02	; 2
     7ac:	00 81       	ld	r16, Z
     7ae:	0f 7d       	andi	r16, 0xDF	; 223
     7b0:	00 83       	st	Z, r16
     7b2:	00 91 a7 01 	lds	r16, 0x01A7	;  0x8001a7
     7b6:	0e 31       	cpi	r16, 0x1E	; 30
     7b8:	38 f0       	brcs	.+14     	;  0x7c8
     7ba:	ef eb       	ldi	r30, 0xBF	; 191
     7bc:	f0 e0       	ldi	r31, 0x00	; 0
     7be:	00 81       	ld	r16, Z
     7c0:	00 fd       	sbrc	r16, 0
     7c2:	02 c0       	rjmp	.+4      	;  0x7c8
     7c4:	02 60       	ori	r16, 0x02	; 2
     7c6:	00 83       	st	Z, r16
     7c8:	00 91 a7 01 	lds	r16, 0x01A7	;  0x8001a7
     7cc:	0c 33       	cpi	r16, 0x3C	; 60
     7ce:	08 f4       	brcc	.+2      	;  0x7d2
     7d0:	6e c1       	rjmp	.+732    	;  0xaae
     7d2:	00 e0       	ldi	r16, 0x00	; 0
     7d4:	00 93 a7 01 	sts	0x01A7, r16	;  0x8001a7
     7d8:	e8 ea       	ldi	r30, 0xA8	; 168
     7da:	f1 e0       	ldi	r31, 0x01	; 1
     7dc:	00 81       	ld	r16, Z
     7de:	03 95       	inc	r16
     7e0:	00 83       	st	Z, r16
     7e2:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
     7e6:	02 ff       	sbrs	r16, 2
     7e8:	08 c0       	rjmp	.+16     	;  0x7fa
     7ea:	00 91 c2 01 	lds	r16, 0x01C2	;  0x8001c2
     7ee:	0f 30       	cpi	r16, 0x0F	; 15
     7f0:	20 f4       	brcc	.+8      	;  0x7fa
     7f2:	e2 ec       	ldi	r30, 0xC2	; 194
     7f4:	f1 e0       	ldi	r31, 0x01	; 1
     7f6:	03 95       	inc	r16
     7f8:	00 83       	st	Z, r16
     7fa:	10 e0       	ldi	r17, 0x00	; 0
     7fc:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     800:	03 ff       	sbrs	r16, 3
     802:	06 c0       	rjmp	.+12     	;  0x810
     804:	e7 ee       	ldi	r30, 0xE7	; 231
     806:	f1 e0       	ldi	r31, 0x01	; 1
     808:	00 81       	ld	r16, Z
     80a:	03 95       	inc	r16
     80c:	00 83       	st	Z, r16
     80e:	02 c0       	rjmp	.+4      	;  0x814
     810:	10 93 e7 01 	sts	0x01E7, r17	;  0x8001e7
     814:	00 91 e6 01 	lds	r16, 0x01E6	;  0x8001e6
     818:	0c 33       	cpi	r16, 0x3C	; 60
     81a:	28 f4       	brcc	.+10     	;  0x826
     81c:	e6 ee       	ldi	r30, 0xE6	; 230
     81e:	f1 e0       	ldi	r31, 0x01	; 1
     820:	03 95       	inc	r16
     822:	00 83       	st	Z, r16
     824:	0b c0       	rjmp	.+22     	;  0x83c
     826:	10 93 e6 01 	sts	0x01E6, r17	;  0x8001e6
     82a:	00 91 cd 00 	lds	r16, 0x00CD	;  0x8000cd
     82e:	0f 3f       	cpi	r16, 0xFF	; 255
     830:	19 f0       	breq	.+6      	;  0x838
     832:	ed ec       	ldi	r30, 0xCD	; 205
     834:	f0 e0       	ldi	r31, 0x00	; 0
     836:	f4 cf       	rjmp	.-24     	;  0x820
     838:	10 93 cd 00 	sts	0x00CD, r17	;  0x8000cd
     83c:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
     840:	00 23       	and	r16, r16
     842:	21 f0       	breq	.+8      	;  0x84c
     844:	e6 ec       	ldi	r30, 0xC6	; 198
     846:	f1 e0       	ldi	r31, 0x01	; 1
     848:	0a 95       	dec	r16
     84a:	00 83       	st	Z, r16
     84c:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
     850:	00 23       	and	r16, r16
     852:	49 f0       	breq	.+18     	;  0x866
     854:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     858:	00 fd       	sbrc	r16, 0
     85a:	05 c0       	rjmp	.+10     	;  0x866
     85c:	eb ed       	ldi	r30, 0xDB	; 219
     85e:	f1 e0       	ldi	r31, 0x01	; 1
     860:	00 81       	ld	r16, Z
     862:	0a 95       	dec	r16
     864:	0b c0       	rjmp	.+22     	;  0x87c
     866:	ee eb       	ldi	r30, 0xBE	; 190
     868:	f0 e0       	ldi	r31, 0x00	; 0
     86a:	00 81       	ld	r16, Z
     86c:	07 ff       	sbrs	r16, 7
     86e:	07 c0       	rjmp	.+14     	;  0x87e
     870:	0f 77       	andi	r16, 0x7F	; 127
     872:	00 83       	st	Z, r16
     874:	e9 eb       	ldi	r30, 0xB9	; 185
     876:	f0 e0       	ldi	r31, 0x00	; 0
     878:	00 81       	ld	r16, Z
     87a:	00 61       	ori	r16, 0x10	; 16
     87c:	00 83       	st	Z, r16
     87e:	00 91 d9 01 	lds	r16, 0x01D9	;  0x8001d9
     882:	00 23       	and	r16, r16
     884:	49 f0       	breq	.+18     	;  0x898
     886:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     88a:	00 ff       	sbrs	r16, 0
     88c:	05 c0       	rjmp	.+10     	;  0x898
     88e:	e9 ed       	ldi	r30, 0xD9	; 217
     890:	f1 e0       	ldi	r31, 0x01	; 1
     892:	00 81       	ld	r16, Z
     894:	0a 95       	dec	r16
     896:	00 83       	st	Z, r16
     898:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     89c:	00 ff       	sbrs	r16, 0
     89e:	07 c0       	rjmp	.+14     	;  0x8ae
     8a0:	00 91 da 01 	lds	r16, 0x01DA	;  0x8001da
     8a4:	00 23       	and	r16, r16
     8a6:	59 f0       	breq	.+22     	;  0x8be
     8a8:	ea ed       	ldi	r30, 0xDA	; 218
     8aa:	f1 e0       	ldi	r31, 0x01	; 1
     8ac:	06 c0       	rjmp	.+12     	;  0x8ba
     8ae:	00 91 dc 01 	lds	r16, 0x01DC	;  0x8001dc
     8b2:	00 23       	and	r16, r16
     8b4:	21 f0       	breq	.+8      	;  0x8be
     8b6:	ec ed       	ldi	r30, 0xDC	; 220
     8b8:	f1 e0       	ldi	r31, 0x01	; 1
     8ba:	0a 95       	dec	r16
     8bc:	00 83       	st	Z, r16
     8be:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     8c2:	02 fd       	sbrc	r16, 2
     8c4:	14 c0       	rjmp	.+40     	;  0x8ee
     8c6:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     8ca:	06 fd       	sbrc	r16, 6
     8cc:	10 c0       	rjmp	.+32     	;  0x8ee
     8ce:	00 91 e8 01 	lds	r16, 0x01E8	;  0x8001e8
     8d2:	00 23       	and	r16, r16
     8d4:	21 f0       	breq	.+8      	;  0x8de
     8d6:	e8 ee       	ldi	r30, 0xE8	; 232
     8d8:	f1 e0       	ldi	r31, 0x01	; 1
     8da:	0a 95       	dec	r16
     8dc:	00 83       	st	Z, r16
     8de:	00 91 ea 01 	lds	r16, 0x01EA	;  0x8001ea
     8e2:	00 23       	and	r16, r16
     8e4:	21 f0       	breq	.+8      	;  0x8ee
     8e6:	ea ee       	ldi	r30, 0xEA	; 234
     8e8:	f1 e0       	ldi	r31, 0x01	; 1
     8ea:	0a 95       	dec	r16
     8ec:	00 83       	st	Z, r16
     8ee:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     8f2:	00 ff       	sbrs	r16, 0
     8f4:	11 c0       	rjmp	.+34     	;  0x918
     8f6:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
     8fa:	00 33       	cpi	r16, 0x30	; 48
     8fc:	68 f4       	brcc	.+26     	;  0x918
     8fe:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     902:	02 fd       	sbrc	r16, 2
     904:	09 c0       	rjmp	.+18     	;  0x918
     906:	00 91 e9 01 	lds	r16, 0x01E9	;  0x8001e9
     90a:	00 23       	and	r16, r16
     90c:	41 f0       	breq	.+16     	;  0x91e
     90e:	e9 ee       	ldi	r30, 0xE9	; 233
     910:	f1 e0       	ldi	r31, 0x01	; 1
     912:	0a 95       	dec	r16
     914:	00 83       	st	Z, r16
     916:	03 c0       	rjmp	.+6      	;  0x91e
     918:	0c e3       	ldi	r16, 0x3C	; 60
     91a:	00 93 e9 01 	sts	0x01E9, r16	;  0x8001e9
     91e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     922:	05 ff       	sbrs	r16, 5
     924:	11 c0       	rjmp	.+34     	;  0x948
     926:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
     92a:	05 38       	cpi	r16, 0x85	; 133
     92c:	68 f4       	brcc	.+26     	;  0x948
     92e:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     932:	02 fd       	sbrc	r16, 2
     934:	09 c0       	rjmp	.+18     	;  0x948
     936:	00 91 ec 01 	lds	r16, 0x01EC	;  0x8001ec
     93a:	00 23       	and	r16, r16
     93c:	41 f0       	breq	.+16     	;  0x94e
     93e:	ec ee       	ldi	r30, 0xEC	; 236
     940:	f1 e0       	ldi	r31, 0x01	; 1
     942:	0a 95       	dec	r16
     944:	00 83       	st	Z, r16
     946:	03 c0       	rjmp	.+6      	;  0x94e
     948:	05 e0       	ldi	r16, 0x05	; 5
     94a:	00 93 ec 01 	sts	0x01EC, r16	;  0x8001ec
     94e:	00 91 20 02 	lds	r16, 0x0220	;  0x800220
     952:	00 23       	and	r16, r16
     954:	49 f0       	breq	.+18     	;  0x968
     956:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     95a:	09 70       	andi	r16, 0x09	; 9
     95c:	29 f0       	breq	.+10     	;  0x968
     95e:	e0 e2       	ldi	r30, 0x20	; 32
     960:	f2 e0       	ldi	r31, 0x02	; 2
     962:	00 81       	ld	r16, Z
     964:	0a 95       	dec	r16
     966:	00 83       	st	Z, r16
     968:	00 91 df 00 	lds	r16, 0x00DF	;  0x8000df
     96c:	00 23       	and	r16, r16
     96e:	49 f0       	breq	.+18     	;  0x982
     970:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     974:	09 70       	andi	r16, 0x09	; 9
     976:	29 f0       	breq	.+10     	;  0x982
     978:	ef ed       	ldi	r30, 0xDF	; 223
     97a:	f0 e0       	ldi	r31, 0x00	; 0
     97c:	00 81       	ld	r16, Z
     97e:	0a 95       	dec	r16
     980:	00 83       	st	Z, r16
     982:	00 91 20 02 	lds	r16, 0x0220	;  0x800220
     986:	01 30       	cpi	r16, 0x01	; 1
     988:	31 f4       	brne	.+12     	;  0x996
     98a:	10 93 20 02 	sts	0x0220, r17	;  0x800220
     98e:	0a e1       	ldi	r16, 0x1A	; 26
     990:	00 93 df 00 	sts	0x00DF, r16	;  0x8000df
     994:	04 c0       	rjmp	.+8      	;  0x99e
     996:	00 91 df 00 	lds	r16, 0x00DF	;  0x8000df
     99a:	01 30       	cpi	r16, 0x01	; 1
     99c:	21 f0       	breq	.+8      	;  0x9a6
     99e:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
     9a2:	02 ff       	sbrs	r16, 2
     9a4:	05 c0       	rjmp	.+10     	;  0x9b0
     9a6:	10 93 df 00 	sts	0x00DF, r17	;  0x8000df
     9aa:	04 e2       	ldi	r16, 0x24	; 36
     9ac:	00 93 20 02 	sts	0x0220, r16	;  0x800220
     9b0:	00 91 c9 00 	lds	r16, 0x00C9	;  0x8000c9
     9b4:	08 30       	cpi	r16, 0x08	; 8
     9b6:	f8 f1       	brcs	.+126    	;  0xa36
     9b8:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     9bc:	01 fd       	sbrc	r16, 1
     9be:	10 c0       	rjmp	.+32     	;  0x9e0
     9c0:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
     9c4:	00 fd       	sbrc	r16, 0
     9c6:	0c c0       	rjmp	.+24     	;  0x9e0
     9c8:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     9cc:	01 fd       	sbrc	r16, 1
     9ce:	08 c0       	rjmp	.+16     	;  0x9e0
     9d0:	ec ec       	ldi	r30, 0xCC	; 204
     9d2:	f1 e0       	ldi	r31, 0x01	; 1
     9d4:	00 81       	ld	r16, Z
     9d6:	11 81       	ldd	r17, Z+1	; 0x01
     9d8:	0f 5f       	subi	r16, 0xFF	; 255
     9da:	1f 4f       	sbci	r17, 0xFF	; 255
     9dc:	00 83       	st	Z, r16
     9de:	03 c0       	rjmp	.+6      	;  0x9e6
     9e0:	ec ec       	ldi	r30, 0xCC	; 204
     9e2:	f1 e0       	ldi	r31, 0x01	; 1
     9e4:	10 83       	st	Z, r17
     9e6:	11 83       	std	Z+1, r17	; 0x01
     9e8:	00 91 c9 01 	lds	r16, 0x01C9	;  0x8001c9
     9ec:	00 23       	and	r16, r16
     9ee:	49 f0       	breq	.+18     	;  0xa02
     9f0:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     9f4:	01 ff       	sbrs	r16, 1
     9f6:	05 c0       	rjmp	.+10     	;  0xa02
     9f8:	e9 ec       	ldi	r30, 0xC9	; 201
     9fa:	f1 e0       	ldi	r31, 0x01	; 1
     9fc:	00 81       	ld	r16, Z
     9fe:	0a 95       	dec	r16
     a00:	00 83       	st	Z, r16
     a02:	00 91 c0 01 	lds	r16, 0x01C0	;  0x8001c0
     a06:	07 ff       	sbrs	r16, 7
     a08:	16 c0       	rjmp	.+44     	;  0xa36
     a0a:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     a0e:	01 fd       	sbrc	r16, 1
     a10:	0d c0       	rjmp	.+26     	;  0xa2c
     a12:	ea ec       	ldi	r30, 0xCA	; 202
     a14:	f1 e0       	ldi	r31, 0x01	; 1
     a16:	00 81       	ld	r16, Z
     a18:	11 81       	ldd	r17, Z+1	; 0x01
     a1a:	0f 3f       	cpi	r16, 0xFF	; 255
     a1c:	20 e0       	ldi	r18, 0x00	; 0
     a1e:	12 07       	cpc	r17, r18
     a20:	50 f4       	brcc	.+20     	;  0xa36
     a22:	0f 5f       	subi	r16, 0xFF	; 255
     a24:	1f 4f       	sbci	r17, 0xFF	; 255
     a26:	00 83       	st	Z, r16
     a28:	11 83       	std	Z+1, r17	; 0x01
     a2a:	05 c0       	rjmp	.+10     	;  0xa36
     a2c:	00 e0       	ldi	r16, 0x00	; 0
     a2e:	ea ec       	ldi	r30, 0xCA	; 202
     a30:	f1 e0       	ldi	r31, 0x01	; 1
     a32:	00 83       	st	Z, r16
     a34:	01 83       	std	Z+1, r16	; 0x01
     a36:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     a3a:	05 ff       	sbrs	r16, 5
     a3c:	08 c0       	rjmp	.+16     	;  0xa4e
     a3e:	00 91 ef 01 	lds	r16, 0x01EF	;  0x8001ef
     a42:	0f 3f       	cpi	r16, 0xFF	; 255
     a44:	21 f0       	breq	.+8      	;  0xa4e
     a46:	ef ee       	ldi	r30, 0xEF	; 239
     a48:	f1 e0       	ldi	r31, 0x01	; 1
     a4a:	03 95       	inc	r16
     a4c:	00 83       	st	Z, r16
     a4e:	00 91 f0 01 	lds	r16, 0x01F0	;  0x8001f0
     a52:	00 23       	and	r16, r16
     a54:	21 f0       	breq	.+8      	;  0xa5e
     a56:	e0 ef       	ldi	r30, 0xF0	; 240
     a58:	f1 e0       	ldi	r31, 0x01	; 1
     a5a:	0a 95       	dec	r16
     a5c:	00 83       	st	Z, r16
     a5e:	00 91 01 02 	lds	r16, 0x0201	;  0x800201
     a62:	00 23       	and	r16, r16
     a64:	21 f0       	breq	.+8      	;  0xa6e
     a66:	e1 e0       	ldi	r30, 0x01	; 1
     a68:	f2 e0       	ldi	r31, 0x02	; 2
     a6a:	0a 95       	dec	r16
     a6c:	00 83       	st	Z, r16
     a6e:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
     a72:	0f 36       	cpi	r16, 0x6F	; 111
     a74:	48 f0       	brcs	.+18     	;  0xa88
     a76:	00 91 f9 01 	lds	r16, 0x01F9	;  0x8001f9
     a7a:	0f 3f       	cpi	r16, 0xFF	; 255
     a7c:	29 f0       	breq	.+10     	;  0xa88
     a7e:	e9 ef       	ldi	r30, 0xF9	; 249
     a80:	f1 e0       	ldi	r31, 0x01	; 1
     a82:	03 95       	inc	r16
     a84:	00 83       	st	Z, r16
     a86:	03 c0       	rjmp	.+6      	;  0xa8e
     a88:	00 e0       	ldi	r16, 0x00	; 0
     a8a:	00 93 f9 01 	sts	0x01F9, r16	;  0x8001f9
     a8e:	ef eb       	ldi	r30, 0xBF	; 191
     a90:	f0 e0       	ldi	r31, 0x00	; 0
     a92:	00 81       	ld	r16, Z
     a94:	00 ff       	sbrs	r16, 0
     a96:	0b c0       	rjmp	.+22     	;  0xaae
     a98:	00 91 cf 00 	lds	r16, 0x00CF	;  0x8000cf
     a9c:	00 23       	and	r16, r16
     a9e:	21 f0       	breq	.+8      	;  0xaa8
     aa0:	ef ec       	ldi	r30, 0xCF	; 207
     aa2:	f0 e0       	ldi	r31, 0x00	; 0
     aa4:	0a 95       	dec	r16
     aa6:	02 c0       	rjmp	.+4      	;  0xaac
     aa8:	00 81       	ld	r16, Z
     aaa:	08 60       	ori	r16, 0x08	; 8
     aac:	00 83       	st	Z, r16
     aae:	00 91 a8 01 	lds	r16, 0x01A8	;  0x8001a8
     ab2:	0c 33       	cpi	r16, 0x3C	; 60
     ab4:	b0 f1       	brcs	.+108    	;  0xb22
     ab6:	00 e0       	ldi	r16, 0x00	; 0
     ab8:	00 93 a8 01 	sts	0x01A8, r16	;  0x8001a8
     abc:	ea eb       	ldi	r30, 0xBA	; 186
     abe:	f0 e0       	ldi	r31, 0x00	; 0
     ac0:	00 81       	ld	r16, Z
     ac2:	00 68       	ori	r16, 0x80	; 128
     ac4:	00 83       	st	Z, r16
     ac6:	00 91 ed 01 	lds	r16, 0x01ED	;  0x8001ed
     aca:	0f 3f       	cpi	r16, 0xFF	; 255
     acc:	71 f0       	breq	.+28     	;  0xaea
     ace:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     ad2:	02 fd       	sbrc	r16, 2
     ad4:	0a c0       	rjmp	.+20     	;  0xaea
     ad6:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
     ada:	01 72       	andi	r16, 0x21	; 33
     adc:	31 f4       	brne	.+12     	;  0xaea
     ade:	ed ee       	ldi	r30, 0xED	; 237
     ae0:	f1 e0       	ldi	r31, 0x01	; 1
     ae2:	00 81       	ld	r16, Z
     ae4:	03 95       	inc	r16
     ae6:	00 83       	st	Z, r16
     ae8:	0c c0       	rjmp	.+24     	;  0xb02
     aea:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
     aee:	02 ff       	sbrs	r16, 2
     af0:	08 c0       	rjmp	.+16     	;  0xb02
     af2:	00 91 d4 00 	lds	r16, 0x00D4	;  0x8000d4
     af6:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
     afa:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
     afe:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
     b02:	00 91 c9 00 	lds	r16, 0x00C9	;  0x8000c9
     b06:	0f 3f       	cpi	r16, 0xFF	; 255
     b08:	21 f0       	breq	.+8      	;  0xb12
     b0a:	e9 ec       	ldi	r30, 0xC9	; 201
     b0c:	f0 e0       	ldi	r31, 0x00	; 0
     b0e:	03 95       	inc	r16
     b10:	00 83       	st	Z, r16
     b12:	00 91 a9 01 	lds	r16, 0x01A9	;  0x8001a9
     b16:	0f 3f       	cpi	r16, 0xFF	; 255
     b18:	21 f0       	breq	.+8      	;  0xb22
     b1a:	e9 ea       	ldi	r30, 0xA9	; 169
     b1c:	f1 e0       	ldi	r31, 0x01	; 1
     b1e:	03 95       	inc	r16
     b20:	00 83       	st	Z, r16
     b22:	a4 2f       	mov	r26, r20
     b24:	b3 2f       	mov	r27, r19
     b26:	08 95       	ret
     b28:	39 2f       	mov	r19, r25
     b2a:	48 2f       	mov	r20, r24
     b2c:	00 91 ad 01 	lds	r16, 0x01AD	;  0x8001ad
     b30:	0f 3f       	cpi	r16, 0xFF	; 255
     b32:	09 f0       	breq	.+2      	;  0xb36
     b34:	8a c0       	rjmp	.+276    	;  0xc4a
     b36:	00 e0       	ldi	r16, 0x00	; 0
     b38:	00 93 ad 01 	sts	0x01AD, r16	;  0x8001ad
     b3c:	00 93 a2 01 	sts	0x01A2, r16	;  0x8001a2
     b40:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     b44:	12 e0       	ldi	r17, 0x02	; 2
     b46:	01 9f       	mul	r16, r17
     b48:	f0 01       	movw	r30, r0
     b4a:	e2 55       	subi	r30, 0x52	; 82
     b4c:	fe 4f       	sbci	r31, 0xFE	; 254
     b4e:	01 81       	ldd	r16, Z+1	; 0x01
     b50:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
     b54:	00 e0       	ldi	r16, 0x00	; 0
     b56:	10 e0       	ldi	r17, 0x00	; 0
     b58:	f0 01       	movw	r30, r0
     b5a:	e2 55       	subi	r30, 0x52	; 82
     b5c:	fe 4f       	sbci	r31, 0xFE	; 254
     b5e:	00 83       	st	Z, r16
     b60:	01 83       	std	Z+1, r16	; 0x01
     b62:	00 91 b9 00 	lds	r16, 0x00B9	;  0x8000b9
     b66:	03 fd       	sbrc	r16, 3
     b68:	09 c0       	rjmp	.+18     	;  0xb7c
     b6a:	20 91 a3 01 	lds	r18, 0x01A3	;  0x8001a3
     b6e:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     b72:	f8 01       	movw	r30, r16
     b74:	eb 53       	subi	r30, 0x3B	; 59
     b76:	ff 4f       	sbci	r31, 0xFF	; 255
     b78:	20 83       	st	Z, r18
     b7a:	32 c0       	rjmp	.+100    	;  0xbe0
     b7c:	00 91 a3 01 	lds	r16, 0x01A3	;  0x8001a3
     b80:	0f 3f       	cpi	r16, 0xFF	; 255
     b82:	a9 f0       	breq	.+42     	;  0xbae
     b84:	80 91 a3 01 	lds	r24, 0x01A3	;  0x8001a3
     b88:	90 e0       	ldi	r25, 0x00	; 0
     b8a:	01 96       	adiw	r24, 0x01	; 1
     b8c:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     b90:	f8 01       	movw	r30, r16
     b92:	eb 53       	subi	r30, 0x3B	; 59
     b94:	ff 4f       	sbci	r31, 0xFF	; 255
     b96:	00 81       	ld	r16, Z
     b98:	80 17       	cp	r24, r16
     b9a:	90 40       	sbci	r25, 0x00	; 0
     b9c:	44 f4       	brge	.+16     	;  0xbae
     b9e:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     ba2:	f8 01       	movw	r30, r16
     ba4:	eb 53       	subi	r30, 0x3B	; 59
     ba6:	ff 4f       	sbci	r31, 0xFF	; 255
     ba8:	00 81       	ld	r16, Z
     baa:	0a 95       	dec	r16
     bac:	00 83       	st	Z, r16
     bae:	00 91 a3 01 	lds	r16, 0x01A3	;  0x8001a3
     bb2:	00 23       	and	r16, r16
     bb4:	a9 f0       	breq	.+42     	;  0xbe0
     bb6:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     bba:	f8 01       	movw	r30, r16
     bbc:	eb 53       	subi	r30, 0x3B	; 59
     bbe:	ff 4f       	sbci	r31, 0xFF	; 255
     bc0:	00 81       	ld	r16, Z
     bc2:	80 91 a3 01 	lds	r24, 0x01A3	;  0x8001a3
     bc6:	90 e0       	ldi	r25, 0x00	; 0
     bc8:	01 97       	sbiw	r24, 0x01	; 1
     bca:	08 17       	cp	r16, r24
     bcc:	19 07       	cpc	r17, r25
     bce:	44 f4       	brge	.+16     	;  0xbe0
     bd0:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     bd4:	f8 01       	movw	r30, r16
     bd6:	eb 53       	subi	r30, 0x3B	; 59
     bd8:	ff 4f       	sbci	r31, 0xFF	; 255
     bda:	00 81       	ld	r16, Z
     bdc:	03 95       	inc	r16
     bde:	00 83       	st	Z, r16
     be0:	e2 ea       	ldi	r30, 0xA2	; 162
     be2:	f1 e0       	ldi	r31, 0x01	; 1
     be4:	00 81       	ld	r16, Z
     be6:	03 95       	inc	r16
     be8:	00 83       	st	Z, r16
     bea:	04 30       	cpi	r16, 0x04	; 4
     bec:	08 f4       	brcc	.+2      	;  0xbf0
     bee:	a8 cf       	rjmp	.-176    	;  0xb40
     bf0:	e9 eb       	ldi	r30, 0xB9	; 185
     bf2:	f0 e0       	ldi	r31, 0x00	; 0
     bf4:	00 81       	ld	r16, Z
     bf6:	08 60       	ori	r16, 0x08	; 8
     bf8:	00 83       	st	Z, r16
     bfa:	10 93 a2 01 	sts	0x01A2, r17	;  0x8001a2
     bfe:	10 93 a3 01 	sts	0x01A3, r17	;  0x8001a3
     c02:	00 91 a3 01 	lds	r16, 0x01A3	;  0x8001a3
     c06:	f8 01       	movw	r30, r16
     c08:	ee 5f       	subi	r30, 0xFE	; 254
     c0a:	fe 4f       	sbci	r31, 0xFE	; 254
     c0c:	20 81       	ld	r18, Z
     c0e:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     c12:	f8 01       	movw	r30, r16
     c14:	eb 53       	subi	r30, 0x3B	; 59
     c16:	ff 4f       	sbci	r31, 0xFF	; 255
     c18:	00 81       	ld	r16, Z
     c1a:	20 17       	cp	r18, r16
     c1c:	38 f4       	brcc	.+14     	;  0xc2c
     c1e:	e3 ea       	ldi	r30, 0xA3	; 163
     c20:	f1 e0       	ldi	r31, 0x01	; 1
     c22:	00 81       	ld	r16, Z
     c24:	03 95       	inc	r16
     c26:	00 83       	st	Z, r16
     c28:	0d 33       	cpi	r16, 0x3D	; 61
     c2a:	58 f3       	brcs	.-42     	;  0xc02
     c2c:	20 91 a3 01 	lds	r18, 0x01A3	;  0x8001a3
     c30:	00 91 a2 01 	lds	r16, 0x01A2	;  0x8001a2
     c34:	f8 01       	movw	r30, r16
     c36:	e8 54       	subi	r30, 0x48	; 72
     c38:	fe 4f       	sbci	r31, 0xFE	; 254
     c3a:	20 83       	st	Z, r18
     c3c:	e2 ea       	ldi	r30, 0xA2	; 162
     c3e:	f1 e0       	ldi	r31, 0x01	; 1
     c40:	00 81       	ld	r16, Z
     c42:	03 95       	inc	r16
     c44:	00 83       	st	Z, r16
     c46:	04 30       	cpi	r16, 0x04	; 4
     c48:	d0 f2       	brcs	.-76     	;  0xbfe
     c4a:	e9 eb       	ldi	r30, 0xB9	; 185
     c4c:	f0 e0       	ldi	r31, 0x00	; 0
     c4e:	00 81       	ld	r16, Z
     c50:	00 62       	ori	r16, 0x20	; 32
     c52:	00 83       	st	Z, r16
     c54:	84 2f       	mov	r24, r20
     c56:	93 2f       	mov	r25, r19
     c58:	08 95       	ret
     c5a:	00 91 f6 01 	lds	r16, 0x01F6	;  0x8001f6
     c5e:	02 33       	cpi	r16, 0x32	; 50
     c60:	ec eb       	ldi	r30, 0xBC	; 188
     c62:	f1 e0       	ldi	r31, 0x01	; 1
     c64:	00 81       	ld	r16, Z
     c66:	10 f4       	brcc	.+4      	;  0xc6c
     c68:	08 60       	ori	r16, 0x08	; 8
     c6a:	01 c0       	rjmp	.+2      	;  0xc6e
     c6c:	07 7f       	andi	r16, 0xF7	; 247
     c6e:	00 83       	st	Z, r16
     c70:	00 91 f7 01 	lds	r16, 0x01F7	;  0x8001f7
     c74:	02 33       	cpi	r16, 0x32	; 50
     c76:	00 81       	ld	r16, Z
     c78:	10 f4       	brcc	.+4      	;  0xc7e
     c7a:	00 61       	ori	r16, 0x10	; 16
     c7c:	01 c0       	rjmp	.+2      	;  0xc80
     c7e:	0f 7e       	andi	r16, 0xEF	; 239
     c80:	00 83       	st	Z, r16
     c82:	00 81       	ld	r16, Z
     c84:	08 71       	andi	r16, 0x18	; 24
     c86:	00 81       	ld	r16, Z
     c88:	19 f1       	breq	.+70     	;  0xcd0
     c8a:	02 60       	ori	r16, 0x02	; 2
     c8c:	00 83       	st	Z, r16
     c8e:	00 91 c9 00 	lds	r16, 0x00C9	;  0x8000c9
     c92:	08 30       	cpi	r16, 0x08	; 8
     c94:	38 f0       	brcs	.+14     	;  0xca4
     c96:	ea eb       	ldi	r30, 0xBA	; 186
     c98:	f0 e0       	ldi	r31, 0x00	; 0
     c9a:	00 81       	ld	r16, Z
     c9c:	00 fd       	sbrc	r16, 0
     c9e:	02 c0       	rjmp	.+4      	;  0xca4
     ca0:	01 60       	ori	r16, 0x01	; 1
     ca2:	00 83       	st	Z, r16
     ca4:	00 91 fb 01 	lds	r16, 0x01FB	;  0x8001fb
     ca8:	0c 33       	cpi	r16, 0x3C	; 60
     caa:	88 f0       	brcs	.+34     	;  0xcce
     cac:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
     cb0:	06 fd       	sbrc	r16, 6
     cb2:	0d c0       	rjmp	.+26     	;  0xcce
     cb4:	2c e3       	ldi	r18, 0x3C	; 60
     cb6:	12 e3       	ldi	r17, 0x32	; 50
     cb8:	02 e3       	ldi	r16, 0x32	; 50
     cba:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
     cbe:	00 e0       	ldi	r16, 0x00	; 0
     cc0:	00 93 fb 01 	sts	0x01FB, r16	;  0x8001fb
     cc4:	ea eb       	ldi	r30, 0xBA	; 186
     cc6:	f0 e0       	ldi	r31, 0x00	; 0
     cc8:	00 81       	ld	r16, Z
     cca:	00 64       	ori	r16, 0x40	; 64
     ccc:	00 83       	st	Z, r16
     cce:	08 95       	ret
     cd0:	0d 7f       	andi	r16, 0xFD	; 253
     cd2:	00 83       	st	Z, r16
     cd4:	00 e0       	ldi	r16, 0x00	; 0
     cd6:	00 93 fb 01 	sts	0x01FB, r16	;  0x8001fb
     cda:	00 93 00 02 	sts	0x0200, r16	;  0x800200
     cde:	ea eb       	ldi	r30, 0xBA	; 186
     ce0:	f0 e0       	ldi	r31, 0x00	; 0
     ce2:	00 81       	ld	r16, Z
     ce4:	0f 7b       	andi	r16, 0xBF	; 191
     ce6:	00 83       	st	Z, r16
     ce8:	e5 ef       	ldi	r30, 0xF5	; 245
     cea:	f1 e0       	ldi	r31, 0x01	; 1
     cec:	00 81       	ld	r16, Z
     cee:	0f 7b       	andi	r16, 0xBF	; 191
     cf0:	99 cb       	rjmp	.-2254   	;  0x424
     cf2:	ef eb       	ldi	r30, 0xBF	; 191
     cf4:	f0 e0       	ldi	r31, 0x00	; 0
     cf6:	00 81       	ld	r16, Z
     cf8:	0f 7b       	andi	r16, 0xBF	; 191
     cfa:	00 83       	st	Z, r16
     cfc:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
     d00:	01 30       	cpi	r16, 0x01	; 1
     d02:	29 f5       	brne	.+74     	;  0xd4e
     d04:	00 91 bd 01 	lds	r16, 0x01BD	;  0x8001bd
     d08:	01 ff       	sbrs	r16, 1
     d0a:	02 c0       	rjmp	.+4      	;  0xd10
     d0c:	0f ef       	ldi	r16, 0xFF	; 255
     d0e:	01 c0       	rjmp	.+2      	;  0xd12
     d10:	00 e0       	ldi	r16, 0x00	; 0
     d12:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
     d16:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
     d1a:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
     d1e:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
     d22:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
     d26:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
     d2a:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
     d2e:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
     d32:	00 91 03 02 	lds	r16, 0x0203	;  0x800203
     d36:	04 fd       	sbrc	r16, 4
     d38:	93 c1       	rjmp	.+806    	;  0x1060
     d3a:	20 e0       	ldi	r18, 0x00	; 0
     d3c:	10 e0       	ldi	r17, 0x00	; 0
     d3e:	0f ef       	ldi	r16, 0xFF	; 255
     d40:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
     d44:	e3 e0       	ldi	r30, 0x03	; 3
     d46:	f2 e0       	ldi	r31, 0x02	; 2
     d48:	00 81       	ld	r16, Z
     d4a:	00 61       	ori	r16, 0x10	; 16
     d4c:	00 83       	st	Z, r16
     d4e:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
     d52:	02 30       	cpi	r16, 0x02	; 2
     d54:	f9 f5       	brne	.+126    	;  0xdd4
     d56:	0f ef       	ldi	r16, 0xFF	; 255
     d58:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
     d5c:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
     d60:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
     d64:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
     d68:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
     d6c:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
     d70:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
     d74:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
     d78:	ea ed       	ldi	r30, 0xDA	; 218
     d7a:	f0 e0       	ldi	r31, 0x00	; 0
     d7c:	07 ef       	ldi	r16, 0xF7	; 247
     d7e:	00 83       	st	Z, r16
     d80:	e8 ed       	ldi	r30, 0xD8	; 216
     d82:	f0 e0       	ldi	r31, 0x00	; 0
     d84:	0b ef       	ldi	r16, 0xFB	; 251
     d86:	00 83       	st	Z, r16
     d88:	68 df       	rcall	.-304    	;  0xc5a
     d8a:	ec eb       	ldi	r30, 0xBC	; 188
     d8c:	f1 e0       	ldi	r31, 0x01	; 1
     d8e:	00 81       	ld	r16, Z
     d90:	08 71       	andi	r16, 0x18	; 24
     d92:	08 31       	cpi	r16, 0x18	; 24
     d94:	51 f4       	brne	.+20     	;  0xdaa
     d96:	ea ed       	ldi	r30, 0xDA	; 218
     d98:	f0 e0       	ldi	r31, 0x00	; 0
     d9a:	00 81       	ld	r16, Z
     d9c:	0f 70       	andi	r16, 0x0F	; 15
     d9e:	00 83       	st	Z, r16
     da0:	eb ed       	ldi	r30, 0xDB	; 219
     da2:	f0 e0       	ldi	r31, 0x00	; 0
     da4:	00 81       	ld	r16, Z
     da6:	0f 70       	andi	r16, 0x0F	; 15
     da8:	14 c0       	rjmp	.+40     	;  0xdd2
     daa:	00 81       	ld	r16, Z
     dac:	ea ed       	ldi	r30, 0xDA	; 218
     dae:	f0 e0       	ldi	r31, 0x00	; 0
     db0:	03 ff       	sbrs	r16, 3
     db2:	03 c0       	rjmp	.+6      	;  0xdba
     db4:	00 81       	ld	r16, Z
     db6:	0f 70       	andi	r16, 0x0F	; 15
     db8:	07 c0       	rjmp	.+14     	;  0xdc8
     dba:	04 ff       	sbrs	r16, 4
     dbc:	03 c0       	rjmp	.+6      	;  0xdc4
     dbe:	00 81       	ld	r16, Z
     dc0:	00 6f       	ori	r16, 0xF0	; 240
     dc2:	ed cf       	rjmp	.-38     	;  0xd9e
     dc4:	00 81       	ld	r16, Z
     dc6:	00 6f       	ori	r16, 0xF0	; 240
     dc8:	00 83       	st	Z, r16
     dca:	eb ed       	ldi	r30, 0xDB	; 219
     dcc:	f0 e0       	ldi	r31, 0x00	; 0
     dce:	00 81       	ld	r16, Z
     dd0:	00 6f       	ori	r16, 0xF0	; 240
     dd2:	00 83       	st	Z, r16
     dd4:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
     dd8:	03 30       	cpi	r16, 0x03	; 3
     dda:	09 f0       	breq	.+2      	;  0xdde
     ddc:	cc c0       	rjmp	.+408    	;  0xf76
     dde:	3d df       	rcall	.-390    	;  0xc5a
     de0:	ec eb       	ldi	r30, 0xBC	; 188
     de2:	f1 e0       	ldi	r31, 0x01	; 1
     de4:	00 81       	ld	r16, Z
     de6:	08 71       	andi	r16, 0x18	; 24
     de8:	08 31       	cpi	r16, 0x18	; 24
     dea:	51 f4       	brne	.+20     	;  0xe00
     dec:	ea ed       	ldi	r30, 0xDA	; 218
     dee:	f0 e0       	ldi	r31, 0x00	; 0
     df0:	00 81       	ld	r16, Z
     df2:	0f 70       	andi	r16, 0x0F	; 15
     df4:	00 83       	st	Z, r16
     df6:	eb ed       	ldi	r30, 0xDB	; 219
     df8:	f0 e0       	ldi	r31, 0x00	; 0
     dfa:	00 81       	ld	r16, Z
     dfc:	0f 70       	andi	r16, 0x0F	; 15
     dfe:	14 c0       	rjmp	.+40     	;  0xe28
     e00:	00 81       	ld	r16, Z
     e02:	ea ed       	ldi	r30, 0xDA	; 218
     e04:	f0 e0       	ldi	r31, 0x00	; 0
     e06:	03 ff       	sbrs	r16, 3
     e08:	03 c0       	rjmp	.+6      	;  0xe10
     e0a:	00 81       	ld	r16, Z
     e0c:	0f 70       	andi	r16, 0x0F	; 15
     e0e:	07 c0       	rjmp	.+14     	;  0xe1e
     e10:	04 ff       	sbrs	r16, 4
     e12:	03 c0       	rjmp	.+6      	;  0xe1a
     e14:	00 81       	ld	r16, Z
     e16:	00 6f       	ori	r16, 0xF0	; 240
     e18:	ed cf       	rjmp	.-38     	;  0xdf4
     e1a:	00 81       	ld	r16, Z
     e1c:	00 6f       	ori	r16, 0xF0	; 240
     e1e:	00 83       	st	Z, r16
     e20:	eb ed       	ldi	r30, 0xDB	; 219
     e22:	f0 e0       	ldi	r31, 0x00	; 0
     e24:	00 81       	ld	r16, Z
     e26:	00 6f       	ori	r16, 0xF0	; 240
     e28:	00 83       	st	Z, r16
     e2a:	00 91 04 02 	lds	r16, 0x0204	;  0x800204
     e2e:	05 30       	cpi	r16, 0x05	; 5
     e30:	b9 f5       	brne	.+110    	;  0xea0
     e32:	e7 ed       	ldi	r30, 0xD7	; 215
     e34:	f0 e0       	ldi	r31, 0x00	; 0
     e36:	00 81       	ld	r16, Z
     e38:	00 66       	ori	r16, 0x60	; 96
     e3a:	00 83       	st	Z, r16
     e3c:	e8 ed       	ldi	r30, 0xD8	; 216
     e3e:	f0 e0       	ldi	r31, 0x00	; 0
     e40:	00 81       	ld	r16, Z
     e42:	00 66       	ori	r16, 0x60	; 96
     e44:	00 83       	st	Z, r16
     e46:	e9 ed       	ldi	r30, 0xD9	; 217
     e48:	f0 e0       	ldi	r31, 0x00	; 0
     e4a:	00 81       	ld	r16, Z
     e4c:	00 66       	ori	r16, 0x60	; 96
     e4e:	00 83       	st	Z, r16
     e50:	ed ed       	ldi	r30, 0xDD	; 221
     e52:	f0 e0       	ldi	r31, 0x00	; 0
     e54:	00 81       	ld	r16, Z
     e56:	00 66       	ori	r16, 0x60	; 96
     e58:	00 83       	st	Z, r16
     e5a:	ee ed       	ldi	r30, 0xDE	; 222
     e5c:	f0 e0       	ldi	r31, 0x00	; 0
     e5e:	00 81       	ld	r16, Z
     e60:	0f 79       	andi	r16, 0x9F	; 159
     e62:	00 83       	st	Z, r16
     e64:	00 91 b9 01 	lds	r16, 0x01B9	;  0x8001b9
     e68:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
     e6c:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
     e70:	0b 3f       	cpi	r16, 0xFB	; 251
     e72:	10 f4       	brcc	.+4      	;  0xe78
     e74:	05 30       	cpi	r16, 0x05	; 5
     e76:	40 f4       	brcc	.+16     	;  0xe88
     e78:	00 81       	ld	r16, Z
     e7a:	0f 7e       	andi	r16, 0xEF	; 239
     e7c:	00 83       	st	Z, r16
     e7e:	ed ed       	ldi	r30, 0xDD	; 221
     e80:	f0 e0       	ldi	r31, 0x00	; 0
     e82:	00 81       	ld	r16, Z
     e84:	0f 7e       	andi	r16, 0xEF	; 239
     e86:	07 c0       	rjmp	.+14     	;  0xe96
     e88:	00 81       	ld	r16, Z
     e8a:	00 61       	ori	r16, 0x10	; 16
     e8c:	00 83       	st	Z, r16
     e8e:	ed ed       	ldi	r30, 0xDD	; 221
     e90:	f0 e0       	ldi	r31, 0x00	; 0
     e92:	00 81       	ld	r16, Z
     e94:	00 61       	ori	r16, 0x10	; 16
     e96:	00 83       	st	Z, r16
     e98:	00 91 a3 01 	lds	r16, 0x01A3	;  0x8001a3
     e9c:	3d da       	rcall	.-2950   	;  0x318
     e9e:	6b c0       	rjmp	.+214    	;  0xf76
     ea0:	03 30       	cpi	r16, 0x03	; 3
     ea2:	01 f5       	brne	.+64     	;  0xee4
     ea4:	e7 ed       	ldi	r30, 0xD7	; 215
     ea6:	f0 e0       	ldi	r31, 0x00	; 0
     ea8:	00 81       	ld	r16, Z
     eaa:	00 66       	ori	r16, 0x60	; 96
     eac:	00 83       	st	Z, r16
     eae:	e8 ed       	ldi	r30, 0xD8	; 216
     eb0:	f0 e0       	ldi	r31, 0x00	; 0
     eb2:	00 81       	ld	r16, Z
     eb4:	00 66       	ori	r16, 0x60	; 96
     eb6:	00 83       	st	Z, r16
     eb8:	e9 ed       	ldi	r30, 0xD9	; 217
     eba:	f0 e0       	ldi	r31, 0x00	; 0
     ebc:	00 81       	ld	r16, Z
     ebe:	00 66       	ori	r16, 0x60	; 96
     ec0:	00 83       	st	Z, r16
     ec2:	ed ed       	ldi	r30, 0xDD	; 221
     ec4:	f0 e0       	ldi	r31, 0x00	; 0
     ec6:	00 81       	ld	r16, Z
     ec8:	0f 79       	andi	r16, 0x9F	; 159
     eca:	00 83       	st	Z, r16
     ecc:	ee ed       	ldi	r30, 0xDE	; 222
     ece:	f0 e0       	ldi	r31, 0x00	; 0
     ed0:	00 81       	ld	r16, Z
     ed2:	00 66       	ori	r16, 0x60	; 96
     ed4:	00 83       	st	Z, r16
     ed6:	00 91 b8 01 	lds	r16, 0x01B8	;  0x8001b8
     eda:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
     ede:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
     ee2:	c6 cf       	rjmp	.-116    	;  0xe70
     ee4:	07 30       	cpi	r16, 0x07	; 7
     ee6:	01 f5       	brne	.+64     	;  0xf28
     ee8:	e7 ed       	ldi	r30, 0xD7	; 215
     eea:	f0 e0       	ldi	r31, 0x00	; 0
     eec:	00 81       	ld	r16, Z
     eee:	00 66       	ori	r16, 0x60	; 96
     ef0:	00 83       	st	Z, r16
     ef2:	e8 ed       	ldi	r30, 0xD8	; 216
     ef4:	f0 e0       	ldi	r31, 0x00	; 0
     ef6:	00 81       	ld	r16, Z
     ef8:	0f 79       	andi	r16, 0x9F	; 159
     efa:	00 83       	st	Z, r16
     efc:	e9 ed       	ldi	r30, 0xD9	; 217
     efe:	f0 e0       	ldi	r31, 0x00	; 0
     f00:	00 81       	ld	r16, Z
     f02:	00 66       	ori	r16, 0x60	; 96
     f04:	00 83       	st	Z, r16
     f06:	ed ed       	ldi	r30, 0xDD	; 221
     f08:	f0 e0       	ldi	r31, 0x00	; 0
     f0a:	00 81       	ld	r16, Z
     f0c:	00 66       	ori	r16, 0x60	; 96
     f0e:	00 83       	st	Z, r16
     f10:	ee ed       	ldi	r30, 0xDE	; 222
     f12:	f0 e0       	ldi	r31, 0x00	; 0
     f14:	00 81       	ld	r16, Z
     f16:	00 66       	ori	r16, 0x60	; 96
     f18:	00 83       	st	Z, r16
     f1a:	00 91 bb 01 	lds	r16, 0x01BB	;  0x8001bb
     f1e:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
     f22:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
     f26:	a4 cf       	rjmp	.-184    	;  0xe70
     f28:	09 30       	cpi	r16, 0x09	; 9
     f2a:	01 f5       	brne	.+64     	;  0xf6c
     f2c:	e7 ed       	ldi	r30, 0xD7	; 215
     f2e:	f0 e0       	ldi	r31, 0x00	; 0
     f30:	00 81       	ld	r16, Z
     f32:	0f 79       	andi	r16, 0x9F	; 159
     f34:	00 83       	st	Z, r16
     f36:	e8 ed       	ldi	r30, 0xD8	; 216
     f38:	f0 e0       	ldi	r31, 0x00	; 0
     f3a:	00 81       	ld	r16, Z
     f3c:	00 66       	ori	r16, 0x60	; 96
     f3e:	00 83       	st	Z, r16
     f40:	e9 ed       	ldi	r30, 0xD9	; 217
     f42:	f0 e0       	ldi	r31, 0x00	; 0
     f44:	00 81       	ld	r16, Z
     f46:	00 66       	ori	r16, 0x60	; 96
     f48:	00 83       	st	Z, r16
     f4a:	ed ed       	ldi	r30, 0xDD	; 221
     f4c:	f0 e0       	ldi	r31, 0x00	; 0
     f4e:	00 81       	ld	r16, Z
     f50:	00 66       	ori	r16, 0x60	; 96
     f52:	00 83       	st	Z, r16
     f54:	ee ed       	ldi	r30, 0xDE	; 222
     f56:	f0 e0       	ldi	r31, 0x00	; 0
     f58:	00 81       	ld	r16, Z
     f5a:	00 66       	ori	r16, 0x60	; 96
     f5c:	00 83       	st	Z, r16
     f5e:	00 91 ba 01 	lds	r16, 0x01BA	;  0x8001ba
     f62:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
     f66:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
     f6a:	82 cf       	rjmp	.-252    	;  0xe70
     f6c:	02 30       	cpi	r16, 0x02	; 2
     f6e:	18 f4       	brcc	.+6      	;  0xf76
     f70:	09 e0       	ldi	r16, 0x09	; 9
     f72:	00 93 04 02 	sts	0x0204, r16	;  0x800204
     f76:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
     f7a:	04 30       	cpi	r16, 0x04	; 4
     f7c:	09 f0       	breq	.+2      	;  0xf80
     f7e:	70 c0       	rjmp	.+224    	;  0x1060
     f80:	0f ef       	ldi	r16, 0xFF	; 255
     f82:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
     f86:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
     f8a:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
     f8e:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
     f92:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
     f96:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
     f9a:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
     f9e:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
     fa2:	5b de       	rcall	.-842    	;  0xc5a
     fa4:	ec eb       	ldi	r30, 0xBC	; 188
     fa6:	f1 e0       	ldi	r31, 0x01	; 1
     fa8:	00 81       	ld	r16, Z
     faa:	08 71       	andi	r16, 0x18	; 24
     fac:	08 31       	cpi	r16, 0x18	; 24
     fae:	51 f4       	brne	.+20     	;  0xfc4
     fb0:	ea ed       	ldi	r30, 0xDA	; 218
     fb2:	f0 e0       	ldi	r31, 0x00	; 0
     fb4:	00 81       	ld	r16, Z
     fb6:	0f 70       	andi	r16, 0x0F	; 15
     fb8:	00 83       	st	Z, r16
     fba:	eb ed       	ldi	r30, 0xDB	; 219
     fbc:	f0 e0       	ldi	r31, 0x00	; 0
     fbe:	00 81       	ld	r16, Z
     fc0:	0f 70       	andi	r16, 0x0F	; 15
     fc2:	14 c0       	rjmp	.+40     	;  0xfec
     fc4:	00 81       	ld	r16, Z
     fc6:	ea ed       	ldi	r30, 0xDA	; 218
     fc8:	f0 e0       	ldi	r31, 0x00	; 0
     fca:	03 ff       	sbrs	r16, 3
     fcc:	03 c0       	rjmp	.+6      	;  0xfd4
     fce:	00 81       	ld	r16, Z
     fd0:	0f 70       	andi	r16, 0x0F	; 15
     fd2:	07 c0       	rjmp	.+14     	;  0xfe2
     fd4:	04 ff       	sbrs	r16, 4
     fd6:	03 c0       	rjmp	.+6      	;  0xfde
     fd8:	00 81       	ld	r16, Z
     fda:	00 6f       	ori	r16, 0xF0	; 240
     fdc:	ed cf       	rjmp	.-38     	;  0xfb8
     fde:	00 81       	ld	r16, Z
     fe0:	00 6f       	ori	r16, 0xF0	; 240
     fe2:	00 83       	st	Z, r16
     fe4:	eb ed       	ldi	r30, 0xDB	; 219
     fe6:	f0 e0       	ldi	r31, 0x00	; 0
     fe8:	00 81       	ld	r16, Z
     fea:	00 6f       	ori	r16, 0xF0	; 240
     fec:	00 83       	st	Z, r16
     fee:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
     ff2:	e7 ed       	ldi	r30, 0xD7	; 215
     ff4:	f0 e0       	ldi	r31, 0x00	; 0
     ff6:	00 ff       	sbrs	r16, 0
     ff8:	03 c0       	rjmp	.+6      	;  0x1000
     ffa:	00 81       	ld	r16, Z
     ffc:	0d 7f       	andi	r16, 0xFD	; 253
     ffe:	02 c0       	rjmp	.+4      	;  0x1004
    1000:	00 81       	ld	r16, Z
    1002:	02 60       	ori	r16, 0x02	; 2
    1004:	00 83       	st	Z, r16
    1006:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    100a:	e8 ed       	ldi	r30, 0xD8	; 216
    100c:	f0 e0       	ldi	r31, 0x00	; 0
    100e:	03 ff       	sbrs	r16, 3
    1010:	03 c0       	rjmp	.+6      	;  0x1018
    1012:	00 81       	ld	r16, Z
    1014:	0d 7f       	andi	r16, 0xFD	; 253
    1016:	02 c0       	rjmp	.+4      	;  0x101c
    1018:	00 81       	ld	r16, Z
    101a:	02 60       	ori	r16, 0x02	; 2
    101c:	00 83       	st	Z, r16
    101e:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1022:	e9 ed       	ldi	r30, 0xD9	; 217
    1024:	f0 e0       	ldi	r31, 0x00	; 0
    1026:	05 ff       	sbrs	r16, 5
    1028:	08 c0       	rjmp	.+16     	;  0x103a
    102a:	00 81       	ld	r16, Z
    102c:	0d 7f       	andi	r16, 0xFD	; 253
    102e:	00 83       	st	Z, r16
    1030:	e1 ed       	ldi	r30, 0xD1	; 209
    1032:	f0 e0       	ldi	r31, 0x00	; 0
    1034:	00 81       	ld	r16, Z
    1036:	04 61       	ori	r16, 0x14	; 20
    1038:	07 c0       	rjmp	.+14     	;  0x1048
    103a:	00 81       	ld	r16, Z
    103c:	02 60       	ori	r16, 0x02	; 2
    103e:	00 83       	st	Z, r16
    1040:	e1 ed       	ldi	r30, 0xD1	; 209
    1042:	f0 e0       	ldi	r31, 0x00	; 0
    1044:	00 81       	ld	r16, Z
    1046:	0b 7e       	andi	r16, 0xEB	; 235
    1048:	00 83       	st	Z, r16
    104a:	00 81       	ld	r16, Z
    104c:	e9 ed       	ldi	r30, 0xD9	; 217
    104e:	f0 e0       	ldi	r31, 0x00	; 0
    1050:	01 ff       	sbrs	r16, 1
    1052:	03 c0       	rjmp	.+6      	;  0x105a
    1054:	00 81       	ld	r16, Z
    1056:	0e 7f       	andi	r16, 0xFE	; 254
    1058:	e5 c9       	rjmp	.-3126   	;  0x424
    105a:	00 81       	ld	r16, Z
    105c:	01 60       	ori	r16, 0x01	; 1
    105e:	00 83       	st	Z, r16
    1060:	08 95       	ret
    1062:	0f ef       	ldi	r16, 0xFF	; 255
    1064:	1f e4       	ldi	r17, 0x4F	; 79
    1066:	e7 e0       	ldi	r30, 0x07	; 7
    1068:	f2 e0       	ldi	r31, 0x02	; 2
    106a:	00 83       	st	Z, r16
    106c:	11 83       	std	Z+1, r17	; 0x01
    106e:	00 81       	ld	r16, Z
    1070:	11 81       	ldd	r17, Z+1	; 0x01
    1072:	01 50       	subi	r16, 0x01	; 1
    1074:	10 40       	sbci	r17, 0x00	; 0
    1076:	00 83       	st	Z, r16
    1078:	11 83       	std	Z+1, r17	; 0x01
    107a:	a8 95       	wdr
    107c:	f8 94       	cli
    107e:	01 2b       	or	r16, r17
    1080:	b1 f7       	brne	.-20     	;  0x106e
    1082:	0f e0       	ldi	r16, 0x0F	; 15
    1084:	01 bd       	out	0x21, r16	; 33
    1086:	01 e0       	ldi	r16, 0x01	; 1
    1088:	00 93 f8 01 	sts	0x01F8, r16	;  0x8001f8
    108c:	00 e0       	ldi	r16, 0x00	; 0
    108e:	04 bf       	out	0x34, r16	; 52
    1090:	04 e0       	ldi	r16, 0x04	; 4
    1092:	05 bd       	out	0x25, r16	; 37
    1094:	0f eb       	ldi	r16, 0xBF	; 191
    1096:	04 bd       	out	0x24, r16	; 36
    1098:	00 e4       	ldi	r16, 0x40	; 64
    109a:	09 bf       	out	0x39, r16	; 57
    109c:	06 e8       	ldi	r16, 0x86	; 134
    109e:	06 b9       	out	0x06, r16	; 6
    10a0:	00 91 fe 00 	lds	r16, 0x00FE	;  0x8000fe
    10a4:	07 b9       	out	0x07, r16	; 7
    10a6:	36 9a       	sbi	0x06, 6	; 6
    10a8:	00 e0       	ldi	r16, 0x00	; 0
    10aa:	0a bb       	out	0x1a, r16	; 26
    10ac:	07 ef       	ldi	r16, 0xF7	; 247
    10ae:	08 bb       	out	0x18, r16	; 24
    10b0:	0f e3       	ldi	r16, 0x3F	; 63
    10b2:	07 bb       	out	0x17, r16	; 23
    10b4:	0c eb       	ldi	r16, 0xBC	; 188
    10b6:	05 bb       	out	0x15, r16	; 21
    10b8:	03 ec       	ldi	r16, 0xC3	; 195
    10ba:	04 bb       	out	0x14, r16	; 20
    10bc:	03 e6       	ldi	r16, 0x63	; 99
    10be:	02 bb       	out	0x12, r16	; 18
    10c0:	02 e6       	ldi	r16, 0x62	; 98
    10c2:	01 bb       	out	0x11, r16	; 17
    10c4:	af 98       	cbi	0x15, 7	; 21
    10c6:	c3 9a       	sbi	0x18, 3	; 24
    10c8:	00 e0       	ldi	r16, 0x00	; 0
    10ca:	00 93 ee 01 	sts	0x01EE, r16	;  0x8001ee
    10ce:	00 93 c5 01 	sts	0x01C5, r16	;  0x8001c5
    10d2:	03 e3       	ldi	r16, 0x33	; 51
    10d4:	09 b9       	out	0x09, r16	; 9
    10d6:	08 e9       	ldi	r16, 0x98	; 152
    10d8:	0a b9       	out	0x0a, r16	; 10
    10da:	00 b5       	in	r16, 0x20	; 32
    10dc:	00 68       	ori	r16, 0x80	; 128
    10de:	00 bd       	out	0x20, r16	; 32
    10e0:	06 e8       	ldi	r16, 0x86	; 134
    10e2:	00 bd       	out	0x20, r16	; 32
    10e4:	02 e0       	ldi	r16, 0x02	; 2
    10e6:	0b b9       	out	0x0b, r16	; 11
    10e8:	0f e7       	ldi	r16, 0x7F	; 127
    10ea:	10 e0       	ldi	r17, 0x00	; 0
    10ec:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    10f0:	00 93 a3 01 	sts	0x01A3, r16	;  0x8001a3
    10f4:	0a 3a       	cpi	r16, 0xAA	; 170
    10f6:	41 f1       	breq	.+80     	;  0x1148
    10f8:	20 e0       	ldi	r18, 0x00	; 0
    10fa:	0b e4       	ldi	r16, 0x4B	; 75
    10fc:	10 e0       	ldi	r17, 0x00	; 0
    10fe:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    1102:	20 e0       	ldi	r18, 0x00	; 0
    1104:	09 e1       	ldi	r16, 0x19	; 25
    1106:	10 e0       	ldi	r17, 0x00	; 0
    1108:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    110c:	2a ea       	ldi	r18, 0xAA	; 170
    110e:	0f e7       	ldi	r16, 0x7F	; 127
    1110:	10 e0       	ldi	r17, 0x00	; 0
    1112:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    1116:	20 e0       	ldi	r18, 0x00	; 0
    1118:	05 e0       	ldi	r16, 0x05	; 5
    111a:	10 e0       	ldi	r17, 0x00	; 0
    111c:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    1120:	22 e0       	ldi	r18, 0x02	; 2
    1122:	01 e4       	ldi	r16, 0x41	; 65
    1124:	10 e0       	ldi	r17, 0x00	; 0
    1126:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    112a:	2d e0       	ldi	r18, 0x0D	; 13
    112c:	0f e0       	ldi	r16, 0x0F	; 15
    112e:	10 e0       	ldi	r17, 0x00	; 0
    1130:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    1134:	20 e0       	ldi	r18, 0x00	; 0
    1136:	0d e2       	ldi	r16, 0x2D	; 45
    1138:	10 e0       	ldi	r17, 0x00	; 0
    113a:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    113e:	20 e0       	ldi	r18, 0x00	; 0
    1140:	07 e3       	ldi	r16, 0x37	; 55
    1142:	10 e0       	ldi	r17, 0x00	; 0
    1144:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    1148:	0b e4       	ldi	r16, 0x4B	; 75
    114a:	10 e0       	ldi	r17, 0x00	; 0
    114c:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    1150:	01 70       	andi	r16, 0x01	; 1
    1152:	e0 ec       	ldi	r30, 0xC0	; 192
    1154:	f0 e0       	ldi	r31, 0x00	; 0
    1156:	00 fb       	bst	r16, 0
    1158:	00 81       	ld	r16, Z
    115a:	01 f9       	bld	r16, 1
    115c:	00 83       	st	Z, r16
    115e:	01 ff       	sbrs	r16, 1
    1160:	02 c0       	rjmp	.+4      	;  0x1166
    1162:	04 60       	ori	r16, 0x04	; 4
    1164:	01 c0       	rjmp	.+2      	;  0x1168
    1166:	0b 7f       	andi	r16, 0xFB	; 251
    1168:	00 83       	st	Z, r16
    116a:	09 e1       	ldi	r16, 0x19	; 25
    116c:	10 e0       	ldi	r17, 0x00	; 0
    116e:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    1172:	00 93 cc 00 	sts	0x00CC, r16	;  0x8000cc
    1176:	01 30       	cpi	r16, 0x01	; 1
    1178:	ed eb       	ldi	r30, 0xBD	; 189
    117a:	f0 e0       	ldi	r31, 0x00	; 0
    117c:	00 81       	ld	r16, Z
    117e:	11 f4       	brne	.+4      	;  0x1184
    1180:	01 60       	ori	r16, 0x01	; 1
    1182:	01 c0       	rjmp	.+2      	;  0x1186
    1184:	0e 7f       	andi	r16, 0xFE	; 254
    1186:	00 83       	st	Z, r16
    1188:	05 e0       	ldi	r16, 0x05	; 5
    118a:	10 e0       	ldi	r17, 0x00	; 0
    118c:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    1190:	00 93 c2 00 	sts	0x00C2, r16	;  0x8000c2
    1194:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    1198:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    119c:	01 e4       	ldi	r16, 0x41	; 65
    119e:	10 e0       	ldi	r17, 0x00	; 0
    11a0:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    11a4:	00 93 c3 00 	sts	0x00C3, r16	;  0x8000c3
    11a8:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    11ac:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    11b0:	0f e0       	ldi	r16, 0x0F	; 15
    11b2:	10 e0       	ldi	r17, 0x00	; 0
    11b4:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    11b8:	00 93 cd 00 	sts	0x00CD, r16	;  0x8000cd
    11bc:	0d e2       	ldi	r16, 0x2D	; 45
    11be:	10 e0       	ldi	r17, 0x00	; 0
    11c0:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    11c4:	00 93 cb 00 	sts	0x00CB, r16	;  0x8000cb
    11c8:	07 e3       	ldi	r16, 0x37	; 55
    11ca:	10 e0       	ldi	r17, 0x00	; 0
    11cc:	0e 94 ee 16 	call	0x2ddc	;  0x2ddc
    11d0:	01 70       	andi	r16, 0x01	; 1
    11d2:	ed eb       	ldi	r30, 0xBD	; 189
    11d4:	f0 e0       	ldi	r31, 0x00	; 0
    11d6:	00 fb       	bst	r16, 0
    11d8:	00 81       	ld	r16, Z
    11da:	01 f9       	bld	r16, 1
    11dc:	00 83       	st	Z, r16
    11de:	00 e0       	ldi	r16, 0x00	; 0
    11e0:	00 93 c9 00 	sts	0x00C9, r16	;  0x8000c9
    11e4:	00 e1       	ldi	r16, 0x10	; 16
    11e6:	00 93 da 01 	sts	0x01DA, r16	;  0x8001da
    11ea:	08 e7       	ldi	r16, 0x78	; 120
    11ec:	00 93 dc 01 	sts	0x01DC, r16	;  0x8001dc
    11f0:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    11f4:	00 ff       	sbrs	r16, 0
    11f6:	08 c0       	rjmp	.+16     	;  0x1208
    11f8:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    11fc:	02 fd       	sbrc	r16, 2
    11fe:	04 c0       	rjmp	.+8      	;  0x1208
    1200:	05 e0       	ldi	r16, 0x05	; 5
    1202:	00 93 d4 00 	sts	0x00D4, r16	;  0x8000d4
    1206:	04 c0       	rjmp	.+8      	;  0x1210
    1208:	03 e0       	ldi	r16, 0x03	; 3
    120a:	00 93 d4 00 	sts	0x00D4, r16	;  0x8000d4
    120e:	02 e0       	ldi	r16, 0x02	; 2
    1210:	00 93 d5 00 	sts	0x00D5, r16	;  0x8000d5
    1214:	00 91 d4 00 	lds	r16, 0x00D4	;  0x8000d4
    1218:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
    121c:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
    1220:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
    1224:	00 81       	ld	r16, Z
    1226:	07 7f       	andi	r16, 0xF7	; 247
    1228:	00 83       	st	Z, r16
    122a:	78 94       	sei
    122c:	08 95       	ret
    122e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1232:	00 fd       	sbrc	r16, 0
    1234:	10 c0       	rjmp	.+32     	;  0x1256
    1236:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    123a:	10 e0       	ldi	r17, 0x00	; 0
    123c:	f8 01       	movw	r30, r16
    123e:	e6 51       	subi	r30, 0x16	; 22
    1240:	ff 4f       	sbci	r31, 0xFF	; 255
    1242:	00 81       	ld	r16, Z
    1244:	00 93 d3 01 	sts	0x01D3, r16	;  0x8001d3
    1248:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    124c:	f8 01       	movw	r30, r16
    124e:	e1 51       	subi	r30, 0x11	; 17
    1250:	ff 4f       	sbci	r31, 0xFF	; 255
    1252:	00 81       	ld	r16, Z
    1254:	06 c0       	rjmp	.+12     	;  0x1262
    1256:	00 91 ee 00 	lds	r16, 0x00EE	;  0x8000ee
    125a:	00 93 d3 01 	sts	0x01D3, r16	;  0x8001d3
    125e:	00 91 f3 00 	lds	r16, 0x00F3	;  0x8000f3
    1262:	00 93 d4 01 	sts	0x01D4, r16	;  0x8001d4
    1266:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    126a:	10 91 d3 01 	lds	r17, 0x01D3	;  0x8001d3
    126e:	01 17       	cp	r16, r17
    1270:	50 f4       	brcc	.+20     	;  0x1286
    1272:	ed eb       	ldi	r30, 0xBD	; 189
    1274:	f0 e0       	ldi	r31, 0x00	; 0
    1276:	00 81       	ld	r16, Z
    1278:	08 60       	ori	r16, 0x08	; 8
    127a:	00 83       	st	Z, r16
    127c:	e1 ed       	ldi	r30, 0xD1	; 209
    127e:	f0 e0       	ldi	r31, 0x00	; 0
    1280:	00 81       	ld	r16, Z
    1282:	00 62       	ori	r16, 0x20	; 32
    1284:	00 83       	st	Z, r16
    1286:	00 91 d4 01 	lds	r16, 0x01D4	;  0x8001d4
    128a:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    128e:	01 17       	cp	r16, r17
    1290:	60 f4       	brcc	.+24     	;  0x12aa
    1292:	ed eb       	ldi	r30, 0xBD	; 189
    1294:	f0 e0       	ldi	r31, 0x00	; 0
    1296:	00 81       	ld	r16, Z
    1298:	03 ff       	sbrs	r16, 3
    129a:	07 c0       	rjmp	.+14     	;  0x12aa
    129c:	07 7f       	andi	r16, 0xF7	; 247
    129e:	00 83       	st	Z, r16
    12a0:	e1 ed       	ldi	r30, 0xD1	; 209
    12a2:	f0 e0       	ldi	r31, 0x00	; 0
    12a4:	00 81       	ld	r16, Z
    12a6:	0f 7d       	andi	r16, 0xDF	; 223
    12a8:	00 83       	st	Z, r16
    12aa:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    12ae:	00 fd       	sbrc	r16, 0
    12b0:	0d c0       	rjmp	.+26     	;  0x12cc
    12b2:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    12b6:	05 ff       	sbrs	r16, 5
    12b8:	09 c0       	rjmp	.+18     	;  0x12cc
    12ba:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    12be:	03 fd       	sbrc	r16, 3
    12c0:	05 c0       	rjmp	.+10     	;  0x12cc
    12c2:	e1 ed       	ldi	r30, 0xD1	; 209
    12c4:	f0 e0       	ldi	r31, 0x00	; 0
    12c6:	00 81       	ld	r16, Z
    12c8:	00 62       	ori	r16, 0x20	; 32
    12ca:	00 83       	st	Z, r16
    12cc:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    12d0:	00 ff       	sbrs	r16, 0
    12d2:	0d c0       	rjmp	.+26     	;  0x12ee
    12d4:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    12d8:	05 ff       	sbrs	r16, 5
    12da:	09 c0       	rjmp	.+18     	;  0x12ee
    12dc:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    12e0:	03 fd       	sbrc	r16, 3
    12e2:	05 c0       	rjmp	.+10     	;  0x12ee
    12e4:	e1 ed       	ldi	r30, 0xD1	; 209
    12e6:	f0 e0       	ldi	r31, 0x00	; 0
    12e8:	00 81       	ld	r16, Z
    12ea:	0f 7d       	andi	r16, 0xDF	; 223
    12ec:	00 83       	st	Z, r16
    12ee:	08 95       	ret
    12f0:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    12f4:	00 fd       	sbrc	r16, 0
    12f6:	08 c0       	rjmp	.+16     	;  0x1308
    12f8:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    12fc:	10 e0       	ldi	r17, 0x00	; 0
    12fe:	f8 01       	movw	r30, r16
    1300:	ec 50       	subi	r30, 0x0C	; 12
    1302:	ff 4f       	sbci	r31, 0xFF	; 255
    1304:	00 81       	ld	r16, Z
    1306:	02 c0       	rjmp	.+4      	;  0x130c
    1308:	00 91 f8 00 	lds	r16, 0x00F8	;  0x8000f8
    130c:	00 93 d5 01 	sts	0x01D5, r16	;  0x8001d5
    1310:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1314:	00 fd       	sbrc	r16, 0
    1316:	08 c0       	rjmp	.+16     	;  0x1328
    1318:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    131c:	10 e0       	ldi	r17, 0x00	; 0
    131e:	f8 01       	movw	r30, r16
    1320:	e7 50       	subi	r30, 0x07	; 7
    1322:	ff 4f       	sbci	r31, 0xFF	; 255
    1324:	00 81       	ld	r16, Z
    1326:	02 c0       	rjmp	.+4      	;  0x132c
    1328:	00 91 fd 00 	lds	r16, 0x00FD	;  0x8000fd
    132c:	00 93 d6 01 	sts	0x01D6, r16	;  0x8001d6
    1330:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1334:	02 fd       	sbrc	r16, 2
    1336:	38 c0       	rjmp	.+112    	;  0x13a8
    1338:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    133c:	00 ff       	sbrs	r16, 0
    133e:	34 c0       	rjmp	.+104    	;  0x13a8
    1340:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    1344:	05 fd       	sbrc	r16, 5
    1346:	30 c0       	rjmp	.+96     	;  0x13a8
    1348:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    134c:	00 ff       	sbrs	r16, 0
    134e:	11 c0       	rjmp	.+34     	;  0x1372
    1350:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    1354:	10 91 d5 01 	lds	r17, 0x01D5	;  0x8001d5
    1358:	01 17       	cp	r16, r17
    135a:	58 f0       	brcs	.+22     	;  0x1372
    135c:	e1 ee       	ldi	r30, 0xE1	; 225
    135e:	f1 e0       	ldi	r31, 0x01	; 1
    1360:	00 81       	ld	r16, Z
    1362:	11 81       	ldd	r17, Z+1	; 0x01
    1364:	01 2b       	or	r16, r17
    1366:	29 f4       	brne	.+10     	;  0x1372
    1368:	ee eb       	ldi	r30, 0xBE	; 190
    136a:	f0 e0       	ldi	r31, 0x00	; 0
    136c:	00 81       	ld	r16, Z
    136e:	02 60       	ori	r16, 0x02	; 2
    1370:	00 83       	st	Z, r16
    1372:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1376:	00 ff       	sbrs	r16, 0
    1378:	06 c0       	rjmp	.+12     	;  0x1386
    137a:	00 91 d6 01 	lds	r16, 0x01D6	;  0x8001d6
    137e:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    1382:	01 17       	cp	r16, r17
    1384:	a0 f1       	brcs	.+104    	;  0x13ee
    1386:	ee eb       	ldi	r30, 0xBE	; 190
    1388:	f0 e0       	ldi	r31, 0x00	; 0
    138a:	00 81       	ld	r16, Z
    138c:	0d 7f       	andi	r16, 0xFD	; 253
    138e:	00 83       	st	Z, r16
    1390:	e1 ed       	ldi	r30, 0xD1	; 209
    1392:	f0 e0       	ldi	r31, 0x00	; 0
    1394:	00 81       	ld	r16, Z
    1396:	0f 7e       	andi	r16, 0xEF	; 239
    1398:	00 83       	st	Z, r16
    139a:	0c e3       	ldi	r16, 0x3C	; 60
    139c:	10 e0       	ldi	r17, 0x00	; 0
    139e:	e1 ee       	ldi	r30, 0xE1	; 225
    13a0:	f1 e0       	ldi	r31, 0x01	; 1
    13a2:	00 83       	st	Z, r16
    13a4:	11 83       	std	Z+1, r17	; 0x01
    13a6:	23 c0       	rjmp	.+70     	;  0x13ee
    13a8:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    13ac:	00 ff       	sbrs	r16, 0
    13ae:	06 c0       	rjmp	.+12     	;  0x13bc
    13b0:	00 91 d6 01 	lds	r16, 0x01D6	;  0x8001d6
    13b4:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    13b8:	01 17       	cp	r16, r17
    13ba:	28 f7       	brcc	.-54     	;  0x1386
    13bc:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    13c0:	04 ff       	sbrs	r16, 4
    13c2:	0b c0       	rjmp	.+22     	;  0x13da
    13c4:	e1 ee       	ldi	r30, 0xE1	; 225
    13c6:	f1 e0       	ldi	r31, 0x01	; 1
    13c8:	00 81       	ld	r16, Z
    13ca:	11 81       	ldd	r17, Z+1	; 0x01
    13cc:	01 2b       	or	r16, r17
    13ce:	29 f0       	breq	.+10     	;  0x13da
    13d0:	ee eb       	ldi	r30, 0xBE	; 190
    13d2:	f0 e0       	ldi	r31, 0x00	; 0
    13d4:	00 81       	ld	r16, Z
    13d6:	0d 7f       	andi	r16, 0xFD	; 253
    13d8:	09 c0       	rjmp	.+18     	;  0x13ec
    13da:	ee eb       	ldi	r30, 0xBE	; 190
    13dc:	f0 e0       	ldi	r31, 0x00	; 0
    13de:	00 81       	ld	r16, Z
    13e0:	02 60       	ori	r16, 0x02	; 2
    13e2:	00 83       	st	Z, r16
    13e4:	e1 ef       	ldi	r30, 0xF1	; 241
    13e6:	f1 e0       	ldi	r31, 0x01	; 1
    13e8:	00 81       	ld	r16, Z
    13ea:	0f 7e       	andi	r16, 0xEF	; 239
    13ec:	00 83       	st	Z, r16
    13ee:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    13f2:	01 ff       	sbrs	r16, 1
    13f4:	0c c0       	rjmp	.+24     	;  0x140e
    13f6:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    13fa:	e1 ed       	ldi	r30, 0xD1	; 209
    13fc:	f0 e0       	ldi	r31, 0x00	; 0
    13fe:	03 ff       	sbrs	r16, 3
    1400:	03 c0       	rjmp	.+6      	;  0x1408
    1402:	00 81       	ld	r16, Z
    1404:	0f 7e       	andi	r16, 0xEF	; 239
    1406:	0b c4       	rjmp	.+2070   	;  0x1c1e
    1408:	00 81       	ld	r16, Z
    140a:	00 61       	ori	r16, 0x10	; 16
    140c:	00 83       	st	Z, r16
    140e:	08 95       	ret
    1410:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1414:	00 fd       	sbrc	r16, 0
    1416:	08 c0       	rjmp	.+16     	;  0x1428
    1418:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    141c:	10 e0       	ldi	r17, 0x00	; 0
    141e:	f8 01       	movw	r30, r16
    1420:	ec 50       	subi	r30, 0x0C	; 12
    1422:	ff 4f       	sbci	r31, 0xFF	; 255
    1424:	00 81       	ld	r16, Z
    1426:	02 c0       	rjmp	.+4      	;  0x142c
    1428:	00 91 f8 00 	lds	r16, 0x00F8	;  0x8000f8
    142c:	00 93 d7 01 	sts	0x01D7, r16	;  0x8001d7
    1430:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1434:	00 fd       	sbrc	r16, 0
    1436:	08 c0       	rjmp	.+16     	;  0x1448
    1438:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    143c:	10 e0       	ldi	r17, 0x00	; 0
    143e:	f8 01       	movw	r30, r16
    1440:	e7 50       	subi	r30, 0x07	; 7
    1442:	ff 4f       	sbci	r31, 0xFF	; 255
    1444:	00 81       	ld	r16, Z
    1446:	02 c0       	rjmp	.+4      	;  0x144c
    1448:	00 91 fd 00 	lds	r16, 0x00FD	;  0x8000fd
    144c:	00 93 d8 01 	sts	0x01D8, r16	;  0x8001d8
    1450:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1454:	05 fd       	sbrc	r16, 5
    1456:	14 c0       	rjmp	.+40     	;  0x1480
    1458:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    145c:	02 fd       	sbrc	r16, 2
    145e:	10 c0       	rjmp	.+32     	;  0x1480
    1460:	00 91 c1 00 	lds	r16, 0x00C1	;  0x8000c1
    1464:	10 e0       	ldi	r17, 0x00	; 0
    1466:	f8 01       	movw	r30, r16
    1468:	e0 52       	subi	r30, 0x20	; 32
    146a:	ff 4f       	sbci	r31, 0xFF	; 255
    146c:	00 81       	ld	r16, Z
    146e:	00 93 d1 01 	sts	0x01D1, r16	;  0x8001d1
    1472:	00 91 c1 00 	lds	r16, 0x00C1	;  0x8000c1
    1476:	f8 01       	movw	r30, r16
    1478:	eb 51       	subi	r30, 0x1B	; 27
    147a:	ff 4f       	sbci	r31, 0xFF	; 255
    147c:	00 81       	ld	r16, Z
    147e:	15 c0       	rjmp	.+42     	;  0x14aa
    1480:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1484:	05 fd       	sbrc	r16, 5
    1486:	0b c0       	rjmp	.+22     	;  0x149e
    1488:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    148c:	02 ff       	sbrs	r16, 2
    148e:	07 c0       	rjmp	.+14     	;  0x149e
    1490:	00 91 e0 00 	lds	r16, 0x00E0	;  0x8000e0
    1494:	00 93 d1 01 	sts	0x01D1, r16	;  0x8001d1
    1498:	00 91 e5 00 	lds	r16, 0x00E5	;  0x8000e5
    149c:	06 c0       	rjmp	.+12     	;  0x14aa
    149e:	00 91 e4 00 	lds	r16, 0x00E4	;  0x8000e4
    14a2:	00 93 d1 01 	sts	0x01D1, r16	;  0x8001d1
    14a6:	00 91 e9 00 	lds	r16, 0x00E9	;  0x8000e9
    14aa:	00 93 d2 01 	sts	0x01D2, r16	;  0x8001d2
    14ae:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
    14b2:	0e 33       	cpi	r16, 0x3E	; 62
    14b4:	60 f0       	brcs	.+24     	;  0x14ce
    14b6:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
    14ba:	00 23       	and	r16, r16
    14bc:	21 f0       	breq	.+8      	;  0x14c6
    14be:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    14c2:	00 ff       	sbrs	r16, 0
    14c4:	04 c0       	rjmp	.+8      	;  0x14ce
    14c6:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    14ca:	06 fd       	sbrc	r16, 6
    14cc:	12 c0       	rjmp	.+36     	;  0x14f2
    14ce:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    14d2:	0f 39       	cpi	r16, 0x9F	; 159
    14d4:	38 f1       	brcs	.+78     	;  0x1524
    14d6:	00 91 d8 01 	lds	r16, 0x01D8	;  0x8001d8
    14da:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    14de:	01 17       	cp	r16, r17
    14e0:	08 f5       	brcc	.+66     	;  0x1524
    14e2:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
    14e6:	00 23       	and	r16, r16
    14e8:	21 f0       	breq	.+8      	;  0x14f2
    14ea:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    14ee:	00 ff       	sbrs	r16, 0
    14f0:	19 c0       	rjmp	.+50     	;  0x1524
    14f2:	e1 ed       	ldi	r30, 0xD1	; 209
    14f4:	f0 e0       	ldi	r31, 0x00	; 0
    14f6:	00 81       	ld	r16, Z
    14f8:	01 60       	ori	r16, 0x01	; 1
    14fa:	00 83       	st	Z, r16
    14fc:	ee eb       	ldi	r30, 0xBE	; 190
    14fe:	f0 e0       	ldi	r31, 0x00	; 0
    1500:	00 81       	ld	r16, Z
    1502:	00 61       	ori	r16, 0x10	; 16
    1504:	00 83       	st	Z, r16
    1506:	00 91 ed 01 	lds	r16, 0x01ED	;  0x8001ed
    150a:	10 91 d5 00 	lds	r17, 0x00D5	;  0x8000d5
    150e:	01 17       	cp	r16, r17
    1510:	48 f0       	brcs	.+18     	;  0x1524
    1512:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
    1516:	02 50       	subi	r16, 0x02	; 2
    1518:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
    151c:	00 91 d4 00 	lds	r16, 0x00D4	;  0x8000d4
    1520:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
    1524:	00 91 d4 00 	lds	r16, 0x00D4	;  0x8000d4
    1528:	10 91 d0 01 	lds	r17, 0x01D0	;  0x8001d0
    152c:	01 17       	cp	r16, r17
    152e:	b0 f1       	brcs	.+108    	;  0x159c
    1530:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
    1534:	10 91 ed 01 	lds	r17, 0x01ED	;  0x8001ed
    1538:	01 17       	cp	r16, r17
    153a:	80 f1       	brcs	.+96     	;  0x159c
    153c:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    1540:	10 91 d7 01 	lds	r17, 0x01D7	;  0x8001d7
    1544:	01 17       	cp	r16, r17
    1546:	50 f4       	brcc	.+20     	;  0x155c
    1548:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
    154c:	0a 38       	cpi	r16, 0x8A	; 138
    154e:	80 f1       	brcs	.+96     	;  0x15b0
    1550:	00 91 d8 01 	lds	r16, 0x01D8	;  0x8001d8
    1554:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    1558:	01 17       	cp	r16, r17
    155a:	50 f5       	brcc	.+84     	;  0x15b0
    155c:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
    1560:	00 23       	and	r16, r16
    1562:	21 f0       	breq	.+8      	;  0x156c
    1564:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1568:	00 ff       	sbrs	r16, 0
    156a:	22 c0       	rjmp	.+68     	;  0x15b0
    156c:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
    1570:	0a 38       	cpi	r16, 0x8A	; 138
    1572:	48 f0       	brcs	.+18     	;  0x1586
    1574:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    1578:	04 fd       	sbrc	r16, 4
    157a:	05 c0       	rjmp	.+10     	;  0x1586
    157c:	00 e0       	ldi	r16, 0x00	; 0
    157e:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
    1582:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
    1586:	e1 ed       	ldi	r30, 0xD1	; 209
    1588:	f0 e0       	ldi	r31, 0x00	; 0
    158a:	00 81       	ld	r16, Z
    158c:	01 60       	ori	r16, 0x01	; 1
    158e:	00 83       	st	Z, r16
    1590:	ee eb       	ldi	r30, 0xBE	; 190
    1592:	f0 e0       	ldi	r31, 0x00	; 0
    1594:	00 81       	ld	r16, Z
    1596:	00 61       	ori	r16, 0x10	; 16
    1598:	00 83       	st	Z, r16
    159a:	0a c0       	rjmp	.+20     	;  0x15b0
    159c:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    15a0:	10 91 d7 01 	lds	r17, 0x01D7	;  0x8001d7
    15a4:	01 17       	cp	r16, r17
    15a6:	20 f0       	brcs	.+8      	;  0x15b0
    15a8:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
    15ac:	0a 38       	cpi	r16, 0x8A	; 138
    15ae:	b0 f6       	brcc	.-84     	;  0x155c
    15b0:	00 91 d2 01 	lds	r16, 0x01D2	;  0x8001d2
    15b4:	10 91 c6 00 	lds	r17, 0x00C6	;  0x8000c6
    15b8:	01 17       	cp	r16, r17
    15ba:	50 f0       	brcs	.+20     	;  0x15d0
    15bc:	00 91 d8 01 	lds	r16, 0x01D8	;  0x8001d8
    15c0:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    15c4:	01 17       	cp	r16, r17
    15c6:	20 f0       	brcs	.+8      	;  0x15d0
    15c8:	00 91 d9 01 	lds	r16, 0x01D9	;  0x8001d9
    15cc:	00 23       	and	r16, r16
    15ce:	51 f0       	breq	.+20     	;  0x15e4
    15d0:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
    15d4:	10 91 ed 01 	lds	r17, 0x01ED	;  0x8001ed
    15d8:	01 17       	cp	r16, r17
    15da:	98 f5       	brcc	.+102    	;  0x1642
    15dc:	00 91 d9 01 	lds	r16, 0x01D9	;  0x8001d9
    15e0:	00 23       	and	r16, r16
    15e2:	79 f5       	brne	.+94     	;  0x1642
    15e4:	e1 ed       	ldi	r30, 0xD1	; 209
    15e6:	f0 e0       	ldi	r31, 0x00	; 0
    15e8:	00 81       	ld	r16, Z
    15ea:	0e 7f       	andi	r16, 0xFE	; 254
    15ec:	00 83       	st	Z, r16
    15ee:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    15f2:	04 ff       	sbrs	r16, 4
    15f4:	26 c0       	rjmp	.+76     	;  0x1642
    15f6:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    15fa:	02 fd       	sbrc	r16, 2
    15fc:	05 c0       	rjmp	.+10     	;  0x1608
    15fe:	e0 ed       	ldi	r30, 0xD0	; 208
    1600:	f1 e0       	ldi	r31, 0x01	; 1
    1602:	00 81       	ld	r16, Z
    1604:	03 95       	inc	r16
    1606:	00 83       	st	Z, r16
    1608:	ee eb       	ldi	r30, 0xBE	; 190
    160a:	f0 e0       	ldi	r31, 0x00	; 0
    160c:	00 81       	ld	r16, Z
    160e:	0f 7e       	andi	r16, 0xEF	; 239
    1610:	00 83       	st	Z, r16
    1612:	00 91 da 01 	lds	r16, 0x01DA	;  0x8001da
    1616:	00 23       	and	r16, r16
    1618:	00 81       	ld	r16, Z
    161a:	11 f0       	breq	.+4      	;  0x1620
    161c:	00 62       	ori	r16, 0x20	; 32
    161e:	01 c0       	rjmp	.+2      	;  0x1622
    1620:	0f 7d       	andi	r16, 0xDF	; 223
    1622:	00 83       	st	Z, r16
    1624:	00 91 dc 01 	lds	r16, 0x01DC	;  0x8001dc
    1628:	00 23       	and	r16, r16
    162a:	00 81       	ld	r16, Z
    162c:	11 f0       	breq	.+4      	;  0x1632
    162e:	0f 7b       	andi	r16, 0xBF	; 191
    1630:	01 c0       	rjmp	.+2      	;  0x1634
    1632:	00 64       	ori	r16, 0x40	; 64
    1634:	00 83       	st	Z, r16
    1636:	00 e1       	ldi	r16, 0x10	; 16
    1638:	00 93 da 01 	sts	0x01DA, r16	;  0x8001da
    163c:	08 e7       	ldi	r16, 0x78	; 120
    163e:	00 93 dc 01 	sts	0x01DC, r16	;  0x8001dc
    1642:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1646:	00 ff       	sbrs	r16, 0
    1648:	14 c0       	rjmp	.+40     	;  0x1672
    164a:	ef ed       	ldi	r30, 0xDF	; 223
    164c:	f1 e0       	ldi	r31, 0x01	; 1
    164e:	00 81       	ld	r16, Z
    1650:	11 81       	ldd	r17, Z+1	; 0x01
    1652:	01 2b       	or	r16, r17
    1654:	21 f0       	breq	.+8      	;  0x165e
    1656:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    165a:	0b 34       	cpi	r16, 0x4B	; 75
    165c:	50 f4       	brcc	.+20     	;  0x1672
    165e:	ee eb       	ldi	r30, 0xBE	; 190
    1660:	f0 e0       	ldi	r31, 0x00	; 0
    1662:	00 81       	ld	r16, Z
    1664:	01 60       	ori	r16, 0x01	; 1
    1666:	00 83       	st	Z, r16
    1668:	00 e0       	ldi	r16, 0x00	; 0
    166a:	ef ed       	ldi	r30, 0xDF	; 223
    166c:	f1 e0       	ldi	r31, 0x01	; 1
    166e:	00 83       	st	Z, r16
    1670:	01 83       	std	Z+1, r16	; 0x01
    1672:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1676:	00 fd       	sbrc	r16, 0
    1678:	10 c0       	rjmp	.+32     	;  0x169a
    167a:	ee eb       	ldi	r30, 0xBE	; 190
    167c:	f0 e0       	ldi	r31, 0x00	; 0
    167e:	00 81       	ld	r16, Z
    1680:	0e 7f       	andi	r16, 0xFE	; 254
    1682:	00 83       	st	Z, r16
    1684:	e1 ed       	ldi	r30, 0xD1	; 209
    1686:	f0 e0       	ldi	r31, 0x00	; 0
    1688:	00 81       	ld	r16, Z
    168a:	0b 7f       	andi	r16, 0xFB	; 251
    168c:	00 83       	st	Z, r16
    168e:	00 ee       	ldi	r16, 0xE0	; 224
    1690:	11 e0       	ldi	r17, 0x01	; 1
    1692:	ef ed       	ldi	r30, 0xDF	; 223
    1694:	f1 e0       	ldi	r31, 0x01	; 1
    1696:	00 83       	st	Z, r16
    1698:	11 83       	std	Z+1, r17	; 0x01
    169a:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    169e:	00 ff       	sbrs	r16, 0
    16a0:	0c c0       	rjmp	.+24     	;  0x16ba
    16a2:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    16a6:	e1 ed       	ldi	r30, 0xD1	; 209
    16a8:	f0 e0       	ldi	r31, 0x00	; 0
    16aa:	04 ff       	sbrs	r16, 4
    16ac:	03 c0       	rjmp	.+6      	;  0x16b4
    16ae:	00 81       	ld	r16, Z
    16b0:	0b 7f       	andi	r16, 0xFB	; 251
    16b2:	b5 c2       	rjmp	.+1386   	;  0x1c1e
    16b4:	00 81       	ld	r16, Z
    16b6:	04 60       	ori	r16, 0x04	; 4
    16b8:	00 83       	st	Z, r16
    16ba:	08 95       	ret
    16bc:	ee eb       	ldi	r30, 0xBE	; 190
    16be:	f0 e0       	ldi	r31, 0x00	; 0
    16c0:	00 81       	ld	r16, Z
    16c2:	0c 7f       	andi	r16, 0xFC	; 252
    16c4:	00 83       	st	Z, r16
    16c6:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    16ca:	10 e0       	ldi	r17, 0x00	; 0
    16cc:	f8 01       	movw	r30, r16
    16ce:	eb 51       	subi	r30, 0x1B	; 27
    16d0:	ff 4f       	sbci	r31, 0xFF	; 255
    16d2:	00 81       	ld	r16, Z
    16d4:	03 95       	inc	r16
    16d6:	00 93 d1 01 	sts	0x01D1, r16	;  0x8001d1
    16da:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    16de:	f8 01       	movw	r30, r16
    16e0:	eb 51       	subi	r30, 0x1B	; 27
    16e2:	ff 4f       	sbci	r31, 0xFF	; 255
    16e4:	00 81       	ld	r16, Z
    16e6:	00 93 d2 01 	sts	0x01D2, r16	;  0x8001d2
    16ea:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    16ee:	f8 01       	movw	r30, r16
    16f0:	ec 50       	subi	r30, 0x0C	; 12
    16f2:	ff 4f       	sbci	r31, 0xFF	; 255
    16f4:	00 81       	ld	r16, Z
    16f6:	00 93 d5 01 	sts	0x01D5, r16	;  0x8001d5
    16fa:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    16fe:	f8 01       	movw	r30, r16
    1700:	e7 50       	subi	r30, 0x07	; 7
    1702:	ff 4f       	sbci	r31, 0xFF	; 255
    1704:	00 81       	ld	r16, Z
    1706:	00 93 d6 01 	sts	0x01D6, r16	;  0x8001d6
    170a:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    170e:	f8 01       	movw	r30, r16
    1710:	e6 51       	subi	r30, 0x16	; 22
    1712:	ff 4f       	sbci	r31, 0xFF	; 255
    1714:	00 81       	ld	r16, Z
    1716:	00 93 d3 01 	sts	0x01D3, r16	;  0x8001d3
    171a:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    171e:	f8 01       	movw	r30, r16
    1720:	e1 51       	subi	r30, 0x11	; 17
    1722:	ff 4f       	sbci	r31, 0xFF	; 255
    1724:	00 81       	ld	r16, Z
    1726:	00 93 d4 01 	sts	0x01D4, r16	;  0x8001d4
    172a:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    172e:	f8 01       	movw	r30, r16
    1730:	eb 51       	subi	r30, 0x1B	; 27
    1732:	ff 4f       	sbci	r31, 0xFF	; 255
    1734:	00 81       	ld	r16, Z
    1736:	03 95       	inc	r16
    1738:	00 93 d7 01 	sts	0x01D7, r16	;  0x8001d7
    173c:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    1740:	f8 01       	movw	r30, r16
    1742:	eb 51       	subi	r30, 0x1B	; 27
    1744:	ff 4f       	sbci	r31, 0xFF	; 255
    1746:	00 81       	ld	r16, Z
    1748:	00 93 d8 01 	sts	0x01D8, r16	;  0x8001d8
    174c:	00 91 d2 01 	lds	r16, 0x01D2	;  0x8001d2
    1750:	10 91 c6 00 	lds	r17, 0x00C6	;  0x8000c6
    1754:	01 17       	cp	r16, r17
    1756:	e8 f4       	brcc	.+58     	;  0x1792
    1758:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    175c:	00 23       	and	r16, r16
    175e:	f9 f0       	breq	.+62     	;  0x179e
    1760:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    1764:	01 ff       	sbrs	r16, 1
    1766:	54 c0       	rjmp	.+168    	;  0x1810
    1768:	ef ed       	ldi	r30, 0xDF	; 223
    176a:	f1 e0       	ldi	r31, 0x01	; 1
    176c:	00 81       	ld	r16, Z
    176e:	11 81       	ldd	r17, Z+1	; 0x01
    1770:	01 2b       	or	r16, r17
    1772:	29 f0       	breq	.+10     	;  0x177e
    1774:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    1778:	0b 34       	cpi	r16, 0x4B	; 75
    177a:	08 f0       	brcs	.+2      	;  0x177e
    177c:	49 c0       	rjmp	.+146    	;  0x1810
    177e:	e1 ef       	ldi	r30, 0xF1	; 241
    1780:	f1 e0       	ldi	r31, 0x01	; 1
    1782:	00 81       	ld	r16, Z
    1784:	03 7f       	andi	r16, 0xF3	; 243
    1786:	02 60       	ori	r16, 0x02	; 2
    1788:	00 83       	st	Z, r16
    178a:	00 e0       	ldi	r16, 0x00	; 0
    178c:	ef ed       	ldi	r30, 0xDF	; 223
    178e:	f1 e0       	ldi	r31, 0x01	; 1
    1790:	3d c0       	rjmp	.+122    	;  0x180c
    1792:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
    1796:	10 91 d2 01 	lds	r17, 0x01D2	;  0x8001d2
    179a:	01 17       	cp	r16, r17
    179c:	20 f0       	brcs	.+8      	;  0x17a6
    179e:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    17a2:	00 23       	and	r16, r16
    17a4:	a9 f5       	brne	.+106    	;  0x1810
    17a6:	e1 ef       	ldi	r30, 0xF1	; 241
    17a8:	f1 e0       	ldi	r31, 0x01	; 1
    17aa:	00 81       	ld	r16, Z
    17ac:	01 ff       	sbrs	r16, 1
    17ae:	30 c0       	rjmp	.+96     	;  0x1810
    17b0:	05 7f       	andi	r16, 0xF5	; 245
    17b2:	04 60       	ori	r16, 0x04	; 4
    17b4:	00 83       	st	Z, r16
    17b6:	e1 ed       	ldi	r30, 0xD1	; 209
    17b8:	f0 e0       	ldi	r31, 0x00	; 0
    17ba:	00 81       	ld	r16, Z
    17bc:	0a 7c       	andi	r16, 0xCA	; 202
    17be:	00 83       	st	Z, r16
    17c0:	00 ee       	ldi	r16, 0xE0	; 224
    17c2:	11 e0       	ldi	r17, 0x01	; 1
    17c4:	ef ed       	ldi	r30, 0xDF	; 223
    17c6:	f1 e0       	ldi	r31, 0x01	; 1
    17c8:	00 83       	st	Z, r16
    17ca:	11 83       	std	Z+1, r17	; 0x01
    17cc:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    17d0:	04 ff       	sbrs	r16, 4
    17d2:	02 c0       	rjmp	.+4      	;  0x17d8
    17d4:	04 e1       	ldi	r16, 0x14	; 20
    17d6:	15 c0       	rjmp	.+42     	;  0x1802
    17d8:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    17dc:	02 fd       	sbrc	r16, 2
    17de:	10 c0       	rjmp	.+32     	;  0x1800
    17e0:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    17e4:	00 ff       	sbrs	r16, 0
    17e6:	0c c0       	rjmp	.+24     	;  0x1800
    17e8:	03 e0       	ldi	r16, 0x03	; 3
    17ea:	00 93 c6 01 	sts	0x01C6, r16	;  0x8001c6
    17ee:	ed ed       	ldi	r30, 0xDD	; 221
    17f0:	f1 e0       	ldi	r31, 0x01	; 1
    17f2:	00 81       	ld	r16, Z
    17f4:	11 81       	ldd	r17, Z+1	; 0x01
    17f6:	0f 5f       	subi	r16, 0xFF	; 255
    17f8:	1f 4f       	sbci	r17, 0xFF	; 255
    17fa:	00 83       	st	Z, r16
    17fc:	11 83       	std	Z+1, r17	; 0x01
    17fe:	08 c0       	rjmp	.+16     	;  0x1810
    1800:	0c e3       	ldi	r16, 0x3C	; 60
    1802:	00 93 c6 01 	sts	0x01C6, r16	;  0x8001c6
    1806:	00 e0       	ldi	r16, 0x00	; 0
    1808:	ed ed       	ldi	r30, 0xDD	; 221
    180a:	f1 e0       	ldi	r31, 0x01	; 1
    180c:	00 83       	st	Z, r16
    180e:	01 83       	std	Z+1, r16	; 0x01
    1810:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    1814:	06 70       	andi	r16, 0x06	; 6
    1816:	02 30       	cpi	r16, 0x02	; 2
    1818:	91 f5       	brne	.+100    	;  0x187e
    181a:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
    181e:	00 23       	and	r16, r16
    1820:	21 f0       	breq	.+8      	;  0x182a
    1822:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1826:	00 ff       	sbrs	r16, 0
    1828:	2a c0       	rjmp	.+84     	;  0x187e
    182a:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    182e:	e1 ed       	ldi	r30, 0xD1	; 209
    1830:	f0 e0       	ldi	r31, 0x00	; 0
    1832:	01 ff       	sbrs	r16, 1
    1834:	05 c0       	rjmp	.+10     	;  0x1840
    1836:	00 81       	ld	r16, Z
    1838:	0b 7e       	andi	r16, 0xEB	; 235
    183a:	00 83       	st	Z, r16
    183c:	01 60       	ori	r16, 0x01	; 1
    183e:	04 c0       	rjmp	.+8      	;  0x1848
    1840:	00 81       	ld	r16, Z
    1842:	0f 7e       	andi	r16, 0xEF	; 239
    1844:	00 83       	st	Z, r16
    1846:	05 60       	ori	r16, 0x05	; 5
    1848:	00 83       	st	Z, r16
    184a:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    184e:	10 91 d3 01 	lds	r17, 0x01D3	;  0x8001d3
    1852:	01 17       	cp	r16, r17
    1854:	38 f4       	brcc	.+14     	;  0x1864
    1856:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    185a:	03 fd       	sbrc	r16, 3
    185c:	03 c0       	rjmp	.+6      	;  0x1864
    185e:	00 81       	ld	r16, Z
    1860:	00 62       	ori	r16, 0x20	; 32
    1862:	00 83       	st	Z, r16
    1864:	00 91 d4 01 	lds	r16, 0x01D4	;  0x8001d4
    1868:	10 91 c7 00 	lds	r17, 0x00C7	;  0x8000c7
    186c:	01 17       	cp	r16, r17
    186e:	38 f4       	brcc	.+14     	;  0x187e
    1870:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1874:	03 fd       	sbrc	r16, 3
    1876:	03 c0       	rjmp	.+6      	;  0x187e
    1878:	00 81       	ld	r16, Z
    187a:	0f 7d       	andi	r16, 0xDF	; 223
    187c:	00 83       	st	Z, r16
    187e:	08 95       	ret
    1880:	ee eb       	ldi	r30, 0xBE	; 190
    1882:	f0 e0       	ldi	r31, 0x00	; 0
    1884:	00 81       	ld	r16, Z
    1886:	0c 7f       	andi	r16, 0xFC	; 252
    1888:	00 83       	st	Z, r16
    188a:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    188e:	0f 39       	cpi	r16, 0x9F	; 159
    1890:	20 f0       	brcs	.+8      	;  0x189a
    1892:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1896:	04 ff       	sbrs	r16, 4
    1898:	14 c0       	rjmp	.+40     	;  0x18c2
    189a:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    189e:	00 23       	and	r16, r16
    18a0:	79 f0       	breq	.+30     	;  0x18c0
    18a2:	e1 ef       	ldi	r30, 0xF1	; 241
    18a4:	f1 e0       	ldi	r31, 0x01	; 1
    18a6:	00 81       	ld	r16, Z
    18a8:	02 ff       	sbrs	r16, 2
    18aa:	0a c0       	rjmp	.+20     	;  0x18c0
    18ac:	05 7f       	andi	r16, 0xF5	; 245
    18ae:	04 60       	ori	r16, 0x04	; 4
    18b0:	00 83       	st	Z, r16
    18b2:	e1 ed       	ldi	r30, 0xD1	; 209
    18b4:	f0 e0       	ldi	r31, 0x00	; 0
    18b6:	00 81       	ld	r16, Z
    18b8:	0a 7f       	andi	r16, 0xFA	; 250
    18ba:	00 83       	st	Z, r16
    18bc:	08 60       	ori	r16, 0x08	; 8
    18be:	00 83       	st	Z, r16
    18c0:	20 f0       	brcs	.+8      	;  0x18ca
    18c2:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    18c6:	04 ff       	sbrs	r16, 4
    18c8:	05 c0       	rjmp	.+10     	;  0x18d4
    18ca:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    18ce:	00 23       	and	r16, r16
    18d0:	09 f0       	breq	.+2      	;  0x18d4
    18d2:	47 c0       	rjmp	.+142    	;  0x1962
    18d4:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    18d8:	02 ff       	sbrs	r16, 2
    18da:	43 c0       	rjmp	.+134    	;  0x1962
    18dc:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    18e0:	04 fd       	sbrc	r16, 4
    18e2:	25 c0       	rjmp	.+74     	;  0x192e
    18e4:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    18e8:	02 fd       	sbrc	r16, 2
    18ea:	04 c0       	rjmp	.+8      	;  0x18f4
    18ec:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    18f0:	00 fd       	sbrc	r16, 0
    18f2:	1d c0       	rjmp	.+58     	;  0x192e
    18f4:	00 91 cb 00 	lds	r16, 0x00CB	;  0x8000cb
    18f8:	04 30       	cpi	r16, 0x04	; 4
    18fa:	70 f4       	brcc	.+28     	;  0x1918
    18fc:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    1900:	0f 39       	cpi	r16, 0x9F	; 159
    1902:	50 f4       	brcc	.+20     	;  0x1918
    1904:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    1908:	00 23       	and	r16, r16
    190a:	89 f4       	brne	.+34     	;  0x192e
    190c:	eb ec       	ldi	r30, 0xCB	; 203
    190e:	f0 e0       	ldi	r31, 0x00	; 0
    1910:	00 81       	ld	r16, Z
    1912:	03 95       	inc	r16
    1914:	00 83       	st	Z, r16
    1916:	0b c0       	rjmp	.+22     	;  0x192e
    1918:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    191c:	0f 39       	cpi	r16, 0x9F	; 159
    191e:	38 f0       	brcs	.+14     	;  0x192e
    1920:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    1924:	00 23       	and	r16, r16
    1926:	19 f0       	breq	.+6      	;  0x192e
    1928:	00 e0       	ldi	r16, 0x00	; 0
    192a:	00 93 cb 00 	sts	0x00CB, r16	;  0x8000cb
    192e:	e1 ef       	ldi	r30, 0xF1	; 241
    1930:	f1 e0       	ldi	r31, 0x01	; 1
    1932:	00 81       	ld	r16, Z
    1934:	09 7f       	andi	r16, 0xF9	; 249
    1936:	08 60       	ori	r16, 0x08	; 8
    1938:	00 83       	st	Z, r16
    193a:	06 e0       	ldi	r16, 0x06	; 6
    193c:	00 93 c6 01 	sts	0x01C6, r16	;  0x8001c6
    1940:	e1 ed       	ldi	r30, 0xD1	; 209
    1942:	f0 e0       	ldi	r31, 0x00	; 0
    1944:	00 81       	ld	r16, Z
    1946:	02 7c       	andi	r16, 0xC2	; 194
    1948:	00 83       	st	Z, r16
    194a:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    194e:	e1 ef       	ldi	r30, 0xF1	; 241
    1950:	f1 e0       	ldi	r31, 0x01	; 1
    1952:	02 ff       	sbrs	r16, 2
    1954:	03 c0       	rjmp	.+6      	;  0x195c
    1956:	00 81       	ld	r16, Z
    1958:	0e 7f       	andi	r16, 0xFE	; 254
    195a:	02 c0       	rjmp	.+4      	;  0x1960
    195c:	00 81       	ld	r16, Z
    195e:	01 60       	ori	r16, 0x01	; 1
    1960:	00 83       	st	Z, r16
    1962:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    1966:	10 91 d6 01 	lds	r17, 0x01D6	;  0x8001d6
    196a:	01 17       	cp	r16, r17
    196c:	c8 f4       	brcc	.+50     	;  0x19a0
    196e:	e1 ee       	ldi	r30, 0xE1	; 225
    1970:	f1 e0       	ldi	r31, 0x01	; 1
    1972:	00 81       	ld	r16, Z
    1974:	11 81       	ldd	r17, Z+1	; 0x01
    1976:	01 2b       	or	r16, r17
    1978:	99 f4       	brne	.+38     	;  0x19a0
    197a:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    197e:	0c 70       	andi	r16, 0x0C	; 12
    1980:	79 f0       	breq	.+30     	;  0x19a0
    1982:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1986:	e1 ed       	ldi	r30, 0xD1	; 209
    1988:	f0 e0       	ldi	r31, 0x00	; 0
    198a:	03 ff       	sbrs	r16, 3
    198c:	03 c0       	rjmp	.+6      	;  0x1994
    198e:	00 81       	ld	r16, Z
    1990:	0f 7e       	andi	r16, 0xEF	; 239
    1992:	02 c0       	rjmp	.+4      	;  0x1998
    1994:	00 81       	ld	r16, Z
    1996:	00 61       	ori	r16, 0x10	; 16
    1998:	00 83       	st	Z, r16
    199a:	00 81       	ld	r16, Z
    199c:	00 62       	ori	r16, 0x20	; 32
    199e:	00 83       	st	Z, r16
    19a0:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    19a4:	10 91 d5 01 	lds	r17, 0x01D5	;  0x8001d5
    19a8:	01 17       	cp	r16, r17
    19aa:	78 f0       	brcs	.+30     	;  0x19ca
    19ac:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    19b0:	0c 70       	andi	r16, 0x0C	; 12
    19b2:	59 f0       	breq	.+22     	;  0x19ca
    19b4:	e1 ed       	ldi	r30, 0xD1	; 209
    19b6:	f0 e0       	ldi	r31, 0x00	; 0
    19b8:	00 81       	ld	r16, Z
    19ba:	0f 7c       	andi	r16, 0xCF	; 207
    19bc:	00 83       	st	Z, r16
    19be:	0c e3       	ldi	r16, 0x3C	; 60
    19c0:	10 e0       	ldi	r17, 0x00	; 0
    19c2:	e1 ee       	ldi	r30, 0xE1	; 225
    19c4:	f1 e0       	ldi	r31, 0x01	; 1
    19c6:	00 83       	st	Z, r16
    19c8:	11 83       	std	Z+1, r17	; 0x01
    19ca:	08 95       	ret
    19cc:	ee eb       	ldi	r30, 0xBE	; 190
    19ce:	f0 e0       	ldi	r31, 0x00	; 0
    19d0:	00 81       	ld	r16, Z
    19d2:	0c 7f       	andi	r16, 0xFC	; 252
    19d4:	00 83       	st	Z, r16
    19d6:	00 91 c6 01 	lds	r16, 0x01C6	;  0x8001c6
    19da:	00 23       	and	r16, r16
    19dc:	e1 ef       	ldi	r30, 0xF1	; 241
    19de:	f1 e0       	ldi	r31, 0x01	; 1
    19e0:	00 81       	ld	r16, Z
    19e2:	51 f0       	breq	.+20     	;  0x19f8
    19e4:	03 ff       	sbrs	r16, 3
    19e6:	4e c0       	rjmp	.+156    	;  0x1a84
    19e8:	09 7f       	andi	r16, 0xF9	; 249
    19ea:	08 60       	ori	r16, 0x08	; 8
    19ec:	00 83       	st	Z, r16
    19ee:	e1 ed       	ldi	r30, 0xD1	; 209
    19f0:	f0 e0       	ldi	r31, 0x00	; 0
    19f2:	00 81       	ld	r16, Z
    19f4:	02 7f       	andi	r16, 0xF2	; 242
    19f6:	13 c1       	rjmp	.+550    	;  0x1c1e
    19f8:	03 ff       	sbrs	r16, 3
    19fa:	44 c0       	rjmp	.+136    	;  0x1a84
    19fc:	07 7f       	andi	r16, 0xF7	; 247
    19fe:	00 83       	st	Z, r16
    1a00:	ee eb       	ldi	r30, 0xBE	; 190
    1a02:	f0 e0       	ldi	r31, 0x00	; 0
    1a04:	00 81       	ld	r16, Z
    1a06:	03 7f       	andi	r16, 0xF3	; 243
    1a08:	00 83       	st	Z, r16
    1a0a:	e1 ed       	ldi	r30, 0xD1	; 209
    1a0c:	f0 e0       	ldi	r31, 0x00	; 0
    1a0e:	00 81       	ld	r16, Z
    1a10:	0f 7d       	andi	r16, 0xDF	; 223
    1a12:	00 83       	st	Z, r16
    1a14:	00 e0       	ldi	r16, 0x00	; 0
    1a16:	00 93 e4 01 	sts	0x01E4, r16	;  0x8001e4
    1a1a:	00 93 e5 01 	sts	0x01E5, r16	;  0x8001e5
    1a1e:	00 93 cd 00 	sts	0x00CD, r16	;  0x8000cd
    1a22:	00 93 e6 01 	sts	0x01E6, r16	;  0x8001e6
    1a26:	00 93 e7 01 	sts	0x01E7, r16	;  0x8001e7
    1a2a:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    1a2e:	10 91 d7 01 	lds	r17, 0x01D7	;  0x8001d7
    1a32:	01 17       	cp	r16, r17
    1a34:	50 f0       	brcs	.+20     	;  0x1a4a
    1a36:	00 91 c8 00 	lds	r16, 0x00C8	;  0x8000c8
    1a3a:	0a 38       	cpi	r16, 0x8A	; 138
    1a3c:	30 f0       	brcs	.+12     	;  0x1a4a
    1a3e:	00 e0       	ldi	r16, 0x00	; 0
    1a40:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
    1a44:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
    1a48:	09 c0       	rjmp	.+18     	;  0x1a5c
    1a4a:	00 91 d5 00 	lds	r16, 0x00D5	;  0x8000d5
    1a4e:	02 50       	subi	r16, 0x02	; 2
    1a50:	00 93 ed 01 	sts	0x01ED, r16	;  0x8001ed
    1a54:	00 91 d4 00 	lds	r16, 0x00D4	;  0x8000d4
    1a58:	00 93 d0 01 	sts	0x01D0, r16	;  0x8001d0
    1a5c:	00 81       	ld	r16, Z
    1a5e:	0f 7c       	andi	r16, 0xCF	; 207
    1a60:	00 83       	st	Z, r16
    1a62:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1a66:	e1 ef       	ldi	r30, 0xF1	; 241
    1a68:	f1 e0       	ldi	r31, 0x01	; 1
    1a6a:	02 ff       	sbrs	r16, 2
    1a6c:	03 c0       	rjmp	.+6      	;  0x1a74
    1a6e:	00 81       	ld	r16, Z
    1a70:	0e 7f       	andi	r16, 0xFE	; 254
    1a72:	02 c0       	rjmp	.+4      	;  0x1a78
    1a74:	00 81       	ld	r16, Z
    1a76:	01 60       	ori	r16, 0x01	; 1
    1a78:	00 83       	st	Z, r16
    1a7a:	ec eb       	ldi	r30, 0xBC	; 188
    1a7c:	f1 e0       	ldi	r31, 0x01	; 1
    1a7e:	00 81       	ld	r16, Z
    1a80:	0b 7f       	andi	r16, 0xFB	; 251
    1a82:	00 83       	st	Z, r16
    1a84:	08 95       	ret
    1a86:	9c 01       	movw	r18, r24
    1a88:	00 91 cd 00 	lds	r16, 0x00CD	;  0x8000cd
    1a8c:	10 91 e3 01 	lds	r17, 0x01E3	;  0x8001e3
    1a90:	01 17       	cp	r16, r17
    1a92:	20 f1       	brcs	.+72     	;  0x1adc
    1a94:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    1a98:	0c 70       	andi	r16, 0x0C	; 12
    1a9a:	01 f5       	brne	.+64     	;  0x1adc
    1a9c:	e1 ef       	ldi	r30, 0xF1	; 241
    1a9e:	f1 e0       	ldi	r31, 0x01	; 1
    1aa0:	00 81       	ld	r16, Z
    1aa2:	03 7f       	andi	r16, 0xF3	; 243
    1aa4:	02 60       	ori	r16, 0x02	; 2
    1aa6:	00 83       	st	Z, r16
    1aa8:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1aac:	00 23       	and	r16, r16
    1aae:	11 f0       	breq	.+4      	;  0x1ab4
    1ab0:	05 e0       	ldi	r16, 0x05	; 5
    1ab2:	09 c0       	rjmp	.+18     	;  0x1ac6
    1ab4:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1ab8:	02 fd       	sbrc	r16, 2
    1aba:	fa cf       	rjmp	.-12     	;  0x1ab0
    1abc:	00 91 f1 01 	lds	r16, 0x01F1	;  0x8001f1
    1ac0:	00 ff       	sbrs	r16, 0
    1ac2:	f6 cf       	rjmp	.-20     	;  0x1ab0
    1ac4:	00 e0       	ldi	r16, 0x00	; 0
    1ac6:	00 93 c6 01 	sts	0x01C6, r16	;  0x8001c6
    1aca:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1ace:	01 72       	andi	r16, 0x21	; 33
    1ad0:	29 f4       	brne	.+10     	;  0x1adc
    1ad2:	ee eb       	ldi	r30, 0xBE	; 190
    1ad4:	f0 e0       	ldi	r31, 0x00	; 0
    1ad6:	00 81       	ld	r16, Z
    1ad8:	04 60       	ori	r16, 0x04	; 4
    1ada:	00 83       	st	Z, r16
    1adc:	80 91 e7 01 	lds	r24, 0x01E7	;  0x8001e7
    1ae0:	90 e0       	ldi	r25, 0x00	; 0
    1ae2:	40 91 d6 00 	lds	r20, 0x00D6	;  0x8000d6
    1ae6:	50 e0       	ldi	r21, 0x00	; 0
    1ae8:	0c e3       	ldi	r16, 0x3C	; 60
    1aea:	10 e0       	ldi	r17, 0x00	; 0
    1aec:	0e 94 25 1d 	call	0x3a4a	;  0x3a4a
    1af0:	80 17       	cp	r24, r16
    1af2:	91 07       	cpc	r25, r17
    1af4:	4c f1       	brlt	.+82     	;  0x1b48
    1af6:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    1afa:	0c 70       	andi	r16, 0x0C	; 12
    1afc:	08 30       	cpi	r16, 0x08	; 8
    1afe:	21 f5       	brne	.+72     	;  0x1b48
    1b00:	e1 ef       	ldi	r30, 0xF1	; 241
    1b02:	f1 e0       	ldi	r31, 0x01	; 1
    1b04:	00 81       	ld	r16, Z
    1b06:	03 7f       	andi	r16, 0xF3	; 243
    1b08:	02 60       	ori	r16, 0x02	; 2
    1b0a:	00 83       	st	Z, r16
    1b0c:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1b10:	00 23       	and	r16, r16
    1b12:	21 f0       	breq	.+8      	;  0x1b1c
    1b14:	05 e0       	ldi	r16, 0x05	; 5
    1b16:	00 93 c6 01 	sts	0x01C6, r16	;  0x8001c6
    1b1a:	09 c0       	rjmp	.+18     	;  0x1b2e
    1b1c:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1b20:	02 fd       	sbrc	r16, 2
    1b22:	f8 cf       	rjmp	.-16     	;  0x1b14
    1b24:	00 81       	ld	r16, Z
    1b26:	00 ff       	sbrs	r16, 0
    1b28:	f5 cf       	rjmp	.-22     	;  0x1b14
    1b2a:	90 93 c6 01 	sts	0x01C6, r25	;  0x8001c6
    1b2e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1b32:	01 72       	andi	r16, 0x21	; 33
    1b34:	49 f4       	brne	.+18     	;  0x1b48
    1b36:	00 81       	ld	r16, Z
    1b38:	0e 7f       	andi	r16, 0xFE	; 254
    1b3a:	00 83       	st	Z, r16
    1b3c:	ee eb       	ldi	r30, 0xBE	; 190
    1b3e:	f0 e0       	ldi	r31, 0x00	; 0
    1b40:	00 81       	ld	r16, Z
    1b42:	07 7f       	andi	r16, 0xF7	; 247
    1b44:	04 60       	ori	r16, 0x04	; 4
    1b46:	00 83       	st	Z, r16
    1b48:	c9 01       	movw	r24, r18
    1b4a:	08 95       	ret
    1b4c:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1b50:	00 ff       	sbrs	r16, 0
    1b52:	1e c0       	rjmp	.+60     	;  0x1b90
    1b54:	00 e0       	ldi	r16, 0x00	; 0
    1b56:	e3 ec       	ldi	r30, 0xC3	; 195
    1b58:	f1 e0       	ldi	r31, 0x01	; 1
    1b5a:	00 83       	st	Z, r16
    1b5c:	01 83       	std	Z+1, r16	; 0x01
    1b5e:	00 91 e8 01 	lds	r16, 0x01E8	;  0x8001e8
    1b62:	00 23       	and	r16, r16
    1b64:	61 f0       	breq	.+24     	;  0x1b7e
    1b66:	00 91 c6 00 	lds	r16, 0x00C6	;  0x8000c6
    1b6a:	00 33       	cpi	r16, 0x30	; 48
    1b6c:	88 f4       	brcc	.+34     	;  0x1b90
    1b6e:	00 91 e9 01 	lds	r16, 0x01E9	;  0x8001e9
    1b72:	00 23       	and	r16, r16
    1b74:	69 f4       	brne	.+26     	;  0x1b90
    1b76:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1b7a:	09 70       	andi	r16, 0x09	; 9
    1b7c:	49 f4       	brne	.+18     	;  0x1b90
    1b7e:	ec eb       	ldi	r30, 0xBC	; 188
    1b80:	f1 e0       	ldi	r31, 0x01	; 1
    1b82:	00 81       	ld	r16, Z
    1b84:	0e 7f       	andi	r16, 0xFE	; 254
    1b86:	00 83       	st	Z, r16
    1b88:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    1b8c:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    1b90:	08 95       	ret
    1b92:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1b96:	05 ff       	sbrs	r16, 5
    1b98:	1e c0       	rjmp	.+60     	;  0x1bd6
    1b9a:	00 e0       	ldi	r16, 0x00	; 0
    1b9c:	e3 ec       	ldi	r30, 0xC3	; 195
    1b9e:	f1 e0       	ldi	r31, 0x01	; 1
    1ba0:	00 83       	st	Z, r16
    1ba2:	01 83       	std	Z+1, r16	; 0x01
    1ba4:	00 91 ea 01 	lds	r16, 0x01EA	;  0x8001ea
    1ba8:	00 23       	and	r16, r16
    1baa:	61 f0       	breq	.+24     	;  0x1bc4
    1bac:	00 91 c7 00 	lds	r16, 0x00C7	;  0x8000c7
    1bb0:	05 38       	cpi	r16, 0x85	; 133
    1bb2:	88 f4       	brcc	.+34     	;  0x1bd6
    1bb4:	00 91 ec 01 	lds	r16, 0x01EC	;  0x8001ec
    1bb8:	00 23       	and	r16, r16
    1bba:	69 f4       	brne	.+26     	;  0x1bd6
    1bbc:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1bc0:	09 70       	andi	r16, 0x09	; 9
    1bc2:	49 f4       	brne	.+18     	;  0x1bd6
    1bc4:	ec eb       	ldi	r30, 0xBC	; 188
    1bc6:	f1 e0       	ldi	r31, 0x01	; 1
    1bc8:	00 81       	ld	r16, Z
    1bca:	0f 7d       	andi	r16, 0xDF	; 223
    1bcc:	00 83       	st	Z, r16
    1bce:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    1bd2:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    1bd6:	08 95       	ret
    1bd8:	e0 ec       	ldi	r30, 0xC0	; 192
    1bda:	f0 e0       	ldi	r31, 0x00	; 0
    1bdc:	00 81       	ld	r16, Z
    1bde:	02 fd       	sbrc	r16, 2
    1be0:	03 c0       	rjmp	.+6      	;  0x1be8
    1be2:	00 81       	ld	r16, Z
    1be4:	07 7f       	andi	r16, 0xF7	; 247
    1be6:	06 c0       	rjmp	.+12     	;  0x1bf4
    1be8:	00 91 c2 01 	lds	r16, 0x01C2	;  0x8001c2
    1bec:	0b 30       	cpi	r16, 0x0B	; 11
    1bee:	c8 f3       	brcs	.-14     	;  0x1be2
    1bf0:	00 81       	ld	r16, Z
    1bf2:	08 60       	ori	r16, 0x08	; 8
    1bf4:	14 c0       	rjmp	.+40     	;  0x1c1e
    1bf6:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    1bfa:	00 fd       	sbrc	r16, 0
    1bfc:	05 c0       	rjmp	.+10     	;  0x1c08
    1bfe:	ed eb       	ldi	r30, 0xBD	; 189
    1c00:	f0 e0       	ldi	r31, 0x00	; 0
    1c02:	00 81       	ld	r16, Z
    1c04:	0b 7f       	andi	r16, 0xFB	; 251
    1c06:	0b c0       	rjmp	.+22     	;  0x1c1e
    1c08:	e3 ec       	ldi	r30, 0xC3	; 195
    1c0a:	f1 e0       	ldi	r31, 0x01	; 1
    1c0c:	00 81       	ld	r16, Z
    1c0e:	11 81       	ldd	r17, Z+1	; 0x01
    1c10:	00 36       	cpi	r16, 0x60	; 96
    1c12:	14 45       	sbci	r17, 0x54	; 84
    1c14:	a0 f3       	brcs	.-24     	;  0x1bfe
    1c16:	ed eb       	ldi	r30, 0xBD	; 189
    1c18:	f0 e0       	ldi	r31, 0x00	; 0
    1c1a:	00 81       	ld	r16, Z
    1c1c:	04 60       	ori	r16, 0x04	; 4
    1c1e:	00 83       	st	Z, r16
    1c20:	08 95       	ret
    1c22:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    1c26:	10 e0       	ldi	r17, 0x00	; 0
    1c28:	f8 01       	movw	r30, r16
    1c2a:	eb 51       	subi	r30, 0x1B	; 27
    1c2c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c2e:	00 81       	ld	r16, Z
    1c30:	00 93 d1 01 	sts	0x01D1, r16	;  0x8001d1
    1c34:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    1c38:	f8 01       	movw	r30, r16
    1c3a:	eb 51       	subi	r30, 0x1B	; 27
    1c3c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c3e:	00 81       	ld	r16, Z
    1c40:	00 93 d2 01 	sts	0x01D2, r16	;  0x8001d2
    1c44:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    1c48:	f8 01       	movw	r30, r16
    1c4a:	ec 50       	subi	r30, 0x0C	; 12
    1c4c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c4e:	00 81       	ld	r16, Z
    1c50:	00 93 d5 01 	sts	0x01D5, r16	;  0x8001d5
    1c54:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    1c58:	f8 01       	movw	r30, r16
    1c5a:	e7 50       	subi	r30, 0x07	; 7
    1c5c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c5e:	00 81       	ld	r16, Z
    1c60:	00 93 d6 01 	sts	0x01D6, r16	;  0x8001d6
    1c64:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    1c68:	f8 01       	movw	r30, r16
    1c6a:	e6 51       	subi	r30, 0x16	; 22
    1c6c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c6e:	00 81       	ld	r16, Z
    1c70:	00 93 d3 01 	sts	0x01D3, r16	;  0x8001d3
    1c74:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    1c78:	f8 01       	movw	r30, r16
    1c7a:	e1 51       	subi	r30, 0x11	; 17
    1c7c:	ff 4f       	sbci	r31, 0xFF	; 255
    1c7e:	00 81       	ld	r16, Z
    1c80:	00 93 d4 01 	sts	0x01D4, r16	;  0x8001d4
    1c84:	00 91 20 02 	lds	r16, 0x0220	;  0x800220
    1c88:	00 23       	and	r16, r16
    1c8a:	59 f0       	breq	.+22     	;  0x1ca2
    1c8c:	00 91 db 01 	lds	r16, 0x01DB	;  0x8001db
    1c90:	00 23       	and	r16, r16
    1c92:	39 f4       	brne	.+14     	;  0x1ca2
    1c94:	e1 ed       	ldi	r30, 0xD1	; 209
    1c96:	f0 e0       	ldi	r31, 0x00	; 0
    1c98:	00 81       	ld	r16, Z
    1c9a:	07 7d       	andi	r16, 0xD7	; 215
    1c9c:	00 83       	st	Z, r16
    1c9e:	01 60       	ori	r16, 0x01	; 1
    1ca0:	00 83       	st	Z, r16
    1ca2:	00 91 df 00 	lds	r16, 0x00DF	;  0x8000df
    1ca6:	00 23       	and	r16, r16
    1ca8:	a9 f0       	breq	.+42     	;  0x1cd4
    1caa:	00 91 d9 01 	lds	r16, 0x01D9	;  0x8001d9
    1cae:	00 23       	and	r16, r16
    1cb0:	89 f4       	brne	.+34     	;  0x1cd4
    1cb2:	e1 ed       	ldi	r30, 0xD1	; 209
    1cb4:	f0 e0       	ldi	r31, 0x00	; 0
    1cb6:	00 81       	ld	r16, Z
    1cb8:	0a 7e       	andi	r16, 0xEA	; 234
    1cba:	00 83       	st	Z, r16
    1cbc:	00 ee       	ldi	r16, 0xE0	; 224
    1cbe:	11 e0       	ldi	r17, 0x01	; 1
    1cc0:	ef ed       	ldi	r30, 0xDF	; 223
    1cc2:	f1 e0       	ldi	r31, 0x01	; 1
    1cc4:	00 83       	st	Z, r16
    1cc6:	11 83       	std	Z+1, r17	; 0x01
    1cc8:	0c e3       	ldi	r16, 0x3C	; 60
    1cca:	10 e0       	ldi	r17, 0x00	; 0
    1ccc:	e1 ee       	ldi	r30, 0xE1	; 225
    1cce:	f1 e0       	ldi	r31, 0x01	; 1
    1cd0:	00 83       	st	Z, r16
    1cd2:	11 83       	std	Z+1, r17	; 0x01
    1cd4:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1cd8:	00 ff       	sbrs	r16, 0
    1cda:	0f c0       	rjmp	.+30     	;  0x1cfa
    1cdc:	ef ed       	ldi	r30, 0xDF	; 223
    1cde:	f1 e0       	ldi	r31, 0x01	; 1
    1ce0:	00 81       	ld	r16, Z
    1ce2:	11 81       	ldd	r17, Z+1	; 0x01
    1ce4:	01 2b       	or	r16, r17
    1ce6:	21 f0       	breq	.+8      	;  0x1cf0
    1ce8:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    1cec:	0b 34       	cpi	r16, 0x4B	; 75
    1cee:	28 f4       	brcc	.+10     	;  0x1cfa
    1cf0:	e1 ed       	ldi	r30, 0xD1	; 209
    1cf2:	f0 e0       	ldi	r31, 0x00	; 0
    1cf4:	00 81       	ld	r16, Z
    1cf6:	04 60       	ori	r16, 0x04	; 4
    1cf8:	04 c0       	rjmp	.+8      	;  0x1d02
    1cfa:	e1 ed       	ldi	r30, 0xD1	; 209
    1cfc:	f0 e0       	ldi	r31, 0x00	; 0
    1cfe:	00 81       	ld	r16, Z
    1d00:	0b 7f       	andi	r16, 0xFB	; 251
    1d02:	00 83       	st	Z, r16
    1d04:	00 81       	ld	r16, Z
    1d06:	00 ff       	sbrs	r16, 0
    1d08:	0b c0       	rjmp	.+22     	;  0x1d20
    1d0a:	e1 ee       	ldi	r30, 0xE1	; 225
    1d0c:	f1 e0       	ldi	r31, 0x01	; 1
    1d0e:	00 81       	ld	r16, Z
    1d10:	11 81       	ldd	r17, Z+1	; 0x01
    1d12:	01 2b       	or	r16, r17
    1d14:	29 f4       	brne	.+10     	;  0x1d20
    1d16:	e1 ed       	ldi	r30, 0xD1	; 209
    1d18:	f0 e0       	ldi	r31, 0x00	; 0
    1d1a:	00 81       	ld	r16, Z
    1d1c:	00 61       	ori	r16, 0x10	; 16
    1d1e:	04 c0       	rjmp	.+8      	;  0x1d28
    1d20:	e1 ed       	ldi	r30, 0xD1	; 209
    1d22:	f0 e0       	ldi	r31, 0x00	; 0
    1d24:	00 81       	ld	r16, Z
    1d26:	0f 7e       	andi	r16, 0xEF	; 239
    1d28:	7a cf       	rjmp	.-268    	;  0x1c1e
    1d2a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    1d2e:	00 23       	and	r16, r16
    1d30:	00 91 be 00 	lds	r16, 0x00BE	;  0x8000be
    1d34:	f1 f0       	breq	.+60     	;  0x1d72
    1d36:	07 fd       	sbrc	r16, 7
    1d38:	96 c0       	rjmp	.+300    	;  0x1e66
    1d3a:	e1 ed       	ldi	r30, 0xD1	; 209
    1d3c:	f0 e0       	ldi	r31, 0x00	; 0
    1d3e:	00 81       	ld	r16, Z
    1d40:	0e 7f       	andi	r16, 0xFE	; 254
    1d42:	00 83       	st	Z, r16
    1d44:	0f e0       	ldi	r16, 0x0F	; 15
    1d46:	00 93 db 01 	sts	0x01DB, r16	;  0x8001db
    1d4a:	0c ed       	ldi	r16, 0xDC	; 220
    1d4c:	15 e0       	ldi	r17, 0x05	; 5
    1d4e:	ef ed       	ldi	r30, 0xDF	; 223
    1d50:	f1 e0       	ldi	r31, 0x01	; 1
    1d52:	00 83       	st	Z, r16
    1d54:	11 83       	std	Z+1, r17	; 0x01
    1d56:	e1 ee       	ldi	r30, 0xE1	; 225
    1d58:	f1 e0       	ldi	r31, 0x01	; 1
    1d5a:	00 83       	st	Z, r16
    1d5c:	11 83       	std	Z+1, r17	; 0x01
    1d5e:	e1 ef       	ldi	r30, 0xF1	; 241
    1d60:	f1 e0       	ldi	r31, 0x01	; 1
    1d62:	00 81       	ld	r16, Z
    1d64:	0f 7e       	andi	r16, 0xEF	; 239
    1d66:	00 83       	st	Z, r16
    1d68:	ee eb       	ldi	r30, 0xBE	; 190
    1d6a:	f0 e0       	ldi	r31, 0x00	; 0
    1d6c:	00 81       	ld	r16, Z
    1d6e:	00 68       	ori	r16, 0x80	; 128
    1d70:	23 c0       	rjmp	.+70     	;  0x1db8
    1d72:	07 fd       	sbrc	r16, 7
    1d74:	78 c0       	rjmp	.+240    	;  0x1e66
    1d76:	00 91 a7 01 	lds	r16, 0x01A7	;  0x8001a7
    1d7a:	00 23       	and	r16, r16
    1d7c:	a9 f0       	breq	.+42     	;  0x1da8
    1d7e:	02 50       	subi	r16, 0x02	; 2
    1d80:	b9 f0       	breq	.+46     	;  0x1db0
    1d82:	02 50       	subi	r16, 0x02	; 2
    1d84:	89 f0       	breq	.+34     	;  0x1da8
    1d86:	0a 95       	dec	r16
    1d88:	c1 f0       	breq	.+48     	;  0x1dba
    1d8a:	02 50       	subi	r16, 0x02	; 2
    1d8c:	69 f0       	breq	.+26     	;  0x1da8
    1d8e:	0a 95       	dec	r16
    1d90:	19 f1       	breq	.+70     	;  0x1dd8
    1d92:	02 50       	subi	r16, 0x02	; 2
    1d94:	49 f0       	breq	.+18     	;  0x1da8
    1d96:	0a 95       	dec	r16
    1d98:	21 f1       	breq	.+72     	;  0x1de2
    1d9a:	02 50       	subi	r16, 0x02	; 2
    1d9c:	29 f0       	breq	.+10     	;  0x1da8
    1d9e:	0a 95       	dec	r16
    1da0:	61 f1       	breq	.+88     	;  0x1dfa
    1da2:	05 50       	subi	r16, 0x05	; 5
    1da4:	79 f1       	breq	.+94     	;  0x1e04
    1da6:	08 95       	ret
    1da8:	00 e0       	ldi	r16, 0x00	; 0
    1daa:	00 93 d1 00 	sts	0x00D1, r16	;  0x8000d1
    1dae:	08 95       	ret
    1db0:	e1 ed       	ldi	r30, 0xD1	; 209
    1db2:	f0 e0       	ldi	r31, 0x00	; 0
    1db4:	00 81       	ld	r16, Z
    1db6:	00 62       	ori	r16, 0x20	; 32
    1db8:	32 cf       	rjmp	.-412    	;  0x1c1e
    1dba:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1dbe:	e1 ed       	ldi	r30, 0xD1	; 209
    1dc0:	f0 e0       	ldi	r31, 0x00	; 0
    1dc2:	03 fd       	sbrc	r16, 3
    1dc4:	03 c0       	rjmp	.+6      	;  0x1dcc
    1dc6:	00 81       	ld	r16, Z
    1dc8:	00 61       	ori	r16, 0x10	; 16
    1dca:	02 c0       	rjmp	.+4      	;  0x1dd0
    1dcc:	00 81       	ld	r16, Z
    1dce:	0f 7e       	andi	r16, 0xEF	; 239
    1dd0:	00 83       	st	Z, r16
    1dd2:	00 81       	ld	r16, Z
    1dd4:	02 60       	ori	r16, 0x02	; 2
    1dd6:	f0 cf       	rjmp	.-32     	;  0x1db8
    1dd8:	e1 ed       	ldi	r30, 0xD1	; 209
    1dda:	f0 e0       	ldi	r31, 0x00	; 0
    1ddc:	00 81       	ld	r16, Z
    1dde:	08 60       	ori	r16, 0x08	; 8
    1de0:	eb cf       	rjmp	.-42     	;  0x1db8
    1de2:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1de6:	e1 ed       	ldi	r30, 0xD1	; 209
    1de8:	f0 e0       	ldi	r31, 0x00	; 0
    1dea:	04 fd       	sbrc	r16, 4
    1dec:	03 c0       	rjmp	.+6      	;  0x1df4
    1dee:	00 81       	ld	r16, Z
    1df0:	04 60       	ori	r16, 0x04	; 4
    1df2:	e2 cf       	rjmp	.-60     	;  0x1db8
    1df4:	00 81       	ld	r16, Z
    1df6:	0b 7f       	andi	r16, 0xFB	; 251
    1df8:	df cf       	rjmp	.-66     	;  0x1db8
    1dfa:	e1 ed       	ldi	r30, 0xD1	; 209
    1dfc:	f0 e0       	ldi	r31, 0x00	; 0
    1dfe:	00 81       	ld	r16, Z
    1e00:	01 60       	ori	r16, 0x01	; 1
    1e02:	da cf       	rjmp	.-76     	;  0x1db8
    1e04:	00 91 c5 00 	lds	r16, 0x00C5	;  0x8000c5
    1e08:	0f 39       	cpi	r16, 0x9F	; 159
    1e0a:	e1 ed       	ldi	r30, 0xD1	; 209
    1e0c:	f0 e0       	ldi	r31, 0x00	; 0
    1e0e:	00 81       	ld	r16, Z
    1e10:	88 f0       	brcs	.+34     	;  0x1e34
    1e12:	01 60       	ori	r16, 0x01	; 1
    1e14:	00 83       	st	Z, r16
    1e16:	00 ee       	ldi	r16, 0xE0	; 224
    1e18:	11 e0       	ldi	r17, 0x01	; 1
    1e1a:	ef ed       	ldi	r30, 0xDF	; 223
    1e1c:	f1 e0       	ldi	r31, 0x01	; 1
    1e1e:	00 83       	st	Z, r16
    1e20:	11 83       	std	Z+1, r17	; 0x01
    1e22:	e1 ee       	ldi	r30, 0xE1	; 225
    1e24:	f1 e0       	ldi	r31, 0x01	; 1
    1e26:	00 83       	st	Z, r16
    1e28:	11 83       	std	Z+1, r17	; 0x01
    1e2a:	e1 ef       	ldi	r30, 0xF1	; 241
    1e2c:	f1 e0       	ldi	r31, 0x01	; 1
    1e2e:	00 81       	ld	r16, Z
    1e30:	00 61       	ori	r16, 0x10	; 16
    1e32:	13 c0       	rjmp	.+38     	;  0x1e5a
    1e34:	0e 7f       	andi	r16, 0xFE	; 254
    1e36:	00 83       	st	Z, r16
    1e38:	06 e0       	ldi	r16, 0x06	; 6
    1e3a:	00 93 db 01 	sts	0x01DB, r16	;  0x8001db
    1e3e:	00 ee       	ldi	r16, 0xE0	; 224
    1e40:	11 e0       	ldi	r17, 0x01	; 1
    1e42:	ef ed       	ldi	r30, 0xDF	; 223
    1e44:	f1 e0       	ldi	r31, 0x01	; 1
    1e46:	00 83       	st	Z, r16
    1e48:	11 83       	std	Z+1, r17	; 0x01
    1e4a:	e1 ee       	ldi	r30, 0xE1	; 225
    1e4c:	f1 e0       	ldi	r31, 0x01	; 1
    1e4e:	00 83       	st	Z, r16
    1e50:	11 83       	std	Z+1, r17	; 0x01
    1e52:	e1 ef       	ldi	r30, 0xF1	; 241
    1e54:	f1 e0       	ldi	r31, 0x01	; 1
    1e56:	00 81       	ld	r16, Z
    1e58:	0f 7e       	andi	r16, 0xEF	; 239
    1e5a:	00 83       	st	Z, r16
    1e5c:	e9 eb       	ldi	r30, 0xB9	; 185
    1e5e:	f0 e0       	ldi	r31, 0x00	; 0
    1e60:	00 81       	ld	r16, Z
    1e62:	00 61       	ori	r16, 0x10	; 16
    1e64:	00 83       	st	Z, r16
    1e66:	08 95       	ret
    1e68:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    1e6c:	00 ff       	sbrs	r16, 0
    1e6e:	35 c0       	rjmp	.+106    	;  0x1eda
    1e70:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1e74:	01 fd       	sbrc	r16, 1
    1e76:	31 c0       	rjmp	.+98     	;  0x1eda
    1e78:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1e7c:	03 71       	andi	r16, 0x13	; 19
    1e7e:	00 31       	cpi	r16, 0x10	; 16
    1e80:	61 f5       	brne	.+88     	;  0x1eda
    1e82:	e0 ec       	ldi	r30, 0xC0	; 192
    1e84:	f1 e0       	ldi	r31, 0x01	; 1
    1e86:	00 81       	ld	r16, Z
    1e88:	07 fd       	sbrc	r16, 7
    1e8a:	03 c0       	rjmp	.+6      	;  0x1e92
    1e8c:	00 68       	ori	r16, 0x80	; 128
    1e8e:	00 83       	st	Z, r16
    1e90:	07 c0       	rjmp	.+14     	;  0x1ea0
    1e92:	ea ec       	ldi	r30, 0xCA	; 202
    1e94:	f1 e0       	ldi	r31, 0x01	; 1
    1e96:	00 81       	ld	r16, Z
    1e98:	11 81       	ldd	r17, Z+1	; 0x01
    1e9a:	08 37       	cpi	r16, 0x78	; 120
    1e9c:	10 40       	sbci	r17, 0x00	; 0
    1e9e:	98 f0       	brcs	.+38     	;  0x1ec6
    1ea0:	e1 ed       	ldi	r30, 0xD1	; 209
    1ea2:	f0 e0       	ldi	r31, 0x00	; 0
    1ea4:	00 81       	ld	r16, Z
    1ea6:	02 60       	ori	r16, 0x02	; 2
    1ea8:	00 83       	st	Z, r16
    1eaa:	0f e0       	ldi	r16, 0x0F	; 15
    1eac:	00 93 c9 01 	sts	0x01C9, r16	;  0x8001c9
    1eb0:	eb eb       	ldi	r30, 0xBB	; 187
    1eb2:	f0 e0       	ldi	r31, 0x00	; 0
    1eb4:	00 81       	ld	r16, Z
    1eb6:	0e 7f       	andi	r16, 0xFE	; 254
    1eb8:	00 83       	st	Z, r16
    1eba:	00 e0       	ldi	r16, 0x00	; 0
    1ebc:	ec ec       	ldi	r30, 0xCC	; 204
    1ebe:	f1 e0       	ldi	r31, 0x01	; 1
    1ec0:	00 83       	st	Z, r16
    1ec2:	01 83       	std	Z+1, r16	; 0x01
    1ec4:	05 c0       	rjmp	.+10     	;  0x1ed0
    1ec6:	eb eb       	ldi	r30, 0xBB	; 187
    1ec8:	f0 e0       	ldi	r31, 0x00	; 0
    1eca:	00 81       	ld	r16, Z
    1ecc:	01 60       	ori	r16, 0x01	; 1
    1ece:	00 83       	st	Z, r16
    1ed0:	ea eb       	ldi	r30, 0xBA	; 186
    1ed2:	f0 e0       	ldi	r31, 0x00	; 0
    1ed4:	00 81       	ld	r16, Z
    1ed6:	0e 7f       	andi	r16, 0xFE	; 254
    1ed8:	00 83       	st	Z, r16
    1eda:	00 91 c9 01 	lds	r16, 0x01C9	;  0x8001c9
    1ede:	00 23       	and	r16, r16
    1ee0:	a9 f0       	breq	.+42     	;  0x1f0c
    1ee2:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1ee6:	02 71       	andi	r16, 0x12	; 18
    1ee8:	00 31       	cpi	r16, 0x10	; 16
    1eea:	81 f4       	brne	.+32     	;  0x1f0c
    1eec:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1ef0:	01 fd       	sbrc	r16, 1
    1ef2:	0c c0       	rjmp	.+24     	;  0x1f0c
    1ef4:	e1 ed       	ldi	r30, 0xD1	; 209
    1ef6:	f0 e0       	ldi	r31, 0x00	; 0
    1ef8:	00 81       	ld	r16, Z
    1efa:	00 fd       	sbrc	r16, 0
    1efc:	07 c0       	rjmp	.+14     	;  0x1f0c
    1efe:	02 60       	ori	r16, 0x02	; 2
    1f00:	00 83       	st	Z, r16
    1f02:	eb eb       	ldi	r30, 0xBB	; 187
    1f04:	f0 e0       	ldi	r31, 0x00	; 0
    1f06:	00 81       	ld	r16, Z
    1f08:	0e 7f       	andi	r16, 0xFE	; 254
    1f0a:	00 83       	st	Z, r16
    1f0c:	00 91 bb 00 	lds	r16, 0x00BB	;  0x8000bb
    1f10:	00 ff       	sbrs	r16, 0
    1f12:	29 c0       	rjmp	.+82     	;  0x1f66
    1f14:	ea ec       	ldi	r30, 0xCA	; 202
    1f16:	f1 e0       	ldi	r31, 0x01	; 1
    1f18:	00 81       	ld	r16, Z
    1f1a:	11 81       	ldd	r17, Z+1	; 0x01
    1f1c:	08 37       	cpi	r16, 0x78	; 120
    1f1e:	20 e0       	ldi	r18, 0x00	; 0
    1f20:	10 40       	sbci	r17, 0x00	; 0
    1f22:	08 f1       	brcs	.+66     	;  0x1f66
    1f24:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1f28:	02 71       	andi	r16, 0x12	; 18
    1f2a:	00 31       	cpi	r16, 0x10	; 16
    1f2c:	e1 f4       	brne	.+56     	;  0x1f66
    1f2e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1f32:	01 fd       	sbrc	r16, 1
    1f34:	18 c0       	rjmp	.+48     	;  0x1f66
    1f36:	e1 ed       	ldi	r30, 0xD1	; 209
    1f38:	f0 e0       	ldi	r31, 0x00	; 0
    1f3a:	00 81       	ld	r16, Z
    1f3c:	00 fd       	sbrc	r16, 0
    1f3e:	13 c0       	rjmp	.+38     	;  0x1f66
    1f40:	02 60       	ori	r16, 0x02	; 2
    1f42:	00 83       	st	Z, r16
    1f44:	0f e0       	ldi	r16, 0x0F	; 15
    1f46:	00 93 c9 01 	sts	0x01C9, r16	;  0x8001c9
    1f4a:	ea ec       	ldi	r30, 0xCA	; 202
    1f4c:	f1 e0       	ldi	r31, 0x01	; 1
    1f4e:	20 83       	st	Z, r18
    1f50:	21 83       	std	Z+1, r18	; 0x01
    1f52:	eb eb       	ldi	r30, 0xBB	; 187
    1f54:	f0 e0       	ldi	r31, 0x00	; 0
    1f56:	00 81       	ld	r16, Z
    1f58:	0e 7f       	andi	r16, 0xFE	; 254
    1f5a:	00 83       	st	Z, r16
    1f5c:	ec ec       	ldi	r30, 0xCC	; 204
    1f5e:	f1 e0       	ldi	r31, 0x01	; 1
    1f60:	20 83       	st	Z, r18
    1f62:	21 83       	std	Z+1, r18	; 0x01
    1f64:	29 c0       	rjmp	.+82     	;  0x1fb8
    1f66:	ec ec       	ldi	r30, 0xCC	; 204
    1f68:	f1 e0       	ldi	r31, 0x01	; 1
    1f6a:	00 81       	ld	r16, Z
    1f6c:	11 81       	ldd	r17, Z+1	; 0x01
    1f6e:	00 3e       	cpi	r16, 0xE0	; 224
    1f70:	11 40       	sbci	r17, 0x01	; 1
    1f72:	10 f1       	brcs	.+68     	;  0x1fb8
    1f74:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1f78:	02 71       	andi	r16, 0x12	; 18
    1f7a:	00 31       	cpi	r16, 0x10	; 16
    1f7c:	e9 f4       	brne	.+58     	;  0x1fb8
    1f7e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1f82:	01 fd       	sbrc	r16, 1
    1f84:	19 c0       	rjmp	.+50     	;  0x1fb8
    1f86:	e1 ed       	ldi	r30, 0xD1	; 209
    1f88:	f0 e0       	ldi	r31, 0x00	; 0
    1f8a:	00 81       	ld	r16, Z
    1f8c:	00 fd       	sbrc	r16, 0
    1f8e:	14 c0       	rjmp	.+40     	;  0x1fb8
    1f90:	02 60       	ori	r16, 0x02	; 2
    1f92:	00 83       	st	Z, r16
    1f94:	0f e0       	ldi	r16, 0x0F	; 15
    1f96:	00 93 c9 01 	sts	0x01C9, r16	;  0x8001c9
    1f9a:	00 e0       	ldi	r16, 0x00	; 0
    1f9c:	ec ec       	ldi	r30, 0xCC	; 204
    1f9e:	f1 e0       	ldi	r31, 0x01	; 1
    1fa0:	00 83       	st	Z, r16
    1fa2:	01 83       	std	Z+1, r16	; 0x01
    1fa4:	e0 ec       	ldi	r30, 0xC0	; 192
    1fa6:	f1 e0       	ldi	r31, 0x01	; 1
    1fa8:	00 81       	ld	r16, Z
    1faa:	00 68       	ori	r16, 0x80	; 128
    1fac:	00 83       	st	Z, r16
    1fae:	eb eb       	ldi	r30, 0xBB	; 187
    1fb0:	f0 e0       	ldi	r31, 0x00	; 0
    1fb2:	00 81       	ld	r16, Z
    1fb4:	0e 7f       	andi	r16, 0xFE	; 254
    1fb6:	00 83       	st	Z, r16
    1fb8:	00 91 d1 00 	lds	r16, 0x00D1	;  0x8000d1
    1fbc:	04 ff       	sbrs	r16, 4
    1fbe:	0f c0       	rjmp	.+30     	;  0x1fde
    1fc0:	00 91 c9 01 	lds	r16, 0x01C9	;  0x8001c9
    1fc4:	00 23       	and	r16, r16
    1fc6:	59 f0       	breq	.+22     	;  0x1fde
    1fc8:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    1fcc:	01 fd       	sbrc	r16, 1
    1fce:	07 c0       	rjmp	.+14     	;  0x1fde
    1fd0:	e1 ed       	ldi	r30, 0xD1	; 209
    1fd2:	f0 e0       	ldi	r31, 0x00	; 0
    1fd4:	00 81       	ld	r16, Z
    1fd6:	03 70       	andi	r16, 0x03	; 3
    1fd8:	03 30       	cpi	r16, 0x03	; 3
    1fda:	49 f4       	brne	.+18     	;  0x1fee
    1fdc:	05 c0       	rjmp	.+10     	;  0x1fe8
    1fde:	e1 ed       	ldi	r30, 0xD1	; 209
    1fe0:	f0 e0       	ldi	r31, 0x00	; 0
    1fe2:	00 81       	ld	r16, Z
    1fe4:	01 ff       	sbrs	r16, 1
    1fe6:	03 c0       	rjmp	.+6      	;  0x1fee
    1fe8:	00 81       	ld	r16, Z
    1fea:	0d 7f       	andi	r16, 0xFD	; 253
    1fec:	00 83       	st	Z, r16
    1fee:	08 95       	ret
    1ff0:	00 93 fc 01 	sts	0x01FC, r16	;  0x8001fc
    1ff4:	10 93 fd 01 	sts	0x01FD, r17	;  0x8001fd
    1ff8:	00 93 fe 01 	sts	0x01FE, r16	;  0x8001fe
    1ffc:	10 93 ff 01 	sts	0x01FF, r17	;  0x8001ff
    2000:	20 93 00 02 	sts	0x0200, r18	;  0x800200
    2004:	0a e6       	ldi	r16, 0x6A	; 106
    2006:	03 bf       	out	0x33, r16	; 51
    2008:	0f eb       	ldi	r16, 0xBF	; 191
    200a:	0c bf       	out	0x3c, r16	; 60
    200c:	08 95       	ret
    200e:	03 b7       	in	r16, 0x33	; 51
    2010:	0a 36       	cpi	r16, 0x6A	; 106
    2012:	71 f4       	brne	.+28     	;  0x2030
    2014:	00 91 fc 01 	lds	r16, 0x01FC	;  0x8001fc
    2018:	00 23       	and	r16, r16
    201a:	51 f4       	brne	.+20     	;  0x2030
    201c:	08 e6       	ldi	r16, 0x68	; 104
    201e:	03 bf       	out	0x33, r16	; 51
    2020:	00 91 00 02 	lds	r16, 0x0200	;  0x800200
    2024:	00 23       	and	r16, r16
    2026:	21 f0       	breq	.+8      	;  0x2030
    2028:	e0 e0       	ldi	r30, 0x00	; 0
    202a:	f2 e0       	ldi	r31, 0x02	; 2
    202c:	0a 95       	dec	r16
    202e:	00 83       	st	Z, r16
    2030:	03 b7       	in	r16, 0x33	; 51
    2032:	08 36       	cpi	r16, 0x68	; 104
    2034:	79 f4       	brne	.+30     	;  0x2054
    2036:	00 91 fd 01 	lds	r16, 0x01FD	;  0x8001fd
    203a:	00 23       	and	r16, r16
    203c:	59 f4       	brne	.+22     	;  0x2054
    203e:	00 91 00 02 	lds	r16, 0x0200	;  0x800200
    2042:	00 23       	and	r16, r16
    2044:	39 f0       	breq	.+14     	;  0x2054
    2046:	20 91 00 02 	lds	r18, 0x0200	;  0x800200
    204a:	10 91 ff 01 	lds	r17, 0x01FF	;  0x8001ff
    204e:	00 91 fe 01 	lds	r16, 0x01FE	;  0x8001fe
    2052:	ce df       	rcall	.-100    	;  0x1ff0
    2054:	08 95       	ret
    2056:	00 91 f2 01 	lds	r16, 0x01F2	;  0x8001f2
    205a:	10 91 f3 01 	lds	r17, 0x01F3	;  0x8001f3
    205e:	01 17       	cp	r16, r17
    2060:	b9 f0       	breq	.+46     	;  0x2090
    2062:	ed eb       	ldi	r30, 0xBD	; 189
    2064:	f1 e0       	ldi	r31, 0x01	; 1
    2066:	00 81       	ld	r16, Z
    2068:	0f 7d       	andi	r16, 0xDF	; 223
    206a:	00 83       	st	Z, r16
    206c:	00 e0       	ldi	r16, 0x00	; 0
    206e:	00 93 cf 01 	sts	0x01CF, r16	;  0x8001cf
    2072:	e4 ef       	ldi	r30, 0xF4	; 244
    2074:	f1 e0       	ldi	r31, 0x01	; 1
    2076:	00 81       	ld	r16, Z
    2078:	0f 71       	andi	r16, 0x1F	; 31
    207a:	00 83       	st	Z, r16
    207c:	e5 ef       	ldi	r30, 0xF5	; 245
    207e:	f1 e0       	ldi	r31, 0x01	; 1
    2080:	00 81       	ld	r16, Z
    2082:	0c 77       	andi	r16, 0x7C	; 124
    2084:	00 83       	st	Z, r16
    2086:	ef eb       	ldi	r30, 0xBF	; 191
    2088:	f0 e0       	ldi	r31, 0x00	; 0
    208a:	00 81       	ld	r16, Z
    208c:	0f 7b       	andi	r16, 0xBF	; 191
    208e:	07 c0       	rjmp	.+14     	;  0x209e
    2090:	00 91 cf 01 	lds	r16, 0x01CF	;  0x8001cf
    2094:	0f 3f       	cpi	r16, 0xFF	; 255
    2096:	21 f0       	breq	.+8      	;  0x20a0
    2098:	ef ec       	ldi	r30, 0xCF	; 207
    209a:	f1 e0       	ldi	r31, 0x01	; 1
    209c:	03 95       	inc	r16
    209e:	00 83       	st	Z, r16
    20a0:	00 91 f3 01 	lds	r16, 0x01F3	;  0x8001f3
    20a4:	10 93 f2 01 	sts	0x01F2, r17	;  0x8001f2
    20a8:	02 30       	cpi	r16, 0x02	; 2
    20aa:	09 f4       	brne	.+2      	;  0x20ae
    20ac:	95 c0       	rjmp	.+298    	;  0x21d8
    20ae:	04 30       	cpi	r16, 0x04	; 4
    20b0:	09 f4       	brne	.+2      	;  0x20b4
    20b2:	92 c0       	rjmp	.+292    	;  0x21d8
    20b4:	06 30       	cpi	r16, 0x06	; 6
    20b6:	09 f4       	brne	.+2      	;  0x20ba
    20b8:	8f c0       	rjmp	.+286    	;  0x21d8
    20ba:	08 30       	cpi	r16, 0x08	; 8
    20bc:	09 f4       	brne	.+2      	;  0x20c0
    20be:	8c c0       	rjmp	.+280    	;  0x21d8
    20c0:	00 91 cf 01 	lds	r16, 0x01CF	;  0x8001cf
    20c4:	01 32       	cpi	r16, 0x21	; 33
    20c6:	08 f4       	brcc	.+2      	;  0x20ca
    20c8:	87 c0       	rjmp	.+270    	;  0x21d8
    20ca:	00 e0       	ldi	r16, 0x00	; 0
    20cc:	00 93 cf 01 	sts	0x01CF, r16	;  0x8001cf
    20d0:	e5 ef       	ldi	r30, 0xF5	; 245
    20d2:	f1 e0       	ldi	r31, 0x01	; 1
    20d4:	00 81       	ld	r16, Z
    20d6:	07 fd       	sbrc	r16, 7
    20d8:	0b c0       	rjmp	.+22     	;  0x20f0
    20da:	00 68       	ori	r16, 0x80	; 128
    20dc:	00 83       	st	Z, r16
    20de:	00 91 f4 01 	lds	r16, 0x01F4	;  0x8001f4
    20e2:	00 fd       	sbrc	r16, 0
    20e4:	05 c0       	rjmp	.+10     	;  0x20f0
    20e6:	20 e0       	ldi	r18, 0x00	; 0
    20e8:	10 e0       	ldi	r17, 0x00	; 0
    20ea:	0f e0       	ldi	r16, 0x0F	; 15
    20ec:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    20f0:	00 91 f3 01 	lds	r16, 0x01F3	;  0x8001f3
    20f4:	00 23       	and	r16, r16
    20f6:	41 f4       	brne	.+16     	;  0x2108
    20f8:	e4 ef       	ldi	r30, 0xF4	; 244
    20fa:	f1 e0       	ldi	r31, 0x01	; 1
    20fc:	00 81       	ld	r16, Z
    20fe:	07 fd       	sbrc	r16, 7
    2100:	6b c0       	rjmp	.+214    	;  0x21d8
    2102:	04 68       	ori	r16, 0x84	; 132
    2104:	00 83       	st	Z, r16
    2106:	68 c0       	rjmp	.+208    	;  0x21d8
    2108:	01 30       	cpi	r16, 0x01	; 1
    210a:	c1 f4       	brne	.+48     	;  0x213c
    210c:	00 e0       	ldi	r16, 0x00	; 0
    210e:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    2112:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    2116:	06 ff       	sbrs	r16, 6
    2118:	0a c0       	rjmp	.+20     	;  0x212e
    211a:	e5 ef       	ldi	r30, 0xF5	; 245
    211c:	f1 e0       	ldi	r31, 0x01	; 1
    211e:	00 81       	ld	r16, Z
    2120:	00 64       	ori	r16, 0x40	; 64
    2122:	00 83       	st	Z, r16
    2124:	ea eb       	ldi	r30, 0xBA	; 186
    2126:	f0 e0       	ldi	r31, 0x00	; 0
    2128:	00 81       	ld	r16, Z
    212a:	0f 7b       	andi	r16, 0xBF	; 191
    212c:	00 83       	st	Z, r16
    212e:	e4 ef       	ldi	r30, 0xF4	; 244
    2130:	f1 e0       	ldi	r31, 0x01	; 1
    2132:	00 81       	ld	r16, Z
    2134:	05 fd       	sbrc	r16, 5
    2136:	50 c0       	rjmp	.+160    	;  0x21d8
    2138:	01 62       	ori	r16, 0x21	; 33
    213a:	e4 cf       	rjmp	.-56     	;  0x2104
    213c:	07 30       	cpi	r16, 0x07	; 7
    213e:	89 f4       	brne	.+34     	;  0x2162
    2140:	00 e0       	ldi	r16, 0x00	; 0
    2142:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    2146:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
    214a:	00 fd       	sbrc	r16, 0
    214c:	45 c0       	rjmp	.+138    	;  0x21d8
    214e:	e4 ef       	ldi	r30, 0xF4	; 244
    2150:	f1 e0       	ldi	r31, 0x01	; 1
    2152:	00 81       	ld	r16, Z
    2154:	08 60       	ori	r16, 0x08	; 8
    2156:	00 83       	st	Z, r16
    2158:	e5 ef       	ldi	r30, 0xF5	; 245
    215a:	f1 e0       	ldi	r31, 0x01	; 1
    215c:	00 81       	ld	r16, Z
    215e:	01 60       	ori	r16, 0x01	; 1
    2160:	d1 cf       	rjmp	.-94     	;  0x2104
    2162:	05 30       	cpi	r16, 0x05	; 5
    2164:	51 f4       	brne	.+20     	;  0x217a
    2166:	00 e0       	ldi	r16, 0x00	; 0
    2168:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    216c:	ef eb       	ldi	r30, 0xBF	; 191
    216e:	f0 e0       	ldi	r31, 0x00	; 0
    2170:	00 81       	ld	r16, Z
    2172:	06 fd       	sbrc	r16, 6
    2174:	31 c0       	rjmp	.+98     	;  0x21d8
    2176:	00 66       	ori	r16, 0x60	; 96
    2178:	c5 cf       	rjmp	.-118    	;  0x2104
    217a:	03 30       	cpi	r16, 0x03	; 3
    217c:	a9 f4       	brne	.+42     	;  0x21a8
    217e:	00 e0       	ldi	r16, 0x00	; 0
    2180:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    2184:	00 91 cc 00 	lds	r16, 0x00CC	;  0x8000cc
    2188:	00 23       	and	r16, r16
    218a:	11 f4       	brne	.+4      	;  0x2190
    218c:	01 e0       	ldi	r16, 0x01	; 1
    218e:	01 c0       	rjmp	.+2      	;  0x2192
    2190:	00 e0       	ldi	r16, 0x00	; 0
    2192:	00 93 cc 00 	sts	0x00CC, r16	;  0x8000cc
    2196:	e1 e2       	ldi	r30, 0x21	; 33
    2198:	f2 e0       	ldi	r31, 0x02	; 2
    219a:	00 81       	ld	r16, Z
    219c:	00 62       	ori	r16, 0x20	; 32
    219e:	00 83       	st	Z, r16
    21a0:	20 91 cc 00 	lds	r18, 0x00CC	;  0x8000cc
    21a4:	09 e1       	ldi	r16, 0x19	; 25
    21a6:	15 c0       	rjmp	.+42     	;  0x21d2
    21a8:	09 30       	cpi	r16, 0x09	; 9
    21aa:	b1 f4       	brne	.+44     	;  0x21d8
    21ac:	00 e0       	ldi	r16, 0x00	; 0
    21ae:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    21b2:	e0 ec       	ldi	r30, 0xC0	; 192
    21b4:	f0 e0       	ldi	r31, 0x00	; 0
    21b6:	00 81       	ld	r16, Z
    21b8:	01 fb       	bst	r16, 1
    21ba:	00 e0       	ldi	r16, 0x00	; 0
    21bc:	00 f9       	bld	r16, 0
    21be:	00 95       	com	r16
    21c0:	00 fb       	bst	r16, 0
    21c2:	00 81       	ld	r16, Z
    21c4:	01 f9       	bld	r16, 1
    21c6:	00 83       	st	Z, r16
    21c8:	01 60       	ori	r16, 0x01	; 1
    21ca:	00 83       	st	Z, r16
    21cc:	20 e0       	ldi	r18, 0x00	; 0
    21ce:	20 f9       	bld	r18, 0
    21d0:	0b e4       	ldi	r16, 0x4B	; 75
    21d2:	10 e0       	ldi	r17, 0x00	; 0
    21d4:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    21d8:	00 91 f4 01 	lds	r16, 0x01F4	;  0x8001f4
    21dc:	03 ff       	sbrs	r16, 3
    21de:	68 c0       	rjmp	.+208    	;  0x22b0
    21e0:	00 e0       	ldi	r16, 0x00	; 0
    21e2:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    21e6:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    21ea:	00 fd       	sbrc	r16, 0
    21ec:	34 c0       	rjmp	.+104    	;  0x2256
    21ee:	20 e0       	ldi	r18, 0x00	; 0
    21f0:	10 e0       	ldi	r17, 0x00	; 0
    21f2:	0f e0       	ldi	r16, 0x0F	; 15
    21f4:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    21f8:	e4 ef       	ldi	r30, 0xF4	; 244
    21fa:	f1 e0       	ldi	r31, 0x01	; 1
    21fc:	00 81       	ld	r16, Z
    21fe:	07 7f       	andi	r16, 0xF7	; 247
    2200:	00 83       	st	Z, r16
    2202:	e1 e2       	ldi	r30, 0x21	; 33
    2204:	f2 e0       	ldi	r31, 0x02	; 2
    2206:	00 81       	ld	r16, Z
    2208:	00 61       	ori	r16, 0x10	; 16
    220a:	00 83       	st	Z, r16
    220c:	ec eb       	ldi	r30, 0xBC	; 188
    220e:	f1 e0       	ldi	r31, 0x01	; 1
    2210:	00 81       	ld	r16, Z
    2212:	00 ff       	sbrs	r16, 0
    2214:	08 c0       	rjmp	.+16     	;  0x2226
    2216:	00 81       	ld	r16, Z
    2218:	0e 7f       	andi	r16, 0xFE	; 254
    221a:	00 83       	st	Z, r16
    221c:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    2220:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    2224:	11 c0       	rjmp	.+34     	;  0x2248
    2226:	00 91 c1 00 	lds	r16, 0x00C1	;  0x8000c1
    222a:	03 30       	cpi	r16, 0x03	; 3
    222c:	20 f0       	brcs	.+8      	;  0x2236
    222e:	00 e0       	ldi	r16, 0x00	; 0
    2230:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    2234:	05 c0       	rjmp	.+10     	;  0x2240
    2236:	e1 ec       	ldi	r30, 0xC1	; 193
    2238:	f0 e0       	ldi	r31, 0x00	; 0
    223a:	00 81       	ld	r16, Z
    223c:	03 95       	inc	r16
    223e:	00 83       	st	Z, r16
    2240:	00 91 c1 00 	lds	r16, 0x00C1	;  0x8000c1
    2244:	00 93 c2 00 	sts	0x00C2, r16	;  0x8000c2
    2248:	20 91 c2 00 	lds	r18, 0x00C2	;  0x8000c2
    224c:	05 e0       	ldi	r16, 0x05	; 5
    224e:	10 e0       	ldi	r17, 0x00	; 0
    2250:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    2254:	2d c0       	rjmp	.+90     	;  0x22b0
    2256:	e4 ef       	ldi	r30, 0xF4	; 244
    2258:	f1 e0       	ldi	r31, 0x01	; 1
    225a:	00 81       	ld	r16, Z
    225c:	07 7f       	andi	r16, 0xF7	; 247
    225e:	00 83       	st	Z, r16
    2260:	e1 e2       	ldi	r30, 0x21	; 33
    2262:	f2 e0       	ldi	r31, 0x02	; 2
    2264:	00 81       	ld	r16, Z
    2266:	00 61       	ori	r16, 0x10	; 16
    2268:	00 83       	st	Z, r16
    226a:	0e e1       	ldi	r16, 0x1E	; 30
    226c:	00 93 cf 00 	sts	0x00CF, r16	;  0x8000cf
    2270:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    2274:	04 30       	cpi	r16, 0x04	; 4
    2276:	79 f4       	brne	.+30     	;  0x2296
    2278:	e1 ed       	ldi	r30, 0xD1	; 209
    227a:	f0 e0       	ldi	r31, 0x00	; 0
    227c:	00 81       	ld	r16, Z
    227e:	01 fb       	bst	r16, 1
    2280:	00 e0       	ldi	r16, 0x00	; 0
    2282:	00 f9       	bld	r16, 0
    2284:	00 95       	com	r16
    2286:	00 fb       	bst	r16, 0
    2288:	00 81       	ld	r16, Z
    228a:	01 f9       	bld	r16, 1
    228c:	00 83       	st	Z, r16
    228e:	02 e0       	ldi	r16, 0x02	; 2
    2290:	00 93 04 02 	sts	0x0204, r16	;  0x800204
    2294:	0d c0       	rjmp	.+26     	;  0x22b0
    2296:	60 f4       	brcc	.+24     	;  0x22b0
    2298:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    229c:	04 fd       	sbrc	r16, 4
    229e:	08 c0       	rjmp	.+16     	;  0x22b0
    22a0:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    22a4:	01 30       	cpi	r16, 0x01	; 1
    22a6:	21 f0       	breq	.+8      	;  0x22b0
    22a8:	e0 ed       	ldi	r30, 0xD0	; 208
    22aa:	f0 e0       	ldi	r31, 0x00	; 0
    22ac:	03 95       	inc	r16
    22ae:	00 83       	st	Z, r16
    22b0:	00 91 f4 01 	lds	r16, 0x01F4	;  0x8001f4
    22b4:	04 ff       	sbrs	r16, 4
    22b6:	80 c0       	rjmp	.+256    	;  0x23b8
    22b8:	00 e0       	ldi	r16, 0x00	; 0
    22ba:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    22be:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    22c2:	e4 ef       	ldi	r30, 0xF4	; 244
    22c4:	f1 e0       	ldi	r31, 0x01	; 1
    22c6:	00 fd       	sbrc	r16, 0
    22c8:	2c c0       	rjmp	.+88     	;  0x2322
    22ca:	00 81       	ld	r16, Z
    22cc:	0f 7e       	andi	r16, 0xEF	; 239
    22ce:	00 83       	st	Z, r16
    22d0:	e1 e2       	ldi	r30, 0x21	; 33
    22d2:	f2 e0       	ldi	r31, 0x02	; 2
    22d4:	00 81       	ld	r16, Z
    22d6:	00 68       	ori	r16, 0x80	; 128
    22d8:	00 83       	st	Z, r16
    22da:	ec eb       	ldi	r30, 0xBC	; 188
    22dc:	f1 e0       	ldi	r31, 0x01	; 1
    22de:	00 81       	ld	r16, Z
    22e0:	05 ff       	sbrs	r16, 5
    22e2:	07 c0       	rjmp	.+14     	;  0x22f2
    22e4:	0f 7d       	andi	r16, 0xDF	; 223
    22e6:	00 83       	st	Z, r16
    22e8:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    22ec:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    22f0:	11 c0       	rjmp	.+34     	;  0x2314
    22f2:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    22f6:	03 30       	cpi	r16, 0x03	; 3
    22f8:	20 f0       	brcs	.+8      	;  0x2302
    22fa:	00 e0       	ldi	r16, 0x00	; 0
    22fc:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    2300:	05 c0       	rjmp	.+10     	;  0x230c
    2302:	e4 ec       	ldi	r30, 0xC4	; 196
    2304:	f0 e0       	ldi	r31, 0x00	; 0
    2306:	00 81       	ld	r16, Z
    2308:	03 95       	inc	r16
    230a:	00 83       	st	Z, r16
    230c:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    2310:	00 93 c3 00 	sts	0x00C3, r16	;  0x8000c3
    2314:	20 91 c3 00 	lds	r18, 0x00C3	;  0x8000c3
    2318:	01 e4       	ldi	r16, 0x41	; 65
    231a:	10 e0       	ldi	r17, 0x00	; 0
    231c:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    2320:	4b c0       	rjmp	.+150    	;  0x23b8
    2322:	00 81       	ld	r16, Z
    2324:	0f 7e       	andi	r16, 0xEF	; 239
    2326:	00 83       	st	Z, r16
    2328:	e1 e2       	ldi	r30, 0x21	; 33
    232a:	f2 e0       	ldi	r31, 0x02	; 2
    232c:	00 81       	ld	r16, Z
    232e:	00 68       	ori	r16, 0x80	; 128
    2330:	00 83       	st	Z, r16
    2332:	0e e1       	ldi	r16, 0x1E	; 30
    2334:	00 93 cf 00 	sts	0x00CF, r16	;  0x8000cf
    2338:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    233c:	04 30       	cpi	r16, 0x04	; 4
    233e:	79 f5       	brne	.+94     	;  0x239e
    2340:	e1 ed       	ldi	r30, 0xD1	; 209
    2342:	f0 e0       	ldi	r31, 0x00	; 0
    2344:	00 81       	ld	r16, Z
    2346:	05 fb       	bst	r16, 5
    2348:	00 e0       	ldi	r16, 0x00	; 0
    234a:	00 f9       	bld	r16, 0
    234c:	00 95       	com	r16
    234e:	00 fb       	bst	r16, 0
    2350:	00 81       	ld	r16, Z
    2352:	05 f9       	bld	r16, 5
    2354:	00 83       	st	Z, r16
    2356:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    235a:	03 ff       	sbrs	r16, 3
    235c:	03 c0       	rjmp	.+6      	;  0x2364
    235e:	00 81       	ld	r16, Z
    2360:	0f 7e       	andi	r16, 0xEF	; 239
    2362:	08 c0       	rjmp	.+16     	;  0x2374
    2364:	00 81       	ld	r16, Z
    2366:	04 fb       	bst	r16, 4
    2368:	00 e0       	ldi	r16, 0x00	; 0
    236a:	00 f9       	bld	r16, 0
    236c:	00 95       	com	r16
    236e:	00 fb       	bst	r16, 0
    2370:	00 81       	ld	r16, Z
    2372:	04 f9       	bld	r16, 4
    2374:	00 83       	st	Z, r16
    2376:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    237a:	04 ff       	sbrs	r16, 4
    237c:	03 c0       	rjmp	.+6      	;  0x2384
    237e:	00 81       	ld	r16, Z
    2380:	0b 7f       	andi	r16, 0xFB	; 251
    2382:	08 c0       	rjmp	.+16     	;  0x2394
    2384:	00 81       	ld	r16, Z
    2386:	02 fb       	bst	r16, 2
    2388:	00 e0       	ldi	r16, 0x00	; 0
    238a:	00 f9       	bld	r16, 0
    238c:	00 95       	com	r16
    238e:	00 fb       	bst	r16, 0
    2390:	00 81       	ld	r16, Z
    2392:	02 f9       	bld	r16, 2
    2394:	00 83       	st	Z, r16
    2396:	03 e0       	ldi	r16, 0x03	; 3
    2398:	00 93 04 02 	sts	0x0204, r16	;  0x800204
    239c:	0d c0       	rjmp	.+26     	;  0x23b8
    239e:	60 f4       	brcc	.+24     	;  0x23b8
    23a0:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    23a4:	04 fd       	sbrc	r16, 4
    23a6:	08 c0       	rjmp	.+16     	;  0x23b8
    23a8:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    23ac:	01 30       	cpi	r16, 0x01	; 1
    23ae:	21 f0       	breq	.+8      	;  0x23b8
    23b0:	e0 ed       	ldi	r30, 0xD0	; 208
    23b2:	f0 e0       	ldi	r31, 0x00	; 0
    23b4:	03 95       	inc	r16
    23b6:	00 83       	st	Z, r16
    23b8:	e4 ef       	ldi	r30, 0xF4	; 244
    23ba:	f1 e0       	ldi	r31, 0x01	; 1
    23bc:	00 81       	ld	r16, Z
    23be:	02 ff       	sbrs	r16, 2
    23c0:	54 c0       	rjmp	.+168    	;  0x246a
    23c2:	00 e0       	ldi	r16, 0x00	; 0
    23c4:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    23c8:	00 81       	ld	r16, Z
    23ca:	0b 7f       	andi	r16, 0xFB	; 251
    23cc:	00 83       	st	Z, r16
    23ce:	00 e0       	ldi	r16, 0x00	; 0
    23d0:	10 e0       	ldi	r17, 0x00	; 0
    23d2:	e3 ec       	ldi	r30, 0xC3	; 195
    23d4:	f1 e0       	ldi	r31, 0x01	; 1
    23d6:	00 83       	st	Z, r16
    23d8:	01 83       	std	Z+1, r16	; 0x01
    23da:	ef eb       	ldi	r30, 0xBF	; 191
    23dc:	f0 e0       	ldi	r31, 0x00	; 0
    23de:	00 81       	ld	r16, Z
    23e0:	00 ff       	sbrs	r16, 0
    23e2:	1e c0       	rjmp	.+60     	;  0x2420
    23e4:	0e e1       	ldi	r16, 0x1E	; 30
    23e6:	00 93 cf 00 	sts	0x00CF, r16	;  0x8000cf
    23ea:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    23ee:	04 30       	cpi	r16, 0x04	; 4
    23f0:	69 f4       	brne	.+26     	;  0x240c
    23f2:	e1 ed       	ldi	r30, 0xD1	; 209
    23f4:	f0 e0       	ldi	r31, 0x00	; 0
    23f6:	00 81       	ld	r16, Z
    23f8:	01 70       	andi	r16, 0x01	; 1
    23fa:	00 95       	com	r16
    23fc:	00 fb       	bst	r16, 0
    23fe:	00 81       	ld	r16, Z
    2400:	00 f9       	bld	r16, 0
    2402:	00 83       	st	Z, r16
    2404:	05 e0       	ldi	r16, 0x05	; 5
    2406:	00 93 04 02 	sts	0x0204, r16	;  0x800204
    240a:	2f c0       	rjmp	.+94     	;  0x246a
    240c:	70 f5       	brcc	.+92     	;  0x246a
    240e:	00 81       	ld	r16, Z
    2410:	04 fd       	sbrc	r16, 4
    2412:	2b c0       	rjmp	.+86     	;  0x246a
    2414:	e0 ed       	ldi	r30, 0xD0	; 208
    2416:	f0 e0       	ldi	r31, 0x00	; 0
    2418:	00 81       	ld	r16, Z
    241a:	03 95       	inc	r16
    241c:	00 83       	st	Z, r16
    241e:	25 c0       	rjmp	.+74     	;  0x246a
    2420:	ec eb       	ldi	r30, 0xBC	; 188
    2422:	f1 e0       	ldi	r31, 0x01	; 1
    2424:	00 81       	ld	r16, Z
    2426:	05 fb       	bst	r16, 5
    2428:	00 e0       	ldi	r16, 0x00	; 0
    242a:	00 f9       	bld	r16, 0
    242c:	00 95       	com	r16
    242e:	00 fb       	bst	r16, 0
    2430:	00 81       	ld	r16, Z
    2432:	05 f9       	bld	r16, 5
    2434:	00 83       	st	Z, r16
    2436:	05 fd       	sbrc	r16, 5
    2438:	08 c0       	rjmp	.+16     	;  0x244a
    243a:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    243e:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    2442:	10 93 ea 01 	sts	0x01EA, r17	;  0x8001ea
    2446:	10 93 ec 01 	sts	0x01EC, r17	;  0x8001ec
    244a:	00 81       	ld	r16, Z
    244c:	05 ff       	sbrs	r16, 5
    244e:	0d c0       	rjmp	.+26     	;  0x246a
    2450:	00 91 c4 00 	lds	r16, 0x00C4	;  0x8000c4
    2454:	00 93 c3 00 	sts	0x00C3, r16	;  0x8000c3
    2458:	04 e0       	ldi	r16, 0x04	; 4
    245a:	00 93 c4 00 	sts	0x00C4, r16	;  0x8000c4
    245e:	08 e7       	ldi	r16, 0x78	; 120
    2460:	00 93 ea 01 	sts	0x01EA, r16	;  0x8001ea
    2464:	05 e0       	ldi	r16, 0x05	; 5
    2466:	00 93 ec 01 	sts	0x01EC, r16	;  0x8001ec
    246a:	e4 ef       	ldi	r30, 0xF4	; 244
    246c:	f1 e0       	ldi	r31, 0x01	; 1
    246e:	00 81       	ld	r16, Z
    2470:	01 ff       	sbrs	r16, 1
    2472:	57 c0       	rjmp	.+174    	;  0x2522
    2474:	00 e0       	ldi	r16, 0x00	; 0
    2476:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    247a:	00 81       	ld	r16, Z
    247c:	0d 7f       	andi	r16, 0xFD	; 253
    247e:	00 83       	st	Z, r16
    2480:	00 e0       	ldi	r16, 0x00	; 0
    2482:	10 e0       	ldi	r17, 0x00	; 0
    2484:	e3 ec       	ldi	r30, 0xC3	; 195
    2486:	f1 e0       	ldi	r31, 0x01	; 1
    2488:	00 83       	st	Z, r16
    248a:	01 83       	std	Z+1, r16	; 0x01
    248c:	ef eb       	ldi	r30, 0xBF	; 191
    248e:	f0 e0       	ldi	r31, 0x00	; 0
    2490:	00 81       	ld	r16, Z
    2492:	00 ff       	sbrs	r16, 0
    2494:	23 c0       	rjmp	.+70     	;  0x24dc
    2496:	0e e1       	ldi	r16, 0x1E	; 30
    2498:	00 93 cf 00 	sts	0x00CF, r16	;  0x8000cf
    249c:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    24a0:	04 30       	cpi	r16, 0x04	; 4
    24a2:	79 f4       	brne	.+30     	;  0x24c2
    24a4:	e1 ed       	ldi	r30, 0xD1	; 209
    24a6:	f0 e0       	ldi	r31, 0x00	; 0
    24a8:	00 81       	ld	r16, Z
    24aa:	03 fb       	bst	r16, 3
    24ac:	00 e0       	ldi	r16, 0x00	; 0
    24ae:	00 f9       	bld	r16, 0
    24b0:	00 95       	com	r16
    24b2:	00 fb       	bst	r16, 0
    24b4:	00 81       	ld	r16, Z
    24b6:	03 f9       	bld	r16, 3
    24b8:	00 83       	st	Z, r16
    24ba:	04 e0       	ldi	r16, 0x04	; 4
    24bc:	00 93 04 02 	sts	0x0204, r16	;  0x800204
    24c0:	30 c0       	rjmp	.+96     	;  0x2522
    24c2:	78 f5       	brcc	.+94     	;  0x2522
    24c4:	00 81       	ld	r16, Z
    24c6:	04 fd       	sbrc	r16, 4
    24c8:	2c c0       	rjmp	.+88     	;  0x2522
    24ca:	00 91 d0 00 	lds	r16, 0x00D0	;  0x8000d0
    24ce:	01 30       	cpi	r16, 0x01	; 1
    24d0:	41 f1       	breq	.+80     	;  0x2522
    24d2:	e0 ed       	ldi	r30, 0xD0	; 208
    24d4:	f0 e0       	ldi	r31, 0x00	; 0
    24d6:	03 95       	inc	r16
    24d8:	00 83       	st	Z, r16
    24da:	23 c0       	rjmp	.+70     	;  0x2522
    24dc:	ec eb       	ldi	r30, 0xBC	; 188
    24de:	f1 e0       	ldi	r31, 0x01	; 1
    24e0:	00 81       	ld	r16, Z
    24e2:	01 70       	andi	r16, 0x01	; 1
    24e4:	00 95       	com	r16
    24e6:	00 fb       	bst	r16, 0
    24e8:	00 81       	ld	r16, Z
    24ea:	00 f9       	bld	r16, 0
    24ec:	00 83       	st	Z, r16
    24ee:	00 fd       	sbrc	r16, 0
    24f0:	08 c0       	rjmp	.+16     	;  0x2502
    24f2:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    24f6:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    24fa:	10 93 e8 01 	sts	0x01E8, r17	;  0x8001e8
    24fe:	10 93 e9 01 	sts	0x01E9, r17	;  0x8001e9
    2502:	00 81       	ld	r16, Z
    2504:	00 ff       	sbrs	r16, 0
    2506:	0d c0       	rjmp	.+26     	;  0x2522
    2508:	00 91 c1 00 	lds	r16, 0x00C1	;  0x8000c1
    250c:	00 93 c2 00 	sts	0x00C2, r16	;  0x8000c2
    2510:	04 e0       	ldi	r16, 0x04	; 4
    2512:	00 93 c1 00 	sts	0x00C1, r16	;  0x8000c1
    2516:	00 ef       	ldi	r16, 0xF0	; 240
    2518:	00 93 e8 01 	sts	0x01E8, r16	;  0x8001e8
    251c:	0c e3       	ldi	r16, 0x3C	; 60
    251e:	00 93 e9 01 	sts	0x01E9, r16	;  0x8001e9
    2522:	e4 ef       	ldi	r30, 0xF4	; 244
    2524:	f1 e0       	ldi	r31, 0x01	; 1
    2526:	00 81       	ld	r16, Z
    2528:	00 ff       	sbrs	r16, 0
    252a:	3f c0       	rjmp	.+126    	;  0x25aa
    252c:	02 e0       	ldi	r16, 0x02	; 2
    252e:	00 93 ce 00 	sts	0x00CE, r16	;  0x8000ce
    2532:	00 e0       	ldi	r16, 0x00	; 0
    2534:	00 93 c2 01 	sts	0x01C2, r16	;  0x8001c2
    2538:	00 81       	ld	r16, Z
    253a:	0e 7f       	andi	r16, 0xFE	; 254
    253c:	00 83       	st	Z, r16
    253e:	e1 e2       	ldi	r30, 0x21	; 33
    2540:	f2 e0       	ldi	r31, 0x02	; 2
    2542:	00 81       	ld	r16, Z
    2544:	04 60       	ori	r16, 0x04	; 4
    2546:	00 83       	st	Z, r16
    2548:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    254c:	00 ff       	sbrs	r16, 0
    254e:	04 c0       	rjmp	.+8      	;  0x2558
    2550:	00 00       	nop
    2552:	00 00       	nop
    2554:	00 00       	nop
    2556:	20 c0       	rjmp	.+64     	;  0x2598
    2558:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    255c:	ed eb       	ldi	r30, 0xBD	; 189
    255e:	f0 e0       	ldi	r31, 0x00	; 0
    2560:	00 fd       	sbrc	r16, 0
    2562:	11 c0       	rjmp	.+34     	;  0x2586
    2564:	00 81       	ld	r16, Z
    2566:	01 fb       	bst	r16, 1
    2568:	00 e0       	ldi	r16, 0x00	; 0
    256a:	00 f9       	bld	r16, 0
    256c:	00 95       	com	r16
    256e:	00 fb       	bst	r16, 0
    2570:	00 81       	ld	r16, Z
    2572:	01 f9       	bld	r16, 1
    2574:	00 83       	st	Z, r16
    2576:	00 e0       	ldi	r16, 0x00	; 0
    2578:	e4 ea       	ldi	r30, 0xA4	; 164
    257a:	f0 e0       	ldi	r31, 0x00	; 0
    257c:	00 83       	st	Z, r16
    257e:	01 83       	std	Z+1, r16	; 0x01
    2580:	02 83       	std	Z+2, r16	; 0x02
    2582:	03 83       	std	Z+3, r16	; 0x03
    2584:	09 c0       	rjmp	.+18     	;  0x2598
    2586:	00 81       	ld	r16, Z
    2588:	01 fb       	bst	r16, 1
    258a:	00 e0       	ldi	r16, 0x00	; 0
    258c:	00 f9       	bld	r16, 0
    258e:	00 95       	com	r16
    2590:	00 fb       	bst	r16, 0
    2592:	00 81       	ld	r16, Z
    2594:	01 f9       	bld	r16, 1
    2596:	00 83       	st	Z, r16
    2598:	20 91 bd 00 	lds	r18, 0x00BD	;  0x8000bd
    259c:	21 fb       	bst	r18, 1
    259e:	20 e0       	ldi	r18, 0x00	; 0
    25a0:	20 f9       	bld	r18, 0
    25a2:	07 e3       	ldi	r16, 0x37	; 55
    25a4:	10 e0       	ldi	r17, 0x00	; 0
    25a6:	0e 94 e6 16 	call	0x2dcc	;  0x2dcc
    25aa:	ef eb       	ldi	r30, 0xBF	; 191
    25ac:	f0 e0       	ldi	r31, 0x00	; 0
    25ae:	00 81       	ld	r16, Z
    25b0:	02 72       	andi	r16, 0x22	; 34
    25b2:	00 32       	cpi	r16, 0x20	; 32
    25b4:	b1 f4       	brne	.+44     	;  0x25e2
    25b6:	02 e0       	ldi	r16, 0x02	; 2
    25b8:	00 93 ce 00 	sts	0x00CE, r16	;  0x8000ce
    25bc:	00 81       	ld	r16, Z
    25be:	0f 7d       	andi	r16, 0xDF	; 223
    25c0:	00 83       	st	Z, r16
    25c2:	0a 61       	ori	r16, 0x1A	; 26
    25c4:	00 83       	st	Z, r16
    25c6:	ed eb       	ldi	r30, 0xBD	; 189
    25c8:	f0 e0       	ldi	r31, 0x00	; 0
    25ca:	00 81       	ld	r16, Z
    25cc:	0d 7f       	andi	r16, 0xFD	; 253
    25ce:	00 83       	st	Z, r16
    25d0:	00 e0       	ldi	r16, 0x00	; 0
    25d2:	00 93 1b 02 	sts	0x021B, r16	;  0x80021b
    25d6:	00 93 1c 02 	sts	0x021C, r16	;  0x80021c
    25da:	00 93 1d 02 	sts	0x021D, r16	;  0x80021d
    25de:	00 93 1e 02 	sts	0x021E, r16	;  0x80021e
    25e2:	e0 ec       	ldi	r30, 0xC0	; 192
    25e4:	f0 e0       	ldi	r31, 0x00	; 0
    25e6:	00 81       	ld	r16, Z
    25e8:	01 ff       	sbrs	r16, 1
    25ea:	02 c0       	rjmp	.+4      	;  0x25f0
    25ec:	04 60       	ori	r16, 0x04	; 4
    25ee:	01 c0       	rjmp	.+2      	;  0x25f2
    25f0:	0b 7f       	andi	r16, 0xFB	; 251
    25f2:	00 83       	st	Z, r16
    25f4:	00 91 cc 00 	lds	r16, 0x00CC	;  0x8000cc
    25f8:	00 23       	and	r16, r16
    25fa:	ed eb       	ldi	r30, 0xBD	; 189
    25fc:	f0 e0       	ldi	r31, 0x00	; 0
    25fe:	00 81       	ld	r16, Z
    2600:	11 f0       	breq	.+4      	;  0x2606
    2602:	01 60       	ori	r16, 0x01	; 1
    2604:	01 c0       	rjmp	.+2      	;  0x2608
    2606:	0e 7f       	andi	r16, 0xFE	; 254
    2608:	00 83       	st	Z, r16
    260a:	08 95       	ret
    260c:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2610:	00 fd       	sbrc	r16, 0
    2612:	97 c2       	rjmp	.+1326   	;  0x2b42
    2614:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    2618:	03 ff       	sbrs	r16, 3
    261a:	5e c0       	rjmp	.+188    	;  0x26d8
    261c:	0e ef       	ldi	r16, 0xFE	; 254
    261e:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
    2622:	0f ef       	ldi	r16, 0xFF	; 255
    2624:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
    2628:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
    262c:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
    2630:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
    2634:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
    2638:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
    263c:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
    2640:	00 91 1f 02 	lds	r16, 0x021F	;  0x80021f
    2644:	01 30       	cpi	r16, 0x01	; 1
    2646:	09 f0       	breq	.+2      	;  0x264a
    2648:	43 c0       	rjmp	.+134    	;  0x26d0
    264a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    264e:	03 ff       	sbrs	r16, 3
    2650:	04 c0       	rjmp	.+8      	;  0x265a
    2652:	e7 ed       	ldi	r30, 0xD7	; 215
    2654:	f0 e0       	ldi	r31, 0x00	; 0
    2656:	0e e1       	ldi	r16, 0x1E	; 30
    2658:	00 83       	st	Z, r16
    265a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    265e:	02 ff       	sbrs	r16, 2
    2660:	04 c0       	rjmp	.+8      	;  0x266a
    2662:	e8 ed       	ldi	r30, 0xD8	; 216
    2664:	f0 e0       	ldi	r31, 0x00	; 0
    2666:	0f e1       	ldi	r16, 0x1F	; 31
    2668:	00 83       	st	Z, r16
    266a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    266e:	00 ff       	sbrs	r16, 0
    2670:	04 c0       	rjmp	.+8      	;  0x267a
    2672:	ee ed       	ldi	r30, 0xDE	; 222
    2674:	f0 e0       	ldi	r31, 0x00	; 0
    2676:	0f e1       	ldi	r16, 0x1F	; 31
    2678:	00 83       	st	Z, r16
    267a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    267e:	04 ff       	sbrs	r16, 4
    2680:	04 c0       	rjmp	.+8      	;  0x268a
    2682:	ed ed       	ldi	r30, 0xDD	; 221
    2684:	f0 e0       	ldi	r31, 0x00	; 0
    2686:	0f e1       	ldi	r16, 0x1F	; 31
    2688:	00 83       	st	Z, r16
    268a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    268e:	07 ff       	sbrs	r16, 7
    2690:	04 c0       	rjmp	.+8      	;  0x269a
    2692:	ec ed       	ldi	r30, 0xDC	; 220
    2694:	f0 e0       	ldi	r31, 0x00	; 0
    2696:	0f e1       	ldi	r16, 0x1F	; 31
    2698:	00 83       	st	Z, r16
    269a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    269e:	06 fd       	sbrc	r16, 6
    26a0:	04 c0       	rjmp	.+8      	;  0x26aa
    26a2:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    26a6:	06 ff       	sbrs	r16, 6
    26a8:	05 c0       	rjmp	.+10     	;  0x26b4
    26aa:	e7 ed       	ldi	r30, 0xD7	; 215
    26ac:	f0 e0       	ldi	r31, 0x00	; 0
    26ae:	00 81       	ld	r16, Z
    26b0:	0d 7f       	andi	r16, 0xFD	; 253
    26b2:	04 c0       	rjmp	.+8      	;  0x26bc
    26b4:	e7 ed       	ldi	r30, 0xD7	; 215
    26b6:	f0 e0       	ldi	r31, 0x00	; 0
    26b8:	00 81       	ld	r16, Z
    26ba:	02 60       	ori	r16, 0x02	; 2
    26bc:	00 83       	st	Z, r16
    26be:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    26c2:	00 23       	and	r16, r16
    26c4:	00 81       	ld	r16, Z
    26c6:	11 f0       	breq	.+4      	;  0x26cc
    26c8:	0d 7f       	andi	r16, 0xFD	; 253
    26ca:	3a c2       	rjmp	.+1140   	;  0x2b40
    26cc:	02 60       	ori	r16, 0x02	; 2
    26ce:	38 c2       	rjmp	.+1136   	;  0x2b40
    26d0:	00 23       	and	r16, r16
    26d2:	09 f0       	breq	.+2      	;  0x26d6
    26d4:	36 c2       	rjmp	.+1132   	;  0x2b42
    26d6:	35 c2       	rjmp	.+1130   	;  0x2b42
    26d8:	0f e1       	ldi	r16, 0x1F	; 31
    26da:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
    26de:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
    26e2:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
    26e6:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
    26ea:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
    26ee:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
    26f2:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
    26f6:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
    26fa:	e9 ed       	ldi	r30, 0xD9	; 217
    26fc:	f0 e0       	ldi	r31, 0x00	; 0
    26fe:	0e e1       	ldi	r16, 0x1E	; 30
    2700:	00 83       	st	Z, r16
    2702:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    2706:	0a 95       	dec	r16
    2708:	39 f0       	breq	.+14     	;  0x2718
    270a:	0a 95       	dec	r16
    270c:	41 f0       	breq	.+16     	;  0x271e
    270e:	0a 95       	dec	r16
    2710:	49 f0       	breq	.+18     	;  0x2724
    2712:	ee ed       	ldi	r30, 0xDE	; 222
    2714:	f0 e0       	ldi	r31, 0x00	; 0
    2716:	08 c0       	rjmp	.+16     	;  0x2728
    2718:	ed ed       	ldi	r30, 0xDD	; 221
    271a:	f0 e0       	ldi	r31, 0x00	; 0
    271c:	05 c0       	rjmp	.+10     	;  0x2728
    271e:	ec ed       	ldi	r30, 0xDC	; 220
    2720:	f0 e0       	ldi	r31, 0x00	; 0
    2722:	02 c0       	rjmp	.+4      	;  0x2728
    2724:	eb ed       	ldi	r30, 0xDB	; 219
    2726:	f0 e0       	ldi	r31, 0x00	; 0
    2728:	0f e0       	ldi	r16, 0x0F	; 15
    272a:	00 83       	st	Z, r16
    272c:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2730:	01 ff       	sbrs	r16, 1
    2732:	04 c0       	rjmp	.+8      	;  0x273c
    2734:	ea ed       	ldi	r30, 0xDA	; 218
    2736:	f0 e0       	ldi	r31, 0x00	; 0
    2738:	0d e1       	ldi	r16, 0x1D	; 29
    273a:	00 83       	st	Z, r16
    273c:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    2740:	02 ff       	sbrs	r16, 2
    2742:	04 c0       	rjmp	.+8      	;  0x274c
    2744:	e7 ed       	ldi	r30, 0xD7	; 215
    2746:	f0 e0       	ldi	r31, 0x00	; 0
    2748:	0e e1       	ldi	r16, 0x1E	; 30
    274a:	00 83       	st	Z, r16
    274c:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2750:	00 ff       	sbrs	r16, 0
    2752:	04 c0       	rjmp	.+8      	;  0x275c
    2754:	e9 ed       	ldi	r30, 0xD9	; 217
    2756:	f0 e0       	ldi	r31, 0x00	; 0
    2758:	0c e1       	ldi	r16, 0x1C	; 28
    275a:	00 83       	st	Z, r16
    275c:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    2760:	0a 95       	dec	r16
    2762:	b9 f0       	breq	.+46     	;  0x2792
    2764:	0a 95       	dec	r16
    2766:	f9 f0       	breq	.+62     	;  0x27a6
    2768:	0a 95       	dec	r16
    276a:	e7 ed       	ldi	r30, 0xD7	; 215
    276c:	f0 e0       	ldi	r31, 0x00	; 0
    276e:	00 81       	ld	r16, Z
    2770:	69 f1       	breq	.+90     	;  0x27cc
    2772:	00 61       	ori	r16, 0x10	; 16
    2774:	00 83       	st	Z, r16
    2776:	e9 ed       	ldi	r30, 0xD9	; 217
    2778:	f0 e0       	ldi	r31, 0x00	; 0
    277a:	00 81       	ld	r16, Z
    277c:	00 61       	ori	r16, 0x10	; 16
    277e:	00 83       	st	Z, r16
    2780:	ea ed       	ldi	r30, 0xDA	; 218
    2782:	f0 e0       	ldi	r31, 0x00	; 0
    2784:	00 81       	ld	r16, Z
    2786:	0f 7e       	andi	r16, 0xEF	; 239
    2788:	00 83       	st	Z, r16
    278a:	e8 ed       	ldi	r30, 0xD8	; 216
    278c:	f0 e0       	ldi	r31, 0x00	; 0
    278e:	0d e1       	ldi	r16, 0x1D	; 29
    2790:	28 c0       	rjmp	.+80     	;  0x27e2
    2792:	e7 ed       	ldi	r30, 0xD7	; 215
    2794:	f0 e0       	ldi	r31, 0x00	; 0
    2796:	00 81       	ld	r16, Z
    2798:	00 61       	ori	r16, 0x10	; 16
    279a:	00 83       	st	Z, r16
    279c:	e9 ed       	ldi	r30, 0xD9	; 217
    279e:	f0 e0       	ldi	r31, 0x00	; 0
    27a0:	00 81       	ld	r16, Z
    27a2:	0f 7e       	andi	r16, 0xEF	; 239
    27a4:	19 c0       	rjmp	.+50     	;  0x27d8
    27a6:	e7 ed       	ldi	r30, 0xD7	; 215
    27a8:	f0 e0       	ldi	r31, 0x00	; 0
    27aa:	00 81       	ld	r16, Z
    27ac:	00 61       	ori	r16, 0x10	; 16
    27ae:	00 83       	st	Z, r16
    27b0:	e9 ed       	ldi	r30, 0xD9	; 217
    27b2:	f0 e0       	ldi	r31, 0x00	; 0
    27b4:	00 81       	ld	r16, Z
    27b6:	00 61       	ori	r16, 0x10	; 16
    27b8:	00 83       	st	Z, r16
    27ba:	ea ed       	ldi	r30, 0xDA	; 218
    27bc:	f0 e0       	ldi	r31, 0x00	; 0
    27be:	00 81       	ld	r16, Z
    27c0:	00 61       	ori	r16, 0x10	; 16
    27c2:	00 83       	st	Z, r16
    27c4:	e8 ed       	ldi	r30, 0xD8	; 216
    27c6:	f0 e0       	ldi	r31, 0x00	; 0
    27c8:	0f e0       	ldi	r16, 0x0F	; 15
    27ca:	0b c0       	rjmp	.+22     	;  0x27e2
    27cc:	0f 7e       	andi	r16, 0xEF	; 239
    27ce:	00 83       	st	Z, r16
    27d0:	e9 ed       	ldi	r30, 0xD9	; 217
    27d2:	f0 e0       	ldi	r31, 0x00	; 0
    27d4:	00 81       	ld	r16, Z
    27d6:	00 61       	ori	r16, 0x10	; 16
    27d8:	00 83       	st	Z, r16
    27da:	ea ed       	ldi	r30, 0xDA	; 218
    27dc:	f0 e0       	ldi	r31, 0x00	; 0
    27de:	00 81       	ld	r16, Z
    27e0:	00 61       	ori	r16, 0x10	; 16
    27e2:	00 83       	st	Z, r16
    27e4:	00 91 1f 02 	lds	r16, 0x021F	;  0x80021f
    27e8:	01 30       	cpi	r16, 0x01	; 1
    27ea:	f1 f5       	brne	.+124    	;  0x2868
    27ec:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    27f0:	03 ff       	sbrs	r16, 3
    27f2:	05 c0       	rjmp	.+10     	;  0x27fe
    27f4:	e7 ed       	ldi	r30, 0xD7	; 215
    27f6:	f0 e0       	ldi	r31, 0x00	; 0
    27f8:	00 81       	ld	r16, Z
    27fa:	00 6e       	ori	r16, 0xE0	; 224
    27fc:	00 83       	st	Z, r16
    27fe:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2802:	02 ff       	sbrs	r16, 2
    2804:	05 c0       	rjmp	.+10     	;  0x2810
    2806:	e8 ed       	ldi	r30, 0xD8	; 216
    2808:	f0 e0       	ldi	r31, 0x00	; 0
    280a:	00 81       	ld	r16, Z
    280c:	00 6e       	ori	r16, 0xE0	; 224
    280e:	00 83       	st	Z, r16
    2810:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2814:	00 ff       	sbrs	r16, 0
    2816:	05 c0       	rjmp	.+10     	;  0x2822
    2818:	ee ed       	ldi	r30, 0xDE	; 222
    281a:	f0 e0       	ldi	r31, 0x00	; 0
    281c:	00 81       	ld	r16, Z
    281e:	00 6e       	ori	r16, 0xE0	; 224
    2820:	00 83       	st	Z, r16
    2822:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2826:	04 ff       	sbrs	r16, 4
    2828:	05 c0       	rjmp	.+10     	;  0x2834
    282a:	ed ed       	ldi	r30, 0xDD	; 221
    282c:	f0 e0       	ldi	r31, 0x00	; 0
    282e:	00 81       	ld	r16, Z
    2830:	00 6e       	ori	r16, 0xE0	; 224
    2832:	00 83       	st	Z, r16
    2834:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2838:	07 ff       	sbrs	r16, 7
    283a:	05 c0       	rjmp	.+10     	;  0x2846
    283c:	ec ed       	ldi	r30, 0xDC	; 220
    283e:	f0 e0       	ldi	r31, 0x00	; 0
    2840:	00 81       	ld	r16, Z
    2842:	00 6e       	ori	r16, 0xE0	; 224
    2844:	00 83       	st	Z, r16
    2846:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    284a:	06 fd       	sbrc	r16, 6
    284c:	04 c0       	rjmp	.+8      	;  0x2856
    284e:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2852:	06 ff       	sbrs	r16, 6
    2854:	05 c0       	rjmp	.+10     	;  0x2860
    2856:	e7 ed       	ldi	r30, 0xD7	; 215
    2858:	f0 e0       	ldi	r31, 0x00	; 0
    285a:	00 81       	ld	r16, Z
    285c:	0d 7f       	andi	r16, 0xFD	; 253
    285e:	2c c0       	rjmp	.+88     	;  0x28b8
    2860:	e7 ed       	ldi	r30, 0xD7	; 215
    2862:	f0 e0       	ldi	r31, 0x00	; 0
    2864:	00 81       	ld	r16, Z
    2866:	27 c0       	rjmp	.+78     	;  0x28b6
    2868:	00 23       	and	r16, r16
    286a:	39 f5       	brne	.+78     	;  0x28ba
    286c:	e7 ed       	ldi	r30, 0xD7	; 215
    286e:	f0 e0       	ldi	r31, 0x00	; 0
    2870:	00 81       	ld	r16, Z
    2872:	0f 71       	andi	r16, 0x1F	; 31
    2874:	00 83       	st	Z, r16
    2876:	e8 ed       	ldi	r30, 0xD8	; 216
    2878:	f0 e0       	ldi	r31, 0x00	; 0
    287a:	00 81       	ld	r16, Z
    287c:	0f 71       	andi	r16, 0x1F	; 31
    287e:	00 83       	st	Z, r16
    2880:	e9 ed       	ldi	r30, 0xD9	; 217
    2882:	f0 e0       	ldi	r31, 0x00	; 0
    2884:	00 81       	ld	r16, Z
    2886:	0f 71       	andi	r16, 0x1F	; 31
    2888:	00 83       	st	Z, r16
    288a:	ed ed       	ldi	r30, 0xDD	; 221
    288c:	f0 e0       	ldi	r31, 0x00	; 0
    288e:	00 81       	ld	r16, Z
    2890:	0f 71       	andi	r16, 0x1F	; 31
    2892:	00 83       	st	Z, r16
    2894:	ee ed       	ldi	r30, 0xDE	; 222
    2896:	f0 e0       	ldi	r31, 0x00	; 0
    2898:	00 81       	ld	r16, Z
    289a:	0f 71       	andi	r16, 0x1F	; 31
    289c:	00 83       	st	Z, r16
    289e:	ec ed       	ldi	r30, 0xDC	; 220
    28a0:	f0 e0       	ldi	r31, 0x00	; 0
    28a2:	00 81       	ld	r16, Z
    28a4:	0f 71       	andi	r16, 0x1F	; 31
    28a6:	00 83       	st	Z, r16
    28a8:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    28ac:	00 23       	and	r16, r16
    28ae:	e7 ed       	ldi	r30, 0xD7	; 215
    28b0:	f0 e0       	ldi	r31, 0x00	; 0
    28b2:	00 81       	ld	r16, Z
    28b4:	99 f6       	brne	.-90     	;  0x285c
    28b6:	02 60       	ori	r16, 0x02	; 2
    28b8:	00 83       	st	Z, r16
    28ba:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    28be:	00 23       	and	r16, r16
    28c0:	21 f0       	breq	.+8      	;  0x28ca
    28c2:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    28c6:	02 ff       	sbrs	r16, 2
    28c8:	09 c0       	rjmp	.+18     	;  0x28dc
    28ca:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    28ce:	01 72       	andi	r16, 0x21	; 33
    28d0:	29 f4       	brne	.+10     	;  0x28dc
    28d2:	e8 ed       	ldi	r30, 0xD8	; 216
    28d4:	f0 e0       	ldi	r31, 0x00	; 0
    28d6:	00 81       	ld	r16, Z
    28d8:	0d 7f       	andi	r16, 0xFD	; 253
    28da:	04 c0       	rjmp	.+8      	;  0x28e4
    28dc:	e8 ed       	ldi	r30, 0xD8	; 216
    28de:	f0 e0       	ldi	r31, 0x00	; 0
    28e0:	00 81       	ld	r16, Z
    28e2:	02 60       	ori	r16, 0x02	; 2
    28e4:	00 83       	st	Z, r16
    28e6:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    28ea:	e7 ed       	ldi	r30, 0xD7	; 215
    28ec:	f0 e0       	ldi	r31, 0x00	; 0
    28ee:	05 ff       	sbrs	r16, 5
    28f0:	04 c0       	rjmp	.+8      	;  0x28fa
    28f2:	00 81       	ld	r16, Z
    28f4:	0b 7f       	andi	r16, 0xFB	; 251
    28f6:	08 60       	ori	r16, 0x08	; 8
    28f8:	02 c0       	rjmp	.+4      	;  0x28fe
    28fa:	00 81       	ld	r16, Z
    28fc:	0c 60       	ori	r16, 0x0C	; 12
    28fe:	00 83       	st	Z, r16
    2900:	e8 ed       	ldi	r30, 0xD8	; 216
    2902:	f0 e0       	ldi	r31, 0x00	; 0
    2904:	00 81       	ld	r16, Z
    2906:	08 60       	ori	r16, 0x08	; 8
    2908:	00 83       	st	Z, r16
    290a:	e9 ed       	ldi	r30, 0xD9	; 217
    290c:	f0 e0       	ldi	r31, 0x00	; 0
    290e:	00 81       	ld	r16, Z
    2910:	08 60       	ori	r16, 0x08	; 8
    2912:	00 83       	st	Z, r16
    2914:	ea ed       	ldi	r30, 0xDA	; 218
    2916:	f0 e0       	ldi	r31, 0x00	; 0
    2918:	00 81       	ld	r16, Z
    291a:	08 60       	ori	r16, 0x08	; 8
    291c:	00 83       	st	Z, r16
    291e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    2922:	e8 ed       	ldi	r30, 0xD8	; 216
    2924:	f0 e0       	ldi	r31, 0x00	; 0
    2926:	00 ff       	sbrs	r16, 0
    2928:	03 c0       	rjmp	.+6      	;  0x2930
    292a:	00 81       	ld	r16, Z
    292c:	0b 7f       	andi	r16, 0xFB	; 251
    292e:	02 c0       	rjmp	.+4      	;  0x2934
    2930:	00 81       	ld	r16, Z
    2932:	04 60       	ori	r16, 0x04	; 4
    2934:	00 83       	st	Z, r16
    2936:	eb ed       	ldi	r30, 0xDB	; 219
    2938:	f0 e0       	ldi	r31, 0x00	; 0
    293a:	00 81       	ld	r16, Z
    293c:	08 60       	ori	r16, 0x08	; 8
    293e:	00 83       	st	Z, r16
    2940:	ec ed       	ldi	r30, 0xDC	; 220
    2942:	f0 e0       	ldi	r31, 0x00	; 0
    2944:	00 81       	ld	r16, Z
    2946:	08 60       	ori	r16, 0x08	; 8
    2948:	00 83       	st	Z, r16
    294a:	ed ed       	ldi	r30, 0xDD	; 221
    294c:	f0 e0       	ldi	r31, 0x00	; 0
    294e:	00 81       	ld	r16, Z
    2950:	08 60       	ori	r16, 0x08	; 8
    2952:	00 83       	st	Z, r16
    2954:	ee ed       	ldi	r30, 0xDE	; 222
    2956:	f0 e0       	ldi	r31, 0x00	; 0
    2958:	00 81       	ld	r16, Z
    295a:	08 60       	ori	r16, 0x08	; 8
    295c:	00 83       	st	Z, r16
    295e:	ec eb       	ldi	r30, 0xBC	; 188
    2960:	f1 e0       	ldi	r31, 0x01	; 1
    2962:	00 81       	ld	r16, Z
    2964:	01 72       	andi	r16, 0x21	; 33
    2966:	01 32       	cpi	r16, 0x21	; 33
    2968:	c1 f4       	brne	.+48     	;  0x299a
    296a:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    296e:	02 30       	cpi	r16, 0x02	; 2
    2970:	a1 f4       	brne	.+40     	;  0x299a
    2972:	e7 ed       	ldi	r30, 0xD7	; 215
    2974:	f0 e0       	ldi	r31, 0x00	; 0
    2976:	00 81       	ld	r16, Z
    2978:	03 7f       	andi	r16, 0xF3	; 243
    297a:	00 83       	st	Z, r16
    297c:	e9 ed       	ldi	r30, 0xD9	; 217
    297e:	f0 e0       	ldi	r31, 0x00	; 0
    2980:	00 81       	ld	r16, Z
    2982:	08 60       	ori	r16, 0x08	; 8
    2984:	00 83       	st	Z, r16
    2986:	ea ed       	ldi	r30, 0xDA	; 218
    2988:	f0 e0       	ldi	r31, 0x00	; 0
    298a:	00 81       	ld	r16, Z
    298c:	08 60       	ori	r16, 0x08	; 8
    298e:	00 83       	st	Z, r16
    2990:	e8 ed       	ldi	r30, 0xD8	; 216
    2992:	f0 e0       	ldi	r31, 0x00	; 0
    2994:	00 81       	ld	r16, Z
    2996:	03 7f       	andi	r16, 0xF3	; 243
    2998:	41 c0       	rjmp	.+130    	;  0x2a1c
    299a:	00 81       	ld	r16, Z
    299c:	05 ff       	sbrs	r16, 5
    299e:	23 c0       	rjmp	.+70     	;  0x29e6
    29a0:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    29a4:	02 30       	cpi	r16, 0x02	; 2
    29a6:	f9 f4       	brne	.+62     	;  0x29e6
    29a8:	e7 ed       	ldi	r30, 0xD7	; 215
    29aa:	f0 e0       	ldi	r31, 0x00	; 0
    29ac:	00 81       	ld	r16, Z
    29ae:	03 7f       	andi	r16, 0xF3	; 243
    29b0:	00 83       	st	Z, r16
    29b2:	e9 ed       	ldi	r30, 0xD9	; 217
    29b4:	f0 e0       	ldi	r31, 0x00	; 0
    29b6:	00 81       	ld	r16, Z
    29b8:	08 60       	ori	r16, 0x08	; 8
    29ba:	00 83       	st	Z, r16
    29bc:	ea ed       	ldi	r30, 0xDA	; 218
    29be:	f0 e0       	ldi	r31, 0x00	; 0
    29c0:	00 81       	ld	r16, Z
    29c2:	08 60       	ori	r16, 0x08	; 8
    29c4:	00 83       	st	Z, r16
    29c6:	e8 ed       	ldi	r30, 0xD8	; 216
    29c8:	f0 e0       	ldi	r31, 0x00	; 0
    29ca:	00 81       	ld	r16, Z
    29cc:	07 7f       	andi	r16, 0xF7	; 247
    29ce:	04 60       	ori	r16, 0x04	; 4
    29d0:	00 83       	st	Z, r16
    29d2:	eb ed       	ldi	r30, 0xDB	; 219
    29d4:	f0 e0       	ldi	r31, 0x00	; 0
    29d6:	00 81       	ld	r16, Z
    29d8:	08 60       	ori	r16, 0x08	; 8
    29da:	00 83       	st	Z, r16
    29dc:	ec ed       	ldi	r30, 0xDC	; 220
    29de:	f0 e0       	ldi	r31, 0x00	; 0
    29e0:	00 81       	ld	r16, Z
    29e2:	08 60       	ori	r16, 0x08	; 8
    29e4:	25 c0       	rjmp	.+74     	;  0x2a30
    29e6:	00 81       	ld	r16, Z
    29e8:	00 ff       	sbrs	r16, 0
    29ea:	2d c0       	rjmp	.+90     	;  0x2a46
    29ec:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    29f0:	02 30       	cpi	r16, 0x02	; 2
    29f2:	49 f5       	brne	.+82     	;  0x2a46
    29f4:	e7 ed       	ldi	r30, 0xD7	; 215
    29f6:	f0 e0       	ldi	r31, 0x00	; 0
    29f8:	00 81       	ld	r16, Z
    29fa:	0c 60       	ori	r16, 0x0C	; 12
    29fc:	00 83       	st	Z, r16
    29fe:	e9 ed       	ldi	r30, 0xD9	; 217
    2a00:	f0 e0       	ldi	r31, 0x00	; 0
    2a02:	00 81       	ld	r16, Z
    2a04:	08 60       	ori	r16, 0x08	; 8
    2a06:	00 83       	st	Z, r16
    2a08:	ea ed       	ldi	r30, 0xDA	; 218
    2a0a:	f0 e0       	ldi	r31, 0x00	; 0
    2a0c:	00 81       	ld	r16, Z
    2a0e:	08 60       	ori	r16, 0x08	; 8
    2a10:	00 83       	st	Z, r16
    2a12:	e8 ed       	ldi	r30, 0xD8	; 216
    2a14:	f0 e0       	ldi	r31, 0x00	; 0
    2a16:	00 81       	ld	r16, Z
    2a18:	0b 7f       	andi	r16, 0xFB	; 251
    2a1a:	08 60       	ori	r16, 0x08	; 8
    2a1c:	00 83       	st	Z, r16
    2a1e:	eb ed       	ldi	r30, 0xDB	; 219
    2a20:	f0 e0       	ldi	r31, 0x00	; 0
    2a22:	00 81       	ld	r16, Z
    2a24:	07 7f       	andi	r16, 0xF7	; 247
    2a26:	00 83       	st	Z, r16
    2a28:	ec ed       	ldi	r30, 0xDC	; 220
    2a2a:	f0 e0       	ldi	r31, 0x00	; 0
    2a2c:	00 81       	ld	r16, Z
    2a2e:	07 7f       	andi	r16, 0xF7	; 247
    2a30:	00 83       	st	Z, r16
    2a32:	ed ed       	ldi	r30, 0xDD	; 221
    2a34:	f0 e0       	ldi	r31, 0x00	; 0
    2a36:	00 81       	ld	r16, Z
    2a38:	08 60       	ori	r16, 0x08	; 8
    2a3a:	00 83       	st	Z, r16
    2a3c:	ee ed       	ldi	r30, 0xDE	; 222
    2a3e:	f0 e0       	ldi	r31, 0x00	; 0
    2a40:	00 81       	ld	r16, Z
    2a42:	08 60       	ori	r16, 0x08	; 8
    2a44:	00 83       	st	Z, r16
    2a46:	ec eb       	ldi	r30, 0xBC	; 188
    2a48:	f1 e0       	ldi	r31, 0x01	; 1
    2a4a:	00 81       	ld	r16, Z
    2a4c:	01 72       	andi	r16, 0x21	; 33
    2a4e:	01 32       	cpi	r16, 0x21	; 33
    2a50:	c1 f4       	brne	.+48     	;  0x2a82
    2a52:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2a56:	01 30       	cpi	r16, 0x01	; 1
    2a58:	a1 f4       	brne	.+40     	;  0x2a82
    2a5a:	e7 ed       	ldi	r30, 0xD7	; 215
    2a5c:	f0 e0       	ldi	r31, 0x00	; 0
    2a5e:	00 81       	ld	r16, Z
    2a60:	03 7f       	andi	r16, 0xF3	; 243
    2a62:	00 83       	st	Z, r16
    2a64:	e9 ed       	ldi	r30, 0xD9	; 217
    2a66:	f0 e0       	ldi	r31, 0x00	; 0
    2a68:	00 81       	ld	r16, Z
    2a6a:	07 7f       	andi	r16, 0xF7	; 247
    2a6c:	00 83       	st	Z, r16
    2a6e:	ea ed       	ldi	r30, 0xDA	; 218
    2a70:	f0 e0       	ldi	r31, 0x00	; 0
    2a72:	00 81       	ld	r16, Z
    2a74:	07 7f       	andi	r16, 0xF7	; 247
    2a76:	00 83       	st	Z, r16
    2a78:	e8 ed       	ldi	r30, 0xD8	; 216
    2a7a:	f0 e0       	ldi	r31, 0x00	; 0
    2a7c:	00 81       	ld	r16, Z
    2a7e:	03 7f       	andi	r16, 0xF3	; 243
    2a80:	4b c0       	rjmp	.+150    	;  0x2b18
    2a82:	00 81       	ld	r16, Z
    2a84:	05 ff       	sbrs	r16, 5
    2a86:	2d c0       	rjmp	.+90     	;  0x2ae2
    2a88:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2a8c:	01 30       	cpi	r16, 0x01	; 1
    2a8e:	49 f5       	brne	.+82     	;  0x2ae2
    2a90:	e7 ed       	ldi	r30, 0xD7	; 215
    2a92:	f0 e0       	ldi	r31, 0x00	; 0
    2a94:	00 81       	ld	r16, Z
    2a96:	03 7f       	andi	r16, 0xF3	; 243
    2a98:	00 83       	st	Z, r16
    2a9a:	e9 ed       	ldi	r30, 0xD9	; 217
    2a9c:	f0 e0       	ldi	r31, 0x00	; 0
    2a9e:	00 81       	ld	r16, Z
    2aa0:	07 7f       	andi	r16, 0xF7	; 247
    2aa2:	00 83       	st	Z, r16
    2aa4:	ea ed       	ldi	r30, 0xDA	; 218
    2aa6:	f0 e0       	ldi	r31, 0x00	; 0
    2aa8:	00 81       	ld	r16, Z
    2aaa:	07 7f       	andi	r16, 0xF7	; 247
    2aac:	00 83       	st	Z, r16
    2aae:	e8 ed       	ldi	r30, 0xD8	; 216
    2ab0:	f0 e0       	ldi	r31, 0x00	; 0
    2ab2:	00 81       	ld	r16, Z
    2ab4:	07 7f       	andi	r16, 0xF7	; 247
    2ab6:	04 60       	ori	r16, 0x04	; 4
    2ab8:	00 83       	st	Z, r16
    2aba:	eb ed       	ldi	r30, 0xDB	; 219
    2abc:	f0 e0       	ldi	r31, 0x00	; 0
    2abe:	00 81       	ld	r16, Z
    2ac0:	08 60       	ori	r16, 0x08	; 8
    2ac2:	00 83       	st	Z, r16
    2ac4:	ec ed       	ldi	r30, 0xDC	; 220
    2ac6:	f0 e0       	ldi	r31, 0x00	; 0
    2ac8:	00 81       	ld	r16, Z
    2aca:	08 60       	ori	r16, 0x08	; 8
    2acc:	00 83       	st	Z, r16
    2ace:	ed ed       	ldi	r30, 0xDD	; 221
    2ad0:	f0 e0       	ldi	r31, 0x00	; 0
    2ad2:	00 81       	ld	r16, Z
    2ad4:	08 60       	ori	r16, 0x08	; 8
    2ad6:	00 83       	st	Z, r16
    2ad8:	ee ed       	ldi	r30, 0xDE	; 222
    2ada:	f0 e0       	ldi	r31, 0x00	; 0
    2adc:	00 81       	ld	r16, Z
    2ade:	08 60       	ori	r16, 0x08	; 8
    2ae0:	2f c0       	rjmp	.+94     	;  0x2b40
    2ae2:	00 81       	ld	r16, Z
    2ae4:	00 ff       	sbrs	r16, 0
    2ae6:	2d c0       	rjmp	.+90     	;  0x2b42
    2ae8:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2aec:	01 30       	cpi	r16, 0x01	; 1
    2aee:	49 f5       	brne	.+82     	;  0x2b42
    2af0:	e7 ed       	ldi	r30, 0xD7	; 215
    2af2:	f0 e0       	ldi	r31, 0x00	; 0
    2af4:	00 81       	ld	r16, Z
    2af6:	0c 60       	ori	r16, 0x0C	; 12
    2af8:	00 83       	st	Z, r16
    2afa:	e9 ed       	ldi	r30, 0xD9	; 217
    2afc:	f0 e0       	ldi	r31, 0x00	; 0
    2afe:	00 81       	ld	r16, Z
    2b00:	08 60       	ori	r16, 0x08	; 8
    2b02:	00 83       	st	Z, r16
    2b04:	ea ed       	ldi	r30, 0xDA	; 218
    2b06:	f0 e0       	ldi	r31, 0x00	; 0
    2b08:	00 81       	ld	r16, Z
    2b0a:	08 60       	ori	r16, 0x08	; 8
    2b0c:	00 83       	st	Z, r16
    2b0e:	e8 ed       	ldi	r30, 0xD8	; 216
    2b10:	f0 e0       	ldi	r31, 0x00	; 0
    2b12:	00 81       	ld	r16, Z
    2b14:	0b 7f       	andi	r16, 0xFB	; 251
    2b16:	08 60       	ori	r16, 0x08	; 8
    2b18:	00 83       	st	Z, r16
    2b1a:	eb ed       	ldi	r30, 0xDB	; 219
    2b1c:	f0 e0       	ldi	r31, 0x00	; 0
    2b1e:	00 81       	ld	r16, Z
    2b20:	07 7f       	andi	r16, 0xF7	; 247
    2b22:	00 83       	st	Z, r16
    2b24:	ec ed       	ldi	r30, 0xDC	; 220
    2b26:	f0 e0       	ldi	r31, 0x00	; 0
    2b28:	00 81       	ld	r16, Z
    2b2a:	07 7f       	andi	r16, 0xF7	; 247
    2b2c:	00 83       	st	Z, r16
    2b2e:	ed ed       	ldi	r30, 0xDD	; 221
    2b30:	f0 e0       	ldi	r31, 0x00	; 0
    2b32:	00 81       	ld	r16, Z
    2b34:	07 7f       	andi	r16, 0xF7	; 247
    2b36:	00 83       	st	Z, r16
    2b38:	ee ed       	ldi	r30, 0xDE	; 222
    2b3a:	f0 e0       	ldi	r31, 0x00	; 0
    2b3c:	00 81       	ld	r16, Z
    2b3e:	07 7f       	andi	r16, 0xF7	; 247
    2b40:	00 83       	st	Z, r16
    2b42:	00 91 d7 00 	lds	r16, 0x00D7	;  0x8000d7
    2b46:	00 93 0b 02 	sts	0x020B, r16	;  0x80020b
    2b4a:	00 91 d8 00 	lds	r16, 0x00D8	;  0x8000d8
    2b4e:	00 93 0c 02 	sts	0x020C, r16	;  0x80020c
    2b52:	00 91 d9 00 	lds	r16, 0x00D9	;  0x8000d9
    2b56:	00 93 0d 02 	sts	0x020D, r16	;  0x80020d
    2b5a:	00 91 da 00 	lds	r16, 0x00DA	;  0x8000da
    2b5e:	00 93 0e 02 	sts	0x020E, r16	;  0x80020e
    2b62:	00 91 db 00 	lds	r16, 0x00DB	;  0x8000db
    2b66:	00 93 0f 02 	sts	0x020F, r16	;  0x80020f
    2b6a:	00 91 dc 00 	lds	r16, 0x00DC	;  0x8000dc
    2b6e:	00 93 10 02 	sts	0x0210, r16	;  0x800210
    2b72:	00 91 dd 00 	lds	r16, 0x00DD	;  0x8000dd
    2b76:	00 93 11 02 	sts	0x0211, r16	;  0x800211
    2b7a:	00 91 de 00 	lds	r16, 0x00DE	;  0x8000de
    2b7e:	00 93 12 02 	sts	0x0212, r16	;  0x800212
    2b82:	08 e0       	ldi	r16, 0x08	; 8
    2b84:	00 93 f3 01 	sts	0x01F3, r16	;  0x8001f3
    2b88:	e4 ea       	ldi	r30, 0xA4	; 164
    2b8a:	f0 e0       	ldi	r31, 0x00	; 0
    2b8c:	00 81       	ld	r16, Z
    2b8e:	11 81       	ldd	r17, Z+1	; 0x01
    2b90:	22 81       	ldd	r18, Z+2	; 0x02
    2b92:	33 81       	ldd	r19, Z+3	; 0x03
    2b94:	01 2b       	or	r16, r17
    2b96:	02 2b       	or	r16, r18
    2b98:	03 2b       	or	r16, r19
    2b9a:	a9 f4       	brne	.+42     	;  0x2bc6
    2b9c:	e8 ea       	ldi	r30, 0xA8	; 168
    2b9e:	f0 e0       	ldi	r31, 0x00	; 0
    2ba0:	00 81       	ld	r16, Z
    2ba2:	11 81       	ldd	r17, Z+1	; 0x01
    2ba4:	22 81       	ldd	r18, Z+2	; 0x02
    2ba6:	33 81       	ldd	r19, Z+3	; 0x03
    2ba8:	01 2b       	or	r16, r17
    2baa:	02 2b       	or	r16, r18
    2bac:	03 2b       	or	r16, r19
    2bae:	59 f4       	brne	.+22     	;  0x2bc6
    2bb0:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2bb4:	00 fd       	sbrc	r16, 0
    2bb6:	07 c0       	rjmp	.+14     	;  0x2bc6
    2bb8:	e1 e2       	ldi	r30, 0x21	; 33
    2bba:	f2 e0       	ldi	r31, 0x02	; 2
    2bbc:	00 81       	ld	r16, Z
    2bbe:	02 ff       	sbrs	r16, 2
    2bc0:	02 c0       	rjmp	.+4      	;  0x2bc6
    2bc2:	0b 7f       	andi	r16, 0xFB	; 251
    2bc4:	00 83       	st	Z, r16
    2bc6:	e0 ea       	ldi	r30, 0xA0	; 160
    2bc8:	f0 e0       	ldi	r31, 0x00	; 0
    2bca:	00 81       	ld	r16, Z
    2bcc:	11 81       	ldd	r17, Z+1	; 0x01
    2bce:	22 81       	ldd	r18, Z+2	; 0x02
    2bd0:	33 81       	ldd	r19, Z+3	; 0x03
    2bd2:	0b 3f       	cpi	r16, 0xFB	; 251
    2bd4:	10 40       	sbci	r17, 0x00	; 0
    2bd6:	20 40       	sbci	r18, 0x00	; 0
    2bd8:	30 40       	sbci	r19, 0x00	; 0
    2bda:	48 f1       	brcs	.+82     	;  0x2c2e
    2bdc:	e4 ea       	ldi	r30, 0xA4	; 164
    2bde:	f0 e0       	ldi	r31, 0x00	; 0
    2be0:	00 81       	ld	r16, Z
    2be2:	11 81       	ldd	r17, Z+1	; 0x01
    2be4:	22 81       	ldd	r18, Z+2	; 0x02
    2be6:	33 81       	ldd	r19, Z+3	; 0x03
    2be8:	01 2b       	or	r16, r17
    2bea:	02 2b       	or	r16, r18
    2bec:	03 2b       	or	r16, r19
    2bee:	f9 f4       	brne	.+62     	;  0x2c2e
    2bf0:	e8 ea       	ldi	r30, 0xA8	; 168
    2bf2:	f0 e0       	ldi	r31, 0x00	; 0
    2bf4:	00 81       	ld	r16, Z
    2bf6:	11 81       	ldd	r17, Z+1	; 0x01
    2bf8:	22 81       	ldd	r18, Z+2	; 0x02
    2bfa:	33 81       	ldd	r19, Z+3	; 0x03
    2bfc:	01 2b       	or	r16, r17
    2bfe:	02 2b       	or	r16, r18
    2c00:	03 2b       	or	r16, r19
    2c02:	a9 f4       	brne	.+42     	;  0x2c2e
    2c04:	ec ea       	ldi	r30, 0xAC	; 172
    2c06:	f0 e0       	ldi	r31, 0x00	; 0
    2c08:	00 81       	ld	r16, Z
    2c0a:	11 81       	ldd	r17, Z+1	; 0x01
    2c0c:	22 81       	ldd	r18, Z+2	; 0x02
    2c0e:	33 81       	ldd	r19, Z+3	; 0x03
    2c10:	01 2b       	or	r16, r17
    2c12:	02 2b       	or	r16, r18
    2c14:	03 2b       	or	r16, r19
    2c16:	59 f4       	brne	.+22     	;  0x2c2e
    2c18:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    2c1c:	01 70       	andi	r16, 0x01	; 1
    2c1e:	10 91 bf 00 	lds	r17, 0x00BF	;  0x8000bf
    2c22:	11 70       	andi	r17, 0x01	; 1
    2c24:	10 2b       	or	r17, r16
    2c26:	09 f0       	breq	.+2      	;  0x2c2a
    2c28:	6a c0       	rjmp	.+212    	;  0x2cfe
    2c2a:	09 e0       	ldi	r16, 0x09	; 9
    2c2c:	66 c0       	rjmp	.+204    	;  0x2cfa
    2c2e:	ec ea       	ldi	r30, 0xAC	; 172
    2c30:	f0 e0       	ldi	r31, 0x00	; 0
    2c32:	00 81       	ld	r16, Z
    2c34:	11 81       	ldd	r17, Z+1	; 0x01
    2c36:	22 81       	ldd	r18, Z+2	; 0x02
    2c38:	33 81       	ldd	r19, Z+3	; 0x03
    2c3a:	0b 3f       	cpi	r16, 0xFB	; 251
    2c3c:	10 40       	sbci	r17, 0x00	; 0
    2c3e:	20 40       	sbci	r18, 0x00	; 0
    2c40:	30 40       	sbci	r19, 0x00	; 0
    2c42:	40 f1       	brcs	.+80     	;  0x2c94
    2c44:	e0 ea       	ldi	r30, 0xA0	; 160
    2c46:	f0 e0       	ldi	r31, 0x00	; 0
    2c48:	00 81       	ld	r16, Z
    2c4a:	11 81       	ldd	r17, Z+1	; 0x01
    2c4c:	22 81       	ldd	r18, Z+2	; 0x02
    2c4e:	33 81       	ldd	r19, Z+3	; 0x03
    2c50:	01 2b       	or	r16, r17
    2c52:	02 2b       	or	r16, r18
    2c54:	03 2b       	or	r16, r19
    2c56:	f1 f4       	brne	.+60     	;  0x2c94
    2c58:	e4 ea       	ldi	r30, 0xA4	; 164
    2c5a:	f0 e0       	ldi	r31, 0x00	; 0
    2c5c:	00 81       	ld	r16, Z
    2c5e:	11 81       	ldd	r17, Z+1	; 0x01
    2c60:	22 81       	ldd	r18, Z+2	; 0x02
    2c62:	33 81       	ldd	r19, Z+3	; 0x03
    2c64:	01 2b       	or	r16, r17
    2c66:	02 2b       	or	r16, r18
    2c68:	03 2b       	or	r16, r19
    2c6a:	a1 f4       	brne	.+40     	;  0x2c94
    2c6c:	e8 ea       	ldi	r30, 0xA8	; 168
    2c6e:	f0 e0       	ldi	r31, 0x00	; 0
    2c70:	00 81       	ld	r16, Z
    2c72:	11 81       	ldd	r17, Z+1	; 0x01
    2c74:	22 81       	ldd	r18, Z+2	; 0x02
    2c76:	33 81       	ldd	r19, Z+3	; 0x03
    2c78:	01 2b       	or	r16, r17
    2c7a:	02 2b       	or	r16, r18
    2c7c:	03 2b       	or	r16, r19
    2c7e:	51 f4       	brne	.+20     	;  0x2c94
    2c80:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    2c84:	05 fd       	sbrc	r16, 5
    2c86:	3b c0       	rjmp	.+118    	;  0x2cfe
    2c88:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2c8c:	00 fd       	sbrc	r16, 0
    2c8e:	37 c0       	rjmp	.+110    	;  0x2cfe
    2c90:	03 e0       	ldi	r16, 0x03	; 3
    2c92:	33 c0       	rjmp	.+102    	;  0x2cfa
    2c94:	e8 ea       	ldi	r30, 0xA8	; 168
    2c96:	f0 e0       	ldi	r31, 0x00	; 0
    2c98:	00 81       	ld	r16, Z
    2c9a:	11 81       	ldd	r17, Z+1	; 0x01
    2c9c:	22 81       	ldd	r18, Z+2	; 0x02
    2c9e:	33 81       	ldd	r19, Z+3	; 0x03
    2ca0:	0b 3f       	cpi	r16, 0xFB	; 251
    2ca2:	10 40       	sbci	r17, 0x00	; 0
    2ca4:	20 40       	sbci	r18, 0x00	; 0
    2ca6:	30 40       	sbci	r19, 0x00	; 0
    2ca8:	50 f1       	brcs	.+84     	;  0x2cfe
    2caa:	ec ea       	ldi	r30, 0xAC	; 172
    2cac:	f0 e0       	ldi	r31, 0x00	; 0
    2cae:	00 81       	ld	r16, Z
    2cb0:	11 81       	ldd	r17, Z+1	; 0x01
    2cb2:	22 81       	ldd	r18, Z+2	; 0x02
    2cb4:	33 81       	ldd	r19, Z+3	; 0x03
    2cb6:	0b 3f       	cpi	r16, 0xFB	; 251
    2cb8:	10 40       	sbci	r17, 0x00	; 0
    2cba:	20 40       	sbci	r18, 0x00	; 0
    2cbc:	30 40       	sbci	r19, 0x00	; 0
    2cbe:	f8 f0       	brcs	.+62     	;  0x2cfe
    2cc0:	e0 ea       	ldi	r30, 0xA0	; 160
    2cc2:	f0 e0       	ldi	r31, 0x00	; 0
    2cc4:	00 81       	ld	r16, Z
    2cc6:	11 81       	ldd	r17, Z+1	; 0x01
    2cc8:	22 81       	ldd	r18, Z+2	; 0x02
    2cca:	33 81       	ldd	r19, Z+3	; 0x03
    2ccc:	01 2b       	or	r16, r17
    2cce:	02 2b       	or	r16, r18
    2cd0:	03 2b       	or	r16, r19
    2cd2:	a9 f4       	brne	.+42     	;  0x2cfe
    2cd4:	e4 ea       	ldi	r30, 0xA4	; 164
    2cd6:	f0 e0       	ldi	r31, 0x00	; 0
    2cd8:	00 81       	ld	r16, Z
    2cda:	11 81       	ldd	r17, Z+1	; 0x01
    2cdc:	22 81       	ldd	r18, Z+2	; 0x02
    2cde:	33 81       	ldd	r19, Z+3	; 0x03
    2ce0:	01 2b       	or	r16, r17
    2ce2:	02 2b       	or	r16, r18
    2ce4:	03 2b       	or	r16, r19
    2ce6:	59 f4       	brne	.+22     	;  0x2cfe
    2ce8:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2cec:	00 fd       	sbrc	r16, 0
    2cee:	07 c0       	rjmp	.+14     	;  0x2cfe
    2cf0:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    2cf4:	02 fd       	sbrc	r16, 2
    2cf6:	03 c0       	rjmp	.+6      	;  0x2cfe
    2cf8:	01 e0       	ldi	r16, 0x01	; 1
    2cfa:	00 93 f3 01 	sts	0x01F3, r16	;  0x8001f3
    2cfe:	e0 eb       	ldi	r30, 0xB0	; 176
    2d00:	f0 e0       	ldi	r31, 0x00	; 0
    2d02:	00 81       	ld	r16, Z
    2d04:	11 81       	ldd	r17, Z+1	; 0x01
    2d06:	22 81       	ldd	r18, Z+2	; 0x02
    2d08:	33 81       	ldd	r19, Z+3	; 0x03
    2d0a:	0b 3f       	cpi	r16, 0xFB	; 251
    2d0c:	10 40       	sbci	r17, 0x00	; 0
    2d0e:	20 40       	sbci	r18, 0x00	; 0
    2d10:	30 40       	sbci	r19, 0x00	; 0
    2d12:	50 f1       	brcs	.+84     	;  0x2d68
    2d14:	e4 eb       	ldi	r30, 0xB4	; 180
    2d16:	f0 e0       	ldi	r31, 0x00	; 0
    2d18:	00 81       	ld	r16, Z
    2d1a:	11 81       	ldd	r17, Z+1	; 0x01
    2d1c:	22 81       	ldd	r18, Z+2	; 0x02
    2d1e:	33 81       	ldd	r19, Z+3	; 0x03
    2d20:	0b 3f       	cpi	r16, 0xFB	; 251
    2d22:	10 40       	sbci	r17, 0x00	; 0
    2d24:	20 40       	sbci	r18, 0x00	; 0
    2d26:	30 40       	sbci	r19, 0x00	; 0
    2d28:	f8 f0       	brcs	.+62     	;  0x2d68
    2d2a:	e3 e1       	ldi	r30, 0x13	; 19
    2d2c:	f2 e0       	ldi	r31, 0x02	; 2
    2d2e:	00 81       	ld	r16, Z
    2d30:	11 81       	ldd	r17, Z+1	; 0x01
    2d32:	22 81       	ldd	r18, Z+2	; 0x02
    2d34:	33 81       	ldd	r19, Z+3	; 0x03
    2d36:	01 2b       	or	r16, r17
    2d38:	02 2b       	or	r16, r18
    2d3a:	03 2b       	or	r16, r19
    2d3c:	a9 f4       	brne	.+42     	;  0x2d68
    2d3e:	e7 e1       	ldi	r30, 0x17	; 23
    2d40:	f2 e0       	ldi	r31, 0x02	; 2
    2d42:	00 81       	ld	r16, Z
    2d44:	11 81       	ldd	r17, Z+1	; 0x01
    2d46:	22 81       	ldd	r18, Z+2	; 0x02
    2d48:	33 81       	ldd	r19, Z+3	; 0x03
    2d4a:	01 2b       	or	r16, r17
    2d4c:	02 2b       	or	r16, r18
    2d4e:	03 2b       	or	r16, r19
    2d50:	59 f4       	brne	.+22     	;  0x2d68
    2d52:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2d56:	00 fd       	sbrc	r16, 0
    2d58:	07 c0       	rjmp	.+14     	;  0x2d68
    2d5a:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    2d5e:	02 fd       	sbrc	r16, 2
    2d60:	03 c0       	rjmp	.+6      	;  0x2d68
    2d62:	01 e0       	ldi	r16, 0x01	; 1
    2d64:	00 93 f3 01 	sts	0x01F3, r16	;  0x8001f3
    2d68:	e0 ea       	ldi	r30, 0xA0	; 160
    2d6a:	f0 e0       	ldi	r31, 0x00	; 0
    2d6c:	00 81       	ld	r16, Z
    2d6e:	11 81       	ldd	r17, Z+1	; 0x01
    2d70:	22 81       	ldd	r18, Z+2	; 0x02
    2d72:	33 81       	ldd	r19, Z+3	; 0x03
    2d74:	0d 32       	cpi	r16, 0x2D	; 45
    2d76:	11 40       	sbci	r17, 0x01	; 1
    2d78:	20 40       	sbci	r18, 0x00	; 0
    2d7a:	30 40       	sbci	r19, 0x00	; 0
    2d7c:	30 f1       	brcs	.+76     	;  0x2dca
    2d7e:	e4 ea       	ldi	r30, 0xA4	; 164
    2d80:	f0 e0       	ldi	r31, 0x00	; 0
    2d82:	00 81       	ld	r16, Z
    2d84:	11 81       	ldd	r17, Z+1	; 0x01
    2d86:	22 81       	ldd	r18, Z+2	; 0x02
    2d88:	33 81       	ldd	r19, Z+3	; 0x03
    2d8a:	0d 32       	cpi	r16, 0x2D	; 45
    2d8c:	11 40       	sbci	r17, 0x01	; 1
    2d8e:	20 40       	sbci	r18, 0x00	; 0
    2d90:	30 40       	sbci	r19, 0x00	; 0
    2d92:	d8 f0       	brcs	.+54     	;  0x2dca
    2d94:	e8 ea       	ldi	r30, 0xA8	; 168
    2d96:	f0 e0       	ldi	r31, 0x00	; 0
    2d98:	00 81       	ld	r16, Z
    2d9a:	11 81       	ldd	r17, Z+1	; 0x01
    2d9c:	22 81       	ldd	r18, Z+2	; 0x02
    2d9e:	33 81       	ldd	r19, Z+3	; 0x03
    2da0:	01 2b       	or	r16, r17
    2da2:	02 2b       	or	r16, r18
    2da4:	03 2b       	or	r16, r19
    2da6:	89 f4       	brne	.+34     	;  0x2dca
    2da8:	ec ea       	ldi	r30, 0xAC	; 172
    2daa:	f0 e0       	ldi	r31, 0x00	; 0
    2dac:	00 81       	ld	r16, Z
    2dae:	11 81       	ldd	r17, Z+1	; 0x01
    2db0:	22 81       	ldd	r18, Z+2	; 0x02
    2db2:	33 81       	ldd	r19, Z+3	; 0x03
    2db4:	01 2b       	or	r16, r17
    2db6:	02 2b       	or	r16, r18
    2db8:	03 2b       	or	r16, r19
    2dba:	39 f4       	brne	.+14     	;  0x2dca
    2dbc:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2dc0:	03 70       	andi	r16, 0x03	; 3
    2dc2:	19 f4       	brne	.+6      	;  0x2dca
    2dc4:	05 e0       	ldi	r16, 0x05	; 5
    2dc6:	00 93 f3 01 	sts	0x01F3, r16	;  0x8001f3
    2dca:	08 95       	ret
    2dcc:	e1 99       	sbic	0x1c, 1	; 28
    2dce:	fe cf       	rjmp	.-4      	;  0x2dcc
    2dd0:	1f bb       	out	0x1f, r17	; 31
    2dd2:	0e bb       	out	0x1e, r16	; 30
    2dd4:	2d bb       	out	0x1d, r18	; 29
    2dd6:	e2 9a       	sbi	0x1c, 2	; 28
    2dd8:	e1 9a       	sbi	0x1c, 1	; 28
    2dda:	08 95       	ret
    2ddc:	e1 99       	sbic	0x1c, 1	; 28
    2dde:	fe cf       	rjmp	.-4      	;  0x2ddc
    2de0:	1f bb       	out	0x1f, r17	; 31
    2de2:	0e bb       	out	0x1e, r16	; 30
    2de4:	e0 9a       	sbi	0x1c, 0	; 28
    2de6:	0d b3       	in	r16, 0x1d	; 29
    2de8:	08 95       	ret
    2dea:	9d 01       	movw	r18, r26
    2dec:	e1 ec       	ldi	r30, 0xC1	; 193
    2dee:	f1 e0       	ldi	r31, 0x01	; 1
    2df0:	00 81       	ld	r16, Z
    2df2:	00 ff       	sbrs	r16, 0
    2df4:	64 c0       	rjmp	.+200    	;  0x2ebe
    2df6:	00 91 23 02 	lds	r16, 0x0223	;  0x800223
    2dfa:	0a 95       	dec	r16
    2dfc:	49 f0       	breq	.+18     	;  0x2e10
    2dfe:	0a 95       	dec	r16
    2e00:	c1 f0       	breq	.+48     	;  0x2e32
    2e02:	0a 95       	dec	r16
    2e04:	19 f1       	breq	.+70     	;  0x2e4c
    2e06:	0a 95       	dec	r16
    2e08:	19 f1       	breq	.+70     	;  0x2e50
    2e0a:	0a 95       	dec	r16
    2e0c:	e1 f1       	breq	.+120    	;  0x2e86
    2e0e:	0e c0       	rjmp	.+28     	;  0x2e2c
    2e10:	00 91 25 02 	lds	r16, 0x0225	;  0x800225
    2e14:	06 30       	cpi	r16, 0x06	; 6
    2e16:	50 f4       	brcc	.+20     	;  0x2e2c
    2e18:	10 e0       	ldi	r17, 0x00	; 0
    2e1a:	f8 01       	movw	r30, r16
    2e1c:	e9 5b       	subi	r30, 0xB9	; 185
    2e1e:	fe 4f       	sbci	r31, 0xFE	; 254
    2e20:	00 81       	ld	r16, Z
    2e22:	00 93 a1 01 	sts	0x01A1, r16	;  0x8001a1
    2e26:	e1 ec       	ldi	r30, 0xC1	; 193
    2e28:	f1 e0       	ldi	r31, 0x01	; 1
    2e2a:	35 c0       	rjmp	.+106    	;  0x2e96
    2e2c:	00 81       	ld	r16, Z
    2e2e:	0e 7f       	andi	r16, 0xFE	; 254
    2e30:	34 c0       	rjmp	.+104    	;  0x2e9a
    2e32:	00 91 25 02 	lds	r16, 0x0225	;  0x800225
    2e36:	0a 32       	cpi	r16, 0x2A	; 42
    2e38:	c8 f7       	brcc	.-14     	;  0x2e2c
    2e3a:	12 e0       	ldi	r17, 0x02	; 2
    2e3c:	01 9f       	mul	r16, r17
    2e3e:	f0 01       	movw	r30, r0
    2e40:	e3 5b       	subi	r30, 0xB3	; 179
    2e42:	fe 4f       	sbci	r31, 0xFE	; 254
    2e44:	a0 81       	ld	r26, Z
    2e46:	b1 81       	ldd	r27, Z+1	; 0x01
    2e48:	0c 91       	ld	r16, X
    2e4a:	eb cf       	rjmp	.-42     	;  0x2e22
    2e4c:	0a ea       	ldi	r16, 0xAA	; 170
    2e4e:	21 c0       	rjmp	.+66     	;  0x2e92
    2e50:	00 e0       	ldi	r16, 0x00	; 0
    2e52:	00 93 28 02 	sts	0x0228, r16	;  0x800228
    2e56:	0f ef       	ldi	r16, 0xFF	; 255
    2e58:	00 93 29 02 	sts	0x0229, r16	;  0x800229
    2e5c:	ad e4       	ldi	r26, 0x4D	; 77
    2e5e:	b1 e0       	ldi	r27, 0x01	; 1
    2e60:	ed 91       	ld	r30, X+
    2e62:	fc 91       	ld	r31, X
    2e64:	00 81       	ld	r16, Z
    2e66:	00 93 a1 01 	sts	0x01A1, r16	;  0x8001a1
    2e6a:	0f ef       	ldi	r16, 0xFF	; 255
    2e6c:	10 91 a1 01 	lds	r17, 0x01A1	;  0x8001a1
    2e70:	01 1b       	sub	r16, r17
    2e72:	00 93 29 02 	sts	0x0229, r16	;  0x800229
    2e76:	01 e0       	ldi	r16, 0x01	; 1
    2e78:	00 93 28 02 	sts	0x0228, r16	;  0x800228
    2e7c:	e1 ec       	ldi	r30, 0xC1	; 193
    2e7e:	f1 e0       	ldi	r31, 0x01	; 1
    2e80:	00 81       	ld	r16, Z
    2e82:	00 65       	ori	r16, 0x50	; 80
    2e84:	0a c0       	rjmp	.+20     	;  0x2e9a
    2e86:	00 91 a6 01 	lds	r16, 0x01A6	;  0x8001a6
    2e8a:	0f 77       	andi	r16, 0x7F	; 127
    2e8c:	00 93 2a 02 	sts	0x022A, r16	;  0x80022a
    2e90:	d1 f3       	breq	.-12     	;  0x2e86
    2e92:	00 93 a1 01 	sts	0x01A1, r16	;  0x8001a1
    2e96:	00 81       	ld	r16, Z
    2e98:	00 64       	ori	r16, 0x40	; 64
    2e9a:	00 83       	st	Z, r16
    2e9c:	00 81       	ld	r16, Z
    2e9e:	00 ff       	sbrs	r16, 0
    2ea0:	0c c0       	rjmp	.+24     	;  0x2eba
    2ea2:	00 73       	andi	r16, 0x30	; 48
    2ea4:	41 f4       	brne	.+16     	;  0x2eb6
    2ea6:	00 81       	ld	r16, Z
    2ea8:	04 60       	ori	r16, 0x04	; 4
    2eaa:	00 83       	st	Z, r16
    2eac:	00 91 a1 01 	lds	r16, 0x01A1	;  0x8001a1
    2eb0:	00 95       	com	r16
    2eb2:	00 93 29 02 	sts	0x0229, r16	;  0x800229
    2eb6:	55 9a       	sbi	0x0a, 5	; 10
    2eb8:	02 c0       	rjmp	.+4      	;  0x2ebe
    2eba:	0b 78       	andi	r16, 0x8B	; 139
    2ebc:	00 83       	st	Z, r16
    2ebe:	00 81       	ld	r16, Z
    2ec0:	0e 7f       	andi	r16, 0xFE	; 254
    2ec2:	00 83       	st	Z, r16
    2ec4:	d9 01       	movw	r26, r18
    2ec6:	08 95       	ret
    2ec8:	fa 93       	st	-Y, r31
    2eca:	ea 93       	st	-Y, r30
    2ecc:	4a 93       	st	-Y, r20
    2ece:	3a 93       	st	-Y, r19
    2ed0:	2a 93       	st	-Y, r18
    2ed2:	1a 93       	st	-Y, r17
    2ed4:	0a 93       	st	-Y, r16
    2ed6:	4f b7       	in	r20, 0x3f	; 63
    2ed8:	e1 ec       	ldi	r30, 0xC1	; 193
    2eda:	f1 e0       	ldi	r31, 0x01	; 1
    2edc:	00 81       	ld	r16, Z
    2ede:	00 fd       	sbrc	r16, 0
    2ee0:	6e c0       	rjmp	.+220    	;  0x2fbe
    2ee2:	01 fd       	sbrc	r16, 1
    2ee4:	06 c0       	rjmp	.+12     	;  0x2ef2
    2ee6:	00 ef       	ldi	r16, 0xF0	; 240
    2ee8:	00 93 2b 02 	sts	0x022B, r16	;  0x80022b
    2eec:	00 81       	ld	r16, Z
    2eee:	02 60       	ori	r16, 0x02	; 2
    2ef0:	00 83       	st	Z, r16
    2ef2:	2c b1       	in	r18, 0x0c	; 12
    2ef4:	00 91 2c 02 	lds	r16, 0x022C	;  0x80022c
    2ef8:	10 e0       	ldi	r17, 0x00	; 0
    2efa:	f8 01       	movw	r30, r16
    2efc:	ed 5d       	subi	r30, 0xDD	; 221
    2efe:	fd 4f       	sbci	r31, 0xFD	; 253
    2f00:	20 83       	st	Z, r18
    2f02:	e3 e2       	ldi	r30, 0x23	; 35
    2f04:	f2 e0       	ldi	r31, 0x02	; 2
    2f06:	01 85       	ldd	r16, Z+9	; 0x09
    2f08:	03 95       	inc	r16
    2f0a:	01 87       	std	Z+9, r16	; 0x09
    2f0c:	05 30       	cpi	r16, 0x05	; 5
    2f0e:	09 f0       	breq	.+2      	;  0x2f12
    2f10:	56 c0       	rjmp	.+172    	;  0x2fbe
    2f12:	00 81       	ld	r16, Z
    2f14:	e1 ec       	ldi	r30, 0xC1	; 193
    2f16:	f1 e0       	ldi	r31, 0x01	; 1
    2f18:	03 ff       	sbrs	r16, 3
    2f1a:	29 c0       	rjmp	.+82     	;  0x2f6e
    2f1c:	00 81       	ld	r16, Z
    2f1e:	08 60       	ori	r16, 0x08	; 8
    2f20:	00 83       	st	Z, r16
    2f22:	10 93 2c 02 	sts	0x022C, r17	;  0x80022c
    2f26:	00 91 2c 02 	lds	r16, 0x022C	;  0x80022c
    2f2a:	f8 01       	movw	r30, r16
    2f2c:	ed 5d       	subi	r30, 0xDD	; 221
    2f2e:	fd 4f       	sbci	r31, 0xFD	; 253
    2f30:	00 81       	ld	r16, Z
    2f32:	02 95       	swap	r16
    2f34:	0f 70       	andi	r16, 0x0F	; 15
    2f36:	20 91 2c 02 	lds	r18, 0x022C	;  0x80022c
    2f3a:	30 e0       	ldi	r19, 0x00	; 0
    2f3c:	f9 01       	movw	r30, r18
    2f3e:	ed 5d       	subi	r30, 0xDD	; 221
    2f40:	fd 4f       	sbci	r31, 0xFD	; 253
    2f42:	10 81       	ld	r17, Z
    2f44:	12 95       	swap	r17
    2f46:	10 7f       	andi	r17, 0xF0	; 240
    2f48:	10 2b       	or	r17, r16
    2f4a:	20 91 2a 02 	lds	r18, 0x022A	;  0x80022a
    2f4e:	21 27       	eor	r18, r17
    2f50:	00 91 2c 02 	lds	r16, 0x022C	;  0x80022c
    2f54:	10 e0       	ldi	r17, 0x00	; 0
    2f56:	f8 01       	movw	r30, r16
    2f58:	ed 5d       	subi	r30, 0xDD	; 221
    2f5a:	fd 4f       	sbci	r31, 0xFD	; 253
    2f5c:	20 83       	st	Z, r18
    2f5e:	e3 e2       	ldi	r30, 0x23	; 35
    2f60:	f2 e0       	ldi	r31, 0x02	; 2
    2f62:	01 85       	ldd	r16, Z+9	; 0x09
    2f64:	03 95       	inc	r16
    2f66:	01 87       	std	Z+9, r16	; 0x09
    2f68:	05 30       	cpi	r16, 0x05	; 5
    2f6a:	20 f4       	brcc	.+8      	;  0x2f74
    2f6c:	dc cf       	rjmp	.-72     	;  0x2f26
    2f6e:	00 81       	ld	r16, Z
    2f70:	07 7f       	andi	r16, 0xF7	; 247
    2f72:	00 83       	st	Z, r16
    2f74:	00 91 23 02 	lds	r16, 0x0223	;  0x800223
    2f78:	10 91 24 02 	lds	r17, 0x0224	;  0x800224
    2f7c:	10 0f       	add	r17, r16
    2f7e:	00 91 25 02 	lds	r16, 0x0225	;  0x800225
    2f82:	01 0f       	add	r16, r17
    2f84:	10 91 26 02 	lds	r17, 0x0226	;  0x800226
    2f88:	10 0f       	add	r17, r16
    2f8a:	00 91 27 02 	lds	r16, 0x0227	;  0x800227
    2f8e:	01 0f       	add	r16, r17
    2f90:	03 95       	inc	r16
    2f92:	69 f4       	brne	.+26     	;  0x2fae
    2f94:	e1 ec       	ldi	r30, 0xC1	; 193
    2f96:	f1 e0       	ldi	r31, 0x01	; 1
    2f98:	00 81       	ld	r16, Z
    2f9a:	0d 7c       	andi	r16, 0xCD	; 205
    2f9c:	00 83       	st	Z, r16
    2f9e:	01 60       	ori	r16, 0x01	; 1
    2fa0:	00 83       	st	Z, r16
    2fa2:	03 fd       	sbrc	r16, 3
    2fa4:	09 c0       	rjmp	.+18     	;  0x2fb8
    2fa6:	00 91 23 02 	lds	r16, 0x0223	;  0x800223
    2faa:	00 38       	cpi	r16, 0x80	; 128
    2fac:	28 f0       	brcs	.+10     	;  0x2fb8
    2fae:	e1 ec       	ldi	r30, 0xC1	; 193
    2fb0:	f1 e0       	ldi	r31, 0x01	; 1
    2fb2:	00 81       	ld	r16, Z
    2fb4:	0e 7f       	andi	r16, 0xFE	; 254
    2fb6:	00 83       	st	Z, r16
    2fb8:	00 e0       	ldi	r16, 0x00	; 0
    2fba:	00 93 2c 02 	sts	0x022C, r16	;  0x80022c
    2fbe:	4f bf       	out	0x3f, r20	; 63
    2fc0:	09 91       	ld	r16, Y+
    2fc2:	19 91       	ld	r17, Y+
    2fc4:	29 91       	ld	r18, Y+
    2fc6:	39 91       	ld	r19, Y+
    2fc8:	49 91       	ld	r20, Y+
    2fca:	e9 91       	ld	r30, Y+
    2fcc:	f9 91       	ld	r31, Y+
    2fce:	18 95       	reti
    2fd0:	ba 93       	st	-Y, r27
    2fd2:	aa 93       	st	-Y, r26
    2fd4:	fa 93       	st	-Y, r31
    2fd6:	ea 93       	st	-Y, r30
    2fd8:	1a 92       	st	-Y, r1
    2fda:	0a 92       	st	-Y, r0
    2fdc:	2a 93       	st	-Y, r18
    2fde:	1a 93       	st	-Y, r17
    2fe0:	0a 93       	st	-Y, r16
    2fe2:	2f b7       	in	r18, 0x3f	; 63
    2fe4:	e1 ec       	ldi	r30, 0xC1	; 193
    2fe6:	f1 e0       	ldi	r31, 0x01	; 1
    2fe8:	00 81       	ld	r16, Z
    2fea:	06 ff       	sbrs	r16, 6
    2fec:	07 c0       	rjmp	.+14     	;  0x2ffc
    2fee:	00 91 a1 01 	lds	r16, 0x01A1	;  0x8001a1
    2ff2:	0c b9       	out	0x0c, r16	; 12
    2ff4:	00 81       	ld	r16, Z
    2ff6:	0f 7b       	andi	r16, 0xBF	; 191
    2ff8:	00 83       	st	Z, r16
    2ffa:	26 c0       	rjmp	.+76     	;  0x3048
    2ffc:	02 ff       	sbrs	r16, 2
    2ffe:	09 c0       	rjmp	.+18     	;  0x3012
    3000:	00 91 29 02 	lds	r16, 0x0229	;  0x800229
    3004:	00 93 a1 01 	sts	0x01A1, r16	;  0x8001a1
    3008:	0c b9       	out	0x0c, r16	; 12
    300a:	55 98       	cbi	0x0a, 5	; 10
    300c:	00 81       	ld	r16, Z
    300e:	0b 7f       	andi	r16, 0xFB	; 251
    3010:	f3 cf       	rjmp	.-26     	;  0x2ff8
    3012:	00 91 28 02 	lds	r16, 0x0228	;  0x800228
    3016:	0a 32       	cpi	r16, 0x2A	; 42
    3018:	b0 f4       	brcc	.+44     	;  0x3046
    301a:	12 e0       	ldi	r17, 0x02	; 2
    301c:	01 9f       	mul	r16, r17
    301e:	f0 01       	movw	r30, r0
    3020:	e3 5b       	subi	r30, 0xB3	; 179
    3022:	fe 4f       	sbci	r31, 0xFE	; 254
    3024:	a0 81       	ld	r26, Z
    3026:	b1 81       	ldd	r27, Z+1	; 0x01
    3028:	0c 91       	ld	r16, X
    302a:	00 93 a1 01 	sts	0x01A1, r16	;  0x8001a1
    302e:	0c b9       	out	0x0c, r16	; 12
    3030:	e3 e2       	ldi	r30, 0x23	; 35
    3032:	f2 e0       	ldi	r31, 0x02	; 2
    3034:	05 81       	ldd	r16, Z+5	; 0x05
    3036:	03 95       	inc	r16
    3038:	05 83       	std	Z+5, r16	; 0x05
    303a:	00 91 a1 01 	lds	r16, 0x01A1	;  0x8001a1
    303e:	16 81       	ldd	r17, Z+6	; 0x06
    3040:	10 1b       	sub	r17, r16
    3042:	16 83       	std	Z+6, r17	; 0x06
    3044:	01 c0       	rjmp	.+2      	;  0x3048
    3046:	55 98       	cbi	0x0a, 5	; 10
    3048:	2f bf       	out	0x3f, r18	; 63
    304a:	09 91       	ld	r16, Y+
    304c:	19 91       	ld	r17, Y+
    304e:	29 91       	ld	r18, Y+
    3050:	09 90       	ld	r0, Y+
    3052:	19 90       	ld	r1, Y+
    3054:	e9 91       	ld	r30, Y+
    3056:	f9 91       	ld	r31, Y+
    3058:	a9 91       	ld	r26, Y+
    305a:	b9 91       	ld	r27, Y+
    305c:	18 95       	reti
    305e:	02 c0       	rjmp	.+4      	;  0x3064
    3060:	01 50       	subi	r16, 0x01	; 1
    3062:	10 40       	sbci	r17, 0x00	; 0
    3064:	20 2f       	mov	r18, r16
    3066:	21 2b       	or	r18, r17
    3068:	d9 f7       	brne	.-10     	;  0x3060
    306a:	08 95       	ret
    306c:	8a 93       	st	-Y, r24
    306e:	fa 93       	st	-Y, r31
    3070:	ea 93       	st	-Y, r30
    3072:	3a 92       	st	-Y, r3
    3074:	2a 92       	st	-Y, r2
    3076:	1a 92       	st	-Y, r1
    3078:	0a 92       	st	-Y, r0
    307a:	7a 93       	st	-Y, r23
    307c:	6a 93       	st	-Y, r22
    307e:	5a 93       	st	-Y, r21
    3080:	4a 93       	st	-Y, r20
    3082:	3a 93       	st	-Y, r19
    3084:	2a 93       	st	-Y, r18
    3086:	1a 93       	st	-Y, r17
    3088:	0a 93       	st	-Y, r16
    308a:	8f b7       	in	r24, 0x3f	; 63
    308c:	04 b5       	in	r16, 0x24	; 36
    308e:	01 54       	subi	r16, 0x41	; 65
    3090:	04 bd       	out	0x24, r16	; 36
    3092:	e3 ed       	ldi	r30, 0xD3	; 211
    3094:	f0 e0       	ldi	r31, 0x00	; 0
    3096:	00 81       	ld	r16, Z
    3098:	03 95       	inc	r16
    309a:	00 83       	st	Z, r16
    309c:	00 91 d2 00 	lds	r16, 0x00D2	;  0x8000d2
    30a0:	00 23       	and	r16, r16
    30a2:	21 f0       	breq	.+8      	;  0x30ac
    30a4:	a8 95       	wdr
    30a6:	00 e0       	ldi	r16, 0x00	; 0
    30a8:	00 93 d2 00 	sts	0x00D2, r16	;  0x8000d2
    30ac:	ee eb       	ldi	r30, 0xBE	; 190
    30ae:	f1 e0       	ldi	r31, 0x01	; 1
    30b0:	00 81       	ld	r16, Z
    30b2:	11 81       	ldd	r17, Z+1	; 0x01
    30b4:	01 2b       	or	r16, r17
    30b6:	31 f0       	breq	.+12     	;  0x30c4
    30b8:	00 81       	ld	r16, Z
    30ba:	11 81       	ldd	r17, Z+1	; 0x01
    30bc:	01 50       	subi	r16, 0x01	; 1
    30be:	10 40       	sbci	r17, 0x00	; 0
    30c0:	00 83       	st	Z, r16
    30c2:	11 83       	std	Z+1, r17	; 0x01
    30c4:	e1 e2       	ldi	r30, 0x21	; 33
    30c6:	f2 e0       	ldi	r31, 0x02	; 2
    30c8:	00 81       	ld	r16, Z
    30ca:	01 60       	ori	r16, 0x01	; 1
    30cc:	00 83       	st	Z, r16
    30ce:	00 91 09 02 	lds	r16, 0x0209	;  0x800209
    30d2:	0f 5b       	subi	r16, 0xBF	; 191
    30d4:	09 f4       	brne	.+2      	;  0x30d8
    30d6:	ef c0       	rjmp	.+478    	;  0x32b6
    30d8:	00 52       	subi	r16, 0x20	; 32
    30da:	09 f4       	brne	.+2      	;  0x30de
    30dc:	c9 c1       	rjmp	.+914    	;  0x3470
    30de:	00 51       	subi	r16, 0x10	; 16
    30e0:	09 f4       	brne	.+2      	;  0x30e4
    30e2:	a3 c2       	rjmp	.+1350   	;  0x362a
    30e4:	08 50       	subi	r16, 0x08	; 8
    30e6:	09 f4       	brne	.+2      	;  0x30ea
    30e8:	79 c3       	rjmp	.+1778   	;  0x37dc
    30ea:	04 50       	subi	r16, 0x04	; 4
    30ec:	09 f4       	brne	.+2      	;  0x30f0
    30ee:	7c c3       	rjmp	.+1784   	;  0x37e8
    30f0:	03 50       	subi	r16, 0x03	; 3
    30f2:	19 f0       	breq	.+6      	;  0x30fa
    30f4:	01 58       	subi	r16, 0x81	; 129
    30f6:	39 f0       	breq	.+14     	;  0x3106
    30f8:	7d c3       	rjmp	.+1786   	;  0x37f4
    30fa:	0f e7       	ldi	r16, 0x7F	; 127
    30fc:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    3100:	00 91 0b 02 	lds	r16, 0x020B	;  0x80020b
    3104:	7c c3       	rjmp	.+1784   	;  0x37fe
    3106:	cc 9b       	sbis	0x19, 4	; 25
    3108:	16 c0       	rjmp	.+44     	;  0x3136
    310a:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    310e:	01 fd       	sbrc	r16, 1
    3110:	04 c0       	rjmp	.+8      	;  0x311a
    3112:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3116:	03 ff       	sbrs	r16, 3
    3118:	0e c0       	rjmp	.+28     	;  0x3136
    311a:	e3 e1       	ldi	r30, 0x13	; 19
    311c:	f2 e0       	ldi	r31, 0x02	; 2
    311e:	00 81       	ld	r16, Z
    3120:	11 81       	ldd	r17, Z+1	; 0x01
    3122:	22 81       	ldd	r18, Z+2	; 0x02
    3124:	33 81       	ldd	r19, Z+3	; 0x03
    3126:	0f 5f       	subi	r16, 0xFF	; 255
    3128:	1f 4f       	sbci	r17, 0xFF	; 255
    312a:	2f 4f       	sbci	r18, 0xFF	; 255
    312c:	3f 4f       	sbci	r19, 0xFF	; 255
    312e:	00 83       	st	Z, r16
    3130:	11 83       	std	Z+1, r17	; 0x01
    3132:	22 83       	std	Z+2, r18	; 0x02
    3134:	33 83       	std	Z+3, r19	; 0x03
    3136:	cc 9b       	sbis	0x19, 4	; 25
    3138:	29 c0       	rjmp	.+82     	;  0x318c
    313a:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    313e:	01 ff       	sbrs	r16, 1
    3140:	25 c0       	rjmp	.+74     	;  0x318c
    3142:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    3146:	06 ff       	sbrs	r16, 6
    3148:	21 c0       	rjmp	.+66     	;  0x318c
    314a:	e3 e1       	ldi	r30, 0x13	; 19
    314c:	f2 e0       	ldi	r31, 0x02	; 2
    314e:	00 81       	ld	r16, Z
    3150:	11 81       	ldd	r17, Z+1	; 0x01
    3152:	22 81       	ldd	r18, Z+2	; 0x02
    3154:	33 81       	ldd	r19, Z+3	; 0x03
    3156:	00 31       	cpi	r16, 0x10	; 16
    3158:	10 40       	sbci	r17, 0x00	; 0
    315a:	20 40       	sbci	r18, 0x00	; 0
    315c:	30 40       	sbci	r19, 0x00	; 0
    315e:	b0 f0       	brcs	.+44     	;  0x318c
    3160:	e5 ef       	ldi	r30, 0xF5	; 245
    3162:	f1 e0       	ldi	r31, 0x01	; 1
    3164:	00 81       	ld	r16, Z
    3166:	00 64       	ori	r16, 0x40	; 64
    3168:	00 83       	st	Z, r16
    316a:	ea eb       	ldi	r30, 0xBA	; 186
    316c:	f0 e0       	ldi	r31, 0x00	; 0
    316e:	00 81       	ld	r16, Z
    3170:	0f 7b       	andi	r16, 0xBF	; 191
    3172:	00 83       	st	Z, r16
    3174:	10 e0       	ldi	r17, 0x00	; 0
    3176:	20 e0       	ldi	r18, 0x00	; 0
    3178:	e3 e1       	ldi	r30, 0x13	; 19
    317a:	f2 e0       	ldi	r31, 0x02	; 2
    317c:	10 83       	st	Z, r17
    317e:	11 83       	std	Z+1, r17	; 0x01
    3180:	12 83       	std	Z+2, r17	; 0x02
    3182:	13 83       	std	Z+3, r17	; 0x03
    3184:	0f e0       	ldi	r16, 0x0F	; 15
    3186:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    318a:	20 c0       	rjmp	.+64     	;  0x31cc
    318c:	cc 9b       	sbis	0x19, 4	; 25
    318e:	15 c0       	rjmp	.+42     	;  0x31ba
    3190:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3194:	03 ff       	sbrs	r16, 3
    3196:	11 c0       	rjmp	.+34     	;  0x31ba
    3198:	e3 e1       	ldi	r30, 0x13	; 19
    319a:	f2 e0       	ldi	r31, 0x02	; 2
    319c:	00 81       	ld	r16, Z
    319e:	11 81       	ldd	r17, Z+1	; 0x01
    31a0:	22 81       	ldd	r18, Z+2	; 0x02
    31a2:	33 81       	ldd	r19, Z+3	; 0x03
    31a4:	00 31       	cpi	r16, 0x10	; 16
    31a6:	40 e0       	ldi	r20, 0x00	; 0
    31a8:	10 40       	sbci	r17, 0x00	; 0
    31aa:	20 40       	sbci	r18, 0x00	; 0
    31ac:	30 40       	sbci	r19, 0x00	; 0
    31ae:	28 f0       	brcs	.+10     	;  0x31ba
    31b0:	40 93 c2 01 	sts	0x01C2, r20	;  0x8001c2
    31b4:	20 e0       	ldi	r18, 0x00	; 0
    31b6:	10 e0       	ldi	r17, 0x00	; 0
    31b8:	e5 cf       	rjmp	.-54     	;  0x3184
    31ba:	cc 99       	sbic	0x19, 4	; 25
    31bc:	07 c0       	rjmp	.+14     	;  0x31cc
    31be:	00 e0       	ldi	r16, 0x00	; 0
    31c0:	e3 e1       	ldi	r30, 0x13	; 19
    31c2:	f2 e0       	ldi	r31, 0x02	; 2
    31c4:	00 83       	st	Z, r16
    31c6:	01 83       	std	Z+1, r16	; 0x01
    31c8:	02 83       	std	Z+2, r16	; 0x02
    31ca:	03 83       	std	Z+3, r16	; 0x03
    31cc:	cc 9b       	sbis	0x19, 4	; 25
    31ce:	17 c0       	rjmp	.+46     	;  0x31fe
    31d0:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    31d4:	01 fd       	sbrc	r16, 1
    31d6:	13 c0       	rjmp	.+38     	;  0x31fe
    31d8:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    31dc:	03 fd       	sbrc	r16, 3
    31de:	0f c0       	rjmp	.+30     	;  0x31fe
    31e0:	e0 ea       	ldi	r30, 0xA0	; 160
    31e2:	f0 e0       	ldi	r31, 0x00	; 0
    31e4:	00 81       	ld	r16, Z
    31e6:	11 81       	ldd	r17, Z+1	; 0x01
    31e8:	22 81       	ldd	r18, Z+2	; 0x02
    31ea:	33 81       	ldd	r19, Z+3	; 0x03
    31ec:	0f 5f       	subi	r16, 0xFF	; 255
    31ee:	1f 4f       	sbci	r17, 0xFF	; 255
    31f0:	2f 4f       	sbci	r18, 0xFF	; 255
    31f2:	3f 4f       	sbci	r19, 0xFF	; 255
    31f4:	00 83       	st	Z, r16
    31f6:	11 83       	std	Z+1, r17	; 0x01
    31f8:	22 83       	std	Z+2, r18	; 0x02
    31fa:	33 83       	std	Z+3, r19	; 0x03
    31fc:	56 c0       	rjmp	.+172    	;  0x32aa
    31fe:	e4 ef       	ldi	r30, 0xF4	; 244
    3200:	f1 e0       	ldi	r31, 0x01	; 1
    3202:	00 81       	ld	r16, Z
    3204:	0f 77       	andi	r16, 0x7F	; 127
    3206:	00 83       	st	Z, r16
    3208:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    320c:	02 fd       	sbrc	r16, 2
    320e:	41 c0       	rjmp	.+130    	;  0x3292
    3210:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3214:	03 fd       	sbrc	r16, 3
    3216:	3d c0       	rjmp	.+122    	;  0x3292
    3218:	e0 ea       	ldi	r30, 0xA0	; 160
    321a:	f0 e0       	ldi	r31, 0x00	; 0
    321c:	00 81       	ld	r16, Z
    321e:	11 81       	ldd	r17, Z+1	; 0x01
    3220:	22 81       	ldd	r18, Z+2	; 0x02
    3222:	33 81       	ldd	r19, Z+3	; 0x03
    3224:	00 31       	cpi	r16, 0x10	; 16
    3226:	10 40       	sbci	r17, 0x00	; 0
    3228:	20 40       	sbci	r18, 0x00	; 0
    322a:	30 40       	sbci	r19, 0x00	; 0
    322c:	90 f1       	brcs	.+100    	;  0x3292
    322e:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3232:	01 fd       	sbrc	r16, 1
    3234:	2e c0       	rjmp	.+92     	;  0x3292
    3236:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    323a:	00 fd       	sbrc	r16, 0
    323c:	2a c0       	rjmp	.+84     	;  0x3292
    323e:	e4 ea       	ldi	r30, 0xA4	; 164
    3240:	f0 e0       	ldi	r31, 0x00	; 0
    3242:	00 81       	ld	r16, Z
    3244:	11 81       	ldd	r17, Z+1	; 0x01
    3246:	22 81       	ldd	r18, Z+2	; 0x02
    3248:	33 81       	ldd	r19, Z+3	; 0x03
    324a:	01 2b       	or	r16, r17
    324c:	02 2b       	or	r16, r18
    324e:	03 2b       	or	r16, r19
    3250:	01 f5       	brne	.+64     	;  0x3292
    3252:	20 e0       	ldi	r18, 0x00	; 0
    3254:	10 e0       	ldi	r17, 0x00	; 0
    3256:	0f e0       	ldi	r16, 0x0F	; 15
    3258:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    325c:	00 91 f4 01 	lds	r16, 0x01F4	;  0x8001f4
    3260:	07 fd       	sbrc	r16, 7
    3262:	09 c0       	rjmp	.+18     	;  0x3276
    3264:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    3268:	06 fd       	sbrc	r16, 6
    326a:	05 c0       	rjmp	.+10     	;  0x3276
    326c:	e4 ef       	ldi	r30, 0xF4	; 244
    326e:	f1 e0       	ldi	r31, 0x01	; 1
    3270:	00 81       	ld	r16, Z
    3272:	04 68       	ori	r16, 0x84	; 132
    3274:	00 83       	st	Z, r16
    3276:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    327a:	06 ff       	sbrs	r16, 6
    327c:	0a c0       	rjmp	.+20     	;  0x3292
    327e:	e5 ef       	ldi	r30, 0xF5	; 245
    3280:	f1 e0       	ldi	r31, 0x01	; 1
    3282:	00 81       	ld	r16, Z
    3284:	00 64       	ori	r16, 0x40	; 64
    3286:	00 83       	st	Z, r16
    3288:	ea eb       	ldi	r30, 0xBA	; 186
    328a:	f0 e0       	ldi	r31, 0x00	; 0
    328c:	00 81       	ld	r16, Z
    328e:	0f 7b       	andi	r16, 0xBF	; 191
    3290:	00 83       	st	Z, r16
    3292:	00 e0       	ldi	r16, 0x00	; 0
    3294:	e0 ea       	ldi	r30, 0xA0	; 160
    3296:	f0 e0       	ldi	r31, 0x00	; 0
    3298:	00 83       	st	Z, r16
    329a:	01 83       	std	Z+1, r16	; 0x01
    329c:	02 83       	std	Z+2, r16	; 0x02
    329e:	03 83       	std	Z+3, r16	; 0x03
    32a0:	e0 ec       	ldi	r30, 0xC0	; 192
    32a2:	f0 e0       	ldi	r31, 0x00	; 0
    32a4:	00 81       	ld	r16, Z
    32a6:	0e 7f       	andi	r16, 0xFE	; 254
    32a8:	00 83       	st	Z, r16
    32aa:	0f eb       	ldi	r16, 0xBF	; 191
    32ac:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    32b0:	00 91 0c 02 	lds	r16, 0x020C	;  0x80020c
    32b4:	a4 c2       	rjmp	.+1352   	;  0x37fe
    32b6:	cc 9b       	sbis	0x19, 4	; 25
    32b8:	16 c0       	rjmp	.+44     	;  0x32e6
    32ba:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    32be:	01 fd       	sbrc	r16, 1
    32c0:	04 c0       	rjmp	.+8      	;  0x32ca
    32c2:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    32c6:	03 ff       	sbrs	r16, 3
    32c8:	0e c0       	rjmp	.+28     	;  0x32e6
    32ca:	e7 e1       	ldi	r30, 0x17	; 23
    32cc:	f2 e0       	ldi	r31, 0x02	; 2
    32ce:	00 81       	ld	r16, Z
    32d0:	11 81       	ldd	r17, Z+1	; 0x01
    32d2:	22 81       	ldd	r18, Z+2	; 0x02
    32d4:	33 81       	ldd	r19, Z+3	; 0x03
    32d6:	0f 5f       	subi	r16, 0xFF	; 255
    32d8:	1f 4f       	sbci	r17, 0xFF	; 255
    32da:	2f 4f       	sbci	r18, 0xFF	; 255
    32dc:	3f 4f       	sbci	r19, 0xFF	; 255
    32de:	00 83       	st	Z, r16
    32e0:	11 83       	std	Z+1, r17	; 0x01
    32e2:	22 83       	std	Z+2, r18	; 0x02
    32e4:	33 83       	std	Z+3, r19	; 0x03
    32e6:	cc 9b       	sbis	0x19, 4	; 25
    32e8:	29 c0       	rjmp	.+82     	;  0x333c
    32ea:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    32ee:	01 ff       	sbrs	r16, 1
    32f0:	25 c0       	rjmp	.+74     	;  0x333c
    32f2:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    32f6:	06 ff       	sbrs	r16, 6
    32f8:	21 c0       	rjmp	.+66     	;  0x333c
    32fa:	e7 e1       	ldi	r30, 0x17	; 23
    32fc:	f2 e0       	ldi	r31, 0x02	; 2
    32fe:	00 81       	ld	r16, Z
    3300:	11 81       	ldd	r17, Z+1	; 0x01
    3302:	22 81       	ldd	r18, Z+2	; 0x02
    3304:	33 81       	ldd	r19, Z+3	; 0x03
    3306:	00 31       	cpi	r16, 0x10	; 16
    3308:	10 40       	sbci	r17, 0x00	; 0
    330a:	20 40       	sbci	r18, 0x00	; 0
    330c:	30 40       	sbci	r19, 0x00	; 0
    330e:	b0 f0       	brcs	.+44     	;  0x333c
    3310:	e5 ef       	ldi	r30, 0xF5	; 245
    3312:	f1 e0       	ldi	r31, 0x01	; 1
    3314:	00 81       	ld	r16, Z
    3316:	00 64       	ori	r16, 0x40	; 64
    3318:	00 83       	st	Z, r16
    331a:	ea eb       	ldi	r30, 0xBA	; 186
    331c:	f0 e0       	ldi	r31, 0x00	; 0
    331e:	00 81       	ld	r16, Z
    3320:	0f 7b       	andi	r16, 0xBF	; 191
    3322:	00 83       	st	Z, r16
    3324:	10 e0       	ldi	r17, 0x00	; 0
    3326:	20 e0       	ldi	r18, 0x00	; 0
    3328:	e7 e1       	ldi	r30, 0x17	; 23
    332a:	f2 e0       	ldi	r31, 0x02	; 2
    332c:	10 83       	st	Z, r17
    332e:	11 83       	std	Z+1, r17	; 0x01
    3330:	12 83       	std	Z+2, r17	; 0x02
    3332:	13 83       	std	Z+3, r17	; 0x03
    3334:	0f e0       	ldi	r16, 0x0F	; 15
    3336:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    333a:	20 c0       	rjmp	.+64     	;  0x337c
    333c:	cc 9b       	sbis	0x19, 4	; 25
    333e:	15 c0       	rjmp	.+42     	;  0x336a
    3340:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3344:	03 ff       	sbrs	r16, 3
    3346:	11 c0       	rjmp	.+34     	;  0x336a
    3348:	e7 e1       	ldi	r30, 0x17	; 23
    334a:	f2 e0       	ldi	r31, 0x02	; 2
    334c:	00 81       	ld	r16, Z
    334e:	11 81       	ldd	r17, Z+1	; 0x01
    3350:	22 81       	ldd	r18, Z+2	; 0x02
    3352:	33 81       	ldd	r19, Z+3	; 0x03
    3354:	00 31       	cpi	r16, 0x10	; 16
    3356:	40 e0       	ldi	r20, 0x00	; 0
    3358:	10 40       	sbci	r17, 0x00	; 0
    335a:	20 40       	sbci	r18, 0x00	; 0
    335c:	30 40       	sbci	r19, 0x00	; 0
    335e:	28 f0       	brcs	.+10     	;  0x336a
    3360:	40 93 c2 01 	sts	0x01C2, r20	;  0x8001c2
    3364:	20 e0       	ldi	r18, 0x00	; 0
    3366:	10 e0       	ldi	r17, 0x00	; 0
    3368:	e5 cf       	rjmp	.-54     	;  0x3334
    336a:	cc 99       	sbic	0x19, 4	; 25
    336c:	07 c0       	rjmp	.+14     	;  0x337c
    336e:	00 e0       	ldi	r16, 0x00	; 0
    3370:	e7 e1       	ldi	r30, 0x17	; 23
    3372:	f2 e0       	ldi	r31, 0x02	; 2
    3374:	00 83       	st	Z, r16
    3376:	01 83       	std	Z+1, r16	; 0x01
    3378:	02 83       	std	Z+2, r16	; 0x02
    337a:	03 83       	std	Z+3, r16	; 0x03
    337c:	cc 9b       	sbis	0x19, 4	; 25
    337e:	17 c0       	rjmp	.+46     	;  0x33ae
    3380:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3384:	01 fd       	sbrc	r16, 1
    3386:	13 c0       	rjmp	.+38     	;  0x33ae
    3388:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    338c:	03 fd       	sbrc	r16, 3
    338e:	0f c0       	rjmp	.+30     	;  0x33ae
    3390:	e4 ea       	ldi	r30, 0xA4	; 164
    3392:	f0 e0       	ldi	r31, 0x00	; 0
    3394:	00 81       	ld	r16, Z
    3396:	11 81       	ldd	r17, Z+1	; 0x01
    3398:	22 81       	ldd	r18, Z+2	; 0x02
    339a:	33 81       	ldd	r19, Z+3	; 0x03
    339c:	0f 5f       	subi	r16, 0xFF	; 255
    339e:	1f 4f       	sbci	r17, 0xFF	; 255
    33a0:	2f 4f       	sbci	r18, 0xFF	; 255
    33a2:	3f 4f       	sbci	r19, 0xFF	; 255
    33a4:	00 83       	st	Z, r16
    33a6:	11 83       	std	Z+1, r17	; 0x01
    33a8:	22 83       	std	Z+2, r18	; 0x02
    33aa:	33 83       	std	Z+3, r19	; 0x03
    33ac:	5b c0       	rjmp	.+182    	;  0x3464
    33ae:	e5 ef       	ldi	r30, 0xF5	; 245
    33b0:	f1 e0       	ldi	r31, 0x01	; 1
    33b2:	00 81       	ld	r16, Z
    33b4:	0d 7f       	andi	r16, 0xFD	; 253
    33b6:	00 83       	st	Z, r16
    33b8:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    33bc:	02 fd       	sbrc	r16, 2
    33be:	46 c0       	rjmp	.+140    	;  0x344c
    33c0:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    33c4:	03 fd       	sbrc	r16, 3
    33c6:	42 c0       	rjmp	.+132    	;  0x344c
    33c8:	e4 ea       	ldi	r30, 0xA4	; 164
    33ca:	f0 e0       	ldi	r31, 0x00	; 0
    33cc:	00 81       	ld	r16, Z
    33ce:	11 81       	ldd	r17, Z+1	; 0x01
    33d0:	22 81       	ldd	r18, Z+2	; 0x02
    33d2:	33 81       	ldd	r19, Z+3	; 0x03
    33d4:	00 31       	cpi	r16, 0x10	; 16
    33d6:	10 40       	sbci	r17, 0x00	; 0
    33d8:	20 40       	sbci	r18, 0x00	; 0
    33da:	30 40       	sbci	r19, 0x00	; 0
    33dc:	b8 f1       	brcs	.+110    	;  0x344c
    33de:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    33e2:	01 fd       	sbrc	r16, 1
    33e4:	33 c0       	rjmp	.+102    	;  0x344c
    33e6:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    33ea:	00 fd       	sbrc	r16, 0
    33ec:	2f c0       	rjmp	.+94     	;  0x344c
    33ee:	e0 ea       	ldi	r30, 0xA0	; 160
    33f0:	f0 e0       	ldi	r31, 0x00	; 0
    33f2:	00 81       	ld	r16, Z
    33f4:	11 81       	ldd	r17, Z+1	; 0x01
    33f6:	22 81       	ldd	r18, Z+2	; 0x02
    33f8:	33 81       	ldd	r19, Z+3	; 0x03
    33fa:	01 2b       	or	r16, r17
    33fc:	02 2b       	or	r16, r18
    33fe:	03 2b       	or	r16, r19
    3400:	29 f5       	brne	.+74     	;  0x344c
    3402:	20 e0       	ldi	r18, 0x00	; 0
    3404:	10 e0       	ldi	r17, 0x00	; 0
    3406:	0f e0       	ldi	r16, 0x0F	; 15
    3408:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    340c:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
    3410:	01 fd       	sbrc	r16, 1
    3412:	0e c0       	rjmp	.+28     	;  0x3430
    3414:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    3418:	06 fd       	sbrc	r16, 6
    341a:	0a c0       	rjmp	.+20     	;  0x3430
    341c:	e4 ef       	ldi	r30, 0xF4	; 244
    341e:	f1 e0       	ldi	r31, 0x01	; 1
    3420:	00 81       	ld	r16, Z
    3422:	00 61       	ori	r16, 0x10	; 16
    3424:	00 83       	st	Z, r16
    3426:	e5 ef       	ldi	r30, 0xF5	; 245
    3428:	f1 e0       	ldi	r31, 0x01	; 1
    342a:	00 81       	ld	r16, Z
    342c:	02 60       	ori	r16, 0x02	; 2
    342e:	00 83       	st	Z, r16
    3430:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    3434:	06 ff       	sbrs	r16, 6
    3436:	0a c0       	rjmp	.+20     	;  0x344c
    3438:	e5 ef       	ldi	r30, 0xF5	; 245
    343a:	f1 e0       	ldi	r31, 0x01	; 1
    343c:	00 81       	ld	r16, Z
    343e:	00 64       	ori	r16, 0x40	; 64
    3440:	00 83       	st	Z, r16
    3442:	ea eb       	ldi	r30, 0xBA	; 186
    3444:	f0 e0       	ldi	r31, 0x00	; 0
    3446:	00 81       	ld	r16, Z
    3448:	0f 7b       	andi	r16, 0xBF	; 191
    344a:	00 83       	st	Z, r16
    344c:	00 e0       	ldi	r16, 0x00	; 0
    344e:	e4 ea       	ldi	r30, 0xA4	; 164
    3450:	f0 e0       	ldi	r31, 0x00	; 0
    3452:	00 83       	st	Z, r16
    3454:	01 83       	std	Z+1, r16	; 0x01
    3456:	02 83       	std	Z+2, r16	; 0x02
    3458:	03 83       	std	Z+3, r16	; 0x03
    345a:	e1 e2       	ldi	r30, 0x21	; 33
    345c:	f2 e0       	ldi	r31, 0x02	; 2
    345e:	00 81       	ld	r16, Z
    3460:	0f 77       	andi	r16, 0x7F	; 127
    3462:	00 83       	st	Z, r16
    3464:	0f ed       	ldi	r16, 0xDF	; 223
    3466:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    346a:	00 91 0d 02 	lds	r16, 0x020D	;  0x80020d
    346e:	c7 c1       	rjmp	.+910    	;  0x37fe
    3470:	cc 9b       	sbis	0x19, 4	; 25
    3472:	16 c0       	rjmp	.+44     	;  0x34a0
    3474:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3478:	01 fd       	sbrc	r16, 1
    347a:	04 c0       	rjmp	.+8      	;  0x3484
    347c:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3480:	03 ff       	sbrs	r16, 3
    3482:	0e c0       	rjmp	.+28     	;  0x34a0
    3484:	e4 eb       	ldi	r30, 0xB4	; 180
    3486:	f0 e0       	ldi	r31, 0x00	; 0
    3488:	00 81       	ld	r16, Z
    348a:	11 81       	ldd	r17, Z+1	; 0x01
    348c:	22 81       	ldd	r18, Z+2	; 0x02
    348e:	33 81       	ldd	r19, Z+3	; 0x03
    3490:	0f 5f       	subi	r16, 0xFF	; 255
    3492:	1f 4f       	sbci	r17, 0xFF	; 255
    3494:	2f 4f       	sbci	r18, 0xFF	; 255
    3496:	3f 4f       	sbci	r19, 0xFF	; 255
    3498:	00 83       	st	Z, r16
    349a:	11 83       	std	Z+1, r17	; 0x01
    349c:	22 83       	std	Z+2, r18	; 0x02
    349e:	33 83       	std	Z+3, r19	; 0x03
    34a0:	cc 9b       	sbis	0x19, 4	; 25
    34a2:	29 c0       	rjmp	.+82     	;  0x34f6
    34a4:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    34a8:	01 ff       	sbrs	r16, 1
    34aa:	25 c0       	rjmp	.+74     	;  0x34f6
    34ac:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    34b0:	06 ff       	sbrs	r16, 6
    34b2:	21 c0       	rjmp	.+66     	;  0x34f6
    34b4:	e4 eb       	ldi	r30, 0xB4	; 180
    34b6:	f0 e0       	ldi	r31, 0x00	; 0
    34b8:	00 81       	ld	r16, Z
    34ba:	11 81       	ldd	r17, Z+1	; 0x01
    34bc:	22 81       	ldd	r18, Z+2	; 0x02
    34be:	33 81       	ldd	r19, Z+3	; 0x03
    34c0:	00 31       	cpi	r16, 0x10	; 16
    34c2:	10 40       	sbci	r17, 0x00	; 0
    34c4:	20 40       	sbci	r18, 0x00	; 0
    34c6:	30 40       	sbci	r19, 0x00	; 0
    34c8:	b0 f0       	brcs	.+44     	;  0x34f6
    34ca:	e5 ef       	ldi	r30, 0xF5	; 245
    34cc:	f1 e0       	ldi	r31, 0x01	; 1
    34ce:	00 81       	ld	r16, Z
    34d0:	00 64       	ori	r16, 0x40	; 64
    34d2:	00 83       	st	Z, r16
    34d4:	ea eb       	ldi	r30, 0xBA	; 186
    34d6:	f0 e0       	ldi	r31, 0x00	; 0
    34d8:	00 81       	ld	r16, Z
    34da:	0f 7b       	andi	r16, 0xBF	; 191
    34dc:	00 83       	st	Z, r16
    34de:	10 e0       	ldi	r17, 0x00	; 0
    34e0:	20 e0       	ldi	r18, 0x00	; 0
    34e2:	e4 eb       	ldi	r30, 0xB4	; 180
    34e4:	f0 e0       	ldi	r31, 0x00	; 0
    34e6:	10 83       	st	Z, r17
    34e8:	11 83       	std	Z+1, r17	; 0x01
    34ea:	12 83       	std	Z+2, r17	; 0x02
    34ec:	13 83       	std	Z+3, r17	; 0x03
    34ee:	0f e0       	ldi	r16, 0x0F	; 15
    34f0:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    34f4:	20 c0       	rjmp	.+64     	;  0x3536
    34f6:	cc 9b       	sbis	0x19, 4	; 25
    34f8:	15 c0       	rjmp	.+42     	;  0x3524
    34fa:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    34fe:	03 ff       	sbrs	r16, 3
    3500:	11 c0       	rjmp	.+34     	;  0x3524
    3502:	e4 eb       	ldi	r30, 0xB4	; 180
    3504:	f0 e0       	ldi	r31, 0x00	; 0
    3506:	00 81       	ld	r16, Z
    3508:	11 81       	ldd	r17, Z+1	; 0x01
    350a:	22 81       	ldd	r18, Z+2	; 0x02
    350c:	33 81       	ldd	r19, Z+3	; 0x03
    350e:	00 31       	cpi	r16, 0x10	; 16
    3510:	40 e0       	ldi	r20, 0x00	; 0
    3512:	10 40       	sbci	r17, 0x00	; 0
    3514:	20 40       	sbci	r18, 0x00	; 0
    3516:	30 40       	sbci	r19, 0x00	; 0
    3518:	28 f0       	brcs	.+10     	;  0x3524
    351a:	40 93 c2 01 	sts	0x01C2, r20	;  0x8001c2
    351e:	20 e0       	ldi	r18, 0x00	; 0
    3520:	10 e0       	ldi	r17, 0x00	; 0
    3522:	e5 cf       	rjmp	.-54     	;  0x34ee
    3524:	cc 99       	sbic	0x19, 4	; 25
    3526:	07 c0       	rjmp	.+14     	;  0x3536
    3528:	00 e0       	ldi	r16, 0x00	; 0
    352a:	e4 eb       	ldi	r30, 0xB4	; 180
    352c:	f0 e0       	ldi	r31, 0x00	; 0
    352e:	00 83       	st	Z, r16
    3530:	01 83       	std	Z+1, r16	; 0x01
    3532:	02 83       	std	Z+2, r16	; 0x02
    3534:	03 83       	std	Z+3, r16	; 0x03
    3536:	cc 9b       	sbis	0x19, 4	; 25
    3538:	17 c0       	rjmp	.+46     	;  0x3568
    353a:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    353e:	01 fd       	sbrc	r16, 1
    3540:	13 c0       	rjmp	.+38     	;  0x3568
    3542:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3546:	03 fd       	sbrc	r16, 3
    3548:	0f c0       	rjmp	.+30     	;  0x3568
    354a:	ec ea       	ldi	r30, 0xAC	; 172
    354c:	f0 e0       	ldi	r31, 0x00	; 0
    354e:	00 81       	ld	r16, Z
    3550:	11 81       	ldd	r17, Z+1	; 0x01
    3552:	22 81       	ldd	r18, Z+2	; 0x02
    3554:	33 81       	ldd	r19, Z+3	; 0x03
    3556:	0f 5f       	subi	r16, 0xFF	; 255
    3558:	1f 4f       	sbci	r17, 0xFF	; 255
    355a:	2f 4f       	sbci	r18, 0xFF	; 255
    355c:	3f 4f       	sbci	r19, 0xFF	; 255
    355e:	00 83       	st	Z, r16
    3560:	11 83       	std	Z+1, r17	; 0x01
    3562:	22 83       	std	Z+2, r18	; 0x02
    3564:	33 83       	std	Z+3, r19	; 0x03
    3566:	5b c0       	rjmp	.+182    	;  0x361e
    3568:	e4 ef       	ldi	r30, 0xF4	; 244
    356a:	f1 e0       	ldi	r31, 0x01	; 1
    356c:	00 81       	ld	r16, Z
    356e:	0f 7b       	andi	r16, 0xBF	; 191
    3570:	00 83       	st	Z, r16
    3572:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    3576:	02 fd       	sbrc	r16, 2
    3578:	41 c0       	rjmp	.+130    	;  0x35fc
    357a:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    357e:	03 fd       	sbrc	r16, 3
    3580:	3d c0       	rjmp	.+122    	;  0x35fc
    3582:	ec ea       	ldi	r30, 0xAC	; 172
    3584:	f0 e0       	ldi	r31, 0x00	; 0
    3586:	00 81       	ld	r16, Z
    3588:	11 81       	ldd	r17, Z+1	; 0x01
    358a:	22 81       	ldd	r18, Z+2	; 0x02
    358c:	33 81       	ldd	r19, Z+3	; 0x03
    358e:	00 31       	cpi	r16, 0x10	; 16
    3590:	10 40       	sbci	r17, 0x00	; 0
    3592:	20 40       	sbci	r18, 0x00	; 0
    3594:	30 40       	sbci	r19, 0x00	; 0
    3596:	90 f1       	brcs	.+100    	;  0x35fc
    3598:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    359c:	01 fd       	sbrc	r16, 1
    359e:	2e c0       	rjmp	.+92     	;  0x35fc
    35a0:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    35a4:	05 fd       	sbrc	r16, 5
    35a6:	2a c0       	rjmp	.+84     	;  0x35fc
    35a8:	e8 ea       	ldi	r30, 0xA8	; 168
    35aa:	f0 e0       	ldi	r31, 0x00	; 0
    35ac:	00 81       	ld	r16, Z
    35ae:	11 81       	ldd	r17, Z+1	; 0x01
    35b0:	22 81       	ldd	r18, Z+2	; 0x02
    35b2:	33 81       	ldd	r19, Z+3	; 0x03
    35b4:	01 2b       	or	r16, r17
    35b6:	02 2b       	or	r16, r18
    35b8:	03 2b       	or	r16, r19
    35ba:	01 f5       	brne	.+64     	;  0x35fc
    35bc:	20 e0       	ldi	r18, 0x00	; 0
    35be:	10 e0       	ldi	r17, 0x00	; 0
    35c0:	0f e0       	ldi	r16, 0x0F	; 15
    35c2:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    35c6:	00 91 f4 01 	lds	r16, 0x01F4	;  0x8001f4
    35ca:	06 fd       	sbrc	r16, 6
    35cc:	09 c0       	rjmp	.+18     	;  0x35e0
    35ce:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    35d2:	06 fd       	sbrc	r16, 6
    35d4:	05 c0       	rjmp	.+10     	;  0x35e0
    35d6:	e4 ef       	ldi	r30, 0xF4	; 244
    35d8:	f1 e0       	ldi	r31, 0x01	; 1
    35da:	00 81       	ld	r16, Z
    35dc:	02 64       	ori	r16, 0x42	; 66
    35de:	00 83       	st	Z, r16
    35e0:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    35e4:	06 ff       	sbrs	r16, 6
    35e6:	0a c0       	rjmp	.+20     	;  0x35fc
    35e8:	e5 ef       	ldi	r30, 0xF5	; 245
    35ea:	f1 e0       	ldi	r31, 0x01	; 1
    35ec:	00 81       	ld	r16, Z
    35ee:	00 64       	ori	r16, 0x40	; 64
    35f0:	00 83       	st	Z, r16
    35f2:	ea eb       	ldi	r30, 0xBA	; 186
    35f4:	f0 e0       	ldi	r31, 0x00	; 0
    35f6:	00 81       	ld	r16, Z
    35f8:	0f 7b       	andi	r16, 0xBF	; 191
    35fa:	00 83       	st	Z, r16
    35fc:	00 e0       	ldi	r16, 0x00	; 0
    35fe:	ec ea       	ldi	r30, 0xAC	; 172
    3600:	f0 e0       	ldi	r31, 0x00	; 0
    3602:	00 83       	st	Z, r16
    3604:	01 83       	std	Z+1, r16	; 0x01
    3606:	02 83       	std	Z+2, r16	; 0x02
    3608:	03 83       	std	Z+3, r16	; 0x03
    360a:	ef eb       	ldi	r30, 0xBF	; 191
    360c:	f0 e0       	ldi	r31, 0x00	; 0
    360e:	00 81       	ld	r16, Z
    3610:	0f 7e       	andi	r16, 0xEF	; 239
    3612:	00 83       	st	Z, r16
    3614:	e1 e2       	ldi	r30, 0x21	; 33
    3616:	f2 e0       	ldi	r31, 0x02	; 2
    3618:	00 81       	ld	r16, Z
    361a:	0f 7d       	andi	r16, 0xDF	; 223
    361c:	00 83       	st	Z, r16
    361e:	0f ee       	ldi	r16, 0xEF	; 239
    3620:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    3624:	00 91 0e 02 	lds	r16, 0x020E	;  0x80020e
    3628:	ea c0       	rjmp	.+468    	;  0x37fe
    362a:	cc 9b       	sbis	0x19, 4	; 25
    362c:	16 c0       	rjmp	.+44     	;  0x365a
    362e:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3632:	01 fd       	sbrc	r16, 1
    3634:	04 c0       	rjmp	.+8      	;  0x363e
    3636:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    363a:	03 ff       	sbrs	r16, 3
    363c:	0e c0       	rjmp	.+28     	;  0x365a
    363e:	e0 eb       	ldi	r30, 0xB0	; 176
    3640:	f0 e0       	ldi	r31, 0x00	; 0
    3642:	00 81       	ld	r16, Z
    3644:	11 81       	ldd	r17, Z+1	; 0x01
    3646:	22 81       	ldd	r18, Z+2	; 0x02
    3648:	33 81       	ldd	r19, Z+3	; 0x03
    364a:	0f 5f       	subi	r16, 0xFF	; 255
    364c:	1f 4f       	sbci	r17, 0xFF	; 255
    364e:	2f 4f       	sbci	r18, 0xFF	; 255
    3650:	3f 4f       	sbci	r19, 0xFF	; 255
    3652:	00 83       	st	Z, r16
    3654:	11 83       	std	Z+1, r17	; 0x01
    3656:	22 83       	std	Z+2, r18	; 0x02
    3658:	33 83       	std	Z+3, r19	; 0x03
    365a:	cc 9b       	sbis	0x19, 4	; 25
    365c:	29 c0       	rjmp	.+82     	;  0x36b0
    365e:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3662:	01 ff       	sbrs	r16, 1
    3664:	25 c0       	rjmp	.+74     	;  0x36b0
    3666:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    366a:	06 ff       	sbrs	r16, 6
    366c:	21 c0       	rjmp	.+66     	;  0x36b0
    366e:	e0 eb       	ldi	r30, 0xB0	; 176
    3670:	f0 e0       	ldi	r31, 0x00	; 0
    3672:	00 81       	ld	r16, Z
    3674:	11 81       	ldd	r17, Z+1	; 0x01
    3676:	22 81       	ldd	r18, Z+2	; 0x02
    3678:	33 81       	ldd	r19, Z+3	; 0x03
    367a:	00 31       	cpi	r16, 0x10	; 16
    367c:	10 40       	sbci	r17, 0x00	; 0
    367e:	20 40       	sbci	r18, 0x00	; 0
    3680:	30 40       	sbci	r19, 0x00	; 0
    3682:	b0 f0       	brcs	.+44     	;  0x36b0
    3684:	e5 ef       	ldi	r30, 0xF5	; 245
    3686:	f1 e0       	ldi	r31, 0x01	; 1
    3688:	00 81       	ld	r16, Z
    368a:	00 64       	ori	r16, 0x40	; 64
    368c:	00 83       	st	Z, r16
    368e:	ea eb       	ldi	r30, 0xBA	; 186
    3690:	f0 e0       	ldi	r31, 0x00	; 0
    3692:	00 81       	ld	r16, Z
    3694:	0f 7b       	andi	r16, 0xBF	; 191
    3696:	00 83       	st	Z, r16
    3698:	10 e0       	ldi	r17, 0x00	; 0
    369a:	20 e0       	ldi	r18, 0x00	; 0
    369c:	e0 eb       	ldi	r30, 0xB0	; 176
    369e:	f0 e0       	ldi	r31, 0x00	; 0
    36a0:	10 83       	st	Z, r17
    36a2:	11 83       	std	Z+1, r17	; 0x01
    36a4:	12 83       	std	Z+2, r17	; 0x02
    36a6:	13 83       	std	Z+3, r17	; 0x03
    36a8:	0f e0       	ldi	r16, 0x0F	; 15
    36aa:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    36ae:	20 c0       	rjmp	.+64     	;  0x36f0
    36b0:	cc 9b       	sbis	0x19, 4	; 25
    36b2:	15 c0       	rjmp	.+42     	;  0x36de
    36b4:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    36b8:	03 ff       	sbrs	r16, 3
    36ba:	11 c0       	rjmp	.+34     	;  0x36de
    36bc:	e0 eb       	ldi	r30, 0xB0	; 176
    36be:	f0 e0       	ldi	r31, 0x00	; 0
    36c0:	00 81       	ld	r16, Z
    36c2:	11 81       	ldd	r17, Z+1	; 0x01
    36c4:	22 81       	ldd	r18, Z+2	; 0x02
    36c6:	33 81       	ldd	r19, Z+3	; 0x03
    36c8:	00 31       	cpi	r16, 0x10	; 16
    36ca:	40 e0       	ldi	r20, 0x00	; 0
    36cc:	10 40       	sbci	r17, 0x00	; 0
    36ce:	20 40       	sbci	r18, 0x00	; 0
    36d0:	30 40       	sbci	r19, 0x00	; 0
    36d2:	28 f0       	brcs	.+10     	;  0x36de
    36d4:	40 93 c2 01 	sts	0x01C2, r20	;  0x8001c2
    36d8:	20 e0       	ldi	r18, 0x00	; 0
    36da:	10 e0       	ldi	r17, 0x00	; 0
    36dc:	e5 cf       	rjmp	.-54     	;  0x36a8
    36de:	cc 99       	sbic	0x19, 4	; 25
    36e0:	07 c0       	rjmp	.+14     	;  0x36f0
    36e2:	00 e0       	ldi	r16, 0x00	; 0
    36e4:	e0 eb       	ldi	r30, 0xB0	; 176
    36e6:	f0 e0       	ldi	r31, 0x00	; 0
    36e8:	00 83       	st	Z, r16
    36ea:	01 83       	std	Z+1, r16	; 0x01
    36ec:	02 83       	std	Z+2, r16	; 0x02
    36ee:	03 83       	std	Z+3, r16	; 0x03
    36f0:	cc 9b       	sbis	0x19, 4	; 25
    36f2:	17 c0       	rjmp	.+46     	;  0x3722
    36f4:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    36f8:	01 fd       	sbrc	r16, 1
    36fa:	13 c0       	rjmp	.+38     	;  0x3722
    36fc:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3700:	03 fd       	sbrc	r16, 3
    3702:	0f c0       	rjmp	.+30     	;  0x3722
    3704:	e8 ea       	ldi	r30, 0xA8	; 168
    3706:	f0 e0       	ldi	r31, 0x00	; 0
    3708:	00 81       	ld	r16, Z
    370a:	11 81       	ldd	r17, Z+1	; 0x01
    370c:	22 81       	ldd	r18, Z+2	; 0x02
    370e:	33 81       	ldd	r19, Z+3	; 0x03
    3710:	0f 5f       	subi	r16, 0xFF	; 255
    3712:	1f 4f       	sbci	r17, 0xFF	; 255
    3714:	2f 4f       	sbci	r18, 0xFF	; 255
    3716:	3f 4f       	sbci	r19, 0xFF	; 255
    3718:	00 83       	st	Z, r16
    371a:	11 83       	std	Z+1, r17	; 0x01
    371c:	22 83       	std	Z+2, r18	; 0x02
    371e:	33 83       	std	Z+3, r19	; 0x03
    3720:	57 c0       	rjmp	.+174    	;  0x37d0
    3722:	e5 ef       	ldi	r30, 0xF5	; 245
    3724:	f1 e0       	ldi	r31, 0x01	; 1
    3726:	00 81       	ld	r16, Z
    3728:	0e 7f       	andi	r16, 0xFE	; 254
    372a:	00 83       	st	Z, r16
    372c:	00 91 21 02 	lds	r16, 0x0221	;  0x800221
    3730:	02 fd       	sbrc	r16, 2
    3732:	42 c0       	rjmp	.+132    	;  0x37b8
    3734:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    3738:	03 fd       	sbrc	r16, 3
    373a:	3e c0       	rjmp	.+124    	;  0x37b8
    373c:	e8 ea       	ldi	r30, 0xA8	; 168
    373e:	f0 e0       	ldi	r31, 0x00	; 0
    3740:	00 81       	ld	r16, Z
    3742:	11 81       	ldd	r17, Z+1	; 0x01
    3744:	22 81       	ldd	r18, Z+2	; 0x02
    3746:	33 81       	ldd	r19, Z+3	; 0x03
    3748:	00 31       	cpi	r16, 0x10	; 16
    374a:	10 40       	sbci	r17, 0x00	; 0
    374c:	20 40       	sbci	r18, 0x00	; 0
    374e:	30 40       	sbci	r19, 0x00	; 0
    3750:	98 f1       	brcs	.+102    	;  0x37b8
    3752:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    3756:	01 fd       	sbrc	r16, 1
    3758:	2f c0       	rjmp	.+94     	;  0x37b8
    375a:	ec ea       	ldi	r30, 0xAC	; 172
    375c:	f0 e0       	ldi	r31, 0x00	; 0
    375e:	00 81       	ld	r16, Z
    3760:	11 81       	ldd	r17, Z+1	; 0x01
    3762:	22 81       	ldd	r18, Z+2	; 0x02
    3764:	33 81       	ldd	r19, Z+3	; 0x03
    3766:	01 2b       	or	r16, r17
    3768:	02 2b       	or	r16, r18
    376a:	03 2b       	or	r16, r19
    376c:	29 f5       	brne	.+74     	;  0x37b8
    376e:	20 e0       	ldi	r18, 0x00	; 0
    3770:	10 e0       	ldi	r17, 0x00	; 0
    3772:	0f e0       	ldi	r16, 0x0F	; 15
    3774:	0e 94 f8 0f 	call	0x1ff0	;  0x1ff0
    3778:	00 91 f5 01 	lds	r16, 0x01F5	;  0x8001f5
    377c:	00 fd       	sbrc	r16, 0
    377e:	0e c0       	rjmp	.+28     	;  0x379c
    3780:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    3784:	06 fd       	sbrc	r16, 6
    3786:	0a c0       	rjmp	.+20     	;  0x379c
    3788:	e4 ef       	ldi	r30, 0xF4	; 244
    378a:	f1 e0       	ldi	r31, 0x01	; 1
    378c:	00 81       	ld	r16, Z
    378e:	08 60       	ori	r16, 0x08	; 8
    3790:	00 83       	st	Z, r16
    3792:	e5 ef       	ldi	r30, 0xF5	; 245
    3794:	f1 e0       	ldi	r31, 0x01	; 1
    3796:	00 81       	ld	r16, Z
    3798:	01 60       	ori	r16, 0x01	; 1
    379a:	00 83       	st	Z, r16
    379c:	00 91 ba 00 	lds	r16, 0x00BA	;  0x8000ba
    37a0:	06 ff       	sbrs	r16, 6
    37a2:	0a c0       	rjmp	.+20     	;  0x37b8
    37a4:	e5 ef       	ldi	r30, 0xF5	; 245
    37a6:	f1 e0       	ldi	r31, 0x01	; 1
    37a8:	00 81       	ld	r16, Z
    37aa:	00 64       	ori	r16, 0x40	; 64
    37ac:	00 83       	st	Z, r16
    37ae:	ea eb       	ldi	r30, 0xBA	; 186
    37b0:	f0 e0       	ldi	r31, 0x00	; 0
    37b2:	00 81       	ld	r16, Z
    37b4:	0f 7b       	andi	r16, 0xBF	; 191
    37b6:	00 83       	st	Z, r16
    37b8:	00 e0       	ldi	r16, 0x00	; 0
    37ba:	e8 ea       	ldi	r30, 0xA8	; 168
    37bc:	f0 e0       	ldi	r31, 0x00	; 0
    37be:	00 83       	st	Z, r16
    37c0:	01 83       	std	Z+1, r16	; 0x01
    37c2:	02 83       	std	Z+2, r16	; 0x02
    37c4:	03 83       	std	Z+3, r16	; 0x03
    37c6:	e1 e2       	ldi	r30, 0x21	; 33
    37c8:	f2 e0       	ldi	r31, 0x02	; 2
    37ca:	00 81       	ld	r16, Z
    37cc:	0f 7e       	andi	r16, 0xEF	; 239
    37ce:	00 83       	st	Z, r16
    37d0:	07 ef       	ldi	r16, 0xF7	; 247
    37d2:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    37d6:	00 91 0f 02 	lds	r16, 0x020F	;  0x80020f
    37da:	11 c0       	rjmp	.+34     	;  0x37fe
    37dc:	0b ef       	ldi	r16, 0xFB	; 251
    37de:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    37e2:	00 91 10 02 	lds	r16, 0x0210	;  0x800210
    37e6:	0b c0       	rjmp	.+22     	;  0x37fe
    37e8:	0d ef       	ldi	r16, 0xFD	; 253
    37ea:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    37ee:	00 91 11 02 	lds	r16, 0x0211	;  0x800211
    37f2:	05 c0       	rjmp	.+10     	;  0x37fe
    37f4:	0e ef       	ldi	r16, 0xFE	; 254
    37f6:	00 93 09 02 	sts	0x0209, r16	;  0x800209
    37fa:	00 91 12 02 	lds	r16, 0x0212	;  0x800212
    37fe:	00 93 0a 02 	sts	0x020A, r16	;  0x80020a
    3802:	ae 98       	cbi	0x15, 6	; 21
    3804:	a9 98       	cbi	0x15, 1	; 21
    3806:	a8 98       	cbi	0x15, 0	; 21
    3808:	20 e0       	ldi	r18, 0x00	; 0
    380a:	30 91 0a 02 	lds	r19, 0x020A	;  0x80020a
    380e:	01 e0       	ldi	r16, 0x01	; 1
    3810:	10 e0       	ldi	r17, 0x00	; 0
    3812:	42 2f       	mov	r20, r18
    3814:	0e 94 2d 1d 	call	0x3a5a	;  0x3a5a
    3818:	03 23       	and	r16, r19
    381a:	11 f0       	breq	.+4      	;  0x3820
    381c:	a9 9a       	sbi	0x15, 1	; 21
    381e:	01 c0       	rjmp	.+2      	;  0x3822
    3820:	a9 98       	cbi	0x15, 1	; 21
    3822:	00 00       	nop
    3824:	a8 9a       	sbi	0x15, 0	; 21
    3826:	00 00       	nop
    3828:	a8 98       	cbi	0x15, 0	; 21
    382a:	23 95       	inc	r18
    382c:	28 30       	cpi	r18, 0x08	; 8
    382e:	68 f3       	brcs	.-38     	;  0x380a
    3830:	20 e0       	ldi	r18, 0x00	; 0
    3832:	30 91 09 02 	lds	r19, 0x0209	;  0x800209
    3836:	01 e0       	ldi	r16, 0x01	; 1
    3838:	10 e0       	ldi	r17, 0x00	; 0
    383a:	42 2f       	mov	r20, r18
    383c:	0e 94 2d 1d 	call	0x3a5a	;  0x3a5a
    3840:	03 23       	and	r16, r19
    3842:	11 f0       	breq	.+4      	;  0x3848
    3844:	a9 9a       	sbi	0x15, 1	; 21
    3846:	01 c0       	rjmp	.+2      	;  0x384a
    3848:	a9 98       	cbi	0x15, 1	; 21
    384a:	00 00       	nop
    384c:	a8 9a       	sbi	0x15, 0	; 21
    384e:	00 00       	nop
    3850:	a8 98       	cbi	0x15, 0	; 21
    3852:	23 95       	inc	r18
    3854:	28 30       	cpi	r18, 0x08	; 8
    3856:	68 f3       	brcs	.-38     	;  0x3832
    3858:	a9 98       	cbi	0x15, 1	; 21
    385a:	a8 98       	cbi	0x15, 0	; 21
    385c:	ae 9a       	sbi	0x15, 6	; 21
    385e:	e1 ed       	ldi	r30, 0xD1	; 209
    3860:	f0 e0       	ldi	r31, 0x00	; 0
    3862:	00 81       	ld	r16, Z
    3864:	00 ff       	sbrs	r16, 0
    3866:	02 c0       	rjmp	.+4      	;  0x386c
    3868:	95 98       	cbi	0x12, 5	; 18
    386a:	01 c0       	rjmp	.+2      	;  0x386e
    386c:	95 9a       	sbi	0x12, 5	; 18
    386e:	00 81       	ld	r16, Z
    3870:	03 ff       	sbrs	r16, 3
    3872:	02 c0       	rjmp	.+4      	;  0x3878
    3874:	96 98       	cbi	0x12, 6	; 18
    3876:	01 c0       	rjmp	.+2      	;  0x387a
    3878:	96 9a       	sbi	0x12, 6	; 18
    387a:	00 81       	ld	r16, Z
    387c:	04 ff       	sbrs	r16, 4
    387e:	02 c0       	rjmp	.+4      	;  0x3884
    3880:	c2 98       	cbi	0x18, 2	; 24
    3882:	01 c0       	rjmp	.+2      	;  0x3886
    3884:	c2 9a       	sbi	0x18, 2	; 24
    3886:	00 81       	ld	r16, Z
    3888:	01 ff       	sbrs	r16, 1
    388a:	02 c0       	rjmp	.+4      	;  0x3890
    388c:	c4 98       	cbi	0x18, 4	; 24
    388e:	01 c0       	rjmp	.+2      	;  0x3892
    3890:	c4 9a       	sbi	0x18, 4	; 24
    3892:	00 81       	ld	r16, Z
    3894:	02 ff       	sbrs	r16, 2
    3896:	02 c0       	rjmp	.+4      	;  0x389c
    3898:	c1 98       	cbi	0x18, 1	; 24
    389a:	01 c0       	rjmp	.+2      	;  0x389e
    389c:	c1 9a       	sbi	0x18, 1	; 24
    389e:	00 81       	ld	r16, Z
    38a0:	05 ff       	sbrs	r16, 5
    38a2:	02 c0       	rjmp	.+4      	;  0x38a8
    38a4:	c0 98       	cbi	0x18, 0	; 24
    38a6:	01 c0       	rjmp	.+2      	;  0x38aa
    38a8:	c0 9a       	sbi	0x18, 0	; 24
    38aa:	36 99       	sbic	0x06, 6	; 6
    38ac:	3b c0       	rjmp	.+118    	;  0x3924
    38ae:	00 91 ac 01 	lds	r16, 0x01AC	;  0x8001ac
    38b2:	04 30       	cpi	r16, 0x04	; 4
    38b4:	20 f0       	brcs	.+8      	;  0x38be
    38b6:	0f ef       	ldi	r16, 0xFF	; 255
    38b8:	15 b1       	in	r17, 0x05	; 5
    38ba:	01 1b       	sub	r16, r17
    38bc:	01 c0       	rjmp	.+2      	;  0x38c0
    38be:	05 b1       	in	r16, 0x05	; 5
    38c0:	00 93 a4 01 	sts	0x01A4, r16	;  0x8001a4
    38c4:	00 91 b9 00 	lds	r16, 0x00B9	;  0x8000b9
    38c8:	06 fd       	sbrc	r16, 6
    38ca:	2c c0       	rjmp	.+88     	;  0x3924
    38cc:	00 91 a4 01 	lds	r16, 0x01A4	;  0x8001a4
    38d0:	10 e0       	ldi	r17, 0x00	; 0
    38d2:	20 91 ac 01 	lds	r18, 0x01AC	;  0x8001ac
    38d6:	32 e0       	ldi	r19, 0x02	; 2
    38d8:	23 9f       	mul	r18, r19
    38da:	f0 01       	movw	r30, r0
    38dc:	e2 55       	subi	r30, 0x52	; 82
    38de:	fe 4f       	sbci	r31, 0xFE	; 254
    38e0:	20 81       	ld	r18, Z
    38e2:	31 81       	ldd	r19, Z+1	; 0x01
    38e4:	20 0f       	add	r18, r16
    38e6:	31 1f       	adc	r19, r17
    38e8:	20 83       	st	Z, r18
    38ea:	31 83       	std	Z+1, r19	; 0x01
    38ec:	ec ea       	ldi	r30, 0xAC	; 172
    38ee:	f1 e0       	ldi	r31, 0x01	; 1
    38f0:	00 81       	ld	r16, Z
    38f2:	03 95       	inc	r16
    38f4:	00 83       	st	Z, r16
    38f6:	04 30       	cpi	r16, 0x04	; 4
    38f8:	58 f0       	brcs	.+22     	;  0x3910
    38fa:	10 83       	st	Z, r17
    38fc:	ed ea       	ldi	r30, 0xAD	; 173
    38fe:	f1 e0       	ldi	r31, 0x01	; 1
    3900:	00 81       	ld	r16, Z
    3902:	03 95       	inc	r16
    3904:	00 83       	st	Z, r16
    3906:	e9 eb       	ldi	r30, 0xB9	; 185
    3908:	f0 e0       	ldi	r31, 0x00	; 0
    390a:	00 81       	ld	r16, Z
    390c:	00 64       	ori	r16, 0x40	; 64
    390e:	00 83       	st	Z, r16
    3910:	00 91 ac 01 	lds	r16, 0x01AC	;  0x8001ac
    3914:	f8 01       	movw	r30, r16
    3916:	e2 50       	subi	r30, 0x02	; 2
    3918:	ff 4f       	sbci	r31, 0xFF	; 255
    391a:	00 81       	ld	r16, Z
    391c:	07 b9       	out	0x07, r16	; 7
    391e:	00 e4       	ldi	r16, 0x40	; 64
    3920:	9e db       	rcall	.-2244   	;  0x305e
    3922:	36 9a       	sbi	0x06, 6	; 6
    3924:	e1 ec       	ldi	r30, 0xC1	; 193
    3926:	f1 e0       	ldi	r31, 0x01	; 1
    3928:	00 81       	ld	r16, Z
    392a:	01 ff       	sbrs	r16, 1
    392c:	0e c0       	rjmp	.+28     	;  0x394a
    392e:	00 91 2b 02 	lds	r16, 0x022B	;  0x80022b
    3932:	00 23       	and	r16, r16
    3934:	21 f0       	breq	.+8      	;  0x393e
    3936:	eb e2       	ldi	r30, 0x2B	; 43
    3938:	f2 e0       	ldi	r31, 0x02	; 2
    393a:	0a 95       	dec	r16
    393c:	05 c0       	rjmp	.+10     	;  0x3948
    393e:	00 e0       	ldi	r16, 0x00	; 0
    3940:	00 93 2c 02 	sts	0x022C, r16	;  0x80022c
    3944:	00 81       	ld	r16, Z
    3946:	0d 7f       	andi	r16, 0xFD	; 253
    3948:	00 83       	st	Z, r16
    394a:	00 91 22 02 	lds	r16, 0x0222	;  0x800222
    394e:	00 fd       	sbrc	r16, 0
    3950:	31 c0       	rjmp	.+98     	;  0x39b4
    3952:	84 9b       	sbis	0x10, 4	; 16
    3954:	04 c0       	rjmp	.+8      	;  0x395e
    3956:	00 e0       	ldi	r16, 0x00	; 0
    3958:	00 93 f6 01 	sts	0x01F6, r16	;  0x8001f6
    395c:	08 c0       	rjmp	.+16     	;  0x396e
    395e:	00 91 f6 01 	lds	r16, 0x01F6	;  0x8001f6
    3962:	0f 3f       	cpi	r16, 0xFF	; 255
    3964:	21 f0       	breq	.+8      	;  0x396e
    3966:	e6 ef       	ldi	r30, 0xF6	; 246
    3968:	f1 e0       	ldi	r31, 0x01	; 1
    396a:	03 95       	inc	r16
    396c:	00 83       	st	Z, r16
    396e:	83 9b       	sbis	0x10, 3	; 16
    3970:	18 c0       	rjmp	.+48     	;  0x39a2
    3972:	00 e0       	ldi	r16, 0x00	; 0
    3974:	00 93 f7 01 	sts	0x01F7, r16	;  0x8001f7
    3978:	e5 ea       	ldi	r30, 0xA5	; 165
    397a:	f1 e0       	ldi	r31, 0x01	; 1
    397c:	00 81       	ld	r16, Z
    397e:	03 95       	inc	r16
    3980:	00 83       	st	Z, r16
    3982:	0a 30       	cpi	r16, 0x0A	; 10
    3984:	d8 f1       	brcs	.+118    	;  0x39fc
    3986:	00 e0       	ldi	r16, 0x00	; 0
    3988:	00 83       	st	Z, r16
    398a:	e6 ea       	ldi	r30, 0xA6	; 166
    398c:	f1 e0       	ldi	r31, 0x01	; 1
    398e:	00 81       	ld	r16, Z
    3990:	03 95       	inc	r16
    3992:	00 83       	st	Z, r16
    3994:	00 91 fc 01 	lds	r16, 0x01FC	;  0x8001fc
    3998:	00 23       	and	r16, r16
    399a:	81 f0       	breq	.+32     	;  0x39bc
    399c:	ec ef       	ldi	r30, 0xFC	; 252
    399e:	f1 e0       	ldi	r31, 0x01	; 1
    39a0:	13 c0       	rjmp	.+38     	;  0x39c8
    39a2:	00 91 f7 01 	lds	r16, 0x01F7	;  0x8001f7
    39a6:	0f 3f       	cpi	r16, 0xFF	; 255
    39a8:	39 f3       	breq	.-50     	;  0x3978
    39aa:	e7 ef       	ldi	r30, 0xF7	; 247
    39ac:	f1 e0       	ldi	r31, 0x01	; 1
    39ae:	03 95       	inc	r16
    39b0:	00 83       	st	Z, r16
    39b2:	e2 cf       	rjmp	.-60     	;  0x3978
    39b4:	00 e0       	ldi	r16, 0x00	; 0
    39b6:	00 93 f6 01 	sts	0x01F6, r16	;  0x8001f6
    39ba:	db cf       	rjmp	.-74     	;  0x3972
    39bc:	00 91 fd 01 	lds	r16, 0x01FD	;  0x8001fd
    39c0:	00 23       	and	r16, r16
    39c2:	21 f0       	breq	.+8      	;  0x39cc
    39c4:	ed ef       	ldi	r30, 0xFD	; 253
    39c6:	f1 e0       	ldi	r31, 0x01	; 1
    39c8:	0a 95       	dec	r16
    39ca:	00 83       	st	Z, r16
    39cc:	00 91 a6 01 	lds	r16, 0x01A6	;  0x8001a6
    39d0:	02 33       	cpi	r16, 0x32	; 50
    39d2:	29 f4       	brne	.+10     	;  0x39de
    39d4:	ed eb       	ldi	r30, 0xBD	; 189
    39d6:	f1 e0       	ldi	r31, 0x01	; 1
    39d8:	00 81       	ld	r16, Z
    39da:	02 60       	ori	r16, 0x02	; 2
    39dc:	0e c0       	rjmp	.+28     	;  0x39fa
    39de:	04 36       	cpi	r16, 0x64	; 100
    39e0:	68 f0       	brcs	.+26     	;  0x39fc
    39e2:	00 e0       	ldi	r16, 0x00	; 0
    39e4:	00 93 a6 01 	sts	0x01A6, r16	;  0x8001a6
    39e8:	e8 eb       	ldi	r30, 0xB8	; 184
    39ea:	f0 e0       	ldi	r31, 0x00	; 0
    39ec:	00 81       	ld	r16, Z
    39ee:	01 60       	ori	r16, 0x01	; 1
    39f0:	00 83       	st	Z, r16
    39f2:	ed eb       	ldi	r30, 0xBD	; 189
    39f4:	f1 e0       	ldi	r31, 0x01	; 1
    39f6:	00 81       	ld	r16, Z
    39f8:	0d 7f       	andi	r16, 0xFD	; 253
    39fa:	00 83       	st	Z, r16
    39fc:	8f bf       	out	0x3f, r24	; 63
    39fe:	09 91       	ld	r16, Y+
    3a00:	19 91       	ld	r17, Y+
    3a02:	29 91       	ld	r18, Y+
    3a04:	39 91       	ld	r19, Y+
    3a06:	49 91       	ld	r20, Y+
    3a08:	59 91       	ld	r21, Y+
    3a0a:	69 91       	ld	r22, Y+
    3a0c:	79 91       	ld	r23, Y+
    3a0e:	09 90       	ld	r0, Y+
    3a10:	19 90       	ld	r1, Y+
    3a12:	29 90       	ld	r2, Y+
    3a14:	39 90       	ld	r3, Y+
    3a16:	e9 91       	ld	r30, Y+
    3a18:	f9 91       	ld	r31, Y+
    3a1a:	89 91       	ld	r24, Y+
    3a1c:	18 95       	reti
    3a1e:	0c 94 5d 1d 	jmp	0x3aba	;  0x3aba
    3a22:	0f e9       	ldi	r16, 0x9F	; 159
    3a24:	0d bf       	out	0x3d, r16	; 61
    3a26:	00 e0       	ldi	r16, 0x00	; 0
    3a28:	0e bf       	out	0x3e, r16	; 62
    3a2a:	c0 e8       	ldi	r28, 0x80	; 128
    3a2c:	d0 e0       	ldi	r29, 0x00	; 0
    3a2e:	0e 94 33 1d 	call	0x3a66	;  0x3a66
    3a32:	00 23       	and	r16, r16
    3a34:	11 f0       	breq	.+4      	;  0x3a3a
    3a36:	0e 94 43 1d 	call	0x3a86	;  0x3a86
    3a3a:	0e 94 2a 00 	call	0x54	;  0x54
    3a3e:	0e 94 23 1d 	call	0x3a46	;  0x3a46
    3a42:	0c 94 0f 1d 	jmp	0x3a1e	;  0x3a1e
    3a46:	0c 94 0f 1d 	jmp	0x3a1e	;  0x3a1e
    3a4a:	14 9f       	mul	r17, r20
    3a4c:	10 2d       	mov	r17, r0
    3a4e:	05 9f       	mul	r16, r21
    3a50:	10 0d       	add	r17, r0
    3a52:	04 9f       	mul	r16, r20
    3a54:	00 2d       	mov	r16, r0
    3a56:	11 0d       	add	r17, r1
    3a58:	08 95       	ret
    3a5a:	4a 95       	dec	r20
    3a5c:	1a f0       	brmi	.+6      	;  0x3a64
    3a5e:	00 0f       	add	r16, r16
    3a60:	11 1f       	adc	r17, r17
    3a62:	fb cf       	rjmp	.-10     	;  0x3a5a
    3a64:	08 95       	ret
    3a66:	01 e0       	ldi	r16, 0x01	; 1
    3a68:	08 95       	ret
    3a6a:	20 e0       	ldi	r18, 0x00	; 0
    3a6c:	06 d0       	rcall	.+12     	;  0x3a7a
    3a6e:	e9 f7       	brne	.-6      	;  0x3a6a
    3a70:	08 95       	ret
    3a72:	25 91       	lpm	r18, Z+
    3a74:	02 d0       	rcall	.+4      	;  0x3a7a
    3a76:	e9 f7       	brne	.-6      	;  0x3a72
    3a78:	08 95       	ret
    3a7a:	2d 93       	st	X+, r18
    3a7c:	01 50       	subi	r16, 0x01	; 1
    3a7e:	10 40       	sbci	r17, 0x00	; 0
    3a80:	20 2f       	mov	r18, r16
    3a82:	21 2b       	or	r18, r17
    3a84:	08 95       	ret
    3a86:	8c eb       	ldi	r24, 0xBC	; 188
    3a88:	9a e3       	ldi	r25, 0x3A	; 58
    3a8a:	fc 01       	movw	r30, r24
    3a8c:	05 91       	lpm	r16, Z+
    3a8e:	14 91       	lpm	r17, Z
    3a90:	fc 01       	movw	r30, r24
    3a92:	32 96       	adiw	r30, 0x02	; 2
    3a94:	a5 91       	lpm	r26, Z+
    3a96:	b4 91       	lpm	r27, Z
    3a98:	fc 01       	movw	r30, r24
    3a9a:	34 96       	adiw	r30, 0x04	; 4
    3a9c:	25 91       	lpm	r18, Z+
    3a9e:	34 91       	lpm	r19, Z
    3aa0:	42 2f       	mov	r20, r18
    3aa2:	43 2b       	or	r20, r19
    3aa4:	19 f0       	breq	.+6      	;  0x3aac
    3aa6:	f9 01       	movw	r30, r18
    3aa8:	e4 df       	rcall	.-56     	;  0x3a72
    3aaa:	01 c0       	rjmp	.+2      	;  0x3aae
    3aac:	de df       	rcall	.-68     	;  0x3a6a
    3aae:	06 96       	adiw	r24, 0x06	; 6
    3ab0:	1a e3       	ldi	r17, 0x3A	; 58
    3ab2:	88 3c       	cpi	r24, 0xC8	; 200
    3ab4:	91 07       	cpc	r25, r17
    3ab6:	48 f3       	brcs	.-46     	;  0x3a8a
    3ab8:	08 95       	ret
    3aba:	ff cf       	rjmp	.-2      	;  0x3aba
    3abc:	01 01       	movw	r0, r2
    3abe:	a0 00       	.word	0x00a0	; ????
    3ac0:	c8 3a       	cpi	r28, 0xA8	; 168
    3ac2:	8c 00       	.word	0x008c	; ????
    3ac4:	a1 01       	movw	r20, r2
	...
    3aea:	00 00       	nop
    3aec:	02 00       	.word	0x0002	; ????
	...
    3afa:	00 00       	nop
    3afc:	03 04       	cpc	r0, r3
    3afe:	02 1f       	adc	r16, r18
    3b00:	1f 1e       	adc	r1, r31
    3b02:	1f 1f       	adc	r17, r31
    3b04:	1f 1f       	adc	r17, r31
    3b06:	1f 1a       	sub	r1, r31
    3b08:	49 42       	sbci	r20, 0x29	; 41
    3b0a:	3e 3a       	cpi	r19, 0xAE	; 174
    3b0c:	03 48       	sbci	r16, 0x83	; 131
    3b0e:	41 3d       	cpi	r20, 0xD1	; 209
    3b10:	39 05       	cpc	r19, r9
    3b12:	86 86       	std	Z+14, r8	; 0x0e
    3b14:	86 86       	std	Z+14, r8	; 0x0e
    3b16:	86 88       	ldd	r8, Z+22	; 0x16
    3b18:	88 88       	ldd	r8, Y+16	; 0x10
    3b1a:	88 88       	ldd	r8, Y+16	; 0x10
    3b1c:	9b 95       	.word	0x959b	; ????
    3b1e:	90 89       	ldd	r25, Z+16	; 0x10
    3b20:	03 99       	sbic	0x00, 3	; 0
    3b22:	93 8e       	std	Z+27, r9	; 0x1b
    3b24:	87 05       	cpc	r24, r7
    3b26:	61 62       	ori	r22, 0x21	; 33
    3b28:	63 60       	ori	r22, 0x03	; 3
    3b2a:	27 2a       	or	r2, r23
    3b2c:	2c 2e       	mov	r2, r28
    3b2e:	30 33       	cpi	r19, 0x30	; 48
    3b30:	35 38       	cpi	r19, 0x85	; 133
    3b32:	3b 3d       	cpi	r19, 0xDB	; 219
    3b34:	40 43       	sbci	r20, 0x30	; 48
    3b36:	46 49       	sbci	r20, 0x96	; 150
    3b38:	4c 4f       	sbci	r20, 0xFC	; 252
    3b3a:	52 55       	subi	r21, 0x52	; 82
    3b3c:	58 5c       	subi	r21, 0xC8	; 200
    3b3e:	5f 62       	ori	r21, 0x2F	; 47
    3b40:	65 69       	ori	r22, 0x95	; 149
    3b42:	6c 6f       	ori	r22, 0xFC	; 252
    3b44:	72 76       	andi	r23, 0x62	; 98
    3b46:	79 7c       	andi	r23, 0xC9	; 201
    3b48:	7f 83       	std	Y+7, r23	; 0x07
    3b4a:	86 89       	ldd	r24, Z+22	; 0x16
    3b4c:	8c 8f       	std	Y+28, r24	; 0x1c
    3b4e:	92 95       	swap	r25
    3b50:	98 9b       	sbis	0x13, 0	; 19
    3b52:	9e a1       	ldd	r25, Y+38	; 0x26
    3b54:	a4 a6       	std	Z+44, r10	; 0x2c
    3b56:	a9 ac       	ldd	r10, Y+57	; 0x39
    3b58:	ae b1       	in	r26, 0x0e	; 14
    3b5a:	b3 b6       	in	r11, 0x33	; 51
    3b5c:	b8 ba       	out	0x18, r11	; 24
    3b5e:	bd bf       	out	0x3d, r27	; 61
    3b60:	c2 c4       	rjmp	.+2436   	;  0x44e6
    3b62:	c5 c8       	rjmp	.-3702   	;  0x2cee
    3b64:	c9 ca       	rjmp	.-2670   	;  0x30f8
    3b66:	ff 01       	movw	r30, r30
    3b68:	02 04       	cpc	r0, r2
    3b6a:	08 10       	cpse	r0, r8
    3b6c:	20 40       	sbci	r18, 0x00	; 0
    3b6e:	80 2a       	or	r8, r16
    3b70:	02 01       	movw	r0, r4
    3b72:	0f 00       	.word	0x000f	; ????
    3b74:	00 d1       	rcall	.+512    	;  0x3d76
    3b76:	00 c3       	rjmp	.+1536   	;  0x4178
    3b78:	00 c7       	rjmp	.+3584   	;  0x497a
    3b7a:	00 c8       	rjmp	.-4096   	;  0x2b7c
    3b7c:	00 c6       	rjmp	.+3072   	;  0x477e
    3b7e:	00 c5       	rjmp	.+2560   	;  0x4580
    3b80:	00 c2       	rjmp	.+1024   	;  0x3f82
    3b82:	00 d1       	rcall	.+512    	;  0x3d84
    3b84:	01 d2       	rcall	.+1026   	;  0x3f88
    3b86:	01 d3       	rcall	.+1538   	;  0x418a
    3b88:	01 d4       	rcall	.+2050   	;  0x438c
    3b8a:	01 d5       	rcall	.+2562   	;  0x458e
    3b8c:	01 d6       	rcall	.+3074   	;  0x4790
    3b8e:	01 bc       	out	0x21, r0	; 33
    3b90:	00 20       	and	r0, r0
    3b92:	02 df       	rcall	.-508    	;  0x3998
    3b94:	00 db       	rcall	.-2560   	;  0x3196
    3b96:	01 bc       	out	0x21, r0	; 33
    3b98:	01 e3       	ldi	r16, 0x31	; 49
    3b9a:	01 d6       	rcall	.+3074   	;  0x479e
    3b9c:	00 e7       	ldi	r16, 0x70	; 112
    3b9e:	01 cd       	rjmp	.-1534   	;  0x35a2
    3ba0:	00 e4       	ldi	r16, 0x40	; 64
    3ba2:	01 be       	out	0x31, r0	; 49
    3ba4:	00 f1       	brcs	.+64     	;  0x3be6
    3ba6:	01 c6       	rjmp	.+3074   	;  0x47aa
    3ba8:	01 da       	rcall	.-3070   	;  0x2fac
    3baa:	01 dc       	rcall	.-2046   	;  0x33ae
    3bac:	01 d9       	rcall	.-3582   	;  0x2db0
    3bae:	01 ed       	ldi	r16, 0xD1	; 209
    3bb0:	01 e8       	ldi	r16, 0x81	; 129
    3bb2:	01 e9       	ldi	r16, 0x91	; 145
    3bb4:	01 ea       	ldi	r16, 0xA1	; 161
    3bb6:	01 ec       	ldi	r16, 0xC1	; 193
    3bb8:	01 d0       	rcall	.+2      	;  0x3bbc
    3bba:	01 d4       	rcall	.+2050   	;  0x43be
    3bbc:	00 d5       	rcall	.+2560   	;  0x45be
    3bbe:	00 bd       	out	0x20, r16	; 32
    3bc0:	00 df       	rcall	.-512    	;  0x39c2
    3bc2:	01 e1       	ldi	r16, 0x11	; 17
    3bc4:	01 dd       	rcall	.-1534   	;  0x35c8
    3bc6:	01 29       	or	r16, r1
    3bc8:	02 ff       	sbrs	r16, 2
    3bca:	ff ff       	.word	0xffff	; ????
    3bcc:	ff ff       	.word	0xffff	; ????
    3bce:	ff ff       	.word	0xffff	; ????
    3bd0:	ff ff       	.word	0xffff	; ????
    3bd2:	ff ff       	.word	0xffff	; ????
    3bd4:	ff ff       	.word	0xffff	; ????
    3bd6:	ff ff       	.word	0xffff	; ????
    3bd8:	ff ff       	.word	0xffff	; ????
    3bda:	ff ff       	.word	0xffff	; ????
    3bdc:	ff ff       	.word	0xffff	; ????
    3bde:	ff ff       	.word	0xffff	; ????
    3be0:	ff ff       	.word	0xffff	; ????
    3be2:	ff ff       	.word	0xffff	; ????
    3be4:	ff ff       	.word	0xffff	; ????
    3be6:	ff ff       	.word	0xffff	; ????
    3be8:	ff ff       	.word	0xffff	; ????
    3bea:	ff ff       	.word	0xffff	; ????
    3bec:	ff ff       	.word	0xffff	; ????
    3bee:	ff ff       	.word	0xffff	; ????
    3bf0:	ff ff       	.word	0xffff	; ????
    3bf2:	ff ff       	.word	0xffff	; ????
    3bf4:	ff ff       	.word	0xffff	; ????
    3bf6:	ff ff       	.word	0xffff	; ????
    3bf8:	ff ff       	.word	0xffff	; ????
    3bfa:	ff ff       	.word	0xffff	; ????
    3bfc:	ff ff       	.word	0xffff	; ????
    3bfe:	ff ff       	.word	0xffff	; ????
    3c00:	ff ff       	.word	0xffff	; ????
    3c02:	ff ff       	.word	0xffff	; ????
    3c04:	ff ff       	.word	0xffff	; ????
    3c06:	ff ff       	.word	0xffff	; ????
    3c08:	ff ff       	.word	0xffff	; ????
    3c0a:	ff ff       	.word	0xffff	; ????
    3c0c:	ff ff       	.word	0xffff	; ????
    3c0e:	ff ff       	.word	0xffff	; ????
    3c10:	ff ff       	.word	0xffff	; ????
    3c12:	ff ff       	.word	0xffff	; ????
    3c14:	ff ff       	.word	0xffff	; ????
    3c16:	ff ff       	.word	0xffff	; ????
    3c18:	ff ff       	.word	0xffff	; ????
    3c1a:	ff ff       	.word	0xffff	; ????
    3c1c:	ff ff       	.word	0xffff	; ????
    3c1e:	ff ff       	.word	0xffff	; ????
    3c20:	ff ff       	.word	0xffff	; ????
    3c22:	ff ff       	.word	0xffff	; ????
    3c24:	ff ff       	.word	0xffff	; ????
    3c26:	ff ff       	.word	0xffff	; ????
    3c28:	ff ff       	.word	0xffff	; ????
    3c2a:	ff ff       	.word	0xffff	; ????
    3c2c:	ff ff       	.word	0xffff	; ????
    3c2e:	ff ff       	.word	0xffff	; ????
    3c30:	ff ff       	.word	0xffff	; ????
    3c32:	ff ff       	.word	0xffff	; ????
    3c34:	ff ff       	.word	0xffff	; ????
    3c36:	ff ff       	.word	0xffff	; ????
    3c38:	ff ff       	.word	0xffff	; ????
    3c3a:	ff ff       	.word	0xffff	; ????
    3c3c:	ff ff       	.word	0xffff	; ????
    3c3e:	ff ff       	.word	0xffff	; ????
    3c40:	ff ff       	.word	0xffff	; ????
    3c42:	ff ff       	.word	0xffff	; ????
    3c44:	ff ff       	.word	0xffff	; ????
    3c46:	ff ff       	.word	0xffff	; ????
    3c48:	ff ff       	.word	0xffff	; ????
    3c4a:	ff ff       	.word	0xffff	; ????
    3c4c:	ff ff       	.word	0xffff	; ????
    3c4e:	ff ff       	.word	0xffff	; ????
    3c50:	ff ff       	.word	0xffff	; ????
    3c52:	ff ff       	.word	0xffff	; ????
    3c54:	ff ff       	.word	0xffff	; ????
    3c56:	ff ff       	.word	0xffff	; ????
    3c58:	ff ff       	.word	0xffff	; ????
    3c5a:	ff ff       	.word	0xffff	; ????
    3c5c:	ff ff       	.word	0xffff	; ????
    3c5e:	ff ff       	.word	0xffff	; ????
    3c60:	ff ff       	.word	0xffff	; ????
    3c62:	ff ff       	.word	0xffff	; ????
    3c64:	ff ff       	.word	0xffff	; ????
    3c66:	ff ff       	.word	0xffff	; ????
    3c68:	ff ff       	.word	0xffff	; ????
    3c6a:	ff ff       	.word	0xffff	; ????
    3c6c:	ff ff       	.word	0xffff	; ????
    3c6e:	ff ff       	.word	0xffff	; ????
    3c70:	ff ff       	.word	0xffff	; ????
    3c72:	ff ff       	.word	0xffff	; ????
    3c74:	ff ff       	.word	0xffff	; ????
    3c76:	ff ff       	.word	0xffff	; ????
    3c78:	ff ff       	.word	0xffff	; ????
    3c7a:	ff ff       	.word	0xffff	; ????
    3c7c:	ff ff       	.word	0xffff	; ????
    3c7e:	ff ff       	.word	0xffff	; ????
    3c80:	ff ff       	.word	0xffff	; ????
    3c82:	ff ff       	.word	0xffff	; ????
    3c84:	ff ff       	.word	0xffff	; ????
    3c86:	ff ff       	.word	0xffff	; ????
    3c88:	ff ff       	.word	0xffff	; ????
    3c8a:	ff ff       	.word	0xffff	; ????
    3c8c:	ff ff       	.word	0xffff	; ????
    3c8e:	ff ff       	.word	0xffff	; ????
    3c90:	ff ff       	.word	0xffff	; ????
    3c92:	ff ff       	.word	0xffff	; ????
    3c94:	ff ff       	.word	0xffff	; ????
    3c96:	ff ff       	.word	0xffff	; ????
    3c98:	ff ff       	.word	0xffff	; ????
    3c9a:	ff ff       	.word	0xffff	; ????
    3c9c:	ff ff       	.word	0xffff	; ????
    3c9e:	ff ff       	.word	0xffff	; ????
    3ca0:	ff ff       	.word	0xffff	; ????
    3ca2:	ff ff       	.word	0xffff	; ????
    3ca4:	ff ff       	.word	0xffff	; ????
    3ca6:	ff ff       	.word	0xffff	; ????
    3ca8:	ff ff       	.word	0xffff	; ????
    3caa:	ff ff       	.word	0xffff	; ????
    3cac:	ff ff       	.word	0xffff	; ????
    3cae:	ff ff       	.word	0xffff	; ????
    3cb0:	ff ff       	.word	0xffff	; ????
    3cb2:	ff ff       	.word	0xffff	; ????
    3cb4:	ff ff       	.word	0xffff	; ????
    3cb6:	ff ff       	.word	0xffff	; ????
    3cb8:	ff ff       	.word	0xffff	; ????
    3cba:	ff ff       	.word	0xffff	; ????
    3cbc:	ff ff       	.word	0xffff	; ????
    3cbe:	ff ff       	.word	0xffff	; ????
    3cc0:	ff ff       	.word	0xffff	; ????
    3cc2:	ff ff       	.word	0xffff	; ????
    3cc4:	ff ff       	.word	0xffff	; ????
    3cc6:	ff ff       	.word	0xffff	; ????
    3cc8:	ff ff       	.word	0xffff	; ????
    3cca:	ff ff       	.word	0xffff	; ????
    3ccc:	ff ff       	.word	0xffff	; ????
    3cce:	ff ff       	.word	0xffff	; ????
    3cd0:	ff ff       	.word	0xffff	; ????
    3cd2:	ff ff       	.word	0xffff	; ????
    3cd4:	ff ff       	.word	0xffff	; ????
    3cd6:	ff ff       	.word	0xffff	; ????
    3cd8:	ff ff       	.word	0xffff	; ????
    3cda:	ff ff       	.word	0xffff	; ????
    3cdc:	ff ff       	.word	0xffff	; ????
    3cde:	ff ff       	.word	0xffff	; ????
    3ce0:	ff ff       	.word	0xffff	; ????
    3ce2:	ff ff       	.word	0xffff	; ????
    3ce4:	ff ff       	.word	0xffff	; ????
    3ce6:	ff ff       	.word	0xffff	; ????
    3ce8:	ff ff       	.word	0xffff	; ????
    3cea:	ff ff       	.word	0xffff	; ????
    3cec:	ff ff       	.word	0xffff	; ????
    3cee:	ff ff       	.word	0xffff	; ????
    3cf0:	ff ff       	.word	0xffff	; ????
    3cf2:	ff ff       	.word	0xffff	; ????
    3cf4:	ff ff       	.word	0xffff	; ????
    3cf6:	ff ff       	.word	0xffff	; ????
    3cf8:	ff ff       	.word	0xffff	; ????
    3cfa:	ff ff       	.word	0xffff	; ????
    3cfc:	ff ff       	.word	0xffff	; ????
    3cfe:	ff ff       	.word	0xffff	; ????
    3d00:	ff ff       	.word	0xffff	; ????
    3d02:	ff ff       	.word	0xffff	; ????
    3d04:	ff ff       	.word	0xffff	; ????
    3d06:	ff ff       	.word	0xffff	; ????
    3d08:	ff ff       	.word	0xffff	; ????
    3d0a:	ff ff       	.word	0xffff	; ????
    3d0c:	ff ff       	.word	0xffff	; ????
    3d0e:	ff ff       	.word	0xffff	; ????
    3d10:	ff ff       	.word	0xffff	; ????
    3d12:	ff ff       	.word	0xffff	; ????
    3d14:	ff ff       	.word	0xffff	; ????
    3d16:	ff ff       	.word	0xffff	; ????
    3d18:	ff ff       	.word	0xffff	; ????
    3d1a:	ff ff       	.word	0xffff	; ????
    3d1c:	ff ff       	.word	0xffff	; ????
    3d1e:	ff ff       	.word	0xffff	; ????
    3d20:	ff ff       	.word	0xffff	; ????
    3d22:	ff ff       	.word	0xffff	; ????
    3d24:	ff ff       	.word	0xffff	; ????
    3d26:	ff ff       	.word	0xffff	; ????
    3d28:	ff ff       	.word	0xffff	; ????
    3d2a:	ff ff       	.word	0xffff	; ????
    3d2c:	ff ff       	.word	0xffff	; ????
    3d2e:	ff ff       	.word	0xffff	; ????
    3d30:	ff ff       	.word	0xffff	; ????
    3d32:	ff ff       	.word	0xffff	; ????
    3d34:	ff ff       	.word	0xffff	; ????
    3d36:	ff ff       	.word	0xffff	; ????
    3d38:	ff ff       	.word	0xffff	; ????
    3d3a:	ff ff       	.word	0xffff	; ????
    3d3c:	ff ff       	.word	0xffff	; ????
    3d3e:	ff ff       	.word	0xffff	; ????
    3d40:	ff ff       	.word	0xffff	; ????
    3d42:	ff ff       	.word	0xffff	; ????
    3d44:	ff ff       	.word	0xffff	; ????
    3d46:	ff ff       	.word	0xffff	; ????
    3d48:	ff ff       	.word	0xffff	; ????
    3d4a:	ff ff       	.word	0xffff	; ????
    3d4c:	ff ff       	.word	0xffff	; ????
    3d4e:	ff ff       	.word	0xffff	; ????
    3d50:	ff ff       	.word	0xffff	; ????
    3d52:	ff ff       	.word	0xffff	; ????
    3d54:	ff ff       	.word	0xffff	; ????
    3d56:	ff ff       	.word	0xffff	; ????
    3d58:	ff ff       	.word	0xffff	; ????
    3d5a:	ff ff       	.word	0xffff	; ????
    3d5c:	ff ff       	.word	0xffff	; ????
    3d5e:	ff ff       	.word	0xffff	; ????
    3d60:	ff ff       	.word	0xffff	; ????
    3d62:	ff ff       	.word	0xffff	; ????
    3d64:	ff ff       	.word	0xffff	; ????
    3d66:	ff ff       	.word	0xffff	; ????
    3d68:	ff ff       	.word	0xffff	; ????
    3d6a:	ff ff       	.word	0xffff	; ????
    3d6c:	ff ff       	.word	0xffff	; ????
    3d6e:	ff ff       	.word	0xffff	; ????
    3d70:	ff ff       	.word	0xffff	; ????
    3d72:	ff ff       	.word	0xffff	; ????
    3d74:	ff ff       	.word	0xffff	; ????
    3d76:	ff ff       	.word	0xffff	; ????
    3d78:	ff ff       	.word	0xffff	; ????
    3d7a:	ff ff       	.word	0xffff	; ????
    3d7c:	ff ff       	.word	0xffff	; ????
    3d7e:	ff ff       	.word	0xffff	; ????
    3d80:	ff ff       	.word	0xffff	; ????
    3d82:	ff ff       	.word	0xffff	; ????
    3d84:	ff ff       	.word	0xffff	; ????
    3d86:	ff ff       	.word	0xffff	; ????
    3d88:	ff ff       	.word	0xffff	; ????
    3d8a:	ff ff       	.word	0xffff	; ????
    3d8c:	ff ff       	.word	0xffff	; ????
    3d8e:	ff ff       	.word	0xffff	; ????
    3d90:	ff ff       	.word	0xffff	; ????
    3d92:	ff ff       	.word	0xffff	; ????
    3d94:	ff ff       	.word	0xffff	; ????
    3d96:	ff ff       	.word	0xffff	; ????
    3d98:	ff ff       	.word	0xffff	; ????
    3d9a:	ff ff       	.word	0xffff	; ????
    3d9c:	ff ff       	.word	0xffff	; ????
    3d9e:	ff ff       	.word	0xffff	; ????
    3da0:	ff ff       	.word	0xffff	; ????
    3da2:	ff ff       	.word	0xffff	; ????
    3da4:	ff ff       	.word	0xffff	; ????
    3da6:	ff ff       	.word	0xffff	; ????
    3da8:	ff ff       	.word	0xffff	; ????
    3daa:	ff ff       	.word	0xffff	; ????
    3dac:	ff ff       	.word	0xffff	; ????
    3dae:	ff ff       	.word	0xffff	; ????
    3db0:	ff ff       	.word	0xffff	; ????
    3db2:	ff ff       	.word	0xffff	; ????
    3db4:	ff ff       	.word	0xffff	; ????
    3db6:	ff ff       	.word	0xffff	; ????
    3db8:	ff ff       	.word	0xffff	; ????
    3dba:	ff ff       	.word	0xffff	; ????
    3dbc:	ff ff       	.word	0xffff	; ????
    3dbe:	ff ff       	.word	0xffff	; ????
    3dc0:	ff ff       	.word	0xffff	; ????
    3dc2:	ff ff       	.word	0xffff	; ????
    3dc4:	ff ff       	.word	0xffff	; ????
    3dc6:	ff ff       	.word	0xffff	; ????
    3dc8:	ff ff       	.word	0xffff	; ????
    3dca:	ff ff       	.word	0xffff	; ????
    3dcc:	ff ff       	.word	0xffff	; ????
    3dce:	ff ff       	.word	0xffff	; ????
    3dd0:	ff ff       	.word	0xffff	; ????
    3dd2:	ff ff       	.word	0xffff	; ????
    3dd4:	ff ff       	.word	0xffff	; ????
    3dd6:	ff ff       	.word	0xffff	; ????
    3dd8:	ff ff       	.word	0xffff	; ????
    3dda:	ff ff       	.word	0xffff	; ????
    3ddc:	ff ff       	.word	0xffff	; ????
    3dde:	ff ff       	.word	0xffff	; ????
    3de0:	ff ff       	.word	0xffff	; ????
    3de2:	ff ff       	.word	0xffff	; ????
    3de4:	ff ff       	.word	0xffff	; ????
    3de6:	ff ff       	.word	0xffff	; ????
    3de8:	ff ff       	.word	0xffff	; ????
    3dea:	ff ff       	.word	0xffff	; ????
    3dec:	ff ff       	.word	0xffff	; ????
    3dee:	ff ff       	.word	0xffff	; ????
    3df0:	ff ff       	.word	0xffff	; ????
    3df2:	ff ff       	.word	0xffff	; ????
    3df4:	ff ff       	.word	0xffff	; ????
    3df6:	ff ff       	.word	0xffff	; ????
    3df8:	ff ff       	.word	0xffff	; ????
    3dfa:	ff ff       	.word	0xffff	; ????
    3dfc:	ff ff       	.word	0xffff	; ????
    3dfe:	ff ff       	.word	0xffff	; ????
    3e00:	ff ff       	.word	0xffff	; ????
    3e02:	ff ff       	.word	0xffff	; ????
    3e04:	ff ff       	.word	0xffff	; ????
    3e06:	ff ff       	.word	0xffff	; ????
    3e08:	ff ff       	.word	0xffff	; ????
    3e0a:	ff ff       	.word	0xffff	; ????
    3e0c:	ff ff       	.word	0xffff	; ????
    3e0e:	ff ff       	.word	0xffff	; ????
    3e10:	ff ff       	.word	0xffff	; ????
    3e12:	ff ff       	.word	0xffff	; ????
    3e14:	ff ff       	.word	0xffff	; ????
    3e16:	ff ff       	.word	0xffff	; ????
    3e18:	ff ff       	.word	0xffff	; ????
    3e1a:	ff ff       	.word	0xffff	; ????
    3e1c:	ff ff       	.word	0xffff	; ????
    3e1e:	ff ff       	.word	0xffff	; ????
    3e20:	ff ff       	.word	0xffff	; ????
    3e22:	ff ff       	.word	0xffff	; ????
    3e24:	ff ff       	.word	0xffff	; ????
    3e26:	ff ff       	.word	0xffff	; ????
    3e28:	ff ff       	.word	0xffff	; ????
    3e2a:	ff ff       	.word	0xffff	; ????
    3e2c:	ff ff       	.word	0xffff	; ????
    3e2e:	ff ff       	.word	0xffff	; ????
    3e30:	ff ff       	.word	0xffff	; ????
    3e32:	ff ff       	.word	0xffff	; ????
    3e34:	ff ff       	.word	0xffff	; ????
    3e36:	ff ff       	.word	0xffff	; ????
    3e38:	ff ff       	.word	0xffff	; ????
    3e3a:	ff ff       	.word	0xffff	; ????
    3e3c:	ff ff       	.word	0xffff	; ????
    3e3e:	ff ff       	.word	0xffff	; ????
    3e40:	ff ff       	.word	0xffff	; ????
    3e42:	ff ff       	.word	0xffff	; ????
    3e44:	ff ff       	.word	0xffff	; ????
    3e46:	ff ff       	.word	0xffff	; ????
    3e48:	ff ff       	.word	0xffff	; ????
    3e4a:	ff ff       	.word	0xffff	; ????
    3e4c:	ff ff       	.word	0xffff	; ????
    3e4e:	ff ff       	.word	0xffff	; ????
    3e50:	ff ff       	.word	0xffff	; ????
    3e52:	ff ff       	.word	0xffff	; ????
    3e54:	ff ff       	.word	0xffff	; ????
    3e56:	ff ff       	.word	0xffff	; ????
    3e58:	ff ff       	.word	0xffff	; ????
    3e5a:	ff ff       	.word	0xffff	; ????
    3e5c:	ff ff       	.word	0xffff	; ????
    3e5e:	ff ff       	.word	0xffff	; ????
    3e60:	ff ff       	.word	0xffff	; ????
    3e62:	ff ff       	.word	0xffff	; ????
    3e64:	ff ff       	.word	0xffff	; ????
    3e66:	ff ff       	.word	0xffff	; ????
    3e68:	ff ff       	.word	0xffff	; ????
    3e6a:	ff ff       	.word	0xffff	; ????
    3e6c:	ff ff       	.word	0xffff	; ????
    3e6e:	ff ff       	.word	0xffff	; ????
    3e70:	ff ff       	.word	0xffff	; ????
    3e72:	ff ff       	.word	0xffff	; ????
    3e74:	ff ff       	.word	0xffff	; ????
    3e76:	ff ff       	.word	0xffff	; ????
    3e78:	ff ff       	.word	0xffff	; ????
    3e7a:	ff ff       	.word	0xffff	; ????
    3e7c:	ff ff       	.word	0xffff	; ????
    3e7e:	ff ff       	.word	0xffff	; ????
    3e80:	ff ff       	.word	0xffff	; ????
    3e82:	ff ff       	.word	0xffff	; ????
    3e84:	ff ff       	.word	0xffff	; ????
    3e86:	ff ff       	.word	0xffff	; ????
    3e88:	ff ff       	.word	0xffff	; ????
    3e8a:	ff ff       	.word	0xffff	; ????
    3e8c:	ff ff       	.word	0xffff	; ????
    3e8e:	ff ff       	.word	0xffff	; ????
    3e90:	ff ff       	.word	0xffff	; ????
    3e92:	ff ff       	.word	0xffff	; ????
    3e94:	ff ff       	.word	0xffff	; ????
    3e96:	ff ff       	.word	0xffff	; ????
    3e98:	ff ff       	.word	0xffff	; ????
    3e9a:	ff ff       	.word	0xffff	; ????
    3e9c:	ff ff       	.word	0xffff	; ????
    3e9e:	ff ff       	.word	0xffff	; ????
    3ea0:	ff ff       	.word	0xffff	; ????
    3ea2:	ff ff       	.word	0xffff	; ????
    3ea4:	ff ff       	.word	0xffff	; ????
    3ea6:	ff ff       	.word	0xffff	; ????
    3ea8:	ff ff       	.word	0xffff	; ????
    3eaa:	ff ff       	.word	0xffff	; ????
    3eac:	ff ff       	.word	0xffff	; ????
    3eae:	ff ff       	.word	0xffff	; ????
    3eb0:	ff ff       	.word	0xffff	; ????
    3eb2:	ff ff       	.word	0xffff	; ????
    3eb4:	ff ff       	.word	0xffff	; ????
    3eb6:	ff ff       	.word	0xffff	; ????
    3eb8:	ff ff       	.word	0xffff	; ????
    3eba:	ff ff       	.word	0xffff	; ????
    3ebc:	ff ff       	.word	0xffff	; ????
    3ebe:	ff ff       	.word	0xffff	; ????
    3ec0:	ff ff       	.word	0xffff	; ????
    3ec2:	ff ff       	.word	0xffff	; ????
    3ec4:	ff ff       	.word	0xffff	; ????
    3ec6:	ff ff       	.word	0xffff	; ????
    3ec8:	ff ff       	.word	0xffff	; ????
    3eca:	ff ff       	.word	0xffff	; ????
    3ecc:	ff ff       	.word	0xffff	; ????
    3ece:	ff ff       	.word	0xffff	; ????
    3ed0:	ff ff       	.word	0xffff	; ????
    3ed2:	ff ff       	.word	0xffff	; ????
    3ed4:	ff ff       	.word	0xffff	; ????
    3ed6:	ff ff       	.word	0xffff	; ????
    3ed8:	ff ff       	.word	0xffff	; ????
    3eda:	ff ff       	.word	0xffff	; ????
    3edc:	ff ff       	.word	0xffff	; ????
    3ede:	ff ff       	.word	0xffff	; ????
    3ee0:	ff ff       	.word	0xffff	; ????
    3ee2:	ff ff       	.word	0xffff	; ????
    3ee4:	ff ff       	.word	0xffff	; ????
    3ee6:	ff ff       	.word	0xffff	; ????
    3ee8:	ff ff       	.word	0xffff	; ????
    3eea:	ff ff       	.word	0xffff	; ????
    3eec:	ff ff       	.word	0xffff	; ????
    3eee:	ff ff       	.word	0xffff	; ????
    3ef0:	ff ff       	.word	0xffff	; ????
    3ef2:	ff ff       	.word	0xffff	; ????
    3ef4:	ff ff       	.word	0xffff	; ????
    3ef6:	ff ff       	.word	0xffff	; ????
    3ef8:	ff ff       	.word	0xffff	; ????
    3efa:	ff ff       	.word	0xffff	; ????
    3efc:	ff ff       	.word	0xffff	; ????
    3efe:	ff ff       	.word	0xffff	; ????
    3f00:	ff ff       	.word	0xffff	; ????
    3f02:	ff ff       	.word	0xffff	; ????
    3f04:	ff ff       	.word	0xffff	; ????
    3f06:	ff ff       	.word	0xffff	; ????
    3f08:	ff ff       	.word	0xffff	; ????
    3f0a:	ff ff       	.word	0xffff	; ????
    3f0c:	ff ff       	.word	0xffff	; ????
    3f0e:	ff ff       	.word	0xffff	; ????
    3f10:	ff ff       	.word	0xffff	; ????
    3f12:	ff ff       	.word	0xffff	; ????
    3f14:	ff ff       	.word	0xffff	; ????
    3f16:	ff ff       	.word	0xffff	; ????
    3f18:	ff ff       	.word	0xffff	; ????
    3f1a:	ff ff       	.word	0xffff	; ????
    3f1c:	ff ff       	.word	0xffff	; ????
    3f1e:	ff ff       	.word	0xffff	; ????
    3f20:	ff ff       	.word	0xffff	; ????
    3f22:	ff ff       	.word	0xffff	; ????
    3f24:	ff ff       	.word	0xffff	; ????
    3f26:	ff ff       	.word	0xffff	; ????
    3f28:	ff ff       	.word	0xffff	; ????
    3f2a:	ff ff       	.word	0xffff	; ????
    3f2c:	ff ff       	.word	0xffff	; ????
    3f2e:	ff ff       	.word	0xffff	; ????
    3f30:	ff ff       	.word	0xffff	; ????
    3f32:	ff ff       	.word	0xffff	; ????
    3f34:	ff ff       	.word	0xffff	; ????
    3f36:	ff ff       	.word	0xffff	; ????
    3f38:	ff ff       	.word	0xffff	; ????
    3f3a:	ff ff       	.word	0xffff	; ????
    3f3c:	ff ff       	.word	0xffff	; ????
    3f3e:	ff ff       	.word	0xffff	; ????
    3f40:	ff ff       	.word	0xffff	; ????
    3f42:	ff ff       	.word	0xffff	; ????
    3f44:	ff ff       	.word	0xffff	; ????
    3f46:	ff ff       	.word	0xffff	; ????
    3f48:	ff ff       	.word	0xffff	; ????
    3f4a:	ff ff       	.word	0xffff	; ????
    3f4c:	ff ff       	.word	0xffff	; ????
    3f4e:	ff ff       	.word	0xffff	; ????
    3f50:	ff ff       	.word	0xffff	; ????
    3f52:	ff ff       	.word	0xffff	; ????
    3f54:	ff ff       	.word	0xffff	; ????
    3f56:	ff ff       	.word	0xffff	; ????
    3f58:	ff ff       	.word	0xffff	; ????
    3f5a:	ff ff       	.word	0xffff	; ????
    3f5c:	ff ff       	.word	0xffff	; ????
    3f5e:	ff ff       	.word	0xffff	; ????
    3f60:	ff ff       	.word	0xffff	; ????
    3f62:	ff ff       	.word	0xffff	; ????
    3f64:	ff ff       	.word	0xffff	; ????
    3f66:	ff ff       	.word	0xffff	; ????
    3f68:	ff ff       	.word	0xffff	; ????
    3f6a:	ff ff       	.word	0xffff	; ????
    3f6c:	ff ff       	.word	0xffff	; ????
    3f6e:	ff ff       	.word	0xffff	; ????
    3f70:	ff ff       	.word	0xffff	; ????
    3f72:	ff ff       	.word	0xffff	; ????
    3f74:	ff ff       	.word	0xffff	; ????
    3f76:	ff ff       	.word	0xffff	; ????
    3f78:	ff ff       	.word	0xffff	; ????
    3f7a:	ff ff       	.word	0xffff	; ????
    3f7c:	ff ff       	.word	0xffff	; ????
    3f7e:	ff ff       	.word	0xffff	; ????
    3f80:	ff ff       	.word	0xffff	; ????
    3f82:	ff ff       	.word	0xffff	; ????
    3f84:	ff ff       	.word	0xffff	; ????
    3f86:	ff ff       	.word	0xffff	; ????
    3f88:	ff ff       	.word	0xffff	; ????
    3f8a:	ff ff       	.word	0xffff	; ????
    3f8c:	ff ff       	.word	0xffff	; ????
    3f8e:	ff ff       	.word	0xffff	; ????
    3f90:	ff ff       	.word	0xffff	; ????
    3f92:	ff ff       	.word	0xffff	; ????
    3f94:	ff ff       	.word	0xffff	; ????
    3f96:	ff ff       	.word	0xffff	; ????
    3f98:	ff ff       	.word	0xffff	; ????
    3f9a:	ff ff       	.word	0xffff	; ????
    3f9c:	ff ff       	.word	0xffff	; ????
    3f9e:	ff ff       	.word	0xffff	; ????
    3fa0:	ff ff       	.word	0xffff	; ????
    3fa2:	ff ff       	.word	0xffff	; ????
    3fa4:	ff ff       	.word	0xffff	; ????
    3fa6:	ff ff       	.word	0xffff	; ????
    3fa8:	ff ff       	.word	0xffff	; ????
    3faa:	ff ff       	.word	0xffff	; ????
    3fac:	ff ff       	.word	0xffff	; ????
    3fae:	ff ff       	.word	0xffff	; ????
    3fb0:	ff ff       	.word	0xffff	; ????
    3fb2:	ff ff       	.word	0xffff	; ????
    3fb4:	ff ff       	.word	0xffff	; ????
    3fb6:	ff ff       	.word	0xffff	; ????
    3fb8:	ff ff       	.word	0xffff	; ????
    3fba:	ff ff       	.word	0xffff	; ????
    3fbc:	ff ff       	.word	0xffff	; ????
    3fbe:	ff ff       	.word	0xffff	; ????
    3fc0:	ff ff       	.word	0xffff	; ????
    3fc2:	ff ff       	.word	0xffff	; ????
    3fc4:	ff ff       	.word	0xffff	; ????
    3fc6:	ff ff       	.word	0xffff	; ????
    3fc8:	ff ff       	.word	0xffff	; ????
    3fca:	ff ff       	.word	0xffff	; ????
    3fcc:	ff ff       	.word	0xffff	; ????
    3fce:	ff ff       	.word	0xffff	; ????
    3fd0:	ff ff       	.word	0xffff	; ????
    3fd2:	ff ff       	.word	0xffff	; ????
    3fd4:	ff ff       	.word	0xffff	; ????
    3fd6:	ff ff       	.word	0xffff	; ????
    3fd8:	ff ff       	.word	0xffff	; ????
    3fda:	ff ff       	.word	0xffff	; ????
    3fdc:	ff ff       	.word	0xffff	; ????
    3fde:	ff ff       	.word	0xffff	; ????
    3fe0:	ff ff       	.word	0xffff	; ????
    3fe2:	ff ff       	.word	0xffff	; ????
    3fe4:	ff ff       	.word	0xffff	; ????
    3fe6:	ff ff       	.word	0xffff	; ????
    3fe8:	ff ff       	.word	0xffff	; ????
    3fea:	ff ff       	.word	0xffff	; ????
    3fec:	ff ff       	.word	0xffff	; ????
    3fee:	ff ff       	.word	0xffff	; ????
    3ff0:	ac ff       	.word	0xffac	; ????
    3ff2:	ff ff       	.word	0xffff	; ????
    3ff4:	ff ff       	.word	0xffff	; ????
    3ff6:	ff ff       	.word	0xffff	; ????
    3ff8:	ff ff       	.word	0xffff	; ????
    3ffa:	ff ff       	.word	0xffff	; ????
    3ffc:	ff ff       	.word	0xffff	; ????
    3ffe:	ff ff       	.word	0xffff	; ????
