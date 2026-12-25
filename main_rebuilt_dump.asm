
main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 f1 00 	jmp	0x1e2	; 0x1e2 <__ctors_end>
       4:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
       8:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
       c:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      10:	0c 94 f1 01 	jmp	0x3e2	; 0x3e2 <__vector_4>
      14:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      18:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      1c:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      20:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      24:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      28:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      2c:	0c 94 a9 03 	jmp	0x752	; 0x752 <__vector_11>
      30:	0c 94 18 04 	jmp	0x830	; 0x830 <__vector_12>
      34:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      38:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      3c:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      40:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      44:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      48:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      4c:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>
      50:	0c 94 0e 01 	jmp	0x21c	; 0x21c <__bad_interrupt>

00000054 <__trampolines_end>:
	...
      78:	02 00       	.word	0x0002	; ????
	...
      86:	00 00       	nop
      88:	03 04       	cpc	r0, r3
      8a:	02 1f       	adc	r16, r18
      8c:	1f 1e       	adc	r1, r31
      8e:	1f 1f       	adc	r17, r31
      90:	1f 1f       	adc	r17, r31
      92:	1f 1a       	sub	r1, r31
      94:	49 42       	sbci	r20, 0x29	; 41
      96:	3e 3a       	cpi	r19, 0xAE	; 174
      98:	03 48       	sbci	r16, 0x83	; 131
      9a:	41 3d       	cpi	r20, 0xD1	; 209
      9c:	39 05       	cpc	r19, r9
      9e:	86 86       	std	Z+14, r8	; 0x0e
      a0:	86 86       	std	Z+14, r8	; 0x0e
      a2:	86 88       	ldd	r8, Z+22	; 0x16
      a4:	88 88       	ldd	r8, Y+16	; 0x10
      a6:	88 88       	ldd	r8, Y+16	; 0x10
      a8:	9b 95       	.word	0x959b	; ????
      aa:	90 89       	ldd	r25, Z+16	; 0x10
      ac:	03 99       	sbic	0x00, 3	; 0
      ae:	93 8e       	std	Z+27, r9	; 0x1b
      b0:	87 05       	cpc	r24, r7
      b2:	61 62       	ori	r22, 0x21	; 33
      b4:	63 60       	ori	r22, 0x03	; 3
      b6:	27 2a       	or	r2, r23
      b8:	2c 2e       	mov	r2, r28
      ba:	30 33       	cpi	r19, 0x30	; 48
      bc:	35 38       	cpi	r19, 0x85	; 133
      be:	3b 3d       	cpi	r19, 0xDB	; 219
      c0:	40 43       	sbci	r20, 0x30	; 48
      c2:	46 49       	sbci	r20, 0x96	; 150
      c4:	4c 4f       	sbci	r20, 0xFC	; 252
      c6:	52 55       	subi	r21, 0x52	; 82
      c8:	58 5c       	subi	r21, 0xC8	; 200
      ca:	5f 62       	ori	r21, 0x2F	; 47
      cc:	65 69       	ori	r22, 0x95	; 149
      ce:	6c 6f       	ori	r22, 0xFC	; 252
      d0:	72 76       	andi	r23, 0x62	; 98
      d2:	79 7c       	andi	r23, 0xC9	; 201
      d4:	7f 83       	std	Y+7, r23	; 0x07
      d6:	86 89       	ldd	r24, Z+22	; 0x16
      d8:	8c 8f       	std	Y+28, r24	; 0x1c
      da:	92 95       	swap	r25
      dc:	98 9b       	sbis	0x13, 0	; 19
      de:	9e a1       	ldd	r25, Y+38	; 0x26
      e0:	a4 a6       	std	Z+44, r10	; 0x2c
      e2:	a9 ac       	ldd	r10, Y+57	; 0x39
      e4:	ae b1       	in	r26, 0x0e	; 14
      e6:	b3 b6       	in	r11, 0x33	; 51
      e8:	b8 ba       	out	0x18, r11	; 24
      ea:	bd bf       	out	0x3d, r27	; 61
      ec:	c2 c4       	rjmp	.+2436   	; 0xa72 <main+0x1b6>
      ee:	c5 c8       	rjmp	.-3702   	; 0xfffff27a <__eeprom_end+0xff7ef27a>
      f0:	c9 ca       	rjmp	.-2670   	; 0xfffff684 <__eeprom_end+0xff7ef684>
      f2:	ff 01       	movw	r30, r30
      f4:	02 04       	cpc	r0, r2
      f6:	08 10       	cpse	r0, r8
      f8:	20 40       	sbci	r18, 0x00	; 0
      fa:	80 2a       	or	r8, r16
      fc:	02 01       	movw	r0, r4
      fe:	0f 00       	.word	0x000f	; ????
     100:	00 d1       	rcall	.+512    	; 0x302 <button_scan_poll+0xa2>
     102:	00 c3       	rjmp	.+1536   	; 0x704 <__stack+0x2a5>
     104:	00 c7       	rjmp	.+3584   	; 0xf06 <main+0x64a>
     106:	00 c8       	rjmp	.-4096   	; 0xfffff108 <__eeprom_end+0xff7ef108>
     108:	00 c6       	rjmp	.+3072   	; 0xd0a <main+0x44e>
     10a:	00 c5       	rjmp	.+2560   	; 0xb0c <main+0x250>
     10c:	00 c2       	rjmp	.+1024   	; 0x50e <__stack+0xaf>
     10e:	00 d1       	rcall	.+512    	; 0x310 <button_scan_poll+0xb0>
     110:	01 d2       	rcall	.+1026   	; 0x514 <__stack+0xb5>
     112:	01 d3       	rcall	.+1538   	; 0x716 <__stack+0x2b7>
     114:	01 d4       	rcall	.+2050   	; 0x918 <main+0x5c>
     116:	01 d5       	rcall	.+2562   	; 0xb1a <main+0x25e>
     118:	01 d6       	rcall	.+3074   	; 0xd1c <main+0x460>
     11a:	01 bc       	out	0x21, r0	; 33
     11c:	00 20       	and	r0, r0
     11e:	02 df       	rcall	.-508    	; 0xffffff24 <__eeprom_end+0xff7eff24>
     120:	00 db       	rcall	.-2560   	; 0xfffff722 <__eeprom_end+0xff7ef722>
     122:	01 bc       	out	0x21, r0	; 33
     124:	01 e3       	ldi	r16, 0x31	; 49
     126:	01 d6       	rcall	.+3074   	; 0xd2a <main+0x46e>
     128:	00 e7       	ldi	r16, 0x70	; 112
     12a:	01 cd       	rjmp	.-1534   	; 0xfffffb2e <__eeprom_end+0xff7efb2e>
     12c:	00 e4       	ldi	r16, 0x40	; 64
     12e:	01 be       	out	0x31, r0	; 49
     130:	00 f1       	brcs	.+64     	; 0x172 <__trampolines_end+0x11e>
     132:	01 c6       	rjmp	.+3074   	; 0xd36 <main+0x47a>
     134:	01 da       	rcall	.-3070   	; 0xfffff538 <__eeprom_end+0xff7ef538>
     136:	01 dc       	rcall	.-2046   	; 0xfffff93a <__eeprom_end+0xff7ef93a>
     138:	01 d9       	rcall	.-3582   	; 0xfffff33c <__eeprom_end+0xff7ef33c>
     13a:	01 ed       	ldi	r16, 0xD1	; 209
     13c:	01 e8       	ldi	r16, 0x81	; 129
     13e:	01 e9       	ldi	r16, 0x91	; 145
     140:	01 ea       	ldi	r16, 0xA1	; 161
     142:	01 ec       	ldi	r16, 0xC1	; 193
     144:	01 d0       	rcall	.+2      	; 0x148 <__trampolines_end+0xf4>
     146:	01 d4       	rcall	.+2050   	; 0x94a <main+0x8e>
     148:	00 d5       	rcall	.+2560   	; 0xb4a <main+0x28e>
     14a:	00 bd       	out	0x20, r16	; 32
     14c:	00 df       	rcall	.-512    	; 0xffffff4e <__eeprom_end+0xff7eff4e>
     14e:	01 e1       	ldi	r16, 0x11	; 17
     150:	01 dd       	rcall	.-1534   	; 0xfffffb54 <__eeprom_end+0xff7efb54>
     152:	01 29       	or	r16, r1
     154:	02 ff       	sbrs	r16, 2
     156:	ff ff       	.word	0xffff	; ????
     158:	ff ff       	.word	0xffff	; ????
     15a:	ff ff       	.word	0xffff	; ????
     15c:	ff ff       	.word	0xffff	; ????
     15e:	ff ff       	.word	0xffff	; ????
     160:	ff ff       	.word	0xffff	; ????
     162:	ff ff       	.word	0xffff	; ????
     164:	ff ff       	.word	0xffff	; ????
     166:	ff ff       	.word	0xffff	; ????
     168:	ff ff       	.word	0xffff	; ????
     16a:	ff ff       	.word	0xffff	; ????
     16c:	ff ff       	.word	0xffff	; ????
     16e:	ff ff       	.word	0xffff	; ????
     170:	ff ff       	.word	0xffff	; ????
     172:	ff ff       	.word	0xffff	; ????
     174:	ff ff       	.word	0xffff	; ????
     176:	ff ff       	.word	0xffff	; ????
     178:	ff ff       	.word	0xffff	; ????
     17a:	ff ff       	.word	0xffff	; ????
     17c:	ff ff       	.word	0xffff	; ????
     17e:	ff ff       	.word	0xffff	; ????
     180:	ff ff       	.word	0xffff	; ????
     182:	ff ff       	.word	0xffff	; ????
     184:	ff ff       	.word	0xffff	; ????
     186:	ff ff       	.word	0xffff	; ????
     188:	ff ff       	.word	0xffff	; ????
     18a:	ff ff       	.word	0xffff	; ????
     18c:	ff ff       	.word	0xffff	; ????
     18e:	ff ff       	.word	0xffff	; ????
     190:	ff ff       	.word	0xffff	; ????
     192:	ff ff       	.word	0xffff	; ????
     194:	ff ff       	.word	0xffff	; ????
     196:	ff ff       	.word	0xffff	; ????
     198:	ff ff       	.word	0xffff	; ????
     19a:	ff ff       	.word	0xffff	; ????
     19c:	ff ff       	.word	0xffff	; ????
     19e:	ff ff       	.word	0xffff	; ????
     1a0:	ff ff       	.word	0xffff	; ????
     1a2:	ff ff       	.word	0xffff	; ????
     1a4:	ff ff       	.word	0xffff	; ????
     1a6:	ff ff       	.word	0xffff	; ????
     1a8:	ff ff       	.word	0xffff	; ????
     1aa:	ff ff       	.word	0xffff	; ????
     1ac:	ff ff       	.word	0xffff	; ????
     1ae:	ff ff       	.word	0xffff	; ????
     1b0:	ff ff       	.word	0xffff	; ????
     1b2:	ff ff       	.word	0xffff	; ????
     1b4:	ff ff       	.word	0xffff	; ????
     1b6:	ff ff       	.word	0xffff	; ????
     1b8:	ff ff       	.word	0xffff	; ????
     1ba:	ff ff       	.word	0xffff	; ????
     1bc:	ff ff       	.word	0xffff	; ????
     1be:	ff ff       	.word	0xffff	; ????
     1c0:	ff ff       	.word	0xffff	; ????
     1c2:	ff ff       	.word	0xffff	; ????
     1c4:	ff ff       	.word	0xffff	; ????
     1c6:	ff ff       	.word	0xffff	; ????
     1c8:	ff ff       	.word	0xffff	; ????
     1ca:	ff ff       	.word	0xffff	; ????
     1cc:	ff ff       	.word	0xffff	; ????
     1ce:	ff ff       	.word	0xffff	; ????
     1d0:	ff ff       	.word	0xffff	; ????
     1d2:	ff ff       	.word	0xffff	; ????
     1d4:	ff ff       	.word	0xffff	; ????
     1d6:	ff ff       	.word	0xffff	; ????
     1d8:	ff ff       	.word	0xffff	; ????
     1da:	ff ff       	.word	0xffff	; ????
     1dc:	ff ff       	.word	0xffff	; ????
     1de:	ff ff       	.word	0xffff	; ????
     1e0:	ff 00       	.word	0x00ff	; ????

000001e2 <__ctors_end>:
     1e2:	11 24       	eor	r1, r1
     1e4:	1f be       	out	0x3f, r1	; 63
     1e6:	cf e5       	ldi	r28, 0x5F	; 95
     1e8:	d4 e0       	ldi	r29, 0x04	; 4
     1ea:	de bf       	out	0x3e, r29	; 62
     1ec:	cd bf       	out	0x3d, r28	; 61

000001ee <__do_copy_data>:
     1ee:	10 e0       	ldi	r17, 0x00	; 0
     1f0:	a0 e6       	ldi	r26, 0x60	; 96
     1f2:	b0 e0       	ldi	r27, 0x00	; 0
     1f4:	ee e7       	ldi	r30, 0x7E	; 126
     1f6:	f7 e2       	ldi	r31, 0x27	; 39
     1f8:	02 c0       	rjmp	.+4      	; 0x1fe <__do_copy_data+0x10>
     1fa:	05 90       	lpm	r0, Z+
     1fc:	0d 92       	st	X+, r0
     1fe:	a0 37       	cpi	r26, 0x70	; 112
     200:	b1 07       	cpc	r27, r17
     202:	d9 f7       	brne	.-10     	; 0x1fa <__do_copy_data+0xc>

00000204 <__do_clear_bss>:
     204:	21 e0       	ldi	r18, 0x01	; 1
     206:	a0 e7       	ldi	r26, 0x70	; 112
     208:	b0 e0       	ldi	r27, 0x00	; 0
     20a:	01 c0       	rjmp	.+2      	; 0x20e <.do_clear_bss_start>

0000020c <.do_clear_bss_loop>:
     20c:	1d 92       	st	X+, r1

0000020e <.do_clear_bss_start>:
     20e:	ab 34       	cpi	r26, 0x4B	; 75
     210:	b2 07       	cpc	r27, r18
     212:	e1 f7       	brne	.-8      	; 0x20c <.do_clear_bss_loop>
     214:	0e 94 5e 04 	call	0x8bc	; 0x8bc <main>
     218:	0c 94 bd 13 	jmp	0x277a	; 0x277a <_exit>

0000021c <__bad_interrupt>:
     21c:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

00000220 <eeprom_read>:
     220:	e1 99       	sbic	0x1c, 1	; 28
     222:	fe cf       	rjmp	.-4      	; 0x220 <eeprom_read>
     224:	90 e0       	ldi	r25, 0x00	; 0
     226:	9f bb       	out	0x1f, r25	; 31
     228:	8e bb       	out	0x1e, r24	; 30
     22a:	e0 9a       	sbi	0x1c, 0	; 28
     22c:	8d b3       	in	r24, 0x1d	; 29
     22e:	08 95       	ret

00000230 <eeprom_write>:
     230:	e1 99       	sbic	0x1c, 1	; 28
     232:	fe cf       	rjmp	.-4      	; 0x230 <eeprom_write>
     234:	90 e0       	ldi	r25, 0x00	; 0
     236:	9f bb       	out	0x1f, r25	; 31
     238:	8e bb       	out	0x1e, r24	; 30
     23a:	6d bb       	out	0x1d, r22	; 29
     23c:	e2 9a       	sbi	0x1c, 2	; 28
     23e:	e1 9a       	sbi	0x1c, 1	; 28
     240:	08 95       	ret

00000242 <buzzer_beep>:
     242:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     246:	60 93 95 00 	sts	0x0095, r22	; 0x800095 <beep_off_cnt>
     24a:	80 93 94 00 	sts	0x0094, r24	; 0x800094 <beep_on_saved>
     24e:	60 93 93 00 	sts	0x0093, r22	; 0x800093 <beep_off_saved>
     252:	40 93 92 00 	sts	0x0092, r20	; 0x800092 <beep_repeats>
     256:	8a e6       	ldi	r24, 0x6A	; 106
     258:	83 bf       	out	0x33, r24	; 51
     25a:	8f eb       	ldi	r24, 0xBF	; 191
     25c:	8c bf       	out	0x3c, r24	; 60
     25e:	08 95       	ret

00000260 <button_scan_poll>:
     260:	0f 93       	push	r16
     262:	1f 93       	push	r17
     264:	cf 93       	push	r28
     266:	df 93       	push	r29
     268:	09 b3       	in	r16, 0x19	; 25
     26a:	00 71       	andi	r16, 0x10	; 16
     26c:	86 30       	cpi	r24, 0x06	; 6
     26e:	08 f0       	brcs	.+2      	; 0x272 <button_scan_poll+0x12>
     270:	51 c0       	rjmp	.+162    	; 0x314 <button_scan_poll+0xb4>
     272:	94 e0       	ldi	r25, 0x04	; 4
     274:	89 9f       	mul	r24, r25
     276:	e0 01       	movw	r28, r0
     278:	11 24       	eor	r1, r1
     27a:	cd 5c       	subi	r28, 0xCD	; 205
     27c:	de 4f       	sbci	r29, 0xFE	; 254
     27e:	00 23       	and	r16, r16
     280:	e9 f0       	breq	.+58     	; 0x2bc <button_scan_poll+0x5c>
     282:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
     286:	91 fd       	sbrc	r25, 1
     288:	04 c0       	rjmp	.+8      	; 0x292 <button_scan_poll+0x32>
     28a:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <sensor_status>
     28e:	93 ff       	sbrs	r25, 3
     290:	15 c0       	rjmp	.+42     	; 0x2bc <button_scan_poll+0x5c>
     292:	48 81       	ld	r20, Y
     294:	59 81       	ldd	r21, Y+1	; 0x01
     296:	6a 81       	ldd	r22, Y+2	; 0x02
     298:	7b 81       	ldd	r23, Y+3	; 0x03
     29a:	4f 3f       	cpi	r20, 0xFF	; 255
     29c:	5f 4f       	sbci	r21, 0xFF	; 255
     29e:	6f 4f       	sbci	r22, 0xFF	; 255
     2a0:	7f 4f       	sbci	r23, 0xFF	; 255
     2a2:	61 f0       	breq	.+24     	; 0x2bc <button_scan_poll+0x5c>
     2a4:	48 81       	ld	r20, Y
     2a6:	59 81       	ldd	r21, Y+1	; 0x01
     2a8:	6a 81       	ldd	r22, Y+2	; 0x02
     2aa:	7b 81       	ldd	r23, Y+3	; 0x03
     2ac:	4f 5f       	subi	r20, 0xFF	; 255
     2ae:	5f 4f       	sbci	r21, 0xFF	; 255
     2b0:	6f 4f       	sbci	r22, 0xFF	; 255
     2b2:	7f 4f       	sbci	r23, 0xFF	; 255
     2b4:	48 83       	st	Y, r20
     2b6:	59 83       	std	Y+1, r21	; 0x01
     2b8:	6a 83       	std	Y+2, r22	; 0x02
     2ba:	7b 83       	std	Y+3, r23	; 0x03
     2bc:	48 81       	ld	r20, Y
     2be:	59 81       	ldd	r21, Y+1	; 0x01
     2c0:	6a 81       	ldd	r22, Y+2	; 0x02
     2c2:	7b 81       	ldd	r23, Y+3	; 0x03
     2c4:	40 31       	cpi	r20, 0x10	; 16
     2c6:	51 05       	cpc	r21, r1
     2c8:	61 05       	cpc	r22, r1
     2ca:	71 05       	cpc	r23, r1
     2cc:	c1 f4       	brne	.+48     	; 0x2fe <button_scan_poll+0x9e>
     2ce:	18 2f       	mov	r17, r24
     2d0:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
     2d4:	40 e0       	ldi	r20, 0x00	; 0
     2d6:	60 e0       	ldi	r22, 0x00	; 0
     2d8:	8f e0       	ldi	r24, 0x0F	; 15
     2da:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
     2de:	81 e0       	ldi	r24, 0x01	; 1
     2e0:	90 e0       	ldi	r25, 0x00	; 0
     2e2:	01 c0       	rjmp	.+2      	; 0x2e6 <button_scan_poll+0x86>
     2e4:	88 0f       	add	r24, r24
     2e6:	1a 95       	dec	r17
     2e8:	ea f7       	brpl	.-6      	; 0x2e4 <button_scan_poll+0x84>
     2ea:	90 91 b2 00 	lds	r25, 0x00B2	; 0x8000b2 <btn_edge_flags>
     2ee:	98 2b       	or	r25, r24
     2f0:	90 93 b2 00 	sts	0x00B2, r25	; 0x8000b2 <btn_edge_flags>
     2f4:	90 91 b1 00 	lds	r25, 0x00B1	; 0x8000b1 <btn_latch_flags>
     2f8:	89 2b       	or	r24, r25
     2fa:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     2fe:	01 11       	cpse	r16, r1
     300:	04 c0       	rjmp	.+8      	; 0x30a <button_scan_poll+0xaa>
     302:	18 82       	st	Y, r1
     304:	19 82       	std	Y+1, r1	; 0x01
     306:	1a 82       	std	Y+2, r1	; 0x02
     308:	1b 82       	std	Y+3, r1	; 0x03
     30a:	df 91       	pop	r29
     30c:	cf 91       	pop	r28
     30e:	1f 91       	pop	r17
     310:	0f 91       	pop	r16
     312:	08 95       	ret
     314:	cb e2       	ldi	r28, 0x2B	; 43
     316:	d1 e0       	ldi	r29, 0x01	; 1
     318:	86 30       	cpi	r24, 0x06	; 6
     31a:	09 f0       	breq	.+2      	; 0x31e <button_scan_poll+0xbe>
     31c:	b0 cf       	rjmp	.-160    	; 0x27e <button_scan_poll+0x1e>
     31e:	cf e2       	ldi	r28, 0x2F	; 47
     320:	d1 e0       	ldi	r29, 0x01	; 1
     322:	ad cf       	rjmp	.-166    	; 0x27e <button_scan_poll+0x1e>

00000324 <check_door_switches>:
     324:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     328:	82 33       	cpi	r24, 0x32	; 50
     32a:	58 f5       	brcc	.+86     	; 0x382 <check_door_switches+0x5e>
     32c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     330:	88 60       	ori	r24, 0x08	; 8
     332:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     336:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     33a:	82 33       	cpi	r24, 0x32	; 50
     33c:	30 f5       	brcc	.+76     	; 0x38a <check_door_switches+0x66>
     33e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     342:	80 61       	ori	r24, 0x10	; 16
     344:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     348:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     34c:	88 71       	andi	r24, 0x18	; 24
     34e:	09 f5       	brne	.+66     	; 0x392 <check_door_switches+0x6e>
     350:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     354:	81 60       	ori	r24, 0x01	; 1
     356:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     35a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     35e:	8d 7f       	andi	r24, 0xFD	; 253
     360:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     364:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     368:	10 92 d7 00 	sts	0x00D7, r1	; 0x8000d7 <door_closed_flag>
     36c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     370:	8f 7b       	andi	r24, 0xBF	; 191
     372:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     376:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     37a:	8f 7b       	andi	r24, 0xBF	; 191
     37c:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     380:	08 95       	ret
     382:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     386:	87 7f       	andi	r24, 0xF7	; 247
     388:	d4 cf       	rjmp	.-88     	; 0x332 <check_door_switches+0xe>
     38a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     38e:	8f 7e       	andi	r24, 0xEF	; 239
     390:	d9 cf       	rjmp	.-78     	; 0x344 <check_door_switches+0x20>
     392:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     396:	8e 7f       	andi	r24, 0xFE	; 254
     398:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     39c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     3a0:	82 60       	ori	r24, 0x02	; 2
     3a2:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     3a6:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     3aa:	88 30       	cpi	r24, 0x08	; 8
     3ac:	28 f0       	brcs	.+10     	; 0x3b8 <check_door_switches+0x94>
     3ae:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     3b2:	81 60       	ori	r24, 0x01	; 1
     3b4:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     3b8:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     3bc:	8c 33       	cpi	r24, 0x3C	; 60
     3be:	80 f0       	brcs	.+32     	; 0x3e0 <check_door_switches+0xbc>
     3c0:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     3c4:	86 fd       	sbrc	r24, 6
     3c6:	0c c0       	rjmp	.+24     	; 0x3e0 <check_door_switches+0xbc>
     3c8:	4c e3       	ldi	r20, 0x3C	; 60
     3ca:	62 e3       	ldi	r22, 0x32	; 50
     3cc:	82 e3       	ldi	r24, 0x32	; 50
     3ce:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
     3d2:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     3d6:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     3da:	80 64       	ori	r24, 0x40	; 64
     3dc:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     3e0:	08 95       	ret

000003e2 <__vector_4>:
     3e2:	1f 92       	push	r1
     3e4:	0f 92       	push	r0
     3e6:	0f b6       	in	r0, 0x3f	; 63
     3e8:	0f 92       	push	r0
     3ea:	11 24       	eor	r1, r1
     3ec:	2f 93       	push	r18
     3ee:	3f 93       	push	r19
     3f0:	4f 93       	push	r20
     3f2:	5f 93       	push	r21
     3f4:	6f 93       	push	r22
     3f6:	7f 93       	push	r23
     3f8:	8f 93       	push	r24
     3fa:	9f 93       	push	r25
     3fc:	af 93       	push	r26
     3fe:	bf 93       	push	r27
     400:	ef 93       	push	r30
     402:	ff 93       	push	r31
     404:	84 b5       	in	r24, 0x24	; 36
     406:	81 54       	subi	r24, 0x41	; 65
     408:	84 bd       	out	0x24, r24	; 36
     40a:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
     40e:	8f 5f       	subi	r24, 0xFF	; 255
     410:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <wdt_clear_flag>
     414:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
     418:	88 23       	and	r24, r24
     41a:	19 f0       	breq	.+6      	; 0x422 <__LOCK_REGION_LENGTH__+0x22>
     41c:	a8 95       	wdr
     41e:	10 92 10 01 	sts	0x0110, r1	; 0x800110 <wdt_timeout_cnt>
     422:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     426:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     42a:	89 2b       	or	r24, r25
     42c:	49 f0       	breq	.+18     	; 0x440 <__LOCK_REGION_LENGTH__+0x40>
     42e:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     432:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     436:	01 97       	sbiw	r24, 0x01	; 1
     438:	90 93 d2 00 	sts	0x00D2, r25	; 0x8000d2 <delay_cnt16+0x1>
     43c:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <delay_cnt16>
     440:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
     444:	81 60       	ori	r24, 0x01	; 1
     446:	80 93 9a 00 	sts	0x009A, r24	; 0x80009a <periodic_flags>
     44a:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <btn_sm_state>
     44e:	8f 3e       	cpi	r24, 0xEF	; 239
     450:	09 f4       	brne	.+2      	; 0x454 <__LOCK_REGION_LENGTH__+0x54>
     452:	2a c1       	rjmp	.+596    	; 0x6a8 <__stack+0x249>
     454:	80 f4       	brcc	.+32     	; 0x476 <__stack+0x17>
     456:	8f 3b       	cpi	r24, 0xBF	; 191
     458:	59 f1       	breq	.+86     	; 0x4b0 <__stack+0x51>
     45a:	8f 3d       	cpi	r24, 0xDF	; 223
     45c:	09 f4       	brne	.+2      	; 0x460 <__stack+0x1>
     45e:	1b c1       	rjmp	.+566    	; 0x696 <__stack+0x237>
     460:	8f 37       	cpi	r24, 0x7F	; 127
     462:	81 f4       	brne	.+32     	; 0x484 <__stack+0x25>
     464:	87 e0       	ldi	r24, 0x07	; 7
     466:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     46a:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <btn_scan_hi>
     46e:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     472:	8f eb       	ldi	r24, 0xBF	; 191
     474:	25 c0       	rjmp	.+74     	; 0x4c0 <__stack+0x61>
     476:	8b 3f       	cpi	r24, 0xFB	; 251
     478:	09 f4       	brne	.+2      	; 0x47c <__stack+0x1d>
     47a:	28 c1       	rjmp	.+592    	; 0x6cc <__stack+0x26d>
     47c:	58 f4       	brcc	.+22     	; 0x494 <__stack+0x35>
     47e:	87 3f       	cpi	r24, 0xF7	; 247
     480:	09 f4       	brne	.+2      	; 0x484 <__stack+0x25>
     482:	1b c1       	rjmp	.+566    	; 0x6ba <__stack+0x25b>
     484:	8f eb       	ldi	r24, 0xBF	; 191
     486:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     48a:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     48e:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     492:	18 c0       	rjmp	.+48     	; 0x4c4 <__stack+0x65>
     494:	8d 3f       	cpi	r24, 0xFD	; 253
     496:	09 f4       	brne	.+2      	; 0x49a <__stack+0x3b>
     498:	22 c1       	rjmp	.+580    	; 0x6de <__stack+0x27f>
     49a:	8e 3f       	cpi	r24, 0xFE	; 254
     49c:	99 f7       	brne	.-26     	; 0x484 <__stack+0x25>
     49e:	86 e0       	ldi	r24, 0x06	; 6
     4a0:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     4a4:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <btn_scan_lo>
     4a8:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     4ac:	8f e7       	ldi	r24, 0x7F	; 127
     4ae:	08 c0       	rjmp	.+16     	; 0x4c0 <__stack+0x61>
     4b0:	80 e0       	ldi	r24, 0x00	; 0
     4b2:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     4b6:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     4ba:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     4be:	8f ed       	ldi	r24, 0xDF	; 223
     4c0:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     4c4:	20 91 b0 00 	lds	r18, 0x00B0	; 0x8000b0 <btn_sm_state>
     4c8:	40 91 af 00 	lds	r20, 0x00AF	; 0x8000af <btn_adc_mux>
     4cc:	ae 98       	cbi	0x15, 6	; 21
     4ce:	90 e0       	ldi	r25, 0x00	; 0
     4d0:	80 e0       	ldi	r24, 0x00	; 0
     4d2:	50 e0       	ldi	r21, 0x00	; 0
     4d4:	ba 01       	movw	r22, r20
     4d6:	08 2e       	mov	r0, r24
     4d8:	02 c0       	rjmp	.+4      	; 0x4de <__stack+0x7f>
     4da:	75 95       	asr	r23
     4dc:	67 95       	ror	r22
     4de:	0a 94       	dec	r0
     4e0:	e2 f7       	brpl	.-8      	; 0x4da <__stack+0x7b>
     4e2:	60 ff       	sbrs	r22, 0
     4e4:	05 c1       	rjmp	.+522    	; 0x6f0 <__stack+0x291>
     4e6:	a9 9a       	sbi	0x15, 1	; 21
     4e8:	a8 9a       	sbi	0x15, 0	; 21
     4ea:	a8 98       	cbi	0x15, 0	; 21
     4ec:	01 96       	adiw	r24, 0x01	; 1
     4ee:	88 30       	cpi	r24, 0x08	; 8
     4f0:	91 05       	cpc	r25, r1
     4f2:	81 f7       	brne	.-32     	; 0x4d4 <__stack+0x75>
     4f4:	90 e0       	ldi	r25, 0x00	; 0
     4f6:	80 e0       	ldi	r24, 0x00	; 0
     4f8:	30 e0       	ldi	r19, 0x00	; 0
     4fa:	a9 01       	movw	r20, r18
     4fc:	08 2e       	mov	r0, r24
     4fe:	02 c0       	rjmp	.+4      	; 0x504 <__stack+0xa5>
     500:	55 95       	asr	r21
     502:	47 95       	ror	r20
     504:	0a 94       	dec	r0
     506:	e2 f7       	brpl	.-8      	; 0x500 <__stack+0xa1>
     508:	40 ff       	sbrs	r20, 0
     50a:	f4 c0       	rjmp	.+488    	; 0x6f4 <__stack+0x295>
     50c:	a9 9a       	sbi	0x15, 1	; 21
     50e:	a8 9a       	sbi	0x15, 0	; 21
     510:	a8 98       	cbi	0x15, 0	; 21
     512:	01 96       	adiw	r24, 0x01	; 1
     514:	88 30       	cpi	r24, 0x08	; 8
     516:	91 05       	cpc	r25, r1
     518:	81 f7       	brne	.-32     	; 0x4fa <__stack+0x9b>
     51a:	ae 9a       	sbi	0x15, 6	; 21
     51c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     520:	80 ff       	sbrs	r24, 0
     522:	ea c0       	rjmp	.+468    	; 0x6f8 <__stack+0x299>
     524:	95 98       	cbi	0x12, 5	; 18
     526:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     52a:	83 ff       	sbrs	r24, 3
     52c:	e7 c0       	rjmp	.+462    	; 0x6fc <__stack+0x29d>
     52e:	96 98       	cbi	0x12, 6	; 18
     530:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     534:	84 ff       	sbrs	r24, 4
     536:	e4 c0       	rjmp	.+456    	; 0x700 <__stack+0x2a1>
     538:	c2 98       	cbi	0x18, 2	; 24
     53a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     53e:	81 ff       	sbrs	r24, 1
     540:	e1 c0       	rjmp	.+450    	; 0x704 <__stack+0x2a5>
     542:	c4 98       	cbi	0x18, 4	; 24
     544:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     548:	82 ff       	sbrs	r24, 2
     54a:	de c0       	rjmp	.+444    	; 0x708 <__stack+0x2a9>
     54c:	c1 98       	cbi	0x18, 1	; 24
     54e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     552:	85 ff       	sbrs	r24, 5
     554:	db c0       	rjmp	.+438    	; 0x70c <__stack+0x2ad>
     556:	c0 98       	cbi	0x18, 0	; 24
     558:	36 99       	sbic	0x06, 6	; 6
     55a:	39 c0       	rjmp	.+114    	; 0x5ce <__stack+0x16f>
     55c:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     560:	84 30       	cpi	r24, 0x04	; 4
     562:	08 f0       	brcs	.+2      	; 0x566 <__stack+0x107>
     564:	d5 c0       	rjmp	.+426    	; 0x710 <__stack+0x2b1>
     566:	85 b1       	in	r24, 0x05	; 5
     568:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <adc_ch_prev>
     56c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     570:	86 fd       	sbrc	r24, 6
     572:	2d c0       	rjmp	.+90     	; 0x5ce <__stack+0x16f>
     574:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <adc_ch_prev>
     578:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     57c:	f0 e0       	ldi	r31, 0x00	; 0
     57e:	ee 0f       	add	r30, r30
     580:	ff 1f       	adc	r31, r31
     582:	e3 51       	subi	r30, 0x13	; 19
     584:	ff 4f       	sbci	r31, 0xFF	; 255
     586:	20 81       	ld	r18, Z
     588:	31 81       	ldd	r19, Z+1	; 0x01
     58a:	82 0f       	add	r24, r18
     58c:	93 2f       	mov	r25, r19
     58e:	91 1d       	adc	r25, r1
     590:	91 83       	std	Z+1, r25	; 0x01
     592:	80 83       	st	Z, r24
     594:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     598:	8f 5f       	subi	r24, 0xFF	; 255
     59a:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <adc_ch_idx>
     59e:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     5a2:	84 30       	cpi	r24, 0x04	; 4
     5a4:	60 f0       	brcs	.+24     	; 0x5be <__stack+0x15f>
     5a6:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <adc_ch_idx>
     5aa:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
     5ae:	8f 5f       	subi	r24, 0xFF	; 255
     5b0:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <adc_scan_state>
     5b4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     5b8:	80 64       	ori	r24, 0x40	; 64
     5ba:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     5be:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     5c2:	f0 e0       	ldi	r31, 0x00	; 0
     5c4:	e0 5a       	subi	r30, 0xA0	; 160
     5c6:	ff 4f       	sbci	r31, 0xFF	; 255
     5c8:	80 81       	ld	r24, Z
     5ca:	87 b9       	out	0x07, r24	; 7
     5cc:	36 9a       	sbi	0x06, 6	; 6
     5ce:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     5d2:	81 ff       	sbrs	r24, 1
     5d4:	0b c0       	rjmp	.+22     	; 0x5ec <__stack+0x18d>
     5d6:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     5da:	81 11       	cpse	r24, r1
     5dc:	9c c0       	rjmp	.+312    	; 0x716 <__stack+0x2b7>
     5de:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     5e2:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     5e6:	8d 7f       	andi	r24, 0xFD	; 253
     5e8:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     5ec:	80 91 99 00 	lds	r24, 0x0099	; 0x800099 <scan_enable_flag>
     5f0:	80 fd       	sbrc	r24, 0
     5f2:	9a c0       	rjmp	.+308    	; 0x728 <__stack+0x2c9>
     5f4:	84 99       	sbic	0x10, 4	; 16
     5f6:	95 c0       	rjmp	.+298    	; 0x722 <__stack+0x2c3>
     5f8:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     5fc:	8f 3f       	cpi	r24, 0xFF	; 255
     5fe:	29 f0       	breq	.+10     	; 0x60a <__stack+0x1ab>
     600:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     604:	8f 5f       	subi	r24, 0xFF	; 255
     606:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <door1_debounce>
     60a:	83 99       	sbic	0x10, 3	; 16
     60c:	8f c0       	rjmp	.+286    	; 0x72c <__stack+0x2cd>
     60e:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     612:	8f 3f       	cpi	r24, 0xFF	; 255
     614:	29 f0       	breq	.+10     	; 0x620 <__stack+0x1c1>
     616:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     61a:	8f 5f       	subi	r24, 0xFF	; 255
     61c:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <door2_debounce>
     620:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <tick_10>
     624:	8f 5f       	subi	r24, 0xFF	; 255
     626:	80 93 e4 00 	sts	0x00E4, r24	; 0x8000e4 <tick_10>
     62a:	8a 30       	cpi	r24, 0x0A	; 10
     62c:	18 f1       	brcs	.+70     	; 0x674 <__stack+0x215>
     62e:	10 92 e4 00 	sts	0x00E4, r1	; 0x8000e4 <tick_10>
     632:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     636:	88 23       	and	r24, r24
     638:	29 f0       	breq	.+10     	; 0x644 <__stack+0x1e5>
     63a:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     63e:	81 50       	subi	r24, 0x01	; 1
     640:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     644:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     648:	88 23       	and	r24, r24
     64a:	29 f0       	breq	.+10     	; 0x656 <__stack+0x1f7>
     64c:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     650:	81 50       	subi	r24, 0x01	; 1
     652:	80 93 95 00 	sts	0x0095, r24	; 0x800095 <beep_off_cnt>
     656:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     65a:	8f 5f       	subi	r24, 0xFF	; 255
     65c:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <tick_100>
     660:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     664:	82 33       	cpi	r24, 0x32	; 50
     666:	09 f0       	breq	.+2      	; 0x66a <__stack+0x20b>
     668:	64 c0       	rjmp	.+200    	; 0x732 <__stack+0x2d3>
     66a:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     66e:	82 60       	ori	r24, 0x02	; 2
     670:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     674:	ff 91       	pop	r31
     676:	ef 91       	pop	r30
     678:	bf 91       	pop	r27
     67a:	af 91       	pop	r26
     67c:	9f 91       	pop	r25
     67e:	8f 91       	pop	r24
     680:	7f 91       	pop	r23
     682:	6f 91       	pop	r22
     684:	5f 91       	pop	r21
     686:	4f 91       	pop	r20
     688:	3f 91       	pop	r19
     68a:	2f 91       	pop	r18
     68c:	0f 90       	pop	r0
     68e:	0f be       	out	0x3f, r0	; 63
     690:	0f 90       	pop	r0
     692:	1f 90       	pop	r1
     694:	18 95       	reti
     696:	81 e0       	ldi	r24, 0x01	; 1
     698:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     69c:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <btn_state+0x1>
     6a0:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     6a4:	8f ee       	ldi	r24, 0xEF	; 239
     6a6:	0c cf       	rjmp	.-488    	; 0x4c0 <__stack+0x61>
     6a8:	82 e0       	ldi	r24, 0x02	; 2
     6aa:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     6ae:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
     6b2:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     6b6:	87 ef       	ldi	r24, 0xF7	; 247
     6b8:	03 cf       	rjmp	.-506    	; 0x4c0 <__stack+0x61>
     6ba:	83 e0       	ldi	r24, 0x03	; 3
     6bc:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     6c0:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <btn_state+0x3>
     6c4:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     6c8:	8b ef       	ldi	r24, 0xFB	; 251
     6ca:	fa ce       	rjmp	.-524    	; 0x4c0 <__stack+0x61>
     6cc:	84 e0       	ldi	r24, 0x04	; 4
     6ce:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     6d2:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <btn_state+0x4>
     6d6:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     6da:	8d ef       	ldi	r24, 0xFD	; 253
     6dc:	f1 ce       	rjmp	.-542    	; 0x4c0 <__stack+0x61>
     6de:	85 e0       	ldi	r24, 0x05	; 5
     6e0:	0e 94 30 01 	call	0x260	; 0x260 <button_scan_poll>
     6e4:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <btn_state+0x5>
     6e8:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     6ec:	8e ef       	ldi	r24, 0xFE	; 254
     6ee:	e8 ce       	rjmp	.-560    	; 0x4c0 <__stack+0x61>
     6f0:	a9 98       	cbi	0x15, 1	; 21
     6f2:	fa ce       	rjmp	.-524    	; 0x4e8 <__stack+0x89>
     6f4:	a9 98       	cbi	0x15, 1	; 21
     6f6:	0b cf       	rjmp	.-490    	; 0x50e <__stack+0xaf>
     6f8:	95 9a       	sbi	0x12, 5	; 18
     6fa:	15 cf       	rjmp	.-470    	; 0x526 <__stack+0xc7>
     6fc:	96 9a       	sbi	0x12, 6	; 18
     6fe:	18 cf       	rjmp	.-464    	; 0x530 <__stack+0xd1>
     700:	c2 9a       	sbi	0x18, 2	; 24
     702:	1b cf       	rjmp	.-458    	; 0x53a <__stack+0xdb>
     704:	c4 9a       	sbi	0x18, 4	; 24
     706:	1e cf       	rjmp	.-452    	; 0x544 <__stack+0xe5>
     708:	c1 9a       	sbi	0x18, 1	; 24
     70a:	21 cf       	rjmp	.-446    	; 0x54e <__stack+0xef>
     70c:	c0 9a       	sbi	0x18, 0	; 24
     70e:	24 cf       	rjmp	.-440    	; 0x558 <__stack+0xf9>
     710:	85 b1       	in	r24, 0x05	; 5
     712:	80 95       	com	r24
     714:	29 cf       	rjmp	.-430    	; 0x568 <__stack+0x109>
     716:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     71a:	81 50       	subi	r24, 0x01	; 1
     71c:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     720:	65 cf       	rjmp	.-310    	; 0x5ec <__stack+0x18d>
     722:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     726:	71 cf       	rjmp	.-286    	; 0x60a <__stack+0x1ab>
     728:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     72c:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <door2_debounce>
     730:	77 cf       	rjmp	.-274    	; 0x620 <__stack+0x1c1>
     732:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     736:	84 36       	cpi	r24, 0x64	; 100
     738:	08 f4       	brcc	.+2      	; 0x73c <__stack+0x2dd>
     73a:	9c cf       	rjmp	.-200    	; 0x674 <__stack+0x215>
     73c:	10 92 e3 00 	sts	0x00E3, r1	; 0x8000e3 <tick_100>
     740:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     744:	81 60       	ori	r24, 0x01	; 1
     746:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     74a:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     74e:	8d 7f       	andi	r24, 0xFD	; 253
     750:	8f cf       	rjmp	.-226    	; 0x670 <__stack+0x211>

00000752 <__vector_11>:
     752:	1f 92       	push	r1
     754:	0f 92       	push	r0
     756:	0f b6       	in	r0, 0x3f	; 63
     758:	0f 92       	push	r0
     75a:	11 24       	eor	r1, r1
     75c:	2f 93       	push	r18
     75e:	3f 93       	push	r19
     760:	8f 93       	push	r24
     762:	9f 93       	push	r25
     764:	ef 93       	push	r30
     766:	ff 93       	push	r31
     768:	9c b1       	in	r25, 0x0c	; 12
     76a:	90 93 91 00 	sts	0x0091, r25	; 0x800091 <uart_rx_byte>
     76e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     772:	80 fd       	sbrc	r24, 0
     774:	4e c0       	rjmp	.+156    	; 0x812 <__vector_11+0xc0>
     776:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     77a:	81 fd       	sbrc	r24, 1
     77c:	08 c0       	rjmp	.+16     	; 0x78e <__vector_11+0x3c>
     77e:	80 ef       	ldi	r24, 0xF0	; 240
     780:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     784:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     788:	82 60       	ori	r24, 0x02	; 2
     78a:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     78e:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
     792:	80 31       	cpi	r24, 0x10	; 16
     794:	30 f4       	brcc	.+12     	; 0x7a2 <__vector_11+0x50>
     796:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
     79a:	f0 e0       	ldi	r31, 0x00	; 0
     79c:	e8 58       	subi	r30, 0x88	; 136
     79e:	ff 4f       	sbci	r31, 0xFF	; 255
     7a0:	90 83       	st	Z, r25
     7a2:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     7a6:	8f 5f       	subi	r24, 0xFF	; 255
     7a8:	80 93 8c 00 	sts	0x008C, r24	; 0x80008c <proto_cnt_c>
     7ac:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     7b0:	85 30       	cpi	r24, 0x05	; 5
     7b2:	48 f0       	brcs	.+18     	; 0x7c6 <__vector_11+0x74>
     7b4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7b8:	83 ff       	sbrs	r24, 3
     7ba:	36 c0       	rjmp	.+108    	; 0x828 <__vector_11+0xd6>
     7bc:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7c0:	87 7f       	andi	r24, 0xF7	; 247
     7c2:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     7c6:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_cnt_a>
     7ca:	30 91 8d 00 	lds	r19, 0x008D	; 0x80008d <proto_cnt_b>
     7ce:	20 91 8c 00 	lds	r18, 0x008C	; 0x80008c <proto_cnt_c>
     7d2:	90 91 8b 00 	lds	r25, 0x008B	; 0x80008b <proto_cnt_d>
     7d6:	83 0f       	add	r24, r19
     7d8:	82 0f       	add	r24, r18
     7da:	89 0f       	add	r24, r25
     7dc:	8f 3f       	cpi	r24, 0xFF	; 255
     7de:	91 f4       	brne	.+36     	; 0x804 <__vector_11+0xb2>
     7e0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7e4:	8d 7c       	andi	r24, 0xCD	; 205
     7e6:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     7ea:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7ee:	81 60       	ori	r24, 0x01	; 1
     7f0:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     7f4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7f8:	83 fd       	sbrc	r24, 3
     7fa:	09 c0       	rjmp	.+18     	; 0x80e <__vector_11+0xbc>
     7fc:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
     800:	87 ff       	sbrs	r24, 7
     802:	05 c0       	rjmp	.+10     	; 0x80e <__vector_11+0xbc>
     804:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     808:	8e 7f       	andi	r24, 0xFE	; 254
     80a:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     80e:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     812:	ff 91       	pop	r31
     814:	ef 91       	pop	r30
     816:	9f 91       	pop	r25
     818:	8f 91       	pop	r24
     81a:	3f 91       	pop	r19
     81c:	2f 91       	pop	r18
     81e:	0f 90       	pop	r0
     820:	0f be       	out	0x3f, r0	; 63
     822:	0f 90       	pop	r0
     824:	1f 90       	pop	r1
     826:	18 95       	reti
     828:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     82c:	88 60       	ori	r24, 0x08	; 8
     82e:	c9 cf       	rjmp	.-110    	; 0x7c2 <__vector_11+0x70>

00000830 <__vector_12>:
     830:	1f 92       	push	r1
     832:	0f 92       	push	r0
     834:	0f b6       	in	r0, 0x3f	; 63
     836:	0f 92       	push	r0
     838:	11 24       	eor	r1, r1
     83a:	8f 93       	push	r24
     83c:	9f 93       	push	r25
     83e:	ef 93       	push	r30
     840:	ff 93       	push	r31
     842:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     846:	86 ff       	sbrs	r24, 6
     848:	11 c0       	rjmp	.+34     	; 0x86c <__vector_12+0x3c>
     84a:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
     84e:	8c b9       	out	0x0c, r24	; 12
     850:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     854:	8f 7b       	andi	r24, 0xBF	; 191
     856:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     85a:	ff 91       	pop	r31
     85c:	ef 91       	pop	r30
     85e:	9f 91       	pop	r25
     860:	8f 91       	pop	r24
     862:	0f 90       	pop	r0
     864:	0f be       	out	0x3f, r0	; 63
     866:	0f 90       	pop	r0
     868:	1f 90       	pop	r1
     86a:	18 95       	reti
     86c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     870:	82 ff       	sbrs	r24, 2
     872:	0a c0       	rjmp	.+20     	; 0x888 <__vector_12+0x58>
     874:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     878:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
     87c:	8c b9       	out	0x0c, r24	; 12
     87e:	55 98       	cbi	0x0a, 5	; 10
     880:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     884:	8b 7f       	andi	r24, 0xFB	; 251
     886:	e7 cf       	rjmp	.-50     	; 0x856 <__vector_12+0x26>
     888:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     88c:	88 30       	cpi	r24, 0x08	; 8
     88e:	10 f0       	brcs	.+4      	; 0x894 <__vector_12+0x64>
     890:	55 98       	cbi	0x0a, 5	; 10
     892:	e3 cf       	rjmp	.-58     	; 0x85a <__vector_12+0x2a>
     894:	e0 91 8a 00 	lds	r30, 0x008A	; 0x80008a <spi_byte_cnt>
     898:	f0 e0       	ldi	r31, 0x00	; 0
     89a:	e0 59       	subi	r30, 0x90	; 144
     89c:	ff 4f       	sbci	r31, 0xFF	; 255
     89e:	90 81       	ld	r25, Z
     8a0:	90 93 90 00 	sts	0x0090, r25	; 0x800090 <proto_rx_byte>
     8a4:	9c b9       	out	0x0c, r25	; 12
     8a6:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     8aa:	8f 5f       	subi	r24, 0xFF	; 255
     8ac:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
     8b0:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     8b4:	89 1b       	sub	r24, r25
     8b6:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
     8ba:	cf cf       	rjmp	.-98     	; 0x85a <__vector_12+0x2a>

000008bc <main>:
     8bc:	e0 ef       	ldi	r30, 0xF0	; 240
     8be:	ff e3       	ldi	r31, 0x3F	; 63
     8c0:	e4 91       	lpm	r30, Z
     8c2:	e1 bf       	out	0x31, r30	; 49
     8c4:	80 e5       	ldi	r24, 0x50	; 80
     8c6:	9f ef       	ldi	r25, 0xFF	; 255
     8c8:	01 97       	sbiw	r24, 0x01	; 1
     8ca:	09 f0       	breq	.+2      	; 0x8ce <main+0x12>
     8cc:	11 c1       	rjmp	.+546    	; 0xaf0 <main+0x234>
     8ce:	8f e0       	ldi	r24, 0x0F	; 15
     8d0:	81 bd       	out	0x21, r24	; 33
     8d2:	84 e0       	ldi	r24, 0x04	; 4
     8d4:	85 bd       	out	0x25, r24	; 37
     8d6:	8f eb       	ldi	r24, 0xBF	; 191
     8d8:	84 bd       	out	0x24, r24	; 36
     8da:	89 b7       	in	r24, 0x39	; 57
     8dc:	80 64       	ori	r24, 0x40	; 64
     8de:	89 bf       	out	0x39, r24	; 57
     8e0:	81 e6       	ldi	r24, 0x61	; 97
     8e2:	87 b9       	out	0x07, r24	; 7
     8e4:	86 e8       	ldi	r24, 0x86	; 134
     8e6:	86 b9       	out	0x06, r24	; 6
     8e8:	1a ba       	out	0x1a, r1	; 26
     8ea:	1b ba       	out	0x1b, r1	; 27
     8ec:	9f e3       	ldi	r25, 0x3F	; 63
     8ee:	97 bb       	out	0x17, r25	; 23
     8f0:	97 ef       	ldi	r25, 0xF7	; 247
     8f2:	98 bb       	out	0x18, r25	; 24
     8f4:	c3 9a       	sbi	0x18, 3	; 24
     8f6:	c1 9a       	sbi	0x18, 1	; 24
     8f8:	93 ec       	ldi	r25, 0xC3	; 195
     8fa:	94 bb       	out	0x14, r25	; 20
     8fc:	9c eb       	ldi	r25, 0xBC	; 188
     8fe:	95 bb       	out	0x15, r25	; 21
     900:	af 98       	cbi	0x15, 7	; 21
     902:	92 e6       	ldi	r25, 0x62	; 98
     904:	91 bb       	out	0x11, r25	; 17
     906:	93 e6       	ldi	r25, 0x63	; 99
     908:	92 bb       	out	0x12, r25	; 18
     90a:	93 e3       	ldi	r25, 0x33	; 51
     90c:	99 b9       	out	0x09, r25	; 9
     90e:	92 e0       	ldi	r25, 0x02	; 2
     910:	9b b9       	out	0x0b, r25	; 11
     912:	98 e9       	ldi	r25, 0x98	; 152
     914:	9a b9       	out	0x0a, r25	; 10
     916:	80 bd       	out	0x20, r24	; 32
     918:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <reset_state_flag>
     91c:	10 92 26 01 	sts	0x0126, r1	; 0x800126 <alarm_flags>
     920:	10 92 24 01 	sts	0x0124, r1	; 0x800124 <defrost_flags>
     924:	8a ea       	ldi	r24, 0xAA	; 170
     926:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     92a:	8a 3a       	cpi	r24, 0xAA	; 170
     92c:	e1 f0       	breq	.+56     	; 0x966 <main+0xaa>
     92e:	62 e0       	ldi	r22, 0x02	; 2
     930:	80 e0       	ldi	r24, 0x00	; 0
     932:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     936:	62 e0       	ldi	r22, 0x02	; 2
     938:	81 e0       	ldi	r24, 0x01	; 1
     93a:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     93e:	60 e0       	ldi	r22, 0x00	; 0
     940:	82 e0       	ldi	r24, 0x02	; 2
     942:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     946:	60 e0       	ldi	r22, 0x00	; 0
     948:	83 e0       	ldi	r24, 0x03	; 3
     94a:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     94e:	69 e1       	ldi	r22, 0x19	; 25
     950:	84 e0       	ldi	r24, 0x04	; 4
     952:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     956:	60 e0       	ldi	r22, 0x00	; 0
     958:	85 e0       	ldi	r24, 0x05	; 5
     95a:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     95e:	6a ea       	ldi	r22, 0xAA	; 170
     960:	8a ea       	ldi	r24, 0xAA	; 170
     962:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     966:	80 e0       	ldi	r24, 0x00	; 0
     968:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     96c:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     970:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     974:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     978:	81 e0       	ldi	r24, 0x01	; 1
     97a:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     97e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     982:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     986:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     98a:	82 e0       	ldi	r24, 0x02	; 2
     98c:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     990:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     994:	84 e0       	ldi	r24, 0x04	; 4
     996:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     99a:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     99e:	83 e0       	ldi	r24, 0x03	; 3
     9a0:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     9a4:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     9a8:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     9ac:	86 60       	ori	r24, 0x06	; 6
     9ae:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <sensor_status>
     9b2:	10 92 19 01 	sts	0x0119, r1	; 0x800119 <work_minutes>
     9b6:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     9ba:	80 ff       	sbrs	r24, 0
     9bc:	9b c0       	rjmp	.+310    	; 0xaf4 <main+0x238>
     9be:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     9c2:	82 fd       	sbrc	r24, 2
     9c4:	97 c0       	rjmp	.+302    	; 0xaf4 <main+0x238>
     9c6:	85 e0       	ldi	r24, 0x05	; 5
     9c8:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     9cc:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
     9d0:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
     9d4:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
     9d8:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
     9dc:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
     9e0:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     9e4:	87 7f       	andi	r24, 0xF7	; 247
     9e6:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     9ea:	90 e0       	ldi	r25, 0x00	; 0
     9ec:	80 e0       	ldi	r24, 0x00	; 0
     9ee:	fc 01       	movw	r30, r24
     9f0:	e5 57       	subi	r30, 0x75	; 117
     9f2:	ff 4f       	sbci	r31, 0xFF	; 255
     9f4:	e4 91       	lpm	r30, Z
     9f6:	dc 01       	movw	r26, r24
     9f8:	ac 5f       	subi	r26, 0xFC	; 252
     9fa:	be 4f       	sbci	r27, 0xFE	; 254
     9fc:	ec 93       	st	X, r30
     9fe:	01 96       	adiw	r24, 0x01	; 1
     a00:	88 30       	cpi	r24, 0x08	; 8
     a02:	91 05       	cpc	r25, r1
     a04:	a1 f7       	brne	.-24     	; 0x9ee <main+0x132>
     a06:	e3 e9       	ldi	r30, 0x93	; 147
     a08:	f0 e0       	ldi	r31, 0x00	; 0
     a0a:	e4 91       	lpm	r30, Z
     a0c:	e0 93 fb 00 	sts	0x00FB, r30	; 0x8000fb <alarm_blink_phase>
     a10:	e4 ed       	ldi	r30, 0xD4	; 212
     a12:	f1 e0       	ldi	r31, 0x01	; 1
     a14:	e4 91       	lpm	r30, Z
     a16:	e0 93 fa 00 	sts	0x00FA, r30	; 0x8000fa <alarm_blink_toggle>
     a1a:	78 94       	sei
     a1c:	fc e3       	ldi	r31, 0x3C	; 60
     a1e:	ef 2e       	mov	r14, r31
     a20:	a6 e0       	ldi	r26, 0x06	; 6
     a22:	ca 2e       	mov	r12, r26
     a24:	cc e3       	ldi	r28, 0x3C	; 60
     a26:	d0 e0       	ldi	r29, 0x00	; 0
     a28:	00 ee       	ldi	r16, 0xE0	; 224
     a2a:	11 e0       	ldi	r17, 0x01	; 1
     a2c:	b4 e1       	ldi	r27, 0x14	; 20
     a2e:	bb 2e       	mov	r11, r27
     a30:	85 e0       	ldi	r24, 0x05	; 5
     a32:	d8 2e       	mov	r13, r24
     a34:	60 ee       	ldi	r22, 0xE0	; 224
     a36:	96 2e       	mov	r9, r22
     a38:	7f e0       	ldi	r23, 0x0F	; 15
     a3a:	f7 2e       	mov	r15, r23
     a3c:	ec ed       	ldi	r30, 0xDC	; 220
     a3e:	ae 2e       	mov	r10, r30
     a40:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     a44:	88 23       	and	r24, r24
     a46:	31 f1       	breq	.+76     	; 0xa94 <main+0x1d8>
     a48:	90 e0       	ldi	r25, 0x00	; 0
     a4a:	80 e0       	ldi	r24, 0x00	; 0
     a4c:	fc 01       	movw	r30, r24
     a4e:	ee 0f       	add	r30, r30
     a50:	ff 1f       	adc	r31, r31
     a52:	ee 0f       	add	r30, r30
     a54:	ff 1f       	adc	r31, r31
     a56:	ed 5c       	subi	r30, 0xCD	; 205
     a58:	fe 4f       	sbci	r31, 0xFE	; 254
     a5a:	10 82       	st	Z, r1
     a5c:	11 82       	std	Z+1, r1	; 0x01
     a5e:	12 82       	std	Z+2, r1	; 0x02
     a60:	13 82       	std	Z+3, r1	; 0x03
     a62:	01 96       	adiw	r24, 0x01	; 1
     a64:	86 30       	cpi	r24, 0x06	; 6
     a66:	91 05       	cpc	r25, r1
     a68:	89 f7       	brne	.-30     	; 0xa4c <main+0x190>
     a6a:	10 92 2f 01 	sts	0x012F, r1	; 0x80012f <btn_aux_cnt>
     a6e:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <btn_aux_cnt+0x1>
     a72:	10 92 31 01 	sts	0x0131, r1	; 0x800131 <btn_aux_cnt+0x2>
     a76:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <btn_aux_cnt+0x3>
     a7a:	10 92 2b 01 	sts	0x012B, r1	; 0x80012b <btn_aux2_cnt>
     a7e:	10 92 2c 01 	sts	0x012C, r1	; 0x80012c <btn_aux2_cnt+0x1>
     a82:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <btn_aux2_cnt+0x2>
     a86:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <btn_aux2_cnt+0x3>
     a8a:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     a8e:	81 50       	subi	r24, 0x01	; 1
     a90:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     a94:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     a98:	80 fd       	sbrc	r24, 0
     a9a:	59 c1       	rjmp	.+690    	; 0xd4e <main+0x492>
     a9c:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     aa0:	86 fd       	sbrc	r24, 6
     aa2:	7b c0       	rjmp	.+246    	; 0xb9a <main+0x2de>
     aa4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     aa8:	84 fd       	sbrc	r24, 4
     aaa:	9e c4       	rjmp	.+2364   	; 0x13e8 <main+0xb2c>
     aac:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     ab0:	81 11       	cpse	r24, r1
     ab2:	80 c4       	rjmp	.+2304   	; 0x13b4 <main+0xaf8>
     ab4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     ab8:	87 fd       	sbrc	r24, 7
     aba:	7c c4       	rjmp	.+2296   	; 0x13b4 <main+0xaf8>
     abc:	e0 91 e2 00 	lds	r30, 0x00E2	; 0x8000e2 <sec_cnt>
     ac0:	e0 31       	cpi	r30, 0x10	; 16
     ac2:	08 f0       	brcs	.+2      	; 0xac6 <main+0x20a>
     ac4:	4e c0       	rjmp	.+156    	; 0xb62 <main+0x2a6>
     ac6:	f0 e0       	ldi	r31, 0x00	; 0
     ac8:	e8 59       	subi	r30, 0x98	; 152
     aca:	fa 4f       	sbci	r31, 0xFA	; 250
     acc:	0c 94 b7 13 	jmp	0x276e	; 0x276e <__tablejump2__>
     ad0:	a6 05       	cpc	r26, r6
     ad2:	b1 05       	cpc	r27, r1
     ad4:	7f 05       	cpc	r23, r15
     ad6:	b1 05       	cpc	r27, r1
     ad8:	a6 05       	cpc	r26, r6
     ada:	85 05       	cpc	r24, r5
     adc:	96 05       	cpc	r25, r6
     ade:	a6 05       	cpc	r26, r6
     ae0:	96 05       	cpc	r25, r6
     ae2:	a6 05       	cpc	r26, r6
     ae4:	9a 05       	cpc	r25, r10
     ae6:	a6 05       	cpc	r26, r6
     ae8:	9e 05       	cpc	r25, r14
     aea:	a6 05       	cpc	r26, r6
     aec:	a6 05       	cpc	r26, r6
     aee:	d6 09       	sbc	r29, r6
     af0:	a8 95       	wdr
     af2:	ea ce       	rjmp	.-556    	; 0x8c8 <main+0xc>
     af4:	83 e0       	ldi	r24, 0x03	; 3
     af6:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     afa:	82 e0       	ldi	r24, 0x02	; 2
     afc:	67 cf       	rjmp	.-306    	; 0x9cc <main+0x110>
     afe:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b02:	80 62       	ori	r24, 0x20	; 32
     b04:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
     b08:	23 c0       	rjmp	.+70     	; 0xb50 <main+0x294>
     b0a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     b0e:	83 fd       	sbrc	r24, 3
     b10:	09 c0       	rjmp	.+18     	; 0xb24 <main+0x268>
     b12:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b16:	80 61       	ori	r24, 0x10	; 16
     b18:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
     b1c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b20:	82 60       	ori	r24, 0x02	; 2
     b22:	f0 cf       	rjmp	.-32     	; 0xb04 <main+0x248>
     b24:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b28:	8f 7e       	andi	r24, 0xEF	; 239
     b2a:	f6 cf       	rjmp	.-20     	; 0xb18 <main+0x25c>
     b2c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b30:	88 60       	ori	r24, 0x08	; 8
     b32:	e8 cf       	rjmp	.-48     	; 0xb04 <main+0x248>
     b34:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     b38:	84 fd       	sbrc	r24, 4
     b3a:	04 c0       	rjmp	.+8      	; 0xb44 <main+0x288>
     b3c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b40:	84 60       	ori	r24, 0x04	; 4
     b42:	e0 cf       	rjmp	.-64     	; 0xb04 <main+0x248>
     b44:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b48:	8b 7f       	andi	r24, 0xFB	; 251
     b4a:	dc cf       	rjmp	.-72     	; 0xb04 <main+0x248>
     b4c:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
     b50:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     b54:	8f 30       	cpi	r24, 0x0F	; 15
     b56:	28 f0       	brcs	.+10     	; 0xb62 <main+0x2a6>
     b58:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     b5c:	80 61       	ori	r24, 0x10	; 16
     b5e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     b62:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     b66:	87 ff       	sbrs	r24, 7
     b68:	18 c0       	rjmp	.+48     	; 0xb9a <main+0x2de>
     b6a:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     b6e:	8f 77       	andi	r24, 0x7F	; 127
     b70:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     b74:	60 91 15 01 	lds	r22, 0x0115	; 0x800115 <defrost_counter>
     b78:	82 e0       	ldi	r24, 0x02	; 2
     b7a:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     b7e:	60 91 17 01 	lds	r22, 0x0117	; 0x800117 <defrost_retry_cnt>
     b82:	83 e0       	ldi	r24, 0x03	; 3
     b84:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     b88:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     b8c:	88 31       	cpi	r24, 0x18	; 24
     b8e:	28 f4       	brcc	.+10     	; 0xb9a <main+0x2de>
     b90:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     b94:	8f 5f       	subi	r24, 0xFF	; 255
     b96:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <save_cycle_cnt>
     b9a:	0e 94 92 01 	call	0x324	; 0x324 <check_door_switches>
     b9e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     ba2:	83 ff       	sbrs	r24, 3
     ba4:	44 c0       	rjmp	.+136    	; 0xc2e <main+0x372>
     ba6:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     baa:	8b 3f       	cpi	r24, 0xFB	; 251
     bac:	10 f0       	brcs	.+4      	; 0xbb2 <main+0x2f6>
     bae:	0c 94 08 0e 	jmp	0x1c10	; 0x1c10 <main+0x1354>
     bb2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     bb6:	85 30       	cpi	r24, 0x05	; 5
     bb8:	10 f4       	brcc	.+4      	; 0xbbe <main+0x302>
     bba:	0c 94 08 0e 	jmp	0x1c10	; 0x1c10 <main+0x1354>
     bbe:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     bc2:	8e 7f       	andi	r24, 0xFE	; 254
     bc4:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     bc8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     bcc:	8b 3f       	cpi	r24, 0xFB	; 251
     bce:	10 f0       	brcs	.+4      	; 0xbd4 <main+0x318>
     bd0:	0c 94 0d 0e 	jmp	0x1c1a	; 0x1c1a <main+0x135e>
     bd4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     bd8:	85 30       	cpi	r24, 0x05	; 5
     bda:	10 f4       	brcc	.+4      	; 0xbe0 <main+0x324>
     bdc:	0c 94 0d 0e 	jmp	0x1c1a	; 0x1c1a <main+0x135e>
     be0:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     be4:	8b 7f       	andi	r24, 0xFB	; 251
     be6:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     bea:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     bee:	8b 3f       	cpi	r24, 0xFB	; 251
     bf0:	10 f0       	brcs	.+4      	; 0xbf6 <main+0x33a>
     bf2:	0c 94 12 0e 	jmp	0x1c24	; 0x1c24 <main+0x1368>
     bf6:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     bfa:	85 30       	cpi	r24, 0x05	; 5
     bfc:	10 f4       	brcc	.+4      	; 0xc02 <main+0x346>
     bfe:	0c 94 12 0e 	jmp	0x1c24	; 0x1c24 <main+0x1368>
     c02:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c06:	87 7f       	andi	r24, 0xF7	; 247
     c08:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     c0c:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     c10:	8b 3f       	cpi	r24, 0xFB	; 251
     c12:	10 f0       	brcs	.+4      	; 0xc18 <main+0x35c>
     c14:	0c 94 17 0e 	jmp	0x1c2e	; 0x1c2e <main+0x1372>
     c18:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     c1c:	85 30       	cpi	r24, 0x05	; 5
     c1e:	10 f4       	brcc	.+4      	; 0xc24 <main+0x368>
     c20:	0c 94 17 0e 	jmp	0x1c2e	; 0x1c2e <main+0x1372>
     c24:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c28:	8f 7e       	andi	r24, 0xEF	; 239
     c2a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     c2e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     c32:	8f 36       	cpi	r24, 0x6F	; 111
     c34:	10 f4       	brcc	.+4      	; 0xc3a <main+0x37e>
     c36:	0c 94 1c 0e 	jmp	0x1c38	; 0x1c38 <main+0x137c>
     c3a:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
     c3e:	88 31       	cpi	r24, 0x18	; 24
     c40:	68 f0       	brcs	.+26     	; 0xc5c <main+0x3a0>
     c42:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
     c46:	81 11       	cpse	r24, r1
     c48:	09 c0       	rjmp	.+18     	; 0xc5c <main+0x3a0>
     c4a:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
     c4e:	8c 33       	cpi	r24, 0x3C	; 60
     c50:	28 f0       	brcs	.+10     	; 0xc5c <main+0x3a0>
     c52:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c56:	80 64       	ori	r24, 0x40	; 64
     c58:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     c5c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c60:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_mask_copy>
     c64:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     c68:	88 23       	and	r24, r24
     c6a:	39 f1       	breq	.+78     	; 0xcba <main+0x3fe>
     c6c:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     c70:	84 ff       	sbrs	r24, 4
     c72:	23 c0       	rjmp	.+70     	; 0xcba <main+0x3fe>
     c74:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     c78:	82 fd       	sbrc	r24, 2
     c7a:	ed c7       	rjmp	.+4058   	; 0x1c56 <main+0x139a>
     c7c:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     c80:	8f 5f       	subi	r24, 0xFF	; 255
     c82:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <alarm_blink_idx>
     c86:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     c8a:	88 30       	cpi	r24, 0x08	; 8
     c8c:	10 f0       	brcs	.+4      	; 0xc92 <main+0x3d6>
     c8e:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <alarm_blink_idx>
     c92:	e0 91 dd 00 	lds	r30, 0x00DD	; 0x8000dd <alarm_blink_idx>
     c96:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     c9a:	f0 e0       	ldi	r31, 0x00	; 0
     c9c:	ec 59       	subi	r30, 0x9C	; 156
     c9e:	ff 4f       	sbci	r31, 0xFF	; 255
     ca0:	90 81       	ld	r25, Z
     ca2:	89 23       	and	r24, r25
     ca4:	29 f0       	breq	.+10     	; 0xcb0 <main+0x3f4>
     ca6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     caa:	84 60       	ori	r24, 0x04	; 4
     cac:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     cb0:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     cb4:	8f 7e       	andi	r24, 0xEF	; 239
     cb6:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     cba:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
     cbe:	84 30       	cpi	r24, 0x04	; 4
     cc0:	08 f0       	brcs	.+2      	; 0xcc4 <main+0x408>
     cc2:	cf c7       	rjmp	.+3998   	; 0x1c62 <main+0x13a6>
     cc4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     cc8:	8f 77       	andi	r24, 0x7F	; 127
     cca:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     cce:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     cd2:	83 ff       	sbrs	r24, 3
     cd4:	3c c0       	rjmp	.+120    	; 0xd4e <main+0x492>
     cd6:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
     cda:	81 fd       	sbrc	r24, 1
     cdc:	38 c0       	rjmp	.+112    	; 0xd4e <main+0x492>
     cde:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
     ce2:	82 60       	ori	r24, 0x02	; 2
     ce4:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
     ce8:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     cec:	8f 39       	cpi	r24, 0x9F	; 159
     cee:	48 f0       	brcs	.+18     	; 0xd02 <main+0x446>
     cf0:	81 2c       	mov	r8, r1
     cf2:	60 e0       	ldi	r22, 0x00	; 0
     cf4:	88 2d       	mov	r24, r8
     cf6:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
     cfa:	83 94       	inc	r8
     cfc:	86 e0       	ldi	r24, 0x06	; 6
     cfe:	88 12       	cpse	r8, r24
     d00:	f8 cf       	rjmp	.-16     	; 0xcf2 <main+0x436>
     d02:	84 e0       	ldi	r24, 0x04	; 4
     d04:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     d08:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     d0c:	80 e0       	ldi	r24, 0x00	; 0
     d0e:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     d12:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     d16:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     d1a:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     d1e:	81 e0       	ldi	r24, 0x01	; 1
     d20:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     d24:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     d28:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     d2c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     d30:	82 e0       	ldi	r24, 0x02	; 2
     d32:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     d36:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     d3a:	83 e0       	ldi	r24, 0x03	; 3
     d3c:	0e 94 10 01 	call	0x220	; 0x220 <eeprom_read>
     d40:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     d44:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     d48:	8d 7f       	andi	r24, 0xFD	; 253
     d4a:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     d4e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     d52:	80 fd       	sbrc	r24, 0
     d54:	07 c1       	rjmp	.+526    	; 0xf64 <main+0x6a8>
     d56:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     d5a:	83 fd       	sbrc	r24, 3
     d5c:	c0 c7       	rjmp	.+3968   	; 0x1cde <main+0x1422>
     d5e:	8f e1       	ldi	r24, 0x1F	; 31
     d60:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     d64:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     d68:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     d6c:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     d70:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     d74:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     d78:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     d7c:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     d80:	f0 92 06 01 	sts	0x0106, r15	; 0x800106 <disp_seg+0x2>
     d84:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     d88:	82 30       	cpi	r24, 0x02	; 2
     d8a:	09 f4       	brne	.+2      	; 0xd8e <main+0x4d2>
     d8c:	73 c7       	rjmp	.+3814   	; 0x1c74 <main+0x13b8>
     d8e:	83 30       	cpi	r24, 0x03	; 3
     d90:	09 f4       	brne	.+2      	; 0xd94 <main+0x4d8>
     d92:	73 c7       	rjmp	.+3814   	; 0x1c7a <main+0x13be>
     d94:	81 30       	cpi	r24, 0x01	; 1
     d96:	09 f0       	breq	.+2      	; 0xd9a <main+0x4de>
     d98:	74 c7       	rjmp	.+3816   	; 0x1c82 <main+0x13c6>
     d9a:	8d ed       	ldi	r24, 0xDD	; 221
     d9c:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     da0:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     da4:	81 ff       	sbrs	r24, 1
     da6:	03 c0       	rjmp	.+6      	; 0xdae <main+0x4f2>
     da8:	8d e1       	ldi	r24, 0x1D	; 29
     daa:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     dae:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     db2:	82 ff       	sbrs	r24, 2
     db4:	03 c0       	rjmp	.+6      	; 0xdbc <main+0x500>
     db6:	8e e1       	ldi	r24, 0x1E	; 30
     db8:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     dbc:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     dc0:	80 ff       	sbrs	r24, 0
     dc2:	03 c0       	rjmp	.+6      	; 0xdca <main+0x50e>
     dc4:	8c e1       	ldi	r24, 0x1C	; 28
     dc6:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     dca:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     dce:	82 30       	cpi	r24, 0x02	; 2
     dd0:	09 f4       	brne	.+2      	; 0xdd4 <main+0x518>
     dd2:	5b c7       	rjmp	.+3766   	; 0x1c8a <main+0x13ce>
     dd4:	83 30       	cpi	r24, 0x03	; 3
     dd6:	09 f4       	brne	.+2      	; 0xdda <main+0x51e>
     dd8:	61 c7       	rjmp	.+3778   	; 0x1c9c <main+0x13e0>
     dda:	81 30       	cpi	r24, 0x01	; 1
     ddc:	09 f0       	breq	.+2      	; 0xde0 <main+0x524>
     dde:	71 c7       	rjmp	.+3810   	; 0x1cc2 <main+0x1406>
     de0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     de4:	80 61       	ori	r24, 0x10	; 16
     de6:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     dea:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     dee:	8f 7e       	andi	r24, 0xEF	; 239
     df0:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     df4:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     df8:	80 61       	ori	r24, 0x10	; 16
     dfa:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     dfe:	f0 92 05 01 	sts	0x0105, r15	; 0x800105 <disp_seg+0x1>
     e02:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     e06:	81 30       	cpi	r24, 0x01	; 1
     e08:	09 f0       	breq	.+2      	; 0xe0c <main+0x550>
     e0a:	af c7       	rjmp	.+3934   	; 0x1d6a <main+0x14ae>
     e0c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     e10:	83 ff       	sbrs	r24, 3
     e12:	05 c0       	rjmp	.+10     	; 0xe1e <main+0x562>
     e14:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     e18:	80 6e       	ori	r24, 0xE0	; 224
     e1a:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     e1e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     e22:	82 ff       	sbrs	r24, 2
     e24:	05 c0       	rjmp	.+10     	; 0xe30 <main+0x574>
     e26:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     e2a:	80 6e       	ori	r24, 0xE0	; 224
     e2c:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     e30:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     e34:	80 ff       	sbrs	r24, 0
     e36:	05 c0       	rjmp	.+10     	; 0xe42 <main+0x586>
     e38:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     e3c:	80 6e       	ori	r24, 0xE0	; 224
     e3e:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     e42:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     e46:	84 ff       	sbrs	r24, 4
     e48:	05 c0       	rjmp	.+10     	; 0xe54 <main+0x598>
     e4a:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     e4e:	80 6e       	ori	r24, 0xE0	; 224
     e50:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     e54:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     e58:	87 ff       	sbrs	r24, 7
     e5a:	05 c0       	rjmp	.+10     	; 0xe66 <main+0x5aa>
     e5c:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     e60:	80 6e       	ori	r24, 0xE0	; 224
     e62:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     e66:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     e6a:	88 23       	and	r24, r24
     e6c:	49 f0       	breq	.+18     	; 0xe80 <main+0x5c4>
     e6e:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     e72:	82 fd       	sbrc	r24, 2
     e74:	05 c0       	rjmp	.+10     	; 0xe80 <main+0x5c4>
     e76:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e7a:	81 72       	andi	r24, 0x21	; 33
     e7c:	09 f4       	brne	.+2      	; 0xe80 <main+0x5c4>
     e7e:	93 c7       	rjmp	.+3878   	; 0x1da6 <main+0x14ea>
     e80:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     e84:	82 60       	ori	r24, 0x02	; 2
     e86:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     e8a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e8e:	85 ff       	sbrs	r24, 5
     e90:	8e c7       	rjmp	.+3868   	; 0x1dae <main+0x14f2>
     e92:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     e96:	8b 7f       	andi	r24, 0xFB	; 251
     e98:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     e9c:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     ea0:	88 60       	ori	r24, 0x08	; 8
     ea2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     ea6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     eaa:	88 60       	ori	r24, 0x08	; 8
     eac:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     eb0:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     eb4:	88 60       	ori	r24, 0x08	; 8
     eb6:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     eba:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     ebe:	88 60       	ori	r24, 0x08	; 8
     ec0:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     ec4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     ec8:	80 fd       	sbrc	r24, 0
     eca:	75 c7       	rjmp	.+3818   	; 0x1db6 <main+0x14fa>
     ecc:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     ed0:	84 60       	ori	r24, 0x04	; 4
     ed2:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     ed6:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     eda:	88 60       	ori	r24, 0x08	; 8
     edc:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     ee0:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     ee4:	88 60       	ori	r24, 0x08	; 8
     ee6:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     eea:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     eee:	88 60       	ori	r24, 0x08	; 8
     ef0:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     ef4:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     ef8:	88 60       	ori	r24, 0x08	; 8
     efa:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     efe:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     f02:	81 72       	andi	r24, 0x21	; 33
     f04:	81 32       	cpi	r24, 0x21	; 33
     f06:	09 f0       	breq	.+2      	; 0xf0a <main+0x64e>
     f08:	5a c7       	rjmp	.+3764   	; 0x1dbe <main+0x1502>
     f0a:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     f0e:	82 30       	cpi	r24, 0x02	; 2
     f10:	09 f0       	breq	.+2      	; 0xf14 <main+0x658>
     f12:	55 c7       	rjmp	.+3754   	; 0x1dbe <main+0x1502>
     f14:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     f18:	83 7f       	andi	r24, 0xF3	; 243
     f1a:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     f1e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     f22:	88 60       	ori	r24, 0x08	; 8
     f24:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     f28:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     f2c:	88 60       	ori	r24, 0x08	; 8
     f2e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     f32:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     f36:	83 7f       	andi	r24, 0xF3	; 243
     f38:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     f3c:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     f40:	87 7f       	andi	r24, 0xF7	; 247
     f42:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     f46:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     f4a:	87 7f       	andi	r24, 0xF7	; 247
     f4c:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     f50:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     f54:	88 60       	ori	r24, 0x08	; 8
     f56:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     f5a:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     f5e:	88 60       	ori	r24, 0x08	; 8
     f60:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     f64:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     f68:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <btn_scan_lo>
     f6c:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     f70:	80 93 ad 00 	sts	0x00AD, r24	; 0x8000ad <btn_scan_hi>
     f74:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     f78:	80 93 a7 00 	sts	0x00A7, r24	; 0x8000a7 <btn_state>
     f7c:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     f80:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <btn_state+0x1>
     f84:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     f88:	80 93 a9 00 	sts	0x00A9, r24	; 0x8000a9 <btn_state+0x2>
     f8c:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     f90:	80 93 aa 00 	sts	0x00AA, r24	; 0x8000aa <btn_state+0x3>
     f94:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     f98:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <btn_state+0x4>
     f9c:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     fa0:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <btn_state+0x5>
     fa4:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     fa8:	80 fd       	sbrc	r24, 0
     faa:	02 c0       	rjmp	.+4      	; 0xfb0 <main+0x6f4>
     fac:	0c 94 11 10 	jmp	0x2022	; 0x2022 <main+0x1766>
     fb0:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     fb4:	8f 5f       	subi	r24, 0xFF	; 255
     fb6:	80 93 e2 00 	sts	0x00E2, r24	; 0x8000e2 <sec_cnt>
     fba:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     fbe:	88 23       	and	r24, r24
     fc0:	29 f0       	breq	.+10     	; 0xfcc <main+0x710>
     fc2:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     fc6:	81 50       	subi	r24, 0x01	; 1
     fc8:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     fcc:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     fd0:	81 11       	cpse	r24, r1
     fd2:	13 c7       	rjmp	.+3622   	; 0x1dfa <main+0x153e>
     fd4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     fd8:	81 72       	andi	r24, 0x21	; 33
     fda:	19 f0       	breq	.+6      	; 0xfe2 <main+0x726>
     fdc:	82 e0       	ldi	r24, 0x02	; 2
     fde:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <defrost_tmr4>
     fe2:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     fe6:	81 11       	cpse	r24, r1
     fe8:	0c c7       	rjmp	.+3608   	; 0x1e02 <main+0x1546>
     fea:	81 e0       	ldi	r24, 0x01	; 1
     fec:	80 93 9b 00 	sts	0x009B, r24	; 0x80009b <buzzer_timer>
     ff0:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     ff4:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     ff8:	89 2b       	or	r24, r25
     ffa:	49 f0       	breq	.+18     	; 0x100e <main+0x752>
     ffc:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
    1000:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
    1004:	01 97       	sbiw	r24, 0x01	; 1
    1006:	90 93 d0 00 	sts	0x00D0, r25	; 0x8000d0 <timer_16_a+0x1>
    100a:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <timer_16_a>
    100e:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    1012:	80 ff       	sbrs	r24, 0
    1014:	fa c6       	rjmp	.+3572   	; 0x1e0a <main+0x154e>
    1016:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
    101a:	8f 3f       	cpi	r24, 0xFF	; 255
    101c:	09 f4       	brne	.+2      	; 0x1020 <main+0x764>
    101e:	f5 c6       	rjmp	.+3562   	; 0x1e0a <main+0x154e>
    1020:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
    1024:	8f 5f       	subi	r24, 0xFF	; 255
    1026:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <btn1_hold_timer>
    102a:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    102e:	81 ff       	sbrs	r24, 1
    1030:	ef c6       	rjmp	.+3550   	; 0x1e10 <main+0x1554>
    1032:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
    1036:	8f 3f       	cpi	r24, 0xFF	; 255
    1038:	09 f4       	brne	.+2      	; 0x103c <main+0x780>
    103a:	ea c6       	rjmp	.+3540   	; 0x1e10 <main+0x1554>
    103c:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
    1040:	8f 5f       	subi	r24, 0xFF	; 255
    1042:	80 93 a5 00 	sts	0x00A5, r24	; 0x8000a5 <btn2_hold_timer>
    1046:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
    104a:	88 23       	and	r24, r24
    104c:	29 f0       	breq	.+10     	; 0x1058 <main+0x79c>
    104e:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
    1052:	81 50       	subi	r24, 0x01	; 1
    1054:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <defrost_lock_cnt>
    1058:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
    105c:	8f 3f       	cpi	r24, 0xFF	; 255
    105e:	29 f0       	breq	.+10     	; 0x106a <main+0x7ae>
    1060:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
    1064:	8f 5f       	subi	r24, 0xFF	; 255
    1066:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <test_hold_cnt>
    106a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    106e:	80 ff       	sbrs	r24, 0
    1070:	05 c0       	rjmp	.+10     	; 0x107c <main+0x7c0>
    1072:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <test_elapsed>
    1076:	8f 5f       	subi	r24, 0xFF	; 255
    1078:	80 93 a3 00 	sts	0x00A3, r24	; 0x8000a3 <test_elapsed>
    107c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1080:	86 70       	andi	r24, 0x06	; 6
    1082:	82 30       	cpi	r24, 0x02	; 2
    1084:	39 f4       	brne	.+14     	; 0x1094 <main+0x7d8>
    1086:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    108a:	84 60       	ori	r24, 0x04	; 4
    108c:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
    1090:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1094:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1098:	82 fd       	sbrc	r24, 2
    109a:	1d c0       	rjmp	.+58     	; 0x10d6 <main+0x81a>
    109c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    10a0:	80 ff       	sbrs	r24, 0
    10a2:	19 c0       	rjmp	.+50     	; 0x10d6 <main+0x81a>
    10a4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    10a8:	82 fd       	sbrc	r24, 2
    10aa:	15 c0       	rjmp	.+42     	; 0x10d6 <main+0x81a>
    10ac:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    10b0:	82 fd       	sbrc	r24, 2
    10b2:	11 c0       	rjmp	.+34     	; 0x10d6 <main+0x81a>
    10b4:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    10b8:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    10bc:	07 97       	sbiw	r24, 0x07	; 7
    10be:	58 f0       	brcs	.+22     	; 0x10d6 <main+0x81a>
    10c0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    10c4:	84 60       	ori	r24, 0x04	; 4
    10c6:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
    10ca:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    10ce:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    10d2:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    10d6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    10da:	82 fd       	sbrc	r24, 2
    10dc:	9c c6       	rjmp	.+3384   	; 0x1e16 <main+0x155a>
    10de:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    10e2:	80 ff       	sbrs	r24, 0
    10e4:	98 c6       	rjmp	.+3376   	; 0x1e16 <main+0x155a>
    10e6:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    10ea:	82 fd       	sbrc	r24, 2
    10ec:	94 c6       	rjmp	.+3368   	; 0x1e16 <main+0x155a>
    10ee:	82 e3       	ldi	r24, 0x32	; 50
    10f0:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
    10f4:	84 e0       	ldi	r24, 0x04	; 4
    10f6:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
    10fa:	88 e0       	ldi	r24, 0x08	; 8
    10fc:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
    1100:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1104:	82 ff       	sbrs	r24, 2
    1106:	10 c0       	rjmp	.+32     	; 0x1128 <main+0x86c>
    1108:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    110c:	80 ff       	sbrs	r24, 0
    110e:	0c c0       	rjmp	.+24     	; 0x1128 <main+0x86c>
    1110:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1114:	89 31       	cpi	r24, 0x19	; 25
    1116:	40 f0       	brcs	.+16     	; 0x1128 <main+0x86c>
    1118:	82 e0       	ldi	r24, 0x02	; 2
    111a:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <defrost_flag_2>
    111e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1122:	88 60       	ori	r24, 0x08	; 8
    1124:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1128:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
    112c:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
    1130:	89 2b       	or	r24, r25
    1132:	69 f0       	breq	.+26     	; 0x114e <main+0x892>
    1134:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1138:	80 ff       	sbrs	r24, 0
    113a:	09 c0       	rjmp	.+18     	; 0x114e <main+0x892>
    113c:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
    1140:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
    1144:	01 97       	sbiw	r24, 0x01	; 1
    1146:	90 93 cc 00 	sts	0x00CC, r25	; 0x8000cc <timer_16_c+0x1>
    114a:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <timer_16_c>
    114e:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    1152:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    1156:	89 2b       	or	r24, r25
    1158:	49 f0       	breq	.+18     	; 0x116c <main+0x8b0>
    115a:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    115e:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    1162:	01 97       	sbiw	r24, 0x01	; 1
    1164:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <timer_16_d+0x1>
    1168:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <timer_16_d>
    116c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1170:	80 fd       	sbrc	r24, 0
    1172:	59 c6       	rjmp	.+3250   	; 0x1e26 <main+0x156a>
    1174:	8a e0       	ldi	r24, 0x0A	; 10
    1176:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
    117a:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    117e:	81 11       	cpse	r24, r1
    1180:	55 c6       	rjmp	.+3242   	; 0x1e2c <main+0x1570>
    1182:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1186:	80 64       	ori	r24, 0x40	; 64
    1188:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    118c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1190:	81 fd       	sbrc	r24, 1
    1192:	50 c6       	rjmp	.+3232   	; 0x1e34 <main+0x1578>
    1194:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    1198:	84 35       	cpi	r24, 0x54	; 84
    119a:	48 f0       	brcs	.+18     	; 0x11ae <main+0x8f2>
    119c:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    11a0:	90 91 c2 00 	lds	r25, 0x00C2	; 0x8000c2 <uptime_lo>
    11a4:	84 55       	subi	r24, 0x54	; 84
    11a6:	90 36       	cpi	r25, 0x60	; 96
    11a8:	a0 f4       	brcc	.+40     	; 0x11d2 <main+0x916>
    11aa:	81 30       	cpi	r24, 0x01	; 1
    11ac:	90 f4       	brcc	.+36     	; 0x11d2 <main+0x916>
    11ae:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    11b2:	82 fd       	sbrc	r24, 2
    11b4:	0e c0       	rjmp	.+28     	; 0x11d2 <main+0x916>
    11b6:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
    11ba:	8f 5f       	subi	r24, 0xFF	; 255
    11bc:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <uptime_lo>
    11c0:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
    11c4:	81 11       	cpse	r24, r1
    11c6:	05 c0       	rjmp	.+10     	; 0x11d2 <main+0x916>
    11c8:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    11cc:	8f 5f       	subi	r24, 0xFF	; 255
    11ce:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <uptime_hi>
    11d2:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    11d6:	80 ff       	sbrs	r24, 0
    11d8:	05 c0       	rjmp	.+10     	; 0x11e4 <main+0x928>
    11da:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    11de:	80 61       	ori	r24, 0x10	; 16
    11e0:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    11e4:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    11e8:	81 11       	cpse	r24, r1
    11ea:	34 c6       	rjmp	.+3176   	; 0x1e54 <main+0x1598>
    11ec:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    11f0:	8f 7d       	andi	r24, 0xDF	; 223
    11f2:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <flags_0202>
    11f6:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    11fa:	8e 31       	cpi	r24, 0x1E	; 30
    11fc:	48 f0       	brcs	.+18     	; 0x1210 <main+0x954>
    11fe:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1202:	80 fd       	sbrc	r24, 0
    1204:	05 c0       	rjmp	.+10     	; 0x1210 <main+0x954>
    1206:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    120a:	82 60       	ori	r24, 0x02	; 2
    120c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1210:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    1214:	8c 33       	cpi	r24, 0x3C	; 60
    1216:	08 f4       	brcc	.+2      	; 0x121a <main+0x95e>
    1218:	c9 c6       	rjmp	.+3474   	; 0x1fac <main+0x16f0>
    121a:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <sec_cnt>
    121e:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1222:	8f 5f       	subi	r24, 0xFF	; 255
    1224:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <min_cnt>
    1228:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    122c:	82 ff       	sbrs	r24, 2
    122e:	09 c0       	rjmp	.+18     	; 0x1242 <main+0x986>
    1230:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    1234:	8f 30       	cpi	r24, 0x0F	; 15
    1236:	28 f4       	brcc	.+10     	; 0x1242 <main+0x986>
    1238:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    123c:	8f 5f       	subi	r24, 0xFF	; 255
    123e:	80 93 9d 00 	sts	0x009D, r24	; 0x80009d <start_delay_15>
    1242:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1246:	83 fd       	sbrc	r24, 3
    1248:	09 c6       	rjmp	.+3090   	; 0x1e5c <main+0x15a0>
    124a:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    124e:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    1252:	8c 33       	cpi	r24, 0x3C	; 60
    1254:	08 f0       	brcs	.+2      	; 0x1258 <main+0x99c>
    1256:	08 c6       	rjmp	.+3088   	; 0x1e68 <main+0x15ac>
    1258:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    125c:	8f 5f       	subi	r24, 0xFF	; 255
    125e:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <defrost_accum_min>
    1262:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1266:	88 23       	and	r24, r24
    1268:	29 f0       	breq	.+10     	; 0x1274 <main+0x9b8>
    126a:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    126e:	81 50       	subi	r24, 0x01	; 1
    1270:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <defrost_work_state>
    1274:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1278:	88 23       	and	r24, r24
    127a:	09 f4       	brne	.+2      	; 0x127e <main+0x9c2>
    127c:	04 c6       	rjmp	.+3080   	; 0x1e86 <main+0x15ca>
    127e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1282:	80 fd       	sbrc	r24, 0
    1284:	00 c6       	rjmp	.+3072   	; 0x1e86 <main+0x15ca>
    1286:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    128a:	81 50       	subi	r24, 0x01	; 1
    128c:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
    1290:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1294:	88 23       	and	r24, r24
    1296:	49 f0       	breq	.+18     	; 0x12aa <main+0x9ee>
    1298:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    129c:	80 ff       	sbrs	r24, 0
    129e:	05 c0       	rjmp	.+10     	; 0x12aa <main+0x9ee>
    12a0:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    12a4:	81 50       	subi	r24, 0x01	; 1
    12a6:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
    12aa:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    12ae:	80 fd       	sbrc	r24, 0
    12b0:	fd c5       	rjmp	.+3066   	; 0x1eac <main+0x15f0>
    12b2:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    12b6:	88 23       	and	r24, r24
    12b8:	29 f0       	breq	.+10     	; 0x12c4 <main+0xa08>
    12ba:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    12be:	81 50       	subi	r24, 0x01	; 1
    12c0:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <door_close_cnt4>
    12c4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    12c8:	82 fd       	sbrc	r24, 2
    12ca:	16 c0       	rjmp	.+44     	; 0x12f8 <main+0xa3c>
    12cc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    12d0:	86 fd       	sbrc	r24, 6
    12d2:	12 c0       	rjmp	.+36     	; 0x12f8 <main+0xa3c>
    12d4:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    12d8:	88 23       	and	r24, r24
    12da:	29 f0       	breq	.+10     	; 0x12e6 <main+0xa2a>
    12dc:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    12e0:	81 50       	subi	r24, 0x01	; 1
    12e2:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <defrost_tmr1>
    12e6:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    12ea:	88 23       	and	r24, r24
    12ec:	29 f0       	breq	.+10     	; 0x12f8 <main+0xa3c>
    12ee:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    12f2:	81 50       	subi	r24, 0x01	; 1
    12f4:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <defrost_tmr3>
    12f8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    12fc:	80 ff       	sbrs	r24, 0
    12fe:	e1 c5       	rjmp	.+3010   	; 0x1ec2 <main+0x1606>
    1300:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1304:	80 33       	cpi	r24, 0x30	; 48
    1306:	08 f0       	brcs	.+2      	; 0x130a <main+0xa4e>
    1308:	dc c5       	rjmp	.+3000   	; 0x1ec2 <main+0x1606>
    130a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    130e:	82 fd       	sbrc	r24, 2
    1310:	d8 c5       	rjmp	.+2992   	; 0x1ec2 <main+0x1606>
    1312:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1316:	88 23       	and	r24, r24
    1318:	29 f0       	breq	.+10     	; 0x1324 <main+0xa68>
    131a:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    131e:	81 50       	subi	r24, 0x01	; 1
    1320:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <defrost_tmr2>
    1324:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1328:	85 ff       	sbrs	r24, 5
    132a:	ce c5       	rjmp	.+2972   	; 0x1ec8 <main+0x160c>
    132c:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
    1330:	85 38       	cpi	r24, 0x85	; 133
    1332:	08 f0       	brcs	.+2      	; 0x1336 <main+0xa7a>
    1334:	c9 c5       	rjmp	.+2962   	; 0x1ec8 <main+0x160c>
    1336:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    133a:	82 fd       	sbrc	r24, 2
    133c:	c5 c5       	rjmp	.+2954   	; 0x1ec8 <main+0x160c>
    133e:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    1342:	88 23       	and	r24, r24
    1344:	29 f0       	breq	.+10     	; 0x1350 <main+0xa94>
    1346:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    134a:	81 50       	subi	r24, 0x01	; 1
    134c:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <defrost_tmr5>
    1350:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1354:	88 23       	and	r24, r24
    1356:	49 f0       	breq	.+18     	; 0x136a <main+0xaae>
    1358:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    135c:	89 70       	andi	r24, 0x09	; 9
    135e:	29 f0       	breq	.+10     	; 0x136a <main+0xaae>
    1360:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1364:	81 50       	subi	r24, 0x01	; 1
    1366:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    136a:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    136e:	88 23       	and	r24, r24
    1370:	49 f0       	breq	.+18     	; 0x1384 <main+0xac8>
    1372:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1376:	89 70       	andi	r24, 0x09	; 9
    1378:	29 f0       	breq	.+10     	; 0x1384 <main+0xac8>
    137a:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    137e:	81 50       	subi	r24, 0x01	; 1
    1380:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    1384:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1388:	81 30       	cpi	r24, 0x01	; 1
    138a:	09 f0       	breq	.+2      	; 0x138e <main+0xad2>
    138c:	a0 c5       	rjmp	.+2880   	; 0x1ece <main+0x1612>
    138e:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
    1392:	8a e1       	ldi	r24, 0x1A	; 26
    1394:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    1398:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    139c:	82 ff       	sbrs	r24, 2
    139e:	9c c5       	rjmp	.+2872   	; 0x1ed8 <main+0x161c>
    13a0:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <alarm_blink_phase>
    13a4:	84 e2       	ldi	r24, 0x24	; 36
    13a6:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    13aa:	96 c5       	rjmp	.+2860   	; 0x1ed8 <main+0x161c>
    13ac:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13b0:	81 60       	ori	r24, 0x01	; 1
    13b2:	a8 cb       	rjmp	.-2224   	; 0xb04 <main+0x248>
    13b4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    13b8:	87 fd       	sbrc	r24, 7
    13ba:	d3 cb       	rjmp	.-2138   	; 0xb62 <main+0x2a6>
    13bc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13c0:	8e 7f       	andi	r24, 0xFE	; 254
    13c2:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    13c6:	f0 92 d4 00 	sts	0x00D4, r15	; 0x8000d4 <door_close_cnt3>
    13ca:	a0 92 d6 00 	sts	0x00D6, r10	; 0x8000d6 <door_close_cnt1>
    13ce:	d0 92 d5 00 	sts	0x00D5, r13	; 0x8000d5 <door_close_cnt2>
    13d2:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    13d6:	8f 7e       	andi	r24, 0xEF	; 239
    13d8:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    13dc:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    13e0:	80 68       	ori	r24, 0x80	; 128
    13e2:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    13e6:	bd cb       	rjmp	.-2182   	; 0xb62 <main+0x2a6>
    13e8:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    13ec:	82 fd       	sbrc	r24, 2
    13ee:	ac c1       	rjmp	.+856    	; 0x1748 <main+0xe8c>
    13f0:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13f4:	89 70       	andi	r24, 0x09	; 9
    13f6:	09 f0       	breq	.+2      	; 0x13fa <main+0xb3e>
    13f8:	19 c3       	rjmp	.+1586   	; 0x1a2c <main+0x1170>
    13fa:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    13fe:	80 fd       	sbrc	r24, 0
    1400:	fc c0       	rjmp	.+504    	; 0x15fa <main+0xd3e>
    1402:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    1406:	96 51       	subi	r25, 0x16	; 22
    1408:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    140c:	81 51       	subi	r24, 0x11	; 17
    140e:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    1412:	29 17       	cp	r18, r25
    1414:	50 f4       	brcc	.+20     	; 0x142a <main+0xb6e>
    1416:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
    141a:	98 60       	ori	r25, 0x08	; 8
    141c:	90 93 25 01 	sts	0x0125, r25	; 0x800125 <state_flags>
    1420:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    1424:	90 62       	ori	r25, 0x20	; 32
    1426:	90 93 11 01 	sts	0x0111, r25	; 0x800111 <output_state>
    142a:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    142e:	89 17       	cp	r24, r25
    1430:	70 f4       	brcc	.+28     	; 0x144e <main+0xb92>
    1432:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1436:	83 ff       	sbrs	r24, 3
    1438:	0a c0       	rjmp	.+20     	; 0x144e <main+0xb92>
    143a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    143e:	87 7f       	andi	r24, 0xF7	; 247
    1440:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1444:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1448:	8f 7d       	andi	r24, 0xDF	; 223
    144a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    144e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1452:	80 fd       	sbrc	r24, 0
    1454:	d5 c0       	rjmp	.+426    	; 0x1600 <main+0xd44>
    1456:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    145a:	9c 50       	subi	r25, 0x0C	; 12
    145c:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1460:	87 50       	subi	r24, 0x07	; 7
    1462:	20 91 da 00 	lds	r18, 0x00DA	; 0x8000da <door_flags>
    1466:	22 fd       	sbrc	r18, 2
    1468:	19 c0       	rjmp	.+50     	; 0x149c <main+0xbe0>
    146a:	20 91 9c 00 	lds	r18, 0x009C	; 0x80009c <sensor_valid_flags>
    146e:	20 ff       	sbrs	r18, 0
    1470:	15 c0       	rjmp	.+42     	; 0x149c <main+0xbe0>
    1472:	20 91 24 01 	lds	r18, 0x0124	; 0x800124 <defrost_flags>
    1476:	25 fd       	sbrc	r18, 5
    1478:	11 c0       	rjmp	.+34     	; 0x149c <main+0xbe0>
    147a:	20 91 11 01 	lds	r18, 0x0111	; 0x800111 <output_state>
    147e:	20 ff       	sbrs	r18, 0
    1480:	0d c0       	rjmp	.+26     	; 0x149c <main+0xbe0>
    1482:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    1486:	29 17       	cp	r18, r25
    1488:	48 f0       	brcs	.+18     	; 0x149c <main+0xbe0>
    148a:	90 91 26 01 	lds	r25, 0x0126	; 0x800126 <alarm_flags>
    148e:	91 11       	cpse	r25, r1
    1490:	05 c0       	rjmp	.+10     	; 0x149c <main+0xbe0>
    1492:	90 91 24 01 	lds	r25, 0x0124	; 0x800124 <defrost_flags>
    1496:	92 60       	ori	r25, 0x02	; 2
    1498:	90 93 24 01 	sts	0x0124, r25	; 0x800124 <defrost_flags>
    149c:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    14a0:	90 ff       	sbrs	r25, 0
    14a2:	b1 c0       	rjmp	.+354    	; 0x1606 <main+0xd4a>
    14a4:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    14a8:	89 17       	cp	r24, r25
    14aa:	08 f0       	brcs	.+2      	; 0x14ae <main+0xbf2>
    14ac:	ac c0       	rjmp	.+344    	; 0x1606 <main+0xd4a>
    14ae:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    14b2:	8d 7f       	andi	r24, 0xFD	; 253
    14b4:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    14b8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    14bc:	8f 7e       	andi	r24, 0xEF	; 239
    14be:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    14c2:	d0 93 c6 00 	sts	0x00C6, r29	; 0x8000c6 <comp_timer_16+0x1>
    14c6:	c0 93 c5 00 	sts	0x00C5, r28	; 0x8000c5 <comp_timer_16>
    14ca:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    14ce:	80 ff       	sbrs	r24, 0
    14d0:	36 c0       	rjmp	.+108    	; 0x153e <main+0xc82>
    14d2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    14d6:	81 fd       	sbrc	r24, 1
    14d8:	32 c0       	rjmp	.+100    	; 0x153e <main+0xc82>
    14da:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    14de:	83 71       	andi	r24, 0x13	; 19
    14e0:	80 31       	cpi	r24, 0x10	; 16
    14e2:	a1 f4       	brne	.+40     	; 0x150c <main+0xc50>
    14e4:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    14e8:	87 fd       	sbrc	r24, 7
    14ea:	b9 c0       	rjmp	.+370    	; 0x165e <main+0xda2>
    14ec:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    14f0:	80 68       	ori	r24, 0x80	; 128
    14f2:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <comp_flags>
    14f6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    14fa:	82 60       	ori	r24, 0x02	; 2
    14fc:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1500:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    1504:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    1508:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    150c:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1510:	87 fd       	sbrc	r24, 7
    1512:	15 c0       	rjmp	.+42     	; 0x153e <main+0xc82>
    1514:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1518:	81 fd       	sbrc	r24, 1
    151a:	11 c0       	rjmp	.+34     	; 0x153e <main+0xc82>
    151c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1520:	80 fd       	sbrc	r24, 0
    1522:	0d c0       	rjmp	.+26     	; 0x153e <main+0xc82>
    1524:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1528:	81 fd       	sbrc	r24, 1
    152a:	09 c0       	rjmp	.+18     	; 0x153e <main+0xc82>
    152c:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1530:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1534:	01 96       	adiw	r24, 0x01	; 1
    1536:	90 93 c6 00 	sts	0x00C6, r25	; 0x8000c6 <comp_timer_16+0x1>
    153a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <comp_timer_16>
    153e:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1542:	88 23       	and	r24, r24
    1544:	b9 f0       	breq	.+46     	; 0x1574 <main+0xcb8>
    1546:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    154a:	82 71       	andi	r24, 0x12	; 18
    154c:	80 31       	cpi	r24, 0x10	; 16
    154e:	91 f4       	brne	.+36     	; 0x1574 <main+0xcb8>
    1550:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1554:	81 fd       	sbrc	r24, 1
    1556:	0e c0       	rjmp	.+28     	; 0x1574 <main+0xcb8>
    1558:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    155c:	80 fd       	sbrc	r24, 0
    155e:	0a c0       	rjmp	.+20     	; 0x1574 <main+0xcb8>
    1560:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1564:	82 60       	ori	r24, 0x02	; 2
    1566:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    156a:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    156e:	81 50       	subi	r24, 0x01	; 1
    1570:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1574:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1578:	80 fd       	sbrc	r24, 0
    157a:	31 c2       	rjmp	.+1122   	; 0x19de <main+0x1122>
    157c:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1580:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1584:	80 3e       	cpi	r24, 0xE0	; 224
    1586:	91 05       	cpc	r25, r1
    1588:	c0 f0       	brcs	.+48     	; 0x15ba <main+0xcfe>
    158a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    158e:	82 71       	andi	r24, 0x12	; 18
    1590:	80 31       	cpi	r24, 0x10	; 16
    1592:	99 f4       	brne	.+38     	; 0x15ba <main+0xcfe>
    1594:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1598:	81 fd       	sbrc	r24, 1
    159a:	0f c0       	rjmp	.+30     	; 0x15ba <main+0xcfe>
    159c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15a0:	80 fd       	sbrc	r24, 0
    15a2:	0b c0       	rjmp	.+22     	; 0x15ba <main+0xcfe>
    15a4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15a8:	82 60       	ori	r24, 0x02	; 2
    15aa:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    15ae:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    15b2:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    15b6:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    15ba:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15be:	84 ff       	sbrs	r24, 4
    15c0:	12 c0       	rjmp	.+36     	; 0x15e6 <main+0xd2a>
    15c2:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    15c6:	88 23       	and	r24, r24
    15c8:	71 f0       	breq	.+28     	; 0x15e6 <main+0xd2a>
    15ca:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    15ce:	81 fd       	sbrc	r24, 1
    15d0:	0a c0       	rjmp	.+20     	; 0x15e6 <main+0xd2a>
    15d2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15d6:	83 70       	andi	r24, 0x03	; 3
    15d8:	83 30       	cpi	r24, 0x03	; 3
    15da:	29 f4       	brne	.+10     	; 0x15e6 <main+0xd2a>
    15dc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15e0:	8d 7f       	andi	r24, 0xFD	; 253
    15e2:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    15e6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15ea:	81 ff       	sbrs	r24, 1
    15ec:	40 c0       	rjmp	.+128    	; 0x166e <main+0xdb2>
    15ee:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    15f2:	8e 7f       	andi	r24, 0xFE	; 254
    15f4:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    15f8:	3a c0       	rjmp	.+116    	; 0x166e <main+0xdb2>
    15fa:	83 ef       	ldi	r24, 0xF3	; 243
    15fc:	9e ee       	ldi	r25, 0xEE	; 238
    15fe:	07 cf       	rjmp	.-498    	; 0x140e <main+0xb52>
    1600:	8d ef       	ldi	r24, 0xFD	; 253
    1602:	98 ef       	ldi	r25, 0xF8	; 248
    1604:	2e cf       	rjmp	.-420    	; 0x1462 <main+0xba6>
    1606:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    160a:	84 fd       	sbrc	r24, 4
    160c:	18 c0       	rjmp	.+48     	; 0x163e <main+0xd82>
    160e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1612:	82 60       	ori	r24, 0x02	; 2
    1614:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1618:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    161c:	8f 7e       	andi	r24, 0xEF	; 239
    161e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1622:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1626:	81 ff       	sbrs	r24, 1
    1628:	50 cf       	rjmp	.-352    	; 0x14ca <main+0xc0e>
    162a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    162e:	83 fd       	sbrc	r24, 3
    1630:	12 c0       	rjmp	.+36     	; 0x1656 <main+0xd9a>
    1632:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1636:	80 61       	ori	r24, 0x10	; 16
    1638:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    163c:	46 cf       	rjmp	.-372    	; 0x14ca <main+0xc0e>
    163e:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1642:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1646:	89 2b       	or	r24, r25
    1648:	11 f3       	breq	.-60     	; 0x160e <main+0xd52>
    164a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    164e:	8d 7f       	andi	r24, 0xFD	; 253
    1650:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1654:	e6 cf       	rjmp	.-52     	; 0x1622 <main+0xd66>
    1656:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    165a:	8f 7e       	andi	r24, 0xEF	; 239
    165c:	ed cf       	rjmp	.-38     	; 0x1638 <main+0xd7c>
    165e:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1662:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1666:	88 37       	cpi	r24, 0x78	; 120
    1668:	91 05       	cpc	r25, r1
    166a:	08 f0       	brcs	.+2      	; 0x166e <main+0xdb2>
    166c:	4f cf       	rjmp	.-354    	; 0x150c <main+0xc50>
    166e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1672:	80 ff       	sbrs	r24, 0
    1674:	1d c0       	rjmp	.+58     	; 0x16b0 <main+0xdf4>
    1676:	10 92 d0 00 	sts	0x00D0, r1	; 0x8000d0 <timer_16_a+0x1>
    167a:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <timer_16_a>
    167e:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    1682:	88 23       	and	r24, r24
    1684:	61 f0       	breq	.+24     	; 0x169e <main+0xde2>
    1686:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    168a:	80 33       	cpi	r24, 0x30	; 48
    168c:	88 f4       	brcc	.+34     	; 0x16b0 <main+0xdf4>
    168e:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1692:	81 11       	cpse	r24, r1
    1694:	0d c0       	rjmp	.+26     	; 0x16b0 <main+0xdf4>
    1696:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    169a:	89 70       	andi	r24, 0x09	; 9
    169c:	49 f4       	brne	.+18     	; 0x16b0 <main+0xdf4>
    169e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16a2:	8e 7f       	andi	r24, 0xFE	; 254
    16a4:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    16a8:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    16ac:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    16b0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    16b4:	80 ff       	sbrs	r24, 0
    16b6:	1d c0       	rjmp	.+58     	; 0x16f2 <main+0xe36>
    16b8:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    16bc:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    16c0:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    16c4:	88 23       	and	r24, r24
    16c6:	61 f0       	breq	.+24     	; 0x16e0 <main+0xe24>
    16c8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    16cc:	80 33       	cpi	r24, 0x30	; 48
    16ce:	88 f4       	brcc	.+34     	; 0x16f2 <main+0xe36>
    16d0:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    16d4:	81 11       	cpse	r24, r1
    16d6:	0d c0       	rjmp	.+26     	; 0x16f2 <main+0xe36>
    16d8:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    16dc:	89 70       	andi	r24, 0x09	; 9
    16de:	49 f4       	brne	.+18     	; 0x16f2 <main+0xe36>
    16e0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16e4:	8f 7e       	andi	r24, 0xEF	; 239
    16e6:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    16ea:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    16ee:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    16f2:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16f6:	8c 70       	andi	r24, 0x0C	; 12
    16f8:	39 f5       	brne	.+78     	; 0x1748 <main+0xe8c>
    16fa:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16fe:	85 fd       	sbrc	r24, 5
    1700:	23 c0       	rjmp	.+70     	; 0x1748 <main+0xe8c>
    1702:	90 91 15 01 	lds	r25, 0x0115	; 0x800115 <defrost_counter>
    1706:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <stage_timeout_val>
    170a:	98 17       	cp	r25, r24
    170c:	e8 f0       	brcs	.+58     	; 0x1748 <main+0xe8c>
    170e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1712:	80 ff       	sbrs	r24, 0
    1714:	19 c0       	rjmp	.+50     	; 0x1748 <main+0xe8c>
    1716:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    171a:	81 72       	andi	r24, 0x21	; 33
    171c:	a9 f4       	brne	.+42     	; 0x1748 <main+0xe8c>
    171e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1722:	86 fd       	sbrc	r24, 6
    1724:	11 c0       	rjmp	.+34     	; 0x1748 <main+0xe8c>
    1726:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    172a:	84 60       	ori	r24, 0x04	; 4
    172c:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1730:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1734:	81 7f       	andi	r24, 0xF1	; 241
    1736:	82 60       	ori	r24, 0x02	; 2
    1738:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    173c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1740:	82 ff       	sbrs	r24, 2
    1742:	de c1       	rjmp	.+956    	; 0x1b00 <main+0x1244>
    1744:	d0 92 fc 00 	sts	0x00FC, r13	; 0x8000fc <defrost_work_state>
    1748:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    174c:	82 ff       	sbrs	r24, 2
    174e:	0e c1       	rjmp	.+540    	; 0x196c <main+0x10b0>
    1750:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1754:	8c 7f       	andi	r24, 0xFC	; 252
    1756:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    175a:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    175e:	e3 70       	andi	r30, 0x03	; 3
    1760:	f0 e0       	ldi	r31, 0x00	; 0
    1762:	e4 59       	subi	r30, 0x94	; 148
    1764:	ff 4f       	sbci	r31, 0xFF	; 255
    1766:	80 81       	ld	r24, Z
    1768:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    176c:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1770:	e3 70       	andi	r30, 0x03	; 3
    1772:	f0 e0       	ldi	r31, 0x00	; 0
    1774:	e4 59       	subi	r30, 0x94	; 148
    1776:	ff 4f       	sbci	r31, 0xFF	; 255
    1778:	80 81       	ld	r24, Z
    177a:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    177e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1782:	8c 50       	subi	r24, 0x0C	; 12
    1784:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    1788:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    178c:	87 50       	subi	r24, 0x07	; 7
    178e:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    1792:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1796:	86 51       	subi	r24, 0x16	; 22
    1798:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    179c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    17a0:	81 51       	subi	r24, 0x11	; 17
    17a2:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    17a6:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <sensor1_raw>
    17aa:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <ff_thr_lo>
    17ae:	89 17       	cp	r24, r25
    17b0:	08 f0       	brcs	.+2      	; 0x17b4 <main+0xef8>
    17b2:	a9 c1       	rjmp	.+850    	; 0x1b06 <main+0x124a>
    17b4:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    17b8:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    17bc:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    17c0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17c4:	81 7f       	andi	r24, 0xF1	; 241
    17c6:	82 60       	ori	r24, 0x02	; 2
    17c8:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    17cc:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17d0:	86 70       	andi	r24, 0x06	; 6
    17d2:	82 30       	cpi	r24, 0x02	; 2
    17d4:	21 f5       	brne	.+72     	; 0x181e <main+0xf62>
    17d6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    17da:	83 fd       	sbrc	r24, 3
    17dc:	a6 c1       	rjmp	.+844    	; 0x1b2a <main+0x126e>
    17de:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    17e2:	85 60       	ori	r24, 0x05	; 5
    17e4:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    17e8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    17ec:	8f 7e       	andi	r24, 0xEF	; 239
    17ee:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    17f2:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    17f6:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <frz_damper_lo>
    17fa:	98 17       	cp	r25, r24
    17fc:	28 f4       	brcc	.+10     	; 0x1808 <main+0xf4c>
    17fe:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1802:	80 62       	ori	r24, 0x20	; 32
    1804:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1808:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    180c:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <frz_damper_hi>
    1810:	89 17       	cp	r24, r25
    1812:	28 f4       	brcc	.+10     	; 0x181e <main+0xf62>
    1814:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1818:	8f 7d       	andi	r24, 0xDF	; 223
    181a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    181e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1822:	8c 7f       	andi	r24, 0xFC	; 252
    1824:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1828:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    182c:	8f 39       	cpi	r24, 0x9F	; 159
    182e:	20 f0       	brcs	.+8      	; 0x1838 <main+0xf7c>
    1830:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1834:	84 ff       	sbrs	r24, 4
    1836:	18 c0       	rjmp	.+48     	; 0x1868 <main+0xfac>
    1838:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    183c:	88 23       	and	r24, r24
    183e:	a1 f0       	breq	.+40     	; 0x1868 <main+0xfac>
    1840:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1844:	82 ff       	sbrs	r24, 2
    1846:	10 c0       	rjmp	.+32     	; 0x1868 <main+0xfac>
    1848:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    184c:	81 7f       	andi	r24, 0xF1	; 241
    184e:	84 60       	ori	r24, 0x04	; 4
    1850:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1854:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1858:	8a 7f       	andi	r24, 0xFA	; 250
    185a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    185e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1862:	88 60       	ori	r24, 0x08	; 8
    1864:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1868:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    186c:	82 ff       	sbrs	r24, 2
    186e:	1e c0       	rjmp	.+60     	; 0x18ac <main+0xff0>
    1870:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1874:	84 fd       	sbrc	r24, 4
    1876:	1a c0       	rjmp	.+52     	; 0x18ac <main+0xff0>
    1878:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    187c:	82 fd       	sbrc	r24, 2
    187e:	04 c0       	rjmp	.+8      	; 0x1888 <main+0xfcc>
    1880:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1884:	80 fd       	sbrc	r24, 0
    1886:	12 c0       	rjmp	.+36     	; 0x18ac <main+0xff0>
    1888:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    188c:	84 30       	cpi	r24, 0x04	; 4
    188e:	08 f0       	brcs	.+2      	; 0x1892 <main+0xfd6>
    1890:	55 c1       	rjmp	.+682    	; 0x1b3c <main+0x1280>
    1892:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1896:	8f 39       	cpi	r24, 0x9F	; 159
    1898:	48 f4       	brcc	.+18     	; 0x18ac <main+0xff0>
    189a:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    189e:	81 11       	cpse	r24, r1
    18a0:	05 c0       	rjmp	.+10     	; 0x18ac <main+0xff0>
    18a2:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    18a6:	8f 5f       	subi	r24, 0xFF	; 255
    18a8:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    18ac:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    18b0:	81 7f       	andi	r24, 0xF1	; 241
    18b2:	88 60       	ori	r24, 0x08	; 8
    18b4:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    18b8:	c0 92 fc 00 	sts	0x00FC, r12	; 0x8000fc <defrost_work_state>
    18bc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18c0:	82 7c       	andi	r24, 0xC2	; 194
    18c2:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    18c6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    18ca:	82 fd       	sbrc	r24, 2
    18cc:	44 c1       	rjmp	.+648    	; 0x1b56 <main+0x129a>
    18ce:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    18d2:	81 60       	ori	r24, 0x01	; 1
    18d4:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    18d8:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    18dc:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <frz_fan_hi>
    18e0:	98 17       	cp	r25, r24
    18e2:	c0 f4       	brcc	.+48     	; 0x1914 <main+0x1058>
    18e4:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    18e8:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    18ec:	89 2b       	or	r24, r25
    18ee:	91 f4       	brne	.+36     	; 0x1914 <main+0x1058>
    18f0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    18f4:	8c 70       	andi	r24, 0x0C	; 12
    18f6:	71 f0       	breq	.+28     	; 0x1914 <main+0x1058>
    18f8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    18fc:	83 fd       	sbrc	r24, 3
    18fe:	2f c1       	rjmp	.+606    	; 0x1b5e <main+0x12a2>
    1900:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1904:	80 61       	ori	r24, 0x10	; 16
    1906:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    190a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    190e:	80 62       	ori	r24, 0x20	; 32
    1910:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1914:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1918:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <frz_fan_lo>
    191c:	98 17       	cp	r25, r24
    191e:	68 f0       	brcs	.+26     	; 0x193a <main+0x107e>
    1920:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1924:	8c 70       	andi	r24, 0x0C	; 12
    1926:	49 f0       	breq	.+18     	; 0x193a <main+0x107e>
    1928:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    192c:	8f 7c       	andi	r24, 0xCF	; 207
    192e:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1932:	d0 93 ca 00 	sts	0x00CA, r29	; 0x8000ca <timer_16_d+0x1>
    1936:	c0 93 c9 00 	sts	0x00C9, r28	; 0x8000c9 <timer_16_d>
    193a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    193e:	8c 7f       	andi	r24, 0xFC	; 252
    1940:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1944:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1948:	88 23       	and	r24, r24
    194a:	09 f4       	brne	.+2      	; 0x194e <main+0x1092>
    194c:	0c c1       	rjmp	.+536    	; 0x1b66 <main+0x12aa>
    194e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1952:	83 ff       	sbrs	r24, 3
    1954:	0b c0       	rjmp	.+22     	; 0x196c <main+0x10b0>
    1956:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    195a:	81 7f       	andi	r24, 0xF1	; 241
    195c:	88 60       	ori	r24, 0x08	; 8
    195e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1962:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1966:	82 7f       	andi	r24, 0xF2	; 242
    1968:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    196c:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1970:	83 30       	cpi	r24, 0x03	; 3
    1972:	09 f0       	breq	.+2      	; 0x1976 <main+0x10ba>
    1974:	41 c1       	rjmp	.+642    	; 0x1bf8 <main+0x133c>
    1976:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    197a:	83 30       	cpi	r24, 0x03	; 3
    197c:	09 f0       	breq	.+2      	; 0x1980 <main+0x10c4>
    197e:	3c c1       	rjmp	.+632    	; 0x1bf8 <main+0x133c>
    1980:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1984:	89 70       	andi	r24, 0x09	; 9
    1986:	09 f0       	breq	.+2      	; 0x198a <main+0x10ce>
    1988:	37 c1       	rjmp	.+622    	; 0x1bf8 <main+0x133c>
    198a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    198e:	80 62       	ori	r24, 0x20	; 32
    1990:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1994:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1998:	81 ff       	sbrs	r24, 1
    199a:	32 c1       	rjmp	.+612    	; 0x1c00 <main+0x1344>
    199c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    19a0:	80 64       	ori	r24, 0x40	; 64
    19a2:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    19a6:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    19aa:	88 30       	cpi	r24, 0x08	; 8
    19ac:	08 f4       	brcc	.+2      	; 0x19b0 <main+0x10f4>
    19ae:	d9 c8       	rjmp	.-3662   	; 0xb62 <main+0x2a6>
    19b0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19b4:	80 ff       	sbrs	r24, 0
    19b6:	28 c1       	rjmp	.+592    	; 0x1c08 <main+0x134c>
    19b8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    19bc:	81 fd       	sbrc	r24, 1
    19be:	24 c1       	rjmp	.+584    	; 0x1c08 <main+0x134c>
    19c0:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    19c4:	8b 34       	cpi	r24, 0x4B	; 75
    19c6:	08 f4       	brcc	.+2      	; 0x19ca <main+0x110e>
    19c8:	1f c1       	rjmp	.+574    	; 0x1c08 <main+0x134c>
    19ca:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    19ce:	84 fd       	sbrc	r24, 4
    19d0:	1b c1       	rjmp	.+566    	; 0x1c08 <main+0x134c>
    19d2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19d6:	84 60       	ori	r24, 0x04	; 4
    19d8:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    19dc:	c2 c8       	rjmp	.-3708   	; 0xb62 <main+0x2a6>
    19de:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    19e2:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    19e6:	88 37       	cpi	r24, 0x78	; 120
    19e8:	91 05       	cpc	r25, r1
    19ea:	08 f4       	brcc	.+2      	; 0x19ee <main+0x1132>
    19ec:	e6 cd       	rjmp	.-1076   	; 0x15ba <main+0xcfe>
    19ee:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19f2:	82 71       	andi	r24, 0x12	; 18
    19f4:	80 31       	cpi	r24, 0x10	; 16
    19f6:	09 f0       	breq	.+2      	; 0x19fa <main+0x113e>
    19f8:	e0 cd       	rjmp	.-1088   	; 0x15ba <main+0xcfe>
    19fa:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    19fe:	81 fd       	sbrc	r24, 1
    1a00:	dc cd       	rjmp	.-1096   	; 0x15ba <main+0xcfe>
    1a02:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a06:	80 fd       	sbrc	r24, 0
    1a08:	d8 cd       	rjmp	.-1104   	; 0x15ba <main+0xcfe>
    1a0a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a0e:	82 60       	ori	r24, 0x02	; 2
    1a10:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1a14:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    1a18:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    1a1c:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1a20:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1a24:	8e 7f       	andi	r24, 0xFE	; 254
    1a26:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
    1a2a:	c7 cd       	rjmp	.-1138   	; 0x15ba <main+0xcfe>
    1a2c:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1a30:	e3 70       	andi	r30, 0x03	; 3
    1a32:	f0 e0       	ldi	r31, 0x00	; 0
    1a34:	e4 59       	subi	r30, 0x94	; 148
    1a36:	ff 4f       	sbci	r31, 0xFF	; 255
    1a38:	80 81       	ld	r24, Z
    1a3a:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    1a3e:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1a42:	e3 70       	andi	r30, 0x03	; 3
    1a44:	f0 e0       	ldi	r31, 0x00	; 0
    1a46:	e4 59       	subi	r30, 0x94	; 148
    1a48:	ff 4f       	sbci	r31, 0xFF	; 255
    1a4a:	80 81       	ld	r24, Z
    1a4c:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    1a50:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1a54:	8c 50       	subi	r24, 0x0C	; 12
    1a56:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    1a5a:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1a5e:	87 50       	subi	r24, 0x07	; 7
    1a60:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    1a64:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1a68:	86 51       	subi	r24, 0x16	; 22
    1a6a:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    1a6e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1a72:	81 51       	subi	r24, 0x11	; 17
    1a74:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    1a78:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    1a7c:	88 23       	and	r24, r24
    1a7e:	51 f0       	breq	.+20     	; 0x1a94 <main+0x11d8>
    1a80:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1a84:	81 11       	cpse	r24, r1
    1a86:	06 c0       	rjmp	.+12     	; 0x1a94 <main+0x11d8>
    1a88:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a8c:	86 7d       	andi	r24, 0xD6	; 214
    1a8e:	81 60       	ori	r24, 0x01	; 1
    1a90:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1a94:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1a98:	88 23       	and	r24, r24
    1a9a:	69 f0       	breq	.+26     	; 0x1ab6 <main+0x11fa>
    1a9c:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1aa0:	81 11       	cpse	r24, r1
    1aa2:	09 c0       	rjmp	.+18     	; 0x1ab6 <main+0x11fa>
    1aa4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1aa8:	8a 7e       	andi	r24, 0xEA	; 234
    1aaa:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1aae:	90 92 d4 00 	sts	0x00D4, r9	; 0x8000d4 <door_close_cnt3>
    1ab2:	e0 92 d6 00 	sts	0x00D6, r14	; 0x8000d6 <door_close_cnt1>
    1ab6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1aba:	80 ff       	sbrs	r24, 0
    1abc:	19 c0       	rjmp	.+50     	; 0x1af0 <main+0x1234>
    1abe:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1ac2:	88 23       	and	r24, r24
    1ac4:	21 f0       	breq	.+8      	; 0x1ace <main+0x1212>
    1ac6:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1aca:	8b 34       	cpi	r24, 0x4B	; 75
    1acc:	88 f4       	brcc	.+34     	; 0x1af0 <main+0x1234>
    1ace:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ad2:	84 60       	ori	r24, 0x04	; 4
    1ad4:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1ad8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1adc:	80 ff       	sbrs	r24, 0
    1ade:	0c c0       	rjmp	.+24     	; 0x1af8 <main+0x123c>
    1ae0:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1ae4:	81 11       	cpse	r24, r1
    1ae6:	08 c0       	rjmp	.+16     	; 0x1af8 <main+0x123c>
    1ae8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1aec:	80 61       	ori	r24, 0x10	; 16
    1aee:	82 cd       	rjmp	.-1276   	; 0x15f4 <main+0xd38>
    1af0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1af4:	8b 7f       	andi	r24, 0xFB	; 251
    1af6:	ee cf       	rjmp	.-36     	; 0x1ad4 <main+0x1218>
    1af8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1afc:	8f 7e       	andi	r24, 0xEF	; 239
    1afe:	7a cd       	rjmp	.-1292   	; 0x15f4 <main+0xd38>
    1b00:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    1b04:	21 ce       	rjmp	.-958    	; 0x1748 <main+0xe8c>
    1b06:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b0a:	81 7f       	andi	r24, 0xF1	; 241
    1b0c:	84 60       	ori	r24, 0x04	; 4
    1b0e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1b12:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1b16:	8a 7c       	andi	r24, 0xCA	; 202
    1b18:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1b1c:	10 93 cc 00 	sts	0x00CC, r17	; 0x8000cc <timer_16_c+0x1>
    1b20:	00 93 cb 00 	sts	0x00CB, r16	; 0x8000cb <timer_16_c>
    1b24:	b0 92 fc 00 	sts	0x00FC, r11	; 0x8000fc <defrost_work_state>
    1b28:	51 ce       	rjmp	.-862    	; 0x17cc <main+0xf10>
    1b2a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1b2e:	81 60       	ori	r24, 0x01	; 1
    1b30:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1b34:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1b38:	8b 7e       	andi	r24, 0xEB	; 235
    1b3a:	59 ce       	rjmp	.-846    	; 0x17ee <main+0xf32>
    1b3c:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1b40:	8f 39       	cpi	r24, 0x9F	; 159
    1b42:	08 f4       	brcc	.+2      	; 0x1b46 <main+0x128a>
    1b44:	b3 ce       	rjmp	.-666    	; 0x18ac <main+0xff0>
    1b46:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1b4a:	88 23       	and	r24, r24
    1b4c:	09 f4       	brne	.+2      	; 0x1b50 <main+0x1294>
    1b4e:	ae ce       	rjmp	.-676    	; 0x18ac <main+0xff0>
    1b50:	10 92 17 01 	sts	0x0117, r1	; 0x800117 <defrost_retry_cnt>
    1b54:	ab ce       	rjmp	.-682    	; 0x18ac <main+0xff0>
    1b56:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b5a:	8e 7f       	andi	r24, 0xFE	; 254
    1b5c:	bb ce       	rjmp	.-650    	; 0x18d4 <main+0x1018>
    1b5e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1b62:	8f 7e       	andi	r24, 0xEF	; 239
    1b64:	d0 ce       	rjmp	.-608    	; 0x1906 <main+0x104a>
    1b66:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b6a:	83 ff       	sbrs	r24, 3
    1b6c:	ff ce       	rjmp	.-514    	; 0x196c <main+0x10b0>
    1b6e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b72:	87 7f       	andi	r24, 0xF7	; 247
    1b74:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1b78:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1b7c:	83 7f       	andi	r24, 0xF3	; 243
    1b7e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1b82:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1b86:	8f 7d       	andi	r24, 0xDF	; 223
    1b88:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1b8c:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1b90:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1b94:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1b98:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1b9c:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <frz_exit_thr>
    1ba0:	98 17       	cp	r25, r24
    1ba2:	e0 f0       	brcs	.+56     	; 0x1bdc <main+0x1320>
    1ba4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    1ba8:	8a 38       	cpi	r24, 0x8A	; 138
    1baa:	c0 f0       	brcs	.+48     	; 0x1bdc <main+0x1320>
    1bac:	10 92 b9 00 	sts	0x00B9, r1	; 0x8000b9 <precool_time_val>
    1bb0:	10 92 b5 00 	sts	0x00B5, r1	; 0x8000b5 <comp_run_min>
    1bb4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1bb8:	8f 7c       	andi	r24, 0xCF	; 207
    1bba:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1bbe:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1bc2:	82 fd       	sbrc	r24, 2
    1bc4:	15 c0       	rjmp	.+42     	; 0x1bf0 <main+0x1334>
    1bc6:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1bca:	81 60       	ori	r24, 0x01	; 1
    1bcc:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1bd0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1bd4:	8b 7f       	andi	r24, 0xFB	; 251
    1bd6:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
    1bda:	c8 ce       	rjmp	.-624    	; 0x196c <main+0x10b0>
    1bdc:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1be0:	82 50       	subi	r24, 0x02	; 2
    1be2:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1be6:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1bea:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1bee:	e2 cf       	rjmp	.-60     	; 0x1bb4 <main+0x12f8>
    1bf0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1bf4:	8e 7f       	andi	r24, 0xFE	; 254
    1bf6:	ea cf       	rjmp	.-44     	; 0x1bcc <main+0x1310>
    1bf8:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1bfc:	8f 7d       	andi	r24, 0xDF	; 223
    1bfe:	c8 ce       	rjmp	.-624    	; 0x1990 <main+0x10d4>
    1c00:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1c04:	8f 7b       	andi	r24, 0xBF	; 191
    1c06:	cd ce       	rjmp	.-614    	; 0x19a2 <main+0x10e6>
    1c08:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1c0c:	8b 7f       	andi	r24, 0xFB	; 251
    1c0e:	e4 ce       	rjmp	.-568    	; 0x19d8 <main+0x111c>
    1c10:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c14:	81 60       	ori	r24, 0x01	; 1
    1c16:	0c 94 e2 05 	jmp	0xbc4	; 0xbc4 <main+0x308>
    1c1a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c1e:	84 60       	ori	r24, 0x04	; 4
    1c20:	0c 94 f3 05 	jmp	0xbe6	; 0xbe6 <main+0x32a>
    1c24:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c28:	88 60       	ori	r24, 0x08	; 8
    1c2a:	0c 94 04 06 	jmp	0xc08	; 0xc08 <main+0x34c>
    1c2e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c32:	80 61       	ori	r24, 0x10	; 16
    1c34:	0c 94 15 06 	jmp	0xc2a	; 0xc2a <main+0x36e>
    1c38:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1c3c:	83 36       	cpi	r24, 0x63	; 99
    1c3e:	10 f0       	brcs	.+4      	; 0x1c44 <main+0x1388>
    1c40:	0c 94 2e 06 	jmp	0xc5c	; 0xc5c <main+0x3a0>
    1c44:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c48:	8f 7b       	andi	r24, 0xBF	; 191
    1c4a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1c4e:	e0 92 df 00 	sts	0x00DF, r14	; 0x8000df <high_temp_mute>
    1c52:	0c 94 2e 06 	jmp	0xc5c	; 0xc5c <main+0x3a0>
    1c56:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1c5a:	8b 7f       	andi	r24, 0xFB	; 251
    1c5c:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1c60:	2c c8       	rjmp	.-4008   	; 0xcba <main+0x3fe>
    1c62:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c66:	80 68       	ori	r24, 0x80	; 128
    1c68:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1c6c:	84 e0       	ldi	r24, 0x04	; 4
    1c6e:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    1c72:	2d c8       	rjmp	.-4006   	; 0xcce <main+0x412>
    1c74:	a0 92 09 01 	sts	0x0109, r10	; 0x800109 <disp_seg+0x5>
    1c78:	93 c8       	rjmp	.-3802   	; 0xda0 <main+0x4e4>
    1c7a:	8b ed       	ldi	r24, 0xDB	; 219
    1c7c:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1c80:	8f c8       	rjmp	.-3810   	; 0xda0 <main+0x4e4>
    1c82:	8e ed       	ldi	r24, 0xDE	; 222
    1c84:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1c88:	8b c8       	rjmp	.-3818   	; 0xda0 <main+0x4e4>
    1c8a:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1c8e:	80 61       	ori	r24, 0x10	; 16
    1c90:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c94:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1c98:	80 61       	ori	r24, 0x10	; 16
    1c9a:	aa c8       	rjmp	.-3756   	; 0xdf0 <main+0x534>
    1c9c:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1ca0:	80 61       	ori	r24, 0x10	; 16
    1ca2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ca6:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1caa:	80 61       	ori	r24, 0x10	; 16
    1cac:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1cb0:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1cb4:	80 61       	ori	r24, 0x10	; 16
    1cb6:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1cba:	8d e1       	ldi	r24, 0x1D	; 29
    1cbc:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1cc0:	a0 c8       	rjmp	.-3776   	; 0xe02 <main+0x546>
    1cc2:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1cc6:	80 61       	ori	r24, 0x10	; 16
    1cc8:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ccc:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1cd0:	80 61       	ori	r24, 0x10	; 16
    1cd2:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1cd6:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1cda:	8f 7e       	andi	r24, 0xEF	; 239
    1cdc:	ec cf       	rjmp	.-40     	; 0x1cb6 <main+0x13fa>
    1cde:	8f e1       	ldi	r24, 0x1F	; 31
    1ce0:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ce4:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1ce8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1cec:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1cf0:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1cf4:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1cf8:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1cfc:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1d00:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d04:	83 ff       	sbrs	r24, 3
    1d06:	03 c0       	rjmp	.+6      	; 0x1d0e <main+0x1452>
    1d08:	8e e1       	ldi	r24, 0x1E	; 30
    1d0a:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1d0e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d12:	82 ff       	sbrs	r24, 2
    1d14:	03 c0       	rjmp	.+6      	; 0x1d1c <main+0x1460>
    1d16:	8f e1       	ldi	r24, 0x1F	; 31
    1d18:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1d1c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d20:	80 ff       	sbrs	r24, 0
    1d22:	03 c0       	rjmp	.+6      	; 0x1d2a <main+0x146e>
    1d24:	8f e1       	ldi	r24, 0x1F	; 31
    1d26:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1d2a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d2e:	84 ff       	sbrs	r24, 4
    1d30:	03 c0       	rjmp	.+6      	; 0x1d38 <main+0x147c>
    1d32:	8f e1       	ldi	r24, 0x1F	; 31
    1d34:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1d38:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d3c:	87 ff       	sbrs	r24, 7
    1d3e:	03 c0       	rjmp	.+6      	; 0x1d46 <main+0x148a>
    1d40:	8f e1       	ldi	r24, 0x1F	; 31
    1d42:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1d46:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d4a:	86 ff       	sbrs	r24, 6
    1d4c:	06 c0       	rjmp	.+12     	; 0x1d5a <main+0x149e>
    1d4e:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d52:	8d 7f       	andi	r24, 0xFD	; 253
    1d54:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1d58:	54 c8       	rjmp	.-3928   	; 0xe02 <main+0x546>
    1d5a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1d5e:	86 fd       	sbrc	r24, 6
    1d60:	f6 cf       	rjmp	.-20     	; 0x1d4e <main+0x1492>
    1d62:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d66:	82 60       	ori	r24, 0x02	; 2
    1d68:	f5 cf       	rjmp	.-22     	; 0x1d54 <main+0x1498>
    1d6a:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1d6e:	81 11       	cpse	r24, r1
    1d70:	7a c8       	rjmp	.-3852   	; 0xe66 <main+0x5aa>
    1d72:	90 e0       	ldi	r25, 0x00	; 0
    1d74:	80 e0       	ldi	r24, 0x00	; 0
    1d76:	fc 01       	movw	r30, r24
    1d78:	ec 5f       	subi	r30, 0xFC	; 252
    1d7a:	fe 4f       	sbci	r31, 0xFE	; 254
    1d7c:	20 81       	ld	r18, Z
    1d7e:	2f 71       	andi	r18, 0x1F	; 31
    1d80:	20 83       	st	Z, r18
    1d82:	01 96       	adiw	r24, 0x01	; 1
    1d84:	88 30       	cpi	r24, 0x08	; 8
    1d86:	91 05       	cpc	r25, r1
    1d88:	b1 f7       	brne	.-20     	; 0x1d76 <main+0x14ba>
    1d8a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d8e:	88 23       	and	r24, r24
    1d90:	31 f0       	breq	.+12     	; 0x1d9e <main+0x14e2>
    1d92:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d96:	82 60       	ori	r24, 0x02	; 2
    1d98:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1d9c:	64 c8       	rjmp	.-3896   	; 0xe66 <main+0x5aa>
    1d9e:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1da2:	8d 7f       	andi	r24, 0xFD	; 253
    1da4:	f9 cf       	rjmp	.-14     	; 0x1d98 <main+0x14dc>
    1da6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1daa:	8d 7f       	andi	r24, 0xFD	; 253
    1dac:	6c c8       	rjmp	.-3880   	; 0xe86 <main+0x5ca>
    1dae:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1db2:	8c 60       	ori	r24, 0x0C	; 12
    1db4:	76 c8       	rjmp	.-3860   	; 0xea2 <main+0x5e6>
    1db6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1dba:	8b 7f       	andi	r24, 0xFB	; 251
    1dbc:	8a c8       	rjmp	.-3820   	; 0xed2 <main+0x616>
    1dbe:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1dc2:	85 ff       	sbrs	r24, 5
    1dc4:	cf c8       	rjmp	.-3682   	; 0xf64 <main+0x6a8>
    1dc6:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1dca:	82 30       	cpi	r24, 0x02	; 2
    1dcc:	09 f0       	breq	.+2      	; 0x1dd0 <main+0x1514>
    1dce:	ca c8       	rjmp	.-3692   	; 0xf64 <main+0x6a8>
    1dd0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1dd4:	83 7f       	andi	r24, 0xF3	; 243
    1dd6:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1dda:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1dde:	83 7f       	andi	r24, 0xF3	; 243
    1de0:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1de4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1de8:	88 60       	ori	r24, 0x08	; 8
    1dea:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1dee:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1df2:	88 60       	ori	r24, 0x08	; 8
    1df4:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1df8:	b5 c8       	rjmp	.-3734   	; 0xf64 <main+0x6a8>
    1dfa:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1dfe:	81 50       	subi	r24, 0x01	; 1
    1e00:	ee c8       	rjmp	.-3620   	; 0xfde <main+0x722>
    1e02:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1e06:	81 50       	subi	r24, 0x01	; 1
    1e08:	f1 c8       	rjmp	.-3614   	; 0xfec <main+0x730>
    1e0a:	10 92 a6 00 	sts	0x00A6, r1	; 0x8000a6 <btn1_hold_timer>
    1e0e:	0d c9       	rjmp	.-3558   	; 0x102a <main+0x76e>
    1e10:	10 92 a5 00 	sts	0x00A5, r1	; 0x8000a5 <btn2_hold_timer>
    1e14:	18 c9       	rjmp	.-3536   	; 0x1046 <main+0x78a>
    1e16:	89 e1       	ldi	r24, 0x19	; 25
    1e18:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
    1e1c:	83 e0       	ldi	r24, 0x03	; 3
    1e1e:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
    1e22:	84 e0       	ldi	r24, 0x04	; 4
    1e24:	6b c9       	rjmp	.-3370   	; 0x10fc <main+0x840>
    1e26:	c0 92 d4 00 	sts	0x00D4, r12	; 0x8000d4 <door_close_cnt3>
    1e2a:	a7 c9       	rjmp	.-3250   	; 0x117a <main+0x8be>
    1e2c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1e30:	8f 7b       	andi	r24, 0xBF	; 191
    1e32:	aa c9       	rjmp	.-3244   	; 0x1188 <main+0x8cc>
    1e34:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1e38:	8c 33       	cpi	r24, 0x3C	; 60
    1e3a:	28 f4       	brcc	.+10     	; 0x1e46 <main+0x158a>
    1e3c:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1e40:	8f 5f       	subi	r24, 0xFF	; 255
    1e42:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <door_open_timer>
    1e46:	10 92 c2 00 	sts	0x00C2, r1	; 0x8000c2 <uptime_lo>
    1e4a:	10 92 c1 00 	sts	0x00C1, r1	; 0x8000c1 <uptime_hi>
    1e4e:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1e52:	bf c9       	rjmp	.-3202   	; 0x11d2 <main+0x916>
    1e54:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    1e58:	81 50       	subi	r24, 0x01	; 1
    1e5a:	cb c9       	rjmp	.-3178   	; 0x11f2 <main+0x936>
    1e5c:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <heating_time_cnt>
    1e60:	8f 5f       	subi	r24, 0xFF	; 255
    1e62:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <heating_time_cnt>
    1e66:	f3 c9       	rjmp	.-3098   	; 0x124e <main+0x992>
    1e68:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1e6c:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1e70:	8f 3f       	cpi	r24, 0xFF	; 255
    1e72:	31 f0       	breq	.+12     	; 0x1e80 <main+0x15c4>
    1e74:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1e78:	8f 5f       	subi	r24, 0xFF	; 255
    1e7a:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
    1e7e:	f1 c9       	rjmp	.-3102   	; 0x1262 <main+0x9a6>
    1e80:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1e84:	ee c9       	rjmp	.-3108   	; 0x1262 <main+0x9a6>
    1e86:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1e8a:	81 11       	cpse	r24, r1
    1e8c:	01 ca       	rjmp	.-3070   	; 0x1290 <main+0x9d4>
    1e8e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1e92:	87 ff       	sbrs	r24, 7
    1e94:	fd c9       	rjmp	.-3078   	; 0x1290 <main+0x9d4>
    1e96:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1e9a:	8f 77       	andi	r24, 0x7F	; 127
    1e9c:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1ea0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1ea4:	80 61       	ori	r24, 0x10	; 16
    1ea6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1eaa:	f2 c9       	rjmp	.-3100   	; 0x1290 <main+0x9d4>
    1eac:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1eb0:	88 23       	and	r24, r24
    1eb2:	09 f4       	brne	.+2      	; 0x1eb6 <main+0x15fa>
    1eb4:	07 ca       	rjmp	.-3058   	; 0x12c4 <main+0xa08>
    1eb6:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1eba:	81 50       	subi	r24, 0x01	; 1
    1ebc:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt2>
    1ec0:	01 ca       	rjmp	.-3070   	; 0x12c4 <main+0xa08>
    1ec2:	e0 92 bf 00 	sts	0x00BF, r14	; 0x8000bf <defrost_tmr2>
    1ec6:	2e ca       	rjmp	.-2980   	; 0x1324 <main+0xa68>
    1ec8:	d0 92 bc 00 	sts	0x00BC, r13	; 0x8000bc <defrost_tmr5>
    1ecc:	41 ca       	rjmp	.-2942   	; 0x1350 <main+0xa94>
    1ece:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    1ed2:	81 30       	cpi	r24, 0x01	; 1
    1ed4:	09 f4       	brne	.+2      	; 0x1ed8 <main+0x161c>
    1ed6:	64 ca       	rjmp	.-2872   	; 0x13a0 <main+0xae4>
    1ed8:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1edc:	88 30       	cpi	r24, 0x08	; 8
    1ede:	98 f1       	brcs	.+102    	; 0x1f46 <main+0x168a>
    1ee0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1ee4:	81 fd       	sbrc	r24, 1
    1ee6:	14 c2       	rjmp	.+1064   	; 0x2310 <main+0x1a54>
    1ee8:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1eec:	80 fd       	sbrc	r24, 0
    1eee:	10 c2       	rjmp	.+1056   	; 0x2310 <main+0x1a54>
    1ef0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ef4:	81 fd       	sbrc	r24, 1
    1ef6:	0c c2       	rjmp	.+1048   	; 0x2310 <main+0x1a54>
    1ef8:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <timer_16_b>
    1efc:	90 91 ce 00 	lds	r25, 0x00CE	; 0x8000ce <timer_16_b+0x1>
    1f00:	01 96       	adiw	r24, 0x01	; 1
    1f02:	90 93 ce 00 	sts	0x00CE, r25	; 0x8000ce <timer_16_b+0x1>
    1f06:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <timer_16_b>
    1f0a:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1f0e:	88 23       	and	r24, r24
    1f10:	49 f0       	breq	.+18     	; 0x1f24 <main+0x1668>
    1f12:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f16:	81 ff       	sbrs	r24, 1
    1f18:	05 c0       	rjmp	.+10     	; 0x1f24 <main+0x1668>
    1f1a:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1f1e:	81 50       	subi	r24, 0x01	; 1
    1f20:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1f24:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1f28:	87 ff       	sbrs	r24, 7
    1f2a:	0d c0       	rjmp	.+26     	; 0x1f46 <main+0x168a>
    1f2c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f30:	81 fd       	sbrc	r24, 1
    1f32:	f3 c1       	rjmp	.+998    	; 0x231a <main+0x1a5e>
    1f34:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <timer_16_comp>
    1f38:	90 91 c4 00 	lds	r25, 0x00C4	; 0x8000c4 <timer_16_comp+0x1>
    1f3c:	01 96       	adiw	r24, 0x01	; 1
    1f3e:	90 93 c4 00 	sts	0x00C4, r25	; 0x8000c4 <timer_16_comp+0x1>
    1f42:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <timer_16_comp>
    1f46:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1f4a:	85 ff       	sbrs	r24, 5
    1f4c:	09 c0       	rjmp	.+18     	; 0x1f60 <main+0x16a4>
    1f4e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1f52:	8f 3f       	cpi	r24, 0xFF	; 255
    1f54:	29 f0       	breq	.+10     	; 0x1f60 <main+0x16a4>
    1f56:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1f5a:	8f 5f       	subi	r24, 0xFF	; 255
    1f5c:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <comp_off_timer>
    1f60:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1f64:	88 23       	and	r24, r24
    1f66:	29 f0       	breq	.+10     	; 0x1f72 <main+0x16b6>
    1f68:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1f6c:	81 50       	subi	r24, 0x01	; 1
    1f6e:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <defrost_delay_cnt>
    1f72:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1f76:	88 23       	and	r24, r24
    1f78:	29 f0       	breq	.+10     	; 0x1f84 <main+0x16c8>
    1f7a:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1f7e:	81 50       	subi	r24, 0x01	; 1
    1f80:	80 93 df 00 	sts	0x00DF, r24	; 0x8000df <high_temp_mute>
    1f84:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1f88:	8f 36       	cpi	r24, 0x6F	; 111
    1f8a:	08 f0       	brcs	.+2      	; 0x1f8e <main+0x16d2>
    1f8c:	cb c1       	rjmp	.+918    	; 0x2324 <main+0x1a68>
    1f8e:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <temp_alarm_delay>
    1f92:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1f96:	80 ff       	sbrs	r24, 0
    1f98:	09 c0       	rjmp	.+18     	; 0x1fac <main+0x16f0>
    1f9a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1f9e:	81 11       	cpse	r24, r1
    1fa0:	cc c1       	rjmp	.+920    	; 0x233a <main+0x1a7e>
    1fa2:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1fa6:	88 60       	ori	r24, 0x08	; 8
    1fa8:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1fac:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1fb0:	8c 33       	cpi	r24, 0x3C	; 60
    1fb2:	90 f1       	brcs	.+100    	; 0x2018 <main+0x175c>
    1fb4:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <min_cnt>
    1fb8:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1fbc:	80 68       	ori	r24, 0x80	; 128
    1fbe:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
    1fc2:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    1fc6:	8f 3f       	cpi	r24, 0xFF	; 255
    1fc8:	49 f0       	breq	.+18     	; 0x1fdc <main+0x1720>
    1fca:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1fce:	82 fd       	sbrc	r24, 2
    1fd0:	05 c0       	rjmp	.+10     	; 0x1fdc <main+0x1720>
    1fd2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1fd6:	81 72       	andi	r24, 0x21	; 33
    1fd8:	09 f4       	brne	.+2      	; 0x1fdc <main+0x1720>
    1fda:	b5 c1       	rjmp	.+874    	; 0x2346 <main+0x1a8a>
    1fdc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1fe0:	82 ff       	sbrs	r24, 2
    1fe2:	08 c0       	rjmp	.+16     	; 0x1ff4 <main+0x1738>
    1fe4:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1fe8:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1fec:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1ff0:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1ff4:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1ff8:	8f 3f       	cpi	r24, 0xFF	; 255
    1ffa:	29 f0       	breq	.+10     	; 0x2006 <main+0x174a>
    1ffc:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    2000:	8f 5f       	subi	r24, 0xFF	; 255
    2002:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <work_minutes>
    2006:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    200a:	8f 3f       	cpi	r24, 0xFF	; 255
    200c:	29 f0       	breq	.+10     	; 0x2018 <main+0x175c>
    200e:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    2012:	8f 5f       	subi	r24, 0xFF	; 255
    2014:	80 93 e0 00 	sts	0x00E0, r24	; 0x8000e0 <high_temp_cnt>
    2018:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    201c:	8e 7f       	andi	r24, 0xFE	; 254
    201e:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    2022:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    2026:	86 ff       	sbrs	r24, 6
    2028:	44 c0       	rjmp	.+136    	; 0x20b2 <main+0x17f6>
    202a:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
    202e:	8f 3f       	cpi	r24, 0xFF	; 255
    2030:	b1 f5       	brne	.+108    	; 0x209e <main+0x17e2>
    2032:	10 92 f7 00 	sts	0x00F7, r1	; 0x8000f7 <adc_scan_state>
    2036:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_mask_copy>
    203a:	90 e0       	ldi	r25, 0x00	; 0
    203c:	80 e0       	ldi	r24, 0x00	; 0
    203e:	fc 01       	movw	r30, r24
    2040:	ee 0f       	add	r30, r30
    2042:	ff 1f       	adc	r31, r31
    2044:	e3 51       	subi	r30, 0x13	; 19
    2046:	ff 4f       	sbci	r31, 0xFF	; 255
    2048:	20 81       	ld	r18, Z
    204a:	31 81       	ldd	r19, Z+1	; 0x01
    204c:	36 95       	lsr	r19
    204e:	27 95       	ror	r18
    2050:	20 93 f6 00 	sts	0x00F6, r18	; 0x8000f6 <adc_temp_val>
    2054:	11 82       	std	Z+1, r1	; 0x01
    2056:	10 82       	st	Z, r1
    2058:	20 91 29 01 	lds	r18, 0x0129	; 0x800129 <task_flags>
    205c:	23 fd       	sbrc	r18, 3
    205e:	77 c1       	rjmp	.+750    	; 0x234e <main+0x1a92>
    2060:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    2064:	fc 01       	movw	r30, r24
    2066:	e7 51       	subi	r30, 0x17	; 23
    2068:	ff 4f       	sbci	r31, 0xFF	; 255
    206a:	20 83       	st	Z, r18
    206c:	01 96       	adiw	r24, 0x01	; 1
    206e:	84 30       	cpi	r24, 0x04	; 4
    2070:	91 05       	cpc	r25, r1
    2072:	29 f7       	brne	.-54     	; 0x203e <main+0x1782>
    2074:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    2078:	88 60       	ori	r24, 0x08	; 8
    207a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    207e:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <sensor_filtered>
    2082:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <sensor1_raw>
    2086:	80 91 ea 00 	lds	r24, 0x00EA	; 0x8000ea <sensor_filtered+0x1>
    208a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <sensor2_raw>
    208e:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <sensor_filtered+0x2>
    2092:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <sensor3_raw>
    2096:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <sensor_filtered+0x3>
    209a:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <sensor4_raw>
    209e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    20a2:	80 62       	ori	r24, 0x20	; 32
    20a4:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    20a8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    20ac:	8f 7b       	andi	r24, 0xBF	; 191
    20ae:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    20b2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    20b6:	85 ff       	sbrs	r24, 5
    20b8:	dc c0       	rjmp	.+440    	; 0x2272 <main+0x19b6>
    20ba:	90 91 a8 00 	lds	r25, 0x00A8	; 0x8000a8 <btn_state+0x1>
    20be:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
    20c2:	98 13       	cpse	r25, r24
    20c4:	6c c1       	rjmp	.+728    	; 0x239e <main+0x1ae2>
    20c6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    20ca:	8f 3f       	cpi	r24, 0xFF	; 255
    20cc:	29 f0       	breq	.+10     	; 0x20d8 <main+0x181c>
    20ce:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    20d2:	8f 5f       	subi	r24, 0xFF	; 255
    20d4:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    20d8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    20dc:	80 ff       	sbrs	r24, 0
    20de:	2b c0       	rjmp	.+86     	; 0x2136 <main+0x187a>
    20e0:	82 e0       	ldi	r24, 0x02	; 2
    20e2:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
    20e6:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    20ea:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    20ee:	8e 7f       	andi	r24, 0xFE	; 254
    20f0:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    20f4:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    20f8:	84 60       	ori	r24, 0x04	; 4
    20fa:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    20fe:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2102:	80 fd       	sbrc	r24, 0
    2104:	11 c0       	rjmp	.+34     	; 0x2128 <main+0x186c>
    2106:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    210a:	80 fd       	sbrc	r24, 0
    210c:	5f c1       	rjmp	.+702    	; 0x23cc <main+0x1b10>
    210e:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    2112:	82 60       	ori	r24, 0x02	; 2
    2114:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    2118:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <btn_hold_cnt+0x4>
    211c:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <btn_hold_cnt+0x5>
    2120:	10 92 39 01 	sts	0x0139, r1	; 0x800139 <btn_hold_cnt+0x6>
    2124:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <btn_hold_cnt+0x7>
    2128:	60 91 25 01 	lds	r22, 0x0125	; 0x800125 <state_flags>
    212c:	66 95       	lsr	r22
    212e:	61 70       	andi	r22, 0x01	; 1
    2130:	87 e3       	ldi	r24, 0x37	; 55
    2132:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    2136:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    213a:	81 ff       	sbrs	r24, 1
    213c:	28 c0       	rjmp	.+80     	; 0x218e <main+0x18d2>
    213e:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2142:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2146:	8d 7f       	andi	r24, 0xFD	; 253
    2148:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    214c:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2150:	84 60       	ori	r24, 0x04	; 4
    2152:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2156:	40 e0       	ldi	r20, 0x00	; 0
    2158:	60 e0       	ldi	r22, 0x00	; 0
    215a:	8f e0       	ldi	r24, 0x0F	; 15
    215c:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
    2160:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2164:	80 fd       	sbrc	r24, 0
    2166:	3b c1       	rjmp	.+630    	; 0x23de <main+0x1b22>
    2168:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    216c:	83 30       	cpi	r24, 0x03	; 3
    216e:	08 f0       	brcs	.+2      	; 0x2172 <main+0x18b6>
    2170:	33 c1       	rjmp	.+614    	; 0x23d8 <main+0x1b1c>
    2172:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    2176:	8f 5f       	subi	r24, 0xFF	; 255
    2178:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    217c:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    2180:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    2184:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    2188:	80 e0       	ldi	r24, 0x00	; 0
    218a:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    218e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2192:	82 ff       	sbrs	r24, 2
    2194:	28 c0       	rjmp	.+80     	; 0x21e6 <main+0x192a>
    2196:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    219a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    219e:	8b 7f       	andi	r24, 0xFB	; 251
    21a0:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    21a4:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    21a8:	84 60       	ori	r24, 0x04	; 4
    21aa:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    21ae:	40 e0       	ldi	r20, 0x00	; 0
    21b0:	60 e0       	ldi	r22, 0x00	; 0
    21b2:	8f e0       	ldi	r24, 0x0F	; 15
    21b4:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
    21b8:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    21bc:	80 fd       	sbrc	r24, 0
    21be:	21 c1       	rjmp	.+578    	; 0x2402 <main+0x1b46>
    21c0:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    21c4:	83 30       	cpi	r24, 0x03	; 3
    21c6:	08 f0       	brcs	.+2      	; 0x21ca <main+0x190e>
    21c8:	19 c1       	rjmp	.+562    	; 0x23fc <main+0x1b40>
    21ca:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    21ce:	8f 5f       	subi	r24, 0xFF	; 255
    21d0:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    21d4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    21d8:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
    21dc:	60 91 1e 01 	lds	r22, 0x011E	; 0x80011e <frz_temp_val>
    21e0:	81 e0       	ldi	r24, 0x01	; 1
    21e2:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    21e6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    21ea:	83 ff       	sbrs	r24, 3
    21ec:	20 c0       	rjmp	.+64     	; 0x222e <main+0x1972>
    21ee:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    21f2:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    21f6:	80 fd       	sbrc	r24, 0
    21f8:	1a c0       	rjmp	.+52     	; 0x222e <main+0x1972>
    21fa:	60 e0       	ldi	r22, 0x00	; 0
    21fc:	87 e3       	ldi	r24, 0x37	; 55
    21fe:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    2202:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2206:	87 7f       	andi	r24, 0xF7	; 247
    2208:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    220c:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2210:	80 61       	ori	r24, 0x10	; 16
    2212:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2216:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    221a:	82 60       	ori	r24, 0x02	; 2
    221c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2220:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    2224:	8e 31       	cpi	r24, 0x1E	; 30
    2226:	19 f4       	brne	.+6      	; 0x222e <main+0x1972>
    2228:	81 e0       	ldi	r24, 0x01	; 1
    222a:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    222e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2232:	87 ff       	sbrs	r24, 7
    2234:	19 c0       	rjmp	.+50     	; 0x2268 <main+0x19ac>
    2236:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    223a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    223e:	80 fd       	sbrc	r24, 0
    2240:	13 c0       	rjmp	.+38     	; 0x2268 <main+0x19ac>
    2242:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    2246:	83 30       	cpi	r24, 0x03	; 3
    2248:	08 f0       	brcs	.+2      	; 0x224c <main+0x1990>
    224a:	ea c0       	rjmp	.+468    	; 0x2420 <main+0x1b64>
    224c:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    2250:	8f 5f       	subi	r24, 0xFF	; 255
    2252:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    2256:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    225a:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    225e:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    2262:	80 e0       	ldi	r24, 0x00	; 0
    2264:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    2268:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    226c:	8f 7d       	andi	r24, 0xDF	; 223
    226e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    2272:	83 b7       	in	r24, 0x33	; 51
    2274:	8a 36       	cpi	r24, 0x6A	; 106
    2276:	79 f4       	brne	.+30     	; 0x2296 <main+0x19da>
    2278:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
    227c:	81 11       	cpse	r24, r1
    227e:	0b c0       	rjmp	.+22     	; 0x2296 <main+0x19da>
    2280:	88 e6       	ldi	r24, 0x68	; 104
    2282:	83 bf       	out	0x33, r24	; 51
    2284:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    2288:	88 23       	and	r24, r24
    228a:	29 f0       	breq	.+10     	; 0x2296 <main+0x19da>
    228c:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    2290:	81 50       	subi	r24, 0x01	; 1
    2292:	80 93 92 00 	sts	0x0092, r24	; 0x800092 <beep_repeats>
    2296:	83 b7       	in	r24, 0x33	; 51
    2298:	88 36       	cpi	r24, 0x68	; 104
    229a:	81 f4       	brne	.+32     	; 0x22bc <main+0x1a00>
    229c:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
    22a0:	81 11       	cpse	r24, r1
    22a2:	0c c0       	rjmp	.+24     	; 0x22bc <main+0x1a00>
    22a4:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    22a8:	88 23       	and	r24, r24
    22aa:	41 f0       	breq	.+16     	; 0x22bc <main+0x1a00>
    22ac:	40 91 92 00 	lds	r20, 0x0092	; 0x800092 <beep_repeats>
    22b0:	60 91 93 00 	lds	r22, 0x0093	; 0x800093 <beep_off_saved>
    22b4:	80 91 94 00 	lds	r24, 0x0094	; 0x800094 <beep_on_saved>
    22b8:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
    22bc:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
    22c0:	8f 5f       	subi	r24, 0xFF	; 255
    22c2:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <wdt_timeout_cnt>
    22c6:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
    22ca:	88 23       	and	r24, r24
    22cc:	19 f0       	breq	.+6      	; 0x22d4 <main+0x1a18>
    22ce:	a8 95       	wdr
    22d0:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <wdt_clear_flag>
    22d4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    22d8:	80 fd       	sbrc	r24, 0
    22da:	a5 c0       	rjmp	.+330    	; 0x2426 <main+0x1b6a>
    22dc:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    22e0:	8e 7f       	andi	r24, 0xFE	; 254
    22e2:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    22e6:	8f e3       	ldi	r24, 0x3F	; 63
    22e8:	87 bb       	out	0x17, r24	; 23
    22ea:	82 e6       	ldi	r24, 0x62	; 98
    22ec:	81 bb       	out	0x11, r24	; 17
    22ee:	f1 bc       	out	0x21, r15	; 33
    22f0:	84 e0       	ldi	r24, 0x04	; 4
    22f2:	85 bd       	out	0x25, r24	; 37
    22f4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    22f8:	83 ff       	sbrs	r24, 3
    22fa:	1b c1       	rjmp	.+566    	; 0x2532 <main+0x1c76>
    22fc:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2300:	87 7f       	andi	r24, 0xF7	; 247
    2302:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2306:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    230a:	80 ff       	sbrs	r24, 0
    230c:	01 c1       	rjmp	.+514    	; 0x2510 <main+0x1c54>
    230e:	ff cf       	rjmp	.-2      	; 0x230e <main+0x1a52>
    2310:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    2314:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    2318:	f8 cd       	rjmp	.-1040   	; 0x1f0a <main+0x164e>
    231a:	10 92 c4 00 	sts	0x00C4, r1	; 0x8000c4 <timer_16_comp+0x1>
    231e:	10 92 c3 00 	sts	0x00C3, r1	; 0x8000c3 <timer_16_comp>
    2322:	11 ce       	rjmp	.-990    	; 0x1f46 <main+0x168a>
    2324:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    2328:	8f 3f       	cpi	r24, 0xFF	; 255
    232a:	09 f4       	brne	.+2      	; 0x232e <main+0x1a72>
    232c:	32 ce       	rjmp	.-924    	; 0x1f92 <main+0x16d6>
    232e:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    2332:	8f 5f       	subi	r24, 0xFF	; 255
    2334:	80 93 de 00 	sts	0x00DE, r24	; 0x8000de <temp_alarm_delay>
    2338:	2c ce       	rjmp	.-936    	; 0x1f92 <main+0x16d6>
    233a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    233e:	81 50       	subi	r24, 0x01	; 1
    2340:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    2344:	33 ce       	rjmp	.-922    	; 0x1fac <main+0x16f0>
    2346:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    234a:	8f 5f       	subi	r24, 0xFF	; 255
    234c:	51 ce       	rjmp	.-862    	; 0x1ff0 <main+0x1734>
    234e:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    2352:	2f 3f       	cpi	r18, 0xFF	; 255
    2354:	81 f0       	breq	.+32     	; 0x2376 <main+0x1aba>
    2356:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    235a:	fc 01       	movw	r30, r24
    235c:	e7 51       	subi	r30, 0x17	; 23
    235e:	ff 4f       	sbci	r31, 0xFF	; 255
    2360:	40 81       	ld	r20, Z
    2362:	30 e0       	ldi	r19, 0x00	; 0
    2364:	2f 5f       	subi	r18, 0xFF	; 255
    2366:	3f 4f       	sbci	r19, 0xFF	; 255
    2368:	42 17       	cp	r20, r18
    236a:	13 06       	cpc	r1, r19
    236c:	21 f0       	breq	.+8      	; 0x2376 <main+0x1aba>
    236e:	18 f0       	brcs	.+6      	; 0x2376 <main+0x1aba>
    2370:	20 81       	ld	r18, Z
    2372:	21 50       	subi	r18, 0x01	; 1
    2374:	20 83       	st	Z, r18
    2376:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    237a:	22 23       	and	r18, r18
    237c:	09 f4       	brne	.+2      	; 0x2380 <main+0x1ac4>
    237e:	76 ce       	rjmp	.-788    	; 0x206c <main+0x17b0>
    2380:	fc 01       	movw	r30, r24
    2382:	e7 51       	subi	r30, 0x17	; 23
    2384:	ff 4f       	sbci	r31, 0xFF	; 255
    2386:	40 81       	ld	r20, Z
    2388:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    238c:	21 50       	subi	r18, 0x01	; 1
    238e:	33 0b       	sbc	r19, r19
    2390:	42 17       	cp	r20, r18
    2392:	13 06       	cpc	r1, r19
    2394:	08 f0       	brcs	.+2      	; 0x2398 <main+0x1adc>
    2396:	6a ce       	rjmp	.-812    	; 0x206c <main+0x17b0>
    2398:	20 81       	ld	r18, Z
    239a:	2f 5f       	subi	r18, 0xFF	; 255
    239c:	66 ce       	rjmp	.-820    	; 0x206a <main+0x17ae>
    239e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    23a2:	8f 7d       	andi	r24, 0xDF	; 223
    23a4:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    23a8:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <test_timer>
    23ac:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    23b0:	8f 71       	andi	r24, 0x1F	; 31
    23b2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    23b6:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    23ba:	8c 77       	andi	r24, 0x7C	; 124
    23bc:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
    23c0:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    23c4:	8f 7b       	andi	r24, 0xBF	; 191
    23c6:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    23ca:	86 ce       	rjmp	.-756    	; 0x20d8 <main+0x181c>
    23cc:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    23d0:	8d 7f       	andi	r24, 0xFD	; 253
    23d2:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    23d6:	a8 ce       	rjmp	.-688    	; 0x2128 <main+0x186c>
    23d8:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    23dc:	cf ce       	rjmp	.-610    	; 0x217c <main+0x18c0>
    23de:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    23e2:	84 fd       	sbrc	r24, 4
    23e4:	d4 ce       	rjmp	.-600    	; 0x218e <main+0x18d2>
    23e6:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    23ea:	81 30       	cpi	r24, 0x01	; 1
    23ec:	09 f4       	brne	.+2      	; 0x23f0 <main+0x1b34>
    23ee:	cf ce       	rjmp	.-610    	; 0x218e <main+0x18d2>
    23f0:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    23f4:	8f 5f       	subi	r24, 0xFF	; 255
    23f6:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    23fa:	c9 ce       	rjmp	.-622    	; 0x218e <main+0x18d2>
    23fc:	10 92 1f 01 	sts	0x011F, r1	; 0x80011f <frz_temp_set>
    2400:	e9 ce       	rjmp	.-558    	; 0x21d4 <main+0x1918>
    2402:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2406:	84 fd       	sbrc	r24, 4
    2408:	ee ce       	rjmp	.-548    	; 0x21e6 <main+0x192a>
    240a:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    240e:	81 30       	cpi	r24, 0x01	; 1
    2410:	09 f4       	brne	.+2      	; 0x2414 <main+0x1b58>
    2412:	e9 ce       	rjmp	.-558    	; 0x21e6 <main+0x192a>
    2414:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2418:	8f 5f       	subi	r24, 0xFF	; 255
    241a:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    241e:	e3 ce       	rjmp	.-570    	; 0x21e6 <main+0x192a>
    2420:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    2424:	18 cf       	rjmp	.-464    	; 0x2256 <main+0x199a>
    2426:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
    242a:	83 30       	cpi	r24, 0x03	; 3
    242c:	09 f4       	brne	.+2      	; 0x2430 <main+0x1b74>
    242e:	42 c0       	rjmp	.+132    	; 0x24b4 <main+0x1bf8>
    2430:	40 f4       	brcc	.+16     	; 0x2442 <main+0x1b86>
    2432:	81 30       	cpi	r24, 0x01	; 1
    2434:	21 f1       	breq	.+72     	; 0x247e <main+0x1bc2>
    2436:	82 30       	cpi	r24, 0x02	; 2
    2438:	d9 f1       	breq	.+118    	; 0x24b0 <main+0x1bf4>
    243a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    243e:	8e 7f       	andi	r24, 0xFE	; 254
    2440:	32 c0       	rjmp	.+100    	; 0x24a6 <main+0x1bea>
    2442:	84 30       	cpi	r24, 0x04	; 4
    2444:	09 f4       	brne	.+2      	; 0x2448 <main+0x1b8c>
    2446:	46 c0       	rjmp	.+140    	; 0x24d4 <main+0x1c18>
    2448:	85 30       	cpi	r24, 0x05	; 5
    244a:	b9 f7       	brne	.-18     	; 0x243a <main+0x1b7e>
    244c:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2450:	8a 32       	cpi	r24, 0x2A	; 42
    2452:	68 f4       	brcc	.+26     	; 0x246e <main+0x1bb2>
    2454:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2458:	88 30       	cpi	r24, 0x08	; 8
    245a:	08 f0       	brcs	.+2      	; 0x245e <main+0x1ba2>
    245c:	47 c0       	rjmp	.+142    	; 0x24ec <main+0x1c30>
    245e:	e0 91 8d 00 	lds	r30, 0x008D	; 0x80008d <proto_cnt_b>
    2462:	f0 e0       	ldi	r31, 0x00	; 0
    2464:	e0 59       	subi	r30, 0x90	; 144
    2466:	ff 4f       	sbci	r31, 0xFF	; 255
    2468:	80 81       	ld	r24, Z
    246a:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    246e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2472:	80 fd       	sbrc	r24, 0
    2474:	3d c0       	rjmp	.+122    	; 0x24f0 <main+0x1c34>
    2476:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    247a:	8b 78       	andi	r24, 0x8B	; 139
    247c:	32 cf       	rjmp	.-412    	; 0x22e2 <main+0x1a26>
    247e:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2482:	86 30       	cpi	r24, 0x06	; 6
    2484:	08 f0       	brcs	.+2      	; 0x2488 <main+0x1bcc>
    2486:	2a cf       	rjmp	.-428    	; 0x22dc <main+0x1a20>
    2488:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
    248c:	80 31       	cpi	r24, 0x10	; 16
    248e:	70 f4       	brcc	.+28     	; 0x24ac <main+0x1bf0>
    2490:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
    2494:	f0 e0       	ldi	r31, 0x00	; 0
    2496:	e8 58       	subi	r30, 0x88	; 136
    2498:	ff 4f       	sbci	r31, 0xFF	; 255
    249a:	80 81       	ld	r24, Z
    249c:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    24a0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    24a4:	80 64       	ori	r24, 0x40	; 64
    24a6:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    24aa:	e1 cf       	rjmp	.-62     	; 0x246e <main+0x1bb2>
    24ac:	80 e0       	ldi	r24, 0x00	; 0
    24ae:	f6 cf       	rjmp	.-20     	; 0x249c <main+0x1be0>
    24b0:	8a ea       	ldi	r24, 0xAA	; 170
    24b2:	f4 cf       	rjmp	.-24     	; 0x249c <main+0x1be0>
    24b4:	80 91 78 00 	lds	r24, 0x0078	; 0x800078 <proto_buf>
    24b8:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    24bc:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    24c0:	80 95       	com	r24
    24c2:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    24c6:	81 e0       	ldi	r24, 0x01	; 1
    24c8:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
    24cc:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    24d0:	80 65       	ori	r24, 0x50	; 80
    24d2:	e9 cf       	rjmp	.-46     	; 0x24a6 <main+0x1bea>
    24d4:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
    24d8:	8f 77       	andi	r24, 0x7F	; 127
    24da:	80 93 88 00 	sts	0x0088, r24	; 0x800088 <proto_tick_snap>
    24de:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    24e2:	88 23       	and	r24, r24
    24e4:	b9 f3       	breq	.-18     	; 0x24d4 <main+0x1c18>
    24e6:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    24ea:	d8 cf       	rjmp	.-80     	; 0x249c <main+0x1be0>
    24ec:	80 e0       	ldi	r24, 0x00	; 0
    24ee:	bd cf       	rjmp	.-134    	; 0x246a <main+0x1bae>
    24f0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    24f4:	80 73       	andi	r24, 0x30	; 48
    24f6:	51 f4       	brne	.+20     	; 0x250c <main+0x1c50>
    24f8:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    24fc:	84 60       	ori	r24, 0x04	; 4
    24fe:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2502:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2506:	80 95       	com	r24
    2508:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    250c:	55 9a       	sbi	0x0a, 5	; 10
    250e:	eb ce       	rjmp	.-554    	; 0x22e6 <main+0x1a2a>
    2510:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2514:	81 60       	ori	r24, 0x01	; 1
    2516:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    251a:	8e e1       	ldi	r24, 0x1E	; 30
    251c:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    2520:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
    2524:	81 e0       	ldi	r24, 0x01	; 1
    2526:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    252a:	6a ea       	ldi	r22, 0xAA	; 170
    252c:	8a ea       	ldi	r24, 0xAA	; 170
    252e:	0e 94 18 01 	call	0x230	; 0x230 <eeprom_write>
    2532:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2536:	80 fd       	sbrc	r24, 0
    2538:	02 c0       	rjmp	.+4      	; 0x253e <main+0x1c82>
    253a:	0c 94 20 05 	jmp	0xa40	; 0xa40 <main+0x184>
    253e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2542:	8f 7b       	andi	r24, 0xBF	; 191
    2544:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2548:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    254c:	82 30       	cpi	r24, 0x02	; 2
    254e:	09 f4       	brne	.+2      	; 0x2552 <main+0x1c96>
    2550:	3f c0       	rjmp	.+126    	; 0x25d0 <main+0x1d14>
    2552:	30 f5       	brcc	.+76     	; 0x25a0 <main+0x1ce4>
    2554:	30 e0       	ldi	r19, 0x00	; 0
    2556:	20 e0       	ldi	r18, 0x00	; 0
    2558:	81 30       	cpi	r24, 0x01	; 1
    255a:	11 f0       	breq	.+4      	; 0x2560 <main+0x1ca4>
    255c:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    2560:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2564:	86 95       	lsr	r24
    2566:	81 70       	andi	r24, 0x01	; 1
    2568:	81 95       	neg	r24
    256a:	f9 01       	movw	r30, r18
    256c:	ec 5f       	subi	r30, 0xFC	; 252
    256e:	fe 4f       	sbci	r31, 0xFE	; 254
    2570:	80 83       	st	Z, r24
    2572:	2f 5f       	subi	r18, 0xFF	; 255
    2574:	3f 4f       	sbci	r19, 0xFF	; 255
    2576:	28 30       	cpi	r18, 0x08	; 8
    2578:	31 05       	cpc	r19, r1
    257a:	91 f7       	brne	.-28     	; 0x2560 <main+0x1ca4>
    257c:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    2580:	84 ff       	sbrs	r24, 4
    2582:	02 c0       	rjmp	.+4      	; 0x2588 <main+0x1ccc>
    2584:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    2588:	40 e0       	ldi	r20, 0x00	; 0
    258a:	60 e0       	ldi	r22, 0x00	; 0
    258c:	8f ef       	ldi	r24, 0xFF	; 255
    258e:	0e 94 21 01 	call	0x242	; 0x242 <buzzer_beep>
    2592:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    2596:	80 61       	ori	r24, 0x10	; 16
    2598:	80 93 a1 00 	sts	0x00A1, r24	; 0x8000a1 <test_init_flags>
    259c:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    25a0:	83 30       	cpi	r24, 0x03	; 3
    25a2:	89 f1       	breq	.+98     	; 0x2606 <main+0x1d4a>
    25a4:	84 30       	cpi	r24, 0x04	; 4
    25a6:	11 f0       	breq	.+4      	; 0x25ac <main+0x1cf0>
    25a8:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    25ac:	8f ef       	ldi	r24, 0xFF	; 255
    25ae:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    25b2:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    25b6:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    25ba:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    25be:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    25c2:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    25c6:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    25ca:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    25ce:	17 c0       	rjmp	.+46     	; 0x25fe <main+0x1d42>
    25d0:	8f ef       	ldi	r24, 0xFF	; 255
    25d2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    25d6:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    25da:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    25de:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    25e2:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    25e6:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    25ea:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    25ee:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    25f2:	87 ef       	ldi	r24, 0xF7	; 247
    25f4:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    25f8:	8b ef       	ldi	r24, 0xFB	; 251
    25fa:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    25fe:	0e 94 92 01 	call	0x324	; 0x324 <check_door_switches>
    2602:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    2606:	0e 94 92 01 	call	0x324	; 0x324 <check_door_switches>
    260a:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    260e:	85 30       	cpi	r24, 0x05	; 5
    2610:	09 f4       	brne	.+2      	; 0x2614 <main+0x1d58>
    2612:	4b c0       	rjmp	.+150    	; 0x26aa <main+0x1dee>
    2614:	08 f0       	brcs	.+2      	; 0x2618 <main+0x1d5c>
    2616:	41 c0       	rjmp	.+130    	; 0x269a <main+0x1dde>
    2618:	83 30       	cpi	r24, 0x03	; 3
    261a:	09 f4       	brne	.+2      	; 0x261e <main+0x1d62>
    261c:	4b c0       	rjmp	.+150    	; 0x26b4 <main+0x1df8>
    261e:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <adc_temp_val>
    2622:	8e 31       	cpi	r24, 0x1E	; 30
    2624:	08 f0       	brcs	.+2      	; 0x2628 <main+0x1d6c>
    2626:	58 c0       	rjmp	.+176    	; 0x26d8 <main+0x1e1c>
    2628:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg+0x2>
    262c:	98 60       	ori	r25, 0x08	; 8
    262e:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg+0x2>
    2632:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    2636:	9c 60       	ori	r25, 0x0C	; 12
    2638:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    263c:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2640:	98 60       	ori	r25, 0x08	; 8
    2642:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    2646:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    264a:	98 60       	ori	r25, 0x08	; 8
    264c:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    2650:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    2654:	80 ff       	sbrs	r24, 0
    2656:	34 c0       	rjmp	.+104    	; 0x26c0 <main+0x1e04>
    2658:	98 60       	ori	r25, 0x08	; 8
    265a:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    265e:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    2662:	81 ff       	sbrs	r24, 1
    2664:	2f c0       	rjmp	.+94     	; 0x26c4 <main+0x1e08>
    2666:	98 60       	ori	r25, 0x08	; 8
    2668:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    266c:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2670:	82 ff       	sbrs	r24, 2
    2672:	2a c0       	rjmp	.+84     	; 0x26c8 <main+0x1e0c>
    2674:	94 60       	ori	r25, 0x04	; 4
    2676:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    267a:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    267e:	83 ff       	sbrs	r24, 3
    2680:	25 c0       	rjmp	.+74     	; 0x26cc <main+0x1e10>
    2682:	98 60       	ori	r25, 0x08	; 8
    2684:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    2688:	84 ff       	sbrs	r24, 4
    268a:	22 c0       	rjmp	.+68     	; 0x26d0 <main+0x1e14>
    268c:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2690:	88 60       	ori	r24, 0x08	; 8
    2692:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2696:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    269a:	87 30       	cpi	r24, 0x07	; 7
    269c:	71 f0       	breq	.+28     	; 0x26ba <main+0x1dfe>
    269e:	89 30       	cpi	r24, 0x09	; 9
    26a0:	09 f0       	breq	.+2      	; 0x26a4 <main+0x1de8>
    26a2:	bd cf       	rjmp	.-134    	; 0x261e <main+0x1d62>
    26a4:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <test_sensor+0x2>
    26a8:	02 c0       	rjmp	.+4      	; 0x26ae <main+0x1df2>
    26aa:	80 91 e6 00 	lds	r24, 0x00E6	; 0x8000e6 <test_sensor+0x1>
    26ae:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <adc_temp_val>
    26b2:	b5 cf       	rjmp	.-150    	; 0x261e <main+0x1d62>
    26b4:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <test_sensor>
    26b8:	fa cf       	rjmp	.-12     	; 0x26ae <main+0x1df2>
    26ba:	80 91 e8 00 	lds	r24, 0x00E8	; 0x8000e8 <test_sensor+0x3>
    26be:	f7 cf       	rjmp	.-18     	; 0x26ae <main+0x1df2>
    26c0:	97 7f       	andi	r25, 0xF7	; 247
    26c2:	cb cf       	rjmp	.-106    	; 0x265a <main+0x1d9e>
    26c4:	97 7f       	andi	r25, 0xF7	; 247
    26c6:	d0 cf       	rjmp	.-96     	; 0x2668 <main+0x1dac>
    26c8:	9b 7f       	andi	r25, 0xFB	; 251
    26ca:	d5 cf       	rjmp	.-86     	; 0x2676 <main+0x1dba>
    26cc:	97 7f       	andi	r25, 0xF7	; 247
    26ce:	da cf       	rjmp	.-76     	; 0x2684 <main+0x1dc8>
    26d0:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    26d4:	87 7f       	andi	r24, 0xF7	; 247
    26d6:	dd cf       	rjmp	.-70     	; 0x2692 <main+0x1dd6>
    26d8:	8e 51       	subi	r24, 0x1E	; 30
    26da:	90 91 0a 01 	lds	r25, 0x010A	; 0x80010a <disp_seg+0x6>
    26de:	98 60       	ori	r25, 0x08	; 8
    26e0:	90 93 0a 01 	sts	0x010A, r25	; 0x80010a <disp_seg+0x6>
    26e4:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    26e8:	98 60       	ori	r25, 0x08	; 8
    26ea:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    26ee:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    26f2:	94 60       	ori	r25, 0x04	; 4
    26f4:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    26f8:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    26fc:	98 60       	ori	r25, 0x08	; 8
    26fe:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    2702:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    2706:	98 60       	ori	r25, 0x08	; 8
    2708:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    270c:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    2710:	80 ff       	sbrs	r24, 0
    2712:	21 c0       	rjmp	.+66     	; 0x2756 <main+0x1e9a>
    2714:	97 7f       	andi	r25, 0xF7	; 247
    2716:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    271a:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    271e:	81 ff       	sbrs	r24, 1
    2720:	1c c0       	rjmp	.+56     	; 0x275a <main+0x1e9e>
    2722:	97 7f       	andi	r25, 0xF7	; 247
    2724:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    2728:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    272c:	82 ff       	sbrs	r24, 2
    272e:	17 c0       	rjmp	.+46     	; 0x275e <main+0x1ea2>
    2730:	9b 7f       	andi	r25, 0xFB	; 251
    2732:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    2736:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    273a:	83 ff       	sbrs	r24, 3
    273c:	12 c0       	rjmp	.+36     	; 0x2762 <main+0x1ea6>
    273e:	97 7f       	andi	r25, 0xF7	; 247
    2740:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    2744:	84 ff       	sbrs	r24, 4
    2746:	0f c0       	rjmp	.+30     	; 0x2766 <main+0x1eaa>
    2748:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    274c:	87 7f       	andi	r24, 0xF7	; 247
    274e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2752:	0c 94 1a 05 	jmp	0xa34	; 0xa34 <main+0x178>
    2756:	98 60       	ori	r25, 0x08	; 8
    2758:	de cf       	rjmp	.-68     	; 0x2716 <main+0x1e5a>
    275a:	98 60       	ori	r25, 0x08	; 8
    275c:	e3 cf       	rjmp	.-58     	; 0x2724 <main+0x1e68>
    275e:	94 60       	ori	r25, 0x04	; 4
    2760:	e8 cf       	rjmp	.-48     	; 0x2732 <main+0x1e76>
    2762:	98 60       	ori	r25, 0x08	; 8
    2764:	ed cf       	rjmp	.-38     	; 0x2740 <main+0x1e84>
    2766:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    276a:	88 60       	ori	r24, 0x08	; 8
    276c:	f0 cf       	rjmp	.-32     	; 0x274e <main+0x1e92>

0000276e <__tablejump2__>:
    276e:	ee 0f       	add	r30, r30
    2770:	ff 1f       	adc	r31, r31
    2772:	05 90       	lpm	r0, Z+
    2774:	f4 91       	lpm	r31, Z
    2776:	e0 2d       	mov	r30, r0
    2778:	09 94       	ijmp

0000277a <_exit>:
    277a:	f8 94       	cli

0000277c <__stop_program>:
    277c:	ff cf       	rjmp	.-2      	; 0x277c <__stop_program>
