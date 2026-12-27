
D:\Users\andrey\Documents\Arduino\avrdudeprog33\12\.\main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 ab 00 	jmp	0x156	; 0x156 <__ctors_end>
       4:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       8:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      10:	0c 94 20 09 	jmp	0x1240	; 0x1240 <__vector_4>
      14:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      18:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      1c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      20:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      24:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      28:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      2c:	0c 94 da 0a 	jmp	0x15b4	; 0x15b4 <__vector_11>
      30:	0c 94 49 0b 	jmp	0x1692	; 0x1692 <__vector_12>
      34:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      38:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      3c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      40:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      44:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      48:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      4c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      50:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>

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
      ec:	c2 c4       	rjmp	.+2436   	; 0xa72 <handle_button_events+0x8e>
      ee:	c5 c8       	rjmp	.-3702   	; 0xfffff27a <__eeprom_end+0xff7ef27a>
      f0:	c9 ca       	rjmp	.-2670   	; 0xfffff684 <__eeprom_end+0xff7ef684>
      f2:	ff 01       	movw	r30, r30
      f4:	02 04       	cpc	r0, r2
      f6:	08 10       	cpse	r0, r8
      f8:	20 40       	sbci	r18, 0x00	; 0
      fa:	80 2a       	or	r8, r16
      fc:	02 01       	movw	r0, r4
      fe:	0f 00       	.word	0x000f	; ????
     100:	00 d1       	rcall	.+512    	; 0x302 <btn_key_event+0x128>
     102:	00 c3       	rjmp	.+1536   	; 0x704 <__stack+0x2a5>
     104:	00 c7       	rjmp	.+3584   	; 0xf06 <handle_button_events+0x522>
     106:	00 c8       	rjmp	.-4096   	; 0xfffff108 <__eeprom_end+0xff7ef108>
     108:	00 c6       	rjmp	.+3072   	; 0xd0a <handle_button_events+0x326>
     10a:	00 c5       	rjmp	.+2560   	; 0xb0c <handle_button_events+0x128>
     10c:	00 c2       	rjmp	.+1024   	; 0x50e <__stack+0xaf>
     10e:	00 d1       	rcall	.+512    	; 0x310 <btn_key_event+0x136>
     110:	01 d2       	rcall	.+1026   	; 0x514 <__stack+0xb5>
     112:	01 d3       	rcall	.+1538   	; 0x716 <__stack+0x2b7>
     114:	01 d4       	rcall	.+2050   	; 0x918 <__stack+0x4b9>
     116:	01 d5       	rcall	.+2562   	; 0xb1a <handle_button_events+0x136>
     118:	01 d6       	rcall	.+3074   	; 0xd1c <handle_button_events+0x338>
     11a:	01 bc       	out	0x21, r0	; 33
     11c:	00 20       	and	r0, r0
     11e:	02 df       	rcall	.-508    	; 0xffffff24 <__eeprom_end+0xff7eff24>
     120:	00 db       	rcall	.-2560   	; 0xfffff722 <__eeprom_end+0xff7ef722>
     122:	01 bc       	out	0x21, r0	; 33
     124:	01 e3       	ldi	r16, 0x31	; 49
     126:	01 d6       	rcall	.+3074   	; 0xd2a <handle_button_events+0x346>
     128:	00 e7       	ldi	r16, 0x70	; 112
     12a:	01 cd       	rjmp	.-1534   	; 0xfffffb2e <__eeprom_end+0xff7efb2e>
     12c:	00 e4       	ldi	r16, 0x40	; 64
     12e:	01 be       	out	0x31, r0	; 49
     130:	00 f1       	brcs	.+64     	; 0x172 <__do_copy_data+0x10>
     132:	01 c6       	rjmp	.+3074   	; 0xd36 <handle_button_events+0x352>
     134:	01 da       	rcall	.-3070   	; 0xfffff538 <__eeprom_end+0xff7ef538>
     136:	01 dc       	rcall	.-2046   	; 0xfffff93a <__eeprom_end+0xff7ef93a>
     138:	01 d9       	rcall	.-3582   	; 0xfffff33c <__eeprom_end+0xff7ef33c>
     13a:	01 ed       	ldi	r16, 0xD1	; 209
     13c:	01 e8       	ldi	r16, 0x81	; 129
     13e:	01 e9       	ldi	r16, 0x91	; 145
     140:	01 ea       	ldi	r16, 0xA1	; 161
     142:	01 ec       	ldi	r16, 0xC1	; 193
     144:	01 d0       	rcall	.+2      	; 0x148 <__trampolines_end+0xf4>
     146:	01 d4       	rcall	.+2050   	; 0x94a <__stack+0x4eb>
     148:	00 d5       	rcall	.+2560   	; 0xb4a <handle_button_events+0x166>
     14a:	00 bd       	out	0x20, r16	; 32
     14c:	00 df       	rcall	.-512    	; 0xffffff4e <__eeprom_end+0xff7eff4e>
     14e:	01 e1       	ldi	r16, 0x11	; 17
     150:	01 dd       	rcall	.-1534   	; 0xfffffb54 <__eeprom_end+0xff7efb54>
     152:	01 29       	or	r16, r1
     154:	02 00       	.word	0x0002	; ????

00000156 <__ctors_end>:
     156:	11 24       	eor	r1, r1
     158:	1f be       	out	0x3f, r1	; 63
     15a:	cf e5       	ldi	r28, 0x5F	; 95
     15c:	d4 e0       	ldi	r29, 0x04	; 4
     15e:	de bf       	out	0x3e, r29	; 62
     160:	cd bf       	out	0x3d, r28	; 61

00000162 <__do_copy_data>:
     162:	10 e0       	ldi	r17, 0x00	; 0
     164:	a0 e6       	ldi	r26, 0x60	; 96
     166:	b0 e0       	ldi	r27, 0x00	; 0
     168:	ee e4       	ldi	r30, 0x4E	; 78
     16a:	f3 e3       	ldi	r31, 0x33	; 51
     16c:	02 c0       	rjmp	.+4      	; 0x172 <__do_copy_data+0x10>
     16e:	05 90       	lpm	r0, Z+
     170:	0d 92       	st	X+, r0
     172:	a6 38       	cpi	r26, 0x86	; 134
     174:	b1 07       	cpc	r27, r17
     176:	d9 f7       	brne	.-10     	; 0x16e <__do_copy_data+0xc>

00000178 <__do_clear_bss>:
     178:	21 e0       	ldi	r18, 0x01	; 1
     17a:	a6 e8       	ldi	r26, 0x86	; 134
     17c:	b0 e0       	ldi	r27, 0x00	; 0
     17e:	01 c0       	rjmp	.+2      	; 0x182 <.do_clear_bss_start>

00000180 <.do_clear_bss_loop>:
     180:	1d 92       	st	X+, r1

00000182 <.do_clear_bss_start>:
     182:	a4 36       	cpi	r26, 0x64	; 100
     184:	b2 07       	cpc	r27, r18
     186:	e1 f7       	brne	.-8      	; 0x180 <.do_clear_bss_loop>
     188:	0e 94 8f 0b 	call	0x171e	; 0x171e <main>
     18c:	0c 94 a5 19 	jmp	0x334a	; 0x334a <_exit>

00000190 <__bad_interrupt>:
     190:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

00000194 <eeprom_read>:
     194:	e1 99       	sbic	0x1c, 1	; 28
     196:	fe cf       	rjmp	.-4      	; 0x194 <eeprom_read>
     198:	90 e0       	ldi	r25, 0x00	; 0
     19a:	9f bb       	out	0x1f, r25	; 31
     19c:	8e bb       	out	0x1e, r24	; 30
     19e:	e0 9a       	sbi	0x1c, 0	; 28
     1a0:	8d b3       	in	r24, 0x1d	; 29
     1a2:	08 95       	ret

000001a4 <eeprom_write>:
     1a4:	e1 99       	sbic	0x1c, 1	; 28
     1a6:	fe cf       	rjmp	.-4      	; 0x1a4 <eeprom_write>
     1a8:	90 e0       	ldi	r25, 0x00	; 0
     1aa:	9f bb       	out	0x1f, r25	; 31
     1ac:	8e bb       	out	0x1e, r24	; 30
     1ae:	6d bb       	out	0x1d, r22	; 29
     1b0:	8f b7       	in	r24, 0x3f	; 63
     1b2:	f8 94       	cli
     1b4:	e2 9a       	sbi	0x1c, 2	; 28
     1b6:	e1 9a       	sbi	0x1c, 1	; 28
     1b8:	8f bf       	out	0x3f, r24	; 63
     1ba:	08 95       	ret

000001bc <buzzer_beep>:
     1bc:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <beep_on_cnt>
     1c0:	60 93 ab 00 	sts	0x00AB, r22	; 0x8000ab <beep_off_cnt>
     1c4:	80 93 aa 00 	sts	0x00AA, r24	; 0x8000aa <beep_on_saved>
     1c8:	60 93 a9 00 	sts	0x00A9, r22	; 0x8000a9 <beep_off_saved>
     1cc:	40 93 a8 00 	sts	0x00A8, r20	; 0x8000a8 <beep_repeats>
     1d0:	8a e6       	ldi	r24, 0x6A	; 106
     1d2:	83 bf       	out	0x33, r24	; 51
     1d4:	8f eb       	ldi	r24, 0xBF	; 191
     1d6:	8c bf       	out	0x3c, r24	; 60
     1d8:	08 95       	ret

000001da <btn_key_event>:
     1da:	0f 93       	push	r16
     1dc:	1f 93       	push	r17
     1de:	cf 93       	push	r28
     1e0:	c8 2f       	mov	r28, r24
     1e2:	08 2f       	mov	r16, r24
     1e4:	10 e0       	ldi	r17, 0x00	; 0
     1e6:	81 30       	cpi	r24, 0x01	; 1
     1e8:	71 f0       	breq	.+28     	; 0x206 <btn_key_event+0x2c>
     1ea:	38 f0       	brcs	.+14     	; 0x1fa <btn_key_event+0x20>
     1ec:	82 30       	cpi	r24, 0x02	; 2
     1ee:	09 f4       	brne	.+2      	; 0x1f2 <btn_key_event+0x18>
     1f0:	5a c0       	rjmp	.+180    	; 0x2a6 <btn_key_event+0xcc>
     1f2:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     1f6:	8f 7b       	andi	r24, 0xBF	; 191
     1f8:	03 c0       	rjmp	.+6      	; 0x200 <btn_key_event+0x26>
     1fa:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     1fe:	8f 77       	andi	r24, 0x7F	; 127
     200:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     204:	05 c0       	rjmp	.+10     	; 0x210 <btn_key_event+0x36>
     206:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     20a:	8d 7f       	andi	r24, 0xFD	; 253
     20c:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     210:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     214:	82 fd       	sbrc	r24, 2
     216:	4b c0       	rjmp	.+150    	; 0x2ae <btn_key_event+0xd4>
     218:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     21c:	83 fd       	sbrc	r24, 3
     21e:	47 c0       	rjmp	.+142    	; 0x2ae <btn_key_event+0xd4>
     220:	f8 01       	movw	r30, r16
     222:	ee 0f       	add	r30, r30
     224:	ff 1f       	adc	r31, r31
     226:	ee 0f       	add	r30, r30
     228:	ff 1f       	adc	r31, r31
     22a:	e4 5b       	subi	r30, 0xB4	; 180
     22c:	fe 4f       	sbci	r31, 0xFE	; 254
     22e:	80 81       	ld	r24, Z
     230:	91 81       	ldd	r25, Z+1	; 0x01
     232:	a2 81       	ldd	r26, Z+2	; 0x02
     234:	b3 81       	ldd	r27, Z+3	; 0x03
     236:	40 97       	sbiw	r24, 0x10	; 16
     238:	a1 05       	cpc	r26, r1
     23a:	b1 05       	cpc	r27, r1
     23c:	c0 f1       	brcs	.+112    	; 0x2ae <btn_key_event+0xd4>
     23e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     242:	86 95       	lsr	r24
     244:	81 70       	andi	r24, 0x01	; 1
     246:	91 e0       	ldi	r25, 0x01	; 1
     248:	89 27       	eor	r24, r25
     24a:	80 ff       	sbrs	r24, 0
     24c:	67 c0       	rjmp	.+206    	; 0x31c <btn_key_event+0x142>
     24e:	c2 30       	cpi	r28, 0x02	; 2
     250:	80 f5       	brcc	.+96     	; 0x2b2 <btn_key_event+0xd8>
     252:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     256:	80 fd       	sbrc	r24, 0
     258:	61 c0       	rjmp	.+194    	; 0x31c <btn_key_event+0x142>
     25a:	ef ef       	ldi	r30, 0xFF	; 255
     25c:	c0 ff       	sbrs	r28, 0
     25e:	e1 e0       	ldi	r30, 0x01	; 1
     260:	ec 0f       	add	r30, r28
     262:	84 e0       	ldi	r24, 0x04	; 4
     264:	e8 9f       	mul	r30, r24
     266:	f0 01       	movw	r30, r0
     268:	11 24       	eor	r1, r1
     26a:	e4 5b       	subi	r30, 0xB4	; 180
     26c:	fe 4f       	sbci	r31, 0xFE	; 254
     26e:	80 81       	ld	r24, Z
     270:	91 81       	ldd	r25, Z+1	; 0x01
     272:	a2 81       	ldd	r26, Z+2	; 0x02
     274:	b3 81       	ldd	r27, Z+3	; 0x03
     276:	89 2b       	or	r24, r25
     278:	8a 2b       	or	r24, r26
     27a:	8b 2b       	or	r24, r27
     27c:	09 f0       	breq	.+2      	; 0x280 <btn_key_event+0xa6>
     27e:	4e c0       	rjmp	.+156    	; 0x31c <btn_key_event+0x142>
     280:	40 e0       	ldi	r20, 0x00	; 0
     282:	60 e0       	ldi	r22, 0x00	; 0
     284:	8f e0       	ldi	r24, 0x0F	; 15
     286:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     28a:	c1 30       	cpi	r28, 0x01	; 1
     28c:	59 f1       	breq	.+86     	; 0x2e4 <btn_key_event+0x10a>
     28e:	00 f1       	brcs	.+64     	; 0x2d0 <btn_key_event+0xf6>
     290:	c2 30       	cpi	r28, 0x02	; 2
     292:	09 f4       	brne	.+2      	; 0x296 <btn_key_event+0xbc>
     294:	5c c0       	rjmp	.+184    	; 0x34e <btn_key_event+0x174>
     296:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     29a:	86 fd       	sbrc	r24, 6
     29c:	31 c0       	rjmp	.+98     	; 0x300 <btn_key_event+0x126>
     29e:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     2a2:	82 64       	ori	r24, 0x42	; 66
     2a4:	1c c0       	rjmp	.+56     	; 0x2de <btn_key_event+0x104>
     2a6:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     2aa:	8e 7f       	andi	r24, 0xFE	; 254
     2ac:	af cf       	rjmp	.-162    	; 0x20c <btn_key_event+0x32>
     2ae:	80 e0       	ldi	r24, 0x00	; 0
     2b0:	cc cf       	rjmp	.-104    	; 0x24a <btn_key_event+0x70>
     2b2:	c3 30       	cpi	r28, 0x03	; 3
     2b4:	91 f6       	brne	.-92     	; 0x25a <btn_key_event+0x80>
     2b6:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     2ba:	85 ff       	sbrs	r24, 5
     2bc:	ce cf       	rjmp	.-100    	; 0x25a <btn_key_event+0x80>
     2be:	10 92 58 01 	sts	0x0158, r1	; 0x800158 <btn_hold_cnt+0xc>
     2c2:	10 92 59 01 	sts	0x0159, r1	; 0x800159 <btn_hold_cnt+0xd>
     2c6:	10 92 5a 01 	sts	0x015A, r1	; 0x80015a <btn_hold_cnt+0xe>
     2ca:	10 92 5b 01 	sts	0x015B, r1	; 0x80015b <btn_hold_cnt+0xf>
     2ce:	36 c0       	rjmp	.+108    	; 0x33c <btn_key_event+0x162>
     2d0:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     2d4:	86 fd       	sbrc	r24, 6
     2d6:	14 c0       	rjmp	.+40     	; 0x300 <btn_key_event+0x126>
     2d8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     2dc:	84 68       	ori	r24, 0x84	; 132
     2de:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     2e2:	0e c0       	rjmp	.+28     	; 0x300 <btn_key_event+0x126>
     2e4:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     2e8:	86 fd       	sbrc	r24, 6
     2ea:	0a c0       	rjmp	.+20     	; 0x300 <btn_key_event+0x126>
     2ec:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     2f0:	80 61       	ori	r24, 0x10	; 16
     2f2:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     2f6:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     2fa:	82 60       	ori	r24, 0x02	; 2
     2fc:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     300:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     304:	86 ff       	sbrs	r24, 6
     306:	0a c0       	rjmp	.+20     	; 0x31c <btn_key_event+0x142>
     308:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     30c:	80 64       	ori	r24, 0x40	; 64
     30e:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     312:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     316:	8f 7b       	andi	r24, 0xBF	; 191
     318:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     31c:	00 0f       	add	r16, r16
     31e:	11 1f       	adc	r17, r17
     320:	00 0f       	add	r16, r16
     322:	11 1f       	adc	r17, r17
     324:	f8 01       	movw	r30, r16
     326:	e4 5b       	subi	r30, 0xB4	; 180
     328:	fe 4f       	sbci	r31, 0xFE	; 254
     32a:	10 82       	st	Z, r1
     32c:	11 82       	std	Z+1, r1	; 0x01
     32e:	12 82       	std	Z+2, r1	; 0x02
     330:	13 82       	std	Z+3, r1	; 0x03
     332:	c1 30       	cpi	r28, 0x01	; 1
     334:	11 f1       	breq	.+68     	; 0x37a <btn_key_event+0x1a0>
     336:	c0 f0       	brcs	.+48     	; 0x368 <btn_key_event+0x18e>
     338:	c2 30       	cpi	r28, 0x02	; 2
     33a:	29 f1       	breq	.+74     	; 0x386 <btn_key_event+0x1ac>
     33c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     340:	8f 7e       	andi	r24, 0xEF	; 239
     342:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     346:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     34a:	8f 7d       	andi	r24, 0xDF	; 223
     34c:	19 c0       	rjmp	.+50     	; 0x380 <btn_key_event+0x1a6>
     34e:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     352:	86 fd       	sbrc	r24, 6
     354:	d5 cf       	rjmp	.-86     	; 0x300 <btn_key_event+0x126>
     356:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     35a:	88 60       	ori	r24, 0x08	; 8
     35c:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     360:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     364:	81 60       	ori	r24, 0x01	; 1
     366:	ca cf       	rjmp	.-108    	; 0x2fc <btn_key_event+0x122>
     368:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     36c:	8e 7f       	andi	r24, 0xFE	; 254
     36e:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     372:	cf 91       	pop	r28
     374:	1f 91       	pop	r17
     376:	0f 91       	pop	r16
     378:	08 95       	ret
     37a:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     37e:	8f 77       	andi	r24, 0x7F	; 127
     380:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     384:	f6 cf       	rjmp	.-20     	; 0x372 <btn_key_event+0x198>
     386:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     38a:	8f 7e       	andi	r24, 0xEF	; 239
     38c:	f9 cf       	rjmp	.-14     	; 0x380 <btn_key_event+0x1a6>

0000038e <update_timers_1sec>:
     38e:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     392:	8f 5f       	subi	r24, 0xFF	; 255
     394:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <sec_cnt>
     398:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     39c:	88 23       	and	r24, r24
     39e:	29 f0       	breq	.+10     	; 0x3aa <update_timers_1sec+0x1c>
     3a0:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     3a4:	81 50       	subi	r24, 0x01	; 1
     3a6:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
     3aa:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     3ae:	81 11       	cpse	r24, r1
     3b0:	ec c1       	rjmp	.+984    	; 0x78a <__stack+0x32b>
     3b2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3b6:	81 72       	andi	r24, 0x21	; 33
     3b8:	19 f0       	breq	.+6      	; 0x3c0 <update_timers_1sec+0x32>
     3ba:	82 e0       	ldi	r24, 0x02	; 2
     3bc:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <defrost_tmr4>
     3c0:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     3c4:	81 11       	cpse	r24, r1
     3c6:	e5 c1       	rjmp	.+970    	; 0x792 <__stack+0x333>
     3c8:	81 e0       	ldi	r24, 0x01	; 1
     3ca:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <buzzer_timer>
     3ce:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     3d2:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     3d6:	89 2b       	or	r24, r25
     3d8:	49 f0       	breq	.+18     	; 0x3ec <update_timers_1sec+0x5e>
     3da:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     3de:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     3e2:	01 97       	sbiw	r24, 0x01	; 1
     3e4:	90 93 e8 00 	sts	0x00E8, r25	; 0x8000e8 <timer_16_a+0x1>
     3e8:	80 93 e7 00 	sts	0x00E7, r24	; 0x8000e7 <timer_16_a>
     3ec:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     3f0:	80 ff       	sbrs	r24, 0
     3f2:	d3 c1       	rjmp	.+934    	; 0x79a <__stack+0x33b>
     3f4:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     3f8:	8f 3f       	cpi	r24, 0xFF	; 255
     3fa:	09 f4       	brne	.+2      	; 0x3fe <update_timers_1sec+0x70>
     3fc:	ce c1       	rjmp	.+924    	; 0x79a <__stack+0x33b>
     3fe:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     402:	8f 5f       	subi	r24, 0xFF	; 255
     404:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <btn1_hold_timer>
     408:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     40c:	81 ff       	sbrs	r24, 1
     40e:	c8 c1       	rjmp	.+912    	; 0x7a0 <__stack+0x341>
     410:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     414:	8f 3f       	cpi	r24, 0xFF	; 255
     416:	09 f4       	brne	.+2      	; 0x41a <__LOCK_REGION_LENGTH__+0x1a>
     418:	c3 c1       	rjmp	.+902    	; 0x7a0 <__stack+0x341>
     41a:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     41e:	8f 5f       	subi	r24, 0xFF	; 255
     420:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <btn2_hold_timer>
     424:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     428:	88 23       	and	r24, r24
     42a:	29 f0       	breq	.+10     	; 0x436 <__LOCK_REGION_LENGTH__+0x36>
     42c:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     430:	81 50       	subi	r24, 0x01	; 1
     432:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <defrost_lock_cnt>
     436:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     43a:	8f 3f       	cpi	r24, 0xFF	; 255
     43c:	29 f0       	breq	.+10     	; 0x448 <__LOCK_REGION_LENGTH__+0x48>
     43e:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     442:	8f 5f       	subi	r24, 0xFF	; 255
     444:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <test_hold_cnt>
     448:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     44c:	80 ff       	sbrs	r24, 0
     44e:	05 c0       	rjmp	.+10     	; 0x45a <__LOCK_REGION_LENGTH__+0x5a>
     450:	80 91 b9 00 	lds	r24, 0x00B9	; 0x8000b9 <test_elapsed>
     454:	8f 5f       	subi	r24, 0xFF	; 255
     456:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <test_elapsed>
     45a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     45e:	86 70       	andi	r24, 0x06	; 6
     460:	82 30       	cpi	r24, 0x02	; 2
     462:	39 f4       	brne	.+14     	; 0x472 <__stack+0x13>
     464:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     468:	84 60       	ori	r24, 0x04	; 4
     46a:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     46e:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     472:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     476:	82 fd       	sbrc	r24, 2
     478:	1d c0       	rjmp	.+58     	; 0x4b4 <__stack+0x55>
     47a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     47e:	80 ff       	sbrs	r24, 0
     480:	19 c0       	rjmp	.+50     	; 0x4b4 <__stack+0x55>
     482:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     486:	82 fd       	sbrc	r24, 2
     488:	15 c0       	rjmp	.+42     	; 0x4b4 <__stack+0x55>
     48a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     48e:	82 fd       	sbrc	r24, 2
     490:	11 c0       	rjmp	.+34     	; 0x4b4 <__stack+0x55>
     492:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     496:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     49a:	07 97       	sbiw	r24, 0x07	; 7
     49c:	58 f0       	brcs	.+22     	; 0x4b4 <__stack+0x55>
     49e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     4a2:	84 60       	ori	r24, 0x04	; 4
     4a4:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     4a8:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     4ac:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
     4b0:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
     4b4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     4b8:	82 fd       	sbrc	r24, 2
     4ba:	75 c1       	rjmp	.+746    	; 0x7a6 <__stack+0x347>
     4bc:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     4c0:	80 ff       	sbrs	r24, 0
     4c2:	71 c1       	rjmp	.+738    	; 0x7a6 <__stack+0x347>
     4c4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     4c8:	82 fd       	sbrc	r24, 2
     4ca:	6d c1       	rjmp	.+730    	; 0x7a6 <__stack+0x347>
     4cc:	82 e3       	ldi	r24, 0x32	; 50
     4ce:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     4d2:	84 e0       	ldi	r24, 0x04	; 4
     4d4:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     4d8:	88 e0       	ldi	r24, 0x08	; 8
     4da:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
     4de:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     4e2:	82 ff       	sbrs	r24, 2
     4e4:	10 c0       	rjmp	.+32     	; 0x506 <__stack+0xa7>
     4e6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     4ea:	80 ff       	sbrs	r24, 0
     4ec:	0c c0       	rjmp	.+24     	; 0x506 <__stack+0xa7>
     4ee:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     4f2:	89 31       	cpi	r24, 0x19	; 25
     4f4:	40 f0       	brcs	.+16     	; 0x506 <__stack+0xa7>
     4f6:	82 e0       	ldi	r24, 0x02	; 2
     4f8:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flag_2>
     4fc:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     500:	88 60       	ori	r24, 0x08	; 8
     502:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     506:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     50a:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     50e:	89 2b       	or	r24, r25
     510:	69 f0       	breq	.+26     	; 0x52c <__stack+0xcd>
     512:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     516:	80 ff       	sbrs	r24, 0
     518:	09 c0       	rjmp	.+18     	; 0x52c <__stack+0xcd>
     51a:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     51e:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     522:	01 97       	sbiw	r24, 0x01	; 1
     524:	90 93 e4 00 	sts	0x00E4, r25	; 0x8000e4 <timer_16_c+0x1>
     528:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <timer_16_c>
     52c:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     530:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     534:	89 2b       	or	r24, r25
     536:	49 f0       	breq	.+18     	; 0x54a <__stack+0xeb>
     538:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     53c:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     540:	01 97       	sbiw	r24, 0x01	; 1
     542:	90 93 e2 00 	sts	0x00E2, r25	; 0x8000e2 <timer_16_d+0x1>
     546:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <timer_16_d>
     54a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     54e:	80 fd       	sbrc	r24, 0
     550:	32 c1       	rjmp	.+612    	; 0x7b6 <__stack+0x357>
     552:	8a e0       	ldi	r24, 0x0A	; 10
     554:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     558:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     55c:	81 11       	cpse	r24, r1
     55e:	2f c1       	rjmp	.+606    	; 0x7be <__stack+0x35f>
     560:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     564:	80 64       	ori	r24, 0x40	; 64
     566:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     56a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     56e:	81 fd       	sbrc	r24, 1
     570:	2a c1       	rjmp	.+596    	; 0x7c6 <__stack+0x367>
     572:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     576:	84 35       	cpi	r24, 0x54	; 84
     578:	48 f0       	brcs	.+18     	; 0x58c <__stack+0x12d>
     57a:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     57e:	90 91 da 00 	lds	r25, 0x00DA	; 0x8000da <uptime_lo>
     582:	84 55       	subi	r24, 0x54	; 84
     584:	90 36       	cpi	r25, 0x60	; 96
     586:	a0 f4       	brcc	.+40     	; 0x5b0 <__stack+0x151>
     588:	81 30       	cpi	r24, 0x01	; 1
     58a:	90 f4       	brcc	.+36     	; 0x5b0 <__stack+0x151>
     58c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     590:	82 fd       	sbrc	r24, 2
     592:	0e c0       	rjmp	.+28     	; 0x5b0 <__stack+0x151>
     594:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     598:	8f 5f       	subi	r24, 0xFF	; 255
     59a:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <uptime_lo>
     59e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     5a2:	81 11       	cpse	r24, r1
     5a4:	05 c0       	rjmp	.+10     	; 0x5b0 <__stack+0x151>
     5a6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     5aa:	8f 5f       	subi	r24, 0xFF	; 255
     5ac:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <uptime_hi>
     5b0:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     5b4:	80 ff       	sbrs	r24, 0
     5b6:	05 c0       	rjmp	.+10     	; 0x5c2 <__stack+0x163>
     5b8:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
     5bc:	80 61       	ori	r24, 0x10	; 16
     5be:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
     5c2:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
     5c6:	81 11       	cpse	r24, r1
     5c8:	0e c1       	rjmp	.+540    	; 0x7e6 <__stack+0x387>
     5ca:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     5ce:	8f 7d       	andi	r24, 0xDF	; 223
     5d0:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <flags_0202>
     5d4:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     5d8:	8e 31       	cpi	r24, 0x1E	; 30
     5da:	48 f0       	brcs	.+18     	; 0x5ee <__stack+0x18f>
     5dc:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     5e0:	80 fd       	sbrc	r24, 0
     5e2:	05 c0       	rjmp	.+10     	; 0x5ee <__stack+0x18f>
     5e4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     5e8:	82 60       	ori	r24, 0x02	; 2
     5ea:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     5ee:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     5f2:	8c 33       	cpi	r24, 0x3C	; 60
     5f4:	08 f4       	brcc	.+2      	; 0x5f8 <__stack+0x199>
     5f6:	a1 c1       	rjmp	.+834    	; 0x93a <__stack+0x4db>
     5f8:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <sec_cnt>
     5fc:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     600:	8f 5f       	subi	r24, 0xFF	; 255
     602:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <min_cnt>
     606:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     60a:	82 ff       	sbrs	r24, 2
     60c:	09 c0       	rjmp	.+18     	; 0x620 <__stack+0x1c1>
     60e:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     612:	8f 30       	cpi	r24, 0x0F	; 15
     614:	28 f4       	brcc	.+10     	; 0x620 <__stack+0x1c1>
     616:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     61a:	8f 5f       	subi	r24, 0xFF	; 255
     61c:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <start_delay_15>
     620:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     624:	83 fd       	sbrc	r24, 3
     626:	e3 c0       	rjmp	.+454    	; 0x7ee <__stack+0x38f>
     628:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     62c:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     630:	8c 33       	cpi	r24, 0x3C	; 60
     632:	08 f0       	brcs	.+2      	; 0x636 <__stack+0x1d7>
     634:	e2 c0       	rjmp	.+452    	; 0x7fa <__stack+0x39b>
     636:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     63a:	8f 5f       	subi	r24, 0xFF	; 255
     63c:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <defrost_accum_min>
     640:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     644:	88 23       	and	r24, r24
     646:	29 f0       	breq	.+10     	; 0x652 <__stack+0x1f3>
     648:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     64c:	81 50       	subi	r24, 0x01	; 1
     64e:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
     652:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     656:	88 23       	and	r24, r24
     658:	09 f4       	brne	.+2      	; 0x65c <__stack+0x1fd>
     65a:	de c0       	rjmp	.+444    	; 0x818 <__stack+0x3b9>
     65c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     660:	80 fd       	sbrc	r24, 0
     662:	da c0       	rjmp	.+436    	; 0x818 <__stack+0x3b9>
     664:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     668:	81 50       	subi	r24, 0x01	; 1
     66a:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     66e:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     672:	88 23       	and	r24, r24
     674:	49 f0       	breq	.+18     	; 0x688 <__stack+0x229>
     676:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     67a:	80 ff       	sbrs	r24, 0
     67c:	05 c0       	rjmp	.+10     	; 0x688 <__stack+0x229>
     67e:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     682:	81 50       	subi	r24, 0x01	; 1
     684:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     688:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     68c:	80 fd       	sbrc	r24, 0
     68e:	d7 c0       	rjmp	.+430    	; 0x83e <__stack+0x3df>
     690:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     694:	88 23       	and	r24, r24
     696:	29 f0       	breq	.+10     	; 0x6a2 <__stack+0x243>
     698:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     69c:	81 50       	subi	r24, 0x01	; 1
     69e:	80 93 eb 00 	sts	0x00EB, r24	; 0x8000eb <door_close_cnt4>
     6a2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     6a6:	82 fd       	sbrc	r24, 2
     6a8:	16 c0       	rjmp	.+44     	; 0x6d6 <__stack+0x277>
     6aa:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     6ae:	86 fd       	sbrc	r24, 6
     6b0:	12 c0       	rjmp	.+36     	; 0x6d6 <__stack+0x277>
     6b2:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     6b6:	88 23       	and	r24, r24
     6b8:	29 f0       	breq	.+10     	; 0x6c4 <__stack+0x265>
     6ba:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     6be:	81 50       	subi	r24, 0x01	; 1
     6c0:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <defrost_tmr1>
     6c4:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     6c8:	88 23       	and	r24, r24
     6ca:	29 f0       	breq	.+10     	; 0x6d6 <__stack+0x277>
     6cc:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     6d0:	81 50       	subi	r24, 0x01	; 1
     6d2:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <defrost_tmr3>
     6d6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     6da:	80 ff       	sbrs	r24, 0
     6dc:	bb c0       	rjmp	.+374    	; 0x854 <__stack+0x3f5>
     6de:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     6e2:	80 33       	cpi	r24, 0x30	; 48
     6e4:	08 f0       	brcs	.+2      	; 0x6e8 <__stack+0x289>
     6e6:	b6 c0       	rjmp	.+364    	; 0x854 <__stack+0x3f5>
     6e8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     6ec:	82 fd       	sbrc	r24, 2
     6ee:	b2 c0       	rjmp	.+356    	; 0x854 <__stack+0x3f5>
     6f0:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     6f4:	88 23       	and	r24, r24
     6f6:	29 f0       	breq	.+10     	; 0x702 <__stack+0x2a3>
     6f8:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     6fc:	81 50       	subi	r24, 0x01	; 1
     6fe:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <defrost_tmr2>
     702:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     706:	85 ff       	sbrs	r24, 5
     708:	a7 c0       	rjmp	.+334    	; 0x858 <__stack+0x3f9>
     70a:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
     70e:	85 38       	cpi	r24, 0x85	; 133
     710:	08 f0       	brcs	.+2      	; 0x714 <__stack+0x2b5>
     712:	a2 c0       	rjmp	.+324    	; 0x858 <__stack+0x3f9>
     714:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     718:	82 fd       	sbrc	r24, 2
     71a:	9e c0       	rjmp	.+316    	; 0x858 <__stack+0x3f9>
     71c:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     720:	88 23       	and	r24, r24
     722:	29 f0       	breq	.+10     	; 0x72e <__stack+0x2cf>
     724:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     728:	81 50       	subi	r24, 0x01	; 1
     72a:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <defrost_tmr5>
     72e:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     732:	88 23       	and	r24, r24
     734:	49 f0       	breq	.+18     	; 0x748 <__stack+0x2e9>
     736:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     73a:	89 70       	andi	r24, 0x09	; 9
     73c:	29 f0       	breq	.+10     	; 0x748 <__stack+0x2e9>
     73e:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     742:	81 50       	subi	r24, 0x01	; 1
     744:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     748:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     74c:	88 23       	and	r24, r24
     74e:	49 f0       	breq	.+18     	; 0x762 <__stack+0x303>
     750:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     754:	89 70       	andi	r24, 0x09	; 9
     756:	29 f0       	breq	.+10     	; 0x762 <__stack+0x303>
     758:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     75c:	81 50       	subi	r24, 0x01	; 1
     75e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     762:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     766:	81 30       	cpi	r24, 0x01	; 1
     768:	09 f0       	breq	.+2      	; 0x76c <__stack+0x30d>
     76a:	78 c0       	rjmp	.+240    	; 0x85c <__stack+0x3fd>
     76c:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
     770:	8a e1       	ldi	r24, 0x1A	; 26
     772:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     776:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     77a:	82 ff       	sbrs	r24, 2
     77c:	74 c0       	rjmp	.+232    	; 0x866 <__stack+0x407>
     77e:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <alarm_blink_phase>
     782:	84 e2       	ldi	r24, 0x24	; 36
     784:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     788:	6e c0       	rjmp	.+220    	; 0x866 <__stack+0x407>
     78a:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     78e:	81 50       	subi	r24, 0x01	; 1
     790:	15 ce       	rjmp	.-982    	; 0x3bc <update_timers_1sec+0x2e>
     792:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     796:	81 50       	subi	r24, 0x01	; 1
     798:	18 ce       	rjmp	.-976    	; 0x3ca <update_timers_1sec+0x3c>
     79a:	10 92 bc 00 	sts	0x00BC, r1	; 0x8000bc <btn1_hold_timer>
     79e:	34 ce       	rjmp	.-920    	; 0x408 <__LOCK_REGION_LENGTH__+0x8>
     7a0:	10 92 bb 00 	sts	0x00BB, r1	; 0x8000bb <btn2_hold_timer>
     7a4:	3f ce       	rjmp	.-898    	; 0x424 <__LOCK_REGION_LENGTH__+0x24>
     7a6:	89 e1       	ldi	r24, 0x19	; 25
     7a8:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     7ac:	83 e0       	ldi	r24, 0x03	; 3
     7ae:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     7b2:	84 e0       	ldi	r24, 0x04	; 4
     7b4:	92 ce       	rjmp	.-732    	; 0x4da <__stack+0x7b>
     7b6:	86 e0       	ldi	r24, 0x06	; 6
     7b8:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     7bc:	cd ce       	rjmp	.-614    	; 0x558 <__stack+0xf9>
     7be:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     7c2:	8f 7b       	andi	r24, 0xBF	; 191
     7c4:	d0 ce       	rjmp	.-608    	; 0x566 <__stack+0x107>
     7c6:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     7ca:	8c 33       	cpi	r24, 0x3C	; 60
     7cc:	28 f4       	brcc	.+10     	; 0x7d8 <__stack+0x379>
     7ce:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     7d2:	8f 5f       	subi	r24, 0xFF	; 255
     7d4:	80 93 f0 00 	sts	0x00F0, r24	; 0x8000f0 <door_open_timer>
     7d8:	10 92 da 00 	sts	0x00DA, r1	; 0x8000da <uptime_lo>
     7dc:	10 92 d9 00 	sts	0x00D9, r1	; 0x8000d9 <uptime_hi>
     7e0:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     7e4:	e5 ce       	rjmp	.-566    	; 0x5b0 <__stack+0x151>
     7e6:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     7ea:	81 50       	subi	r24, 0x01	; 1
     7ec:	f1 ce       	rjmp	.-542    	; 0x5d0 <__stack+0x171>
     7ee:	80 91 ce 00 	lds	r24, 0x00CE	; 0x8000ce <heating_time_cnt>
     7f2:	8f 5f       	subi	r24, 0xFF	; 255
     7f4:	80 93 ce 00 	sts	0x00CE, r24	; 0x8000ce <heating_time_cnt>
     7f8:	19 cf       	rjmp	.-462    	; 0x62c <__stack+0x1cd>
     7fa:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
     7fe:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     802:	8f 3f       	cpi	r24, 0xFF	; 255
     804:	31 f0       	breq	.+12     	; 0x812 <__stack+0x3b3>
     806:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     80a:	8f 5f       	subi	r24, 0xFF	; 255
     80c:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
     810:	17 cf       	rjmp	.-466    	; 0x640 <__stack+0x1e1>
     812:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
     816:	14 cf       	rjmp	.-472    	; 0x640 <__stack+0x1e1>
     818:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     81c:	81 11       	cpse	r24, r1
     81e:	27 cf       	rjmp	.-434    	; 0x66e <__stack+0x20f>
     820:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     824:	87 ff       	sbrs	r24, 7
     826:	23 cf       	rjmp	.-442    	; 0x66e <__stack+0x20f>
     828:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     82c:	8f 77       	andi	r24, 0x7F	; 127
     82e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     832:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     836:	80 61       	ori	r24, 0x10	; 16
     838:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
     83c:	18 cf       	rjmp	.-464    	; 0x66e <__stack+0x20f>
     83e:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     842:	88 23       	and	r24, r24
     844:	09 f4       	brne	.+2      	; 0x848 <__stack+0x3e9>
     846:	2d cf       	rjmp	.-422    	; 0x6a2 <__stack+0x243>
     848:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     84c:	81 50       	subi	r24, 0x01	; 1
     84e:	80 93 ed 00 	sts	0x00ED, r24	; 0x8000ed <door_close_cnt2>
     852:	27 cf       	rjmp	.-434    	; 0x6a2 <__stack+0x243>
     854:	8c e3       	ldi	r24, 0x3C	; 60
     856:	53 cf       	rjmp	.-346    	; 0x6fe <__stack+0x29f>
     858:	85 e0       	ldi	r24, 0x05	; 5
     85a:	67 cf       	rjmp	.-306    	; 0x72a <__stack+0x2cb>
     85c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     860:	81 30       	cpi	r24, 0x01	; 1
     862:	09 f4       	brne	.+2      	; 0x866 <__stack+0x407>
     864:	8c cf       	rjmp	.-232    	; 0x77e <__stack+0x31f>
     866:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     86a:	88 30       	cpi	r24, 0x08	; 8
     86c:	98 f1       	brcs	.+102    	; 0x8d4 <__stack+0x475>
     86e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     872:	81 fd       	sbrc	r24, 1
     874:	98 c0       	rjmp	.+304    	; 0x9a6 <__stack+0x547>
     876:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     87a:	80 fd       	sbrc	r24, 0
     87c:	94 c0       	rjmp	.+296    	; 0x9a6 <__stack+0x547>
     87e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     882:	81 fd       	sbrc	r24, 1
     884:	90 c0       	rjmp	.+288    	; 0x9a6 <__stack+0x547>
     886:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <timer_16_b>
     88a:	90 91 e6 00 	lds	r25, 0x00E6	; 0x8000e6 <timer_16_b+0x1>
     88e:	01 96       	adiw	r24, 0x01	; 1
     890:	90 93 e6 00 	sts	0x00E6, r25	; 0x8000e6 <timer_16_b+0x1>
     894:	80 93 e5 00 	sts	0x00E5, r24	; 0x8000e5 <timer_16_b>
     898:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     89c:	88 23       	and	r24, r24
     89e:	49 f0       	breq	.+18     	; 0x8b2 <__stack+0x453>
     8a0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     8a4:	81 ff       	sbrs	r24, 1
     8a6:	05 c0       	rjmp	.+10     	; 0x8b2 <__stack+0x453>
     8a8:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     8ac:	81 50       	subi	r24, 0x01	; 1
     8ae:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
     8b2:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
     8b6:	87 ff       	sbrs	r24, 7
     8b8:	0d c0       	rjmp	.+26     	; 0x8d4 <__stack+0x475>
     8ba:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     8be:	81 fd       	sbrc	r24, 1
     8c0:	77 c0       	rjmp	.+238    	; 0x9b0 <__stack+0x551>
     8c2:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <timer_16_comp>
     8c6:	90 91 dc 00 	lds	r25, 0x00DC	; 0x8000dc <timer_16_comp+0x1>
     8ca:	01 96       	adiw	r24, 0x01	; 1
     8cc:	90 93 dc 00 	sts	0x00DC, r25	; 0x8000dc <timer_16_comp+0x1>
     8d0:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <timer_16_comp>
     8d4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     8d8:	85 ff       	sbrs	r24, 5
     8da:	09 c0       	rjmp	.+18     	; 0x8ee <__stack+0x48f>
     8dc:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     8e0:	8f 3f       	cpi	r24, 0xFF	; 255
     8e2:	29 f0       	breq	.+10     	; 0x8ee <__stack+0x48f>
     8e4:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     8e8:	8f 5f       	subi	r24, 0xFF	; 255
     8ea:	80 93 cc 00 	sts	0x00CC, r24	; 0x8000cc <comp_off_timer>
     8ee:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     8f2:	88 23       	and	r24, r24
     8f4:	29 f0       	breq	.+10     	; 0x900 <__stack+0x4a1>
     8f6:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     8fa:	81 50       	subi	r24, 0x01	; 1
     8fc:	80 93 d2 00 	sts	0x00D2, r24	; 0x8000d2 <defrost_delay_cnt>
     900:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     904:	88 23       	and	r24, r24
     906:	29 f0       	breq	.+10     	; 0x912 <__stack+0x4b3>
     908:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     90c:	81 50       	subi	r24, 0x01	; 1
     90e:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <high_temp_mute>
     912:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     916:	8f 36       	cpi	r24, 0x6F	; 111
     918:	08 f0       	brcs	.+2      	; 0x91c <__stack+0x4bd>
     91a:	4f c0       	rjmp	.+158    	; 0x9ba <__stack+0x55b>
     91c:	10 92 f6 00 	sts	0x00F6, r1	; 0x8000f6 <temp_alarm_delay>
     920:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     924:	80 ff       	sbrs	r24, 0
     926:	09 c0       	rjmp	.+18     	; 0x93a <__stack+0x4db>
     928:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     92c:	81 11       	cpse	r24, r1
     92e:	50 c0       	rjmp	.+160    	; 0x9d0 <__stack+0x571>
     930:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     934:	88 60       	ori	r24, 0x08	; 8
     936:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     93a:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     93e:	8c 33       	cpi	r24, 0x3C	; 60
     940:	88 f1       	brcs	.+98     	; 0x9a4 <__stack+0x545>
     942:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <min_cnt>
     946:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     94a:	80 68       	ori	r24, 0x80	; 128
     94c:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     950:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     954:	8f 3f       	cpi	r24, 0xFF	; 255
     956:	41 f0       	breq	.+16     	; 0x968 <__stack+0x509>
     958:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     95c:	82 fd       	sbrc	r24, 2
     95e:	04 c0       	rjmp	.+8      	; 0x968 <__stack+0x509>
     960:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     964:	81 72       	andi	r24, 0x21	; 33
     966:	d1 f1       	breq	.+116    	; 0x9dc <__stack+0x57d>
     968:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     96c:	82 ff       	sbrs	r24, 2
     96e:	08 c0       	rjmp	.+16     	; 0x980 <__stack+0x521>
     970:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
     974:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
     978:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
     97c:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
     980:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     984:	8f 3f       	cpi	r24, 0xFF	; 255
     986:	29 f0       	breq	.+10     	; 0x992 <__stack+0x533>
     988:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     98c:	8f 5f       	subi	r24, 0xFF	; 255
     98e:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <work_minutes>
     992:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     996:	8f 3f       	cpi	r24, 0xFF	; 255
     998:	29 f0       	breq	.+10     	; 0x9a4 <__stack+0x545>
     99a:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     99e:	8f 5f       	subi	r24, 0xFF	; 255
     9a0:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <high_temp_cnt>
     9a4:	08 95       	ret
     9a6:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
     9aa:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
     9ae:	74 cf       	rjmp	.-280    	; 0x898 <__stack+0x439>
     9b0:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <timer_16_comp+0x1>
     9b4:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <timer_16_comp>
     9b8:	8d cf       	rjmp	.-230    	; 0x8d4 <__stack+0x475>
     9ba:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     9be:	8f 3f       	cpi	r24, 0xFF	; 255
     9c0:	09 f4       	brne	.+2      	; 0x9c4 <__stack+0x565>
     9c2:	ae cf       	rjmp	.-164    	; 0x920 <__stack+0x4c1>
     9c4:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     9c8:	8f 5f       	subi	r24, 0xFF	; 255
     9ca:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <temp_alarm_delay>
     9ce:	a8 cf       	rjmp	.-176    	; 0x920 <__stack+0x4c1>
     9d0:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     9d4:	81 50       	subi	r24, 0x01	; 1
     9d6:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     9da:	af cf       	rjmp	.-162    	; 0x93a <__stack+0x4db>
     9dc:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     9e0:	8f 5f       	subi	r24, 0xFF	; 255
     9e2:	cc cf       	rjmp	.-104    	; 0x97c <__stack+0x51d>

000009e4 <handle_button_events>:
     9e4:	90 91 c7 00 	lds	r25, 0x00C7	; 0x8000c7 <mode_code_prev>
     9e8:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     9ec:	98 13       	cpse	r25, r24
     9ee:	35 c1       	rjmp	.+618    	; 0xc5a <handle_button_events+0x276>
     9f0:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     9f4:	8f 3f       	cpi	r24, 0xFF	; 255
     9f6:	29 f0       	breq	.+10     	; 0xa02 <handle_button_events+0x1e>
     9f8:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     9fc:	8f 5f       	subi	r24, 0xFF	; 255
     9fe:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <btn_hold_tick>
     a02:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a06:	80 93 c7 00 	sts	0x00C7, r24	; 0x8000c7 <mode_code_prev>
     a0a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a0e:	82 30       	cpi	r24, 0x02	; 2
     a10:	21 f1       	breq	.+72     	; 0xa5a <handle_button_events+0x76>
     a12:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a16:	84 30       	cpi	r24, 0x04	; 4
     a18:	01 f1       	breq	.+64     	; 0xa5a <handle_button_events+0x76>
     a1a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a1e:	86 30       	cpi	r24, 0x06	; 6
     a20:	e1 f0       	breq	.+56     	; 0xa5a <handle_button_events+0x76>
     a22:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a26:	88 30       	cpi	r24, 0x08	; 8
     a28:	c1 f0       	breq	.+48     	; 0xa5a <handle_button_events+0x76>
     a2a:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     a2e:	81 32       	cpi	r24, 0x21	; 33
     a30:	a0 f0       	brcs	.+40     	; 0xa5a <handle_button_events+0x76>
     a32:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
     a36:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     a3a:	87 fd       	sbrc	r24, 7
     a3c:	0e c0       	rjmp	.+28     	; 0xa5a <handle_button_events+0x76>
     a3e:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     a42:	80 68       	ori	r24, 0x80	; 128
     a44:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     a48:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a4c:	80 fd       	sbrc	r24, 0
     a4e:	05 c0       	rjmp	.+10     	; 0xa5a <handle_button_events+0x76>
     a50:	40 e0       	ldi	r20, 0x00	; 0
     a52:	60 e0       	ldi	r22, 0x00	; 0
     a54:	8f e0       	ldi	r24, 0x0F	; 15
     a56:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     a5a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     a5e:	83 30       	cpi	r24, 0x03	; 3
     a60:	09 f4       	brne	.+2      	; 0xa64 <handle_button_events+0x80>
     a62:	49 c1       	rjmp	.+658    	; 0xcf6 <handle_button_events+0x312>
     a64:	08 f0       	brcs	.+2      	; 0xa68 <handle_button_events+0x84>
     a66:	10 c1       	rjmp	.+544    	; 0xc88 <handle_button_events+0x2a4>
     a68:	88 23       	and	r24, r24
     a6a:	09 f4       	brne	.+2      	; 0xa6e <handle_button_events+0x8a>
     a6c:	22 c1       	rjmp	.+580    	; 0xcb2 <handle_button_events+0x2ce>
     a6e:	81 30       	cpi	r24, 0x01	; 1
     a70:	09 f4       	brne	.+2      	; 0xa74 <handle_button_events+0x90>
     a72:	29 c1       	rjmp	.+594    	; 0xcc6 <handle_button_events+0x2e2>
     a74:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a78:	83 ff       	sbrs	r24, 3
     a7a:	20 c0       	rjmp	.+64     	; 0xabc <handle_button_events+0xd8>
     a7c:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     a80:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     a84:	80 ff       	sbrs	r24, 0
     a86:	87 c1       	rjmp	.+782    	; 0xd96 <handle_button_events+0x3b2>
     a88:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a8c:	87 7f       	andi	r24, 0xF7	; 247
     a8e:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     a92:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     a96:	80 61       	ori	r24, 0x10	; 16
     a98:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     a9c:	8e e1       	ldi	r24, 0x1E	; 30
     a9e:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     aa2:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     aa6:	84 30       	cpi	r24, 0x04	; 4
     aa8:	09 f0       	breq	.+2      	; 0xaac <handle_button_events+0xc8>
     aaa:	61 c1       	rjmp	.+706    	; 0xd6e <handle_button_events+0x38a>
     aac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     ab0:	92 e0       	ldi	r25, 0x02	; 2
     ab2:	89 27       	eor	r24, r25
     ab4:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     ab8:	90 93 ba 00 	sts	0x00BA, r25	; 0x8000ba <test_submode>
     abc:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     ac0:	84 ff       	sbrs	r24, 4
     ac2:	33 c0       	rjmp	.+102    	; 0xb2a <handle_button_events+0x146>
     ac4:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     ac8:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     acc:	80 ff       	sbrs	r24, 0
     ace:	b2 c1       	rjmp	.+868    	; 0xe34 <handle_button_events+0x450>
     ad0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     ad4:	8f 7e       	andi	r24, 0xEF	; 239
     ad6:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     ada:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     ade:	80 68       	ori	r24, 0x80	; 128
     ae0:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     ae4:	8e e1       	ldi	r24, 0x1E	; 30
     ae6:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     aea:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     aee:	84 30       	cpi	r24, 0x04	; 4
     af0:	09 f0       	breq	.+2      	; 0xaf4 <handle_button_events+0x110>
     af2:	8c c1       	rjmp	.+792    	; 0xe0c <handle_button_events+0x428>
     af4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     af8:	90 e2       	ldi	r25, 0x20	; 32
     afa:	89 27       	eor	r24, r25
     afc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     b00:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     b04:	83 ff       	sbrs	r24, 3
     b06:	78 c1       	rjmp	.+752    	; 0xdf8 <handle_button_events+0x414>
     b08:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b0c:	8f 7e       	andi	r24, 0xEF	; 239
     b0e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     b12:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     b16:	84 ff       	sbrs	r24, 4
     b18:	74 c1       	rjmp	.+744    	; 0xe02 <handle_button_events+0x41e>
     b1a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b1e:	8d 7f       	andi	r24, 0xFD	; 253
     b20:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     b24:	83 e0       	ldi	r24, 0x03	; 3
     b26:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <test_submode>
     b2a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     b2e:	82 ff       	sbrs	r24, 2
     b30:	1c c0       	rjmp	.+56     	; 0xb6a <handle_button_events+0x186>
     b32:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     b36:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     b3a:	8b 7f       	andi	r24, 0xFB	; 251
     b3c:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     b40:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b44:	80 ff       	sbrs	r24, 0
     b46:	b8 c1       	rjmp	.+880    	; 0xeb8 <handle_button_events+0x4d4>
     b48:	8e e1       	ldi	r24, 0x1E	; 30
     b4a:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     b4e:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     b52:	84 30       	cpi	r24, 0x04	; 4
     b54:	09 f0       	breq	.+2      	; 0xb58 <handle_button_events+0x174>
     b56:	9c c1       	rjmp	.+824    	; 0xe90 <handle_button_events+0x4ac>
     b58:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b5c:	91 e0       	ldi	r25, 0x01	; 1
     b5e:	89 27       	eor	r24, r25
     b60:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     b64:	85 e0       	ldi	r24, 0x05	; 5
     b66:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <test_submode>
     b6a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     b6e:	81 ff       	sbrs	r24, 1
     b70:	1b c0       	rjmp	.+54     	; 0xba8 <handle_button_events+0x1c4>
     b72:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     b76:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     b7a:	8d 7f       	andi	r24, 0xFD	; 253
     b7c:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     b80:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b84:	80 ff       	sbrs	r24, 0
     b86:	c8 c1       	rjmp	.+912    	; 0xf18 <handle_button_events+0x534>
     b88:	8e e1       	ldi	r24, 0x1E	; 30
     b8a:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     b8e:	90 91 2b 01 	lds	r25, 0x012B	; 0x80012b <test_step>
     b92:	94 30       	cpi	r25, 0x04	; 4
     b94:	09 f0       	breq	.+2      	; 0xb98 <handle_button_events+0x1b4>
     b96:	ac c1       	rjmp	.+856    	; 0xef0 <handle_button_events+0x50c>
     b98:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b9c:	28 e0       	ldi	r18, 0x08	; 8
     b9e:	82 27       	eor	r24, r18
     ba0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     ba4:	90 93 ba 00 	sts	0x00BA, r25	; 0x8000ba <test_submode>
     ba8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     bac:	80 ff       	sbrs	r24, 0
     bae:	2b c0       	rjmp	.+86     	; 0xc06 <handle_button_events+0x222>
     bb0:	22 e0       	ldi	r18, 0x02	; 2
     bb2:	20 93 2d 01 	sts	0x012D, r18	; 0x80012d <reset_state_flag>
     bb6:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     bba:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <btn_edge_flags>
     bbe:	9e 7f       	andi	r25, 0xFE	; 254
     bc0:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <btn_edge_flags>
     bc4:	90 91 b0 00 	lds	r25, 0x00B0	; 0x8000b0 <periodic_flags>
     bc8:	94 60       	ori	r25, 0x04	; 4
     bca:	90 93 b0 00 	sts	0x00B0, r25	; 0x8000b0 <periodic_flags>
     bce:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     bd2:	80 fd       	sbrc	r24, 0
     bd4:	11 c0       	rjmp	.+34     	; 0xbf8 <handle_button_events+0x214>
     bd6:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     bda:	82 27       	eor	r24, r18
     bdc:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     be0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     be4:	80 fd       	sbrc	r24, 0
     be6:	08 c0       	rjmp	.+16     	; 0xbf8 <handle_button_events+0x214>
     be8:	10 92 50 01 	sts	0x0150, r1	; 0x800150 <btn_hold_cnt+0x4>
     bec:	10 92 51 01 	sts	0x0151, r1	; 0x800151 <btn_hold_cnt+0x5>
     bf0:	10 92 52 01 	sts	0x0152, r1	; 0x800152 <btn_hold_cnt+0x6>
     bf4:	10 92 53 01 	sts	0x0153, r1	; 0x800153 <btn_hold_cnt+0x7>
     bf8:	60 91 3e 01 	lds	r22, 0x013E	; 0x80013e <state_flags>
     bfc:	66 95       	lsr	r22
     bfe:	61 70       	andi	r22, 0x01	; 1
     c00:	87 e3       	ldi	r24, 0x37	; 55
     c02:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     c06:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     c0a:	82 72       	andi	r24, 0x22	; 34
     c0c:	80 32       	cpi	r24, 0x20	; 32
     c0e:	91 f4       	brne	.+36     	; 0xc34 <handle_button_events+0x250>
     c10:	82 e0       	ldi	r24, 0x02	; 2
     c12:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
     c16:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     c1a:	8f 7d       	andi	r24, 0xDF	; 223
     c1c:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     c20:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     c24:	8a 61       	ori	r24, 0x1A	; 26
     c26:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     c2a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     c2e:	8d 7f       	andi	r24, 0xFD	; 253
     c30:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     c34:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     c38:	81 ff       	sbrs	r24, 1
     c3a:	8a c1       	rjmp	.+788    	; 0xf50 <handle_button_events+0x56c>
     c3c:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     c40:	84 60       	ori	r24, 0x04	; 4
     c42:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     c46:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
     c4a:	81 11       	cpse	r24, r1
     c4c:	85 c1       	rjmp	.+778    	; 0xf58 <handle_button_events+0x574>
     c4e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     c52:	8e 7f       	andi	r24, 0xFE	; 254
     c54:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     c58:	08 95       	ret
     c5a:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
     c5e:	8f 7d       	andi	r24, 0xDF	; 223
     c60:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
     c64:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
     c68:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     c6c:	8f 71       	andi	r24, 0x1F	; 31
     c6e:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     c72:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     c76:	8c 77       	andi	r24, 0x7C	; 124
     c78:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     c7c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     c80:	8f 7b       	andi	r24, 0xBF	; 191
     c82:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     c86:	bd ce       	rjmp	.-646    	; 0xa02 <handle_button_events+0x1e>
     c88:	87 30       	cpi	r24, 0x07	; 7
     c8a:	09 f4       	brne	.+2      	; 0xc8e <handle_button_events+0x2aa>
     c8c:	48 c0       	rjmp	.+144    	; 0xd1e <handle_button_events+0x33a>
     c8e:	89 30       	cpi	r24, 0x09	; 9
     c90:	09 f4       	brne	.+2      	; 0xc94 <handle_button_events+0x2b0>
     c92:	56 c0       	rjmp	.+172    	; 0xd40 <handle_button_events+0x35c>
     c94:	85 30       	cpi	r24, 0x05	; 5
     c96:	09 f0       	breq	.+2      	; 0xc9a <handle_button_events+0x2b6>
     c98:	ed ce       	rjmp	.-550    	; 0xa74 <handle_button_events+0x90>
     c9a:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     c9e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     ca2:	86 fd       	sbrc	r24, 6
     ca4:	e7 ce       	rjmp	.-562    	; 0xa74 <handle_button_events+0x90>
     ca6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     caa:	80 66       	ori	r24, 0x60	; 96
     cac:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     cb0:	e1 ce       	rjmp	.-574    	; 0xa74 <handle_button_events+0x90>
     cb2:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     cb6:	87 fd       	sbrc	r24, 7
     cb8:	dd ce       	rjmp	.-582    	; 0xa74 <handle_button_events+0x90>
     cba:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     cbe:	84 68       	ori	r24, 0x84	; 132
     cc0:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     cc4:	d7 ce       	rjmp	.-594    	; 0xa74 <handle_button_events+0x90>
     cc6:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     cca:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     cce:	86 ff       	sbrs	r24, 6
     cd0:	0a c0       	rjmp	.+20     	; 0xce6 <handle_button_events+0x302>
     cd2:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     cd6:	80 64       	ori	r24, 0x40	; 64
     cd8:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     cdc:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     ce0:	8f 7b       	andi	r24, 0xBF	; 191
     ce2:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     ce6:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     cea:	85 fd       	sbrc	r24, 5
     cec:	c3 ce       	rjmp	.-634    	; 0xa74 <handle_button_events+0x90>
     cee:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     cf2:	81 62       	ori	r24, 0x21	; 33
     cf4:	e5 cf       	rjmp	.-54     	; 0xcc0 <handle_button_events+0x2dc>
     cf6:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     cfa:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <cfg_val_19>
     cfe:	81 e0       	ldi	r24, 0x01	; 1
     d00:	91 11       	cpse	r25, r1
     d02:	80 e0       	ldi	r24, 0x00	; 0
     d04:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
     d08:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     d0c:	80 62       	ori	r24, 0x20	; 32
     d0e:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     d12:	60 91 2f 01 	lds	r22, 0x012F	; 0x80012f <cfg_val_19>
     d16:	89 e1       	ldi	r24, 0x19	; 25
     d18:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     d1c:	ab ce       	rjmp	.-682    	; 0xa74 <handle_button_events+0x90>
     d1e:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     d22:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     d26:	80 fd       	sbrc	r24, 0
     d28:	a5 ce       	rjmp	.-694    	; 0xa74 <handle_button_events+0x90>
     d2a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     d2e:	88 60       	ori	r24, 0x08	; 8
     d30:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     d34:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     d38:	81 60       	ori	r24, 0x01	; 1
     d3a:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     d3e:	9a ce       	rjmp	.-716    	; 0xa74 <handle_button_events+0x90>
     d40:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     d44:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     d48:	61 e0       	ldi	r22, 0x01	; 1
     d4a:	98 2f       	mov	r25, r24
     d4c:	92 70       	andi	r25, 0x02	; 2
     d4e:	81 fd       	sbrc	r24, 1
     d50:	60 e0       	ldi	r22, 0x00	; 0
     d52:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     d56:	8d 7f       	andi	r24, 0xFD	; 253
     d58:	91 11       	cpse	r25, r1
     d5a:	07 c0       	rjmp	.+14     	; 0xd6a <handle_button_events+0x386>
     d5c:	92 e0       	ldi	r25, 0x02	; 2
     d5e:	89 2b       	or	r24, r25
     d60:	81 60       	ori	r24, 0x01	; 1
     d62:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     d66:	8b e4       	ldi	r24, 0x4B	; 75
     d68:	d7 cf       	rjmp	.-82     	; 0xd18 <handle_button_events+0x334>
     d6a:	90 e0       	ldi	r25, 0x00	; 0
     d6c:	f8 cf       	rjmp	.-16     	; 0xd5e <handle_button_events+0x37a>
     d6e:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d72:	84 30       	cpi	r24, 0x04	; 4
     d74:	08 f0       	brcs	.+2      	; 0xd78 <handle_button_events+0x394>
     d76:	a2 ce       	rjmp	.-700    	; 0xabc <handle_button_events+0xd8>
     d78:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     d7c:	84 ff       	sbrs	r24, 4
     d7e:	9e ce       	rjmp	.-708    	; 0xabc <handle_button_events+0xd8>
     d80:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d84:	81 30       	cpi	r24, 0x01	; 1
     d86:	09 f4       	brne	.+2      	; 0xd8a <handle_button_events+0x3a6>
     d88:	99 ce       	rjmp	.-718    	; 0xabc <handle_button_events+0xd8>
     d8a:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d8e:	8f 5f       	subi	r24, 0xFF	; 255
     d90:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     d94:	93 ce       	rjmp	.-730    	; 0xabc <handle_button_events+0xd8>
     d96:	40 e0       	ldi	r20, 0x00	; 0
     d98:	60 e0       	ldi	r22, 0x00	; 0
     d9a:	8f e0       	ldi	r24, 0x0F	; 15
     d9c:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     da0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     da4:	87 7f       	andi	r24, 0xF7	; 247
     da6:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     daa:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     dae:	80 61       	ori	r24, 0x10	; 16
     db0:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     db4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     db8:	80 ff       	sbrs	r24, 0
     dba:	13 c0       	rjmp	.+38     	; 0xde2 <handle_button_events+0x3fe>
     dbc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     dc0:	8e 7f       	andi	r24, 0xFE	; 254
     dc2:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     dc6:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     dca:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     dce:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     dd2:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     dd6:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
     dda:	85 e0       	ldi	r24, 0x05	; 5
     ddc:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     de0:	6d ce       	rjmp	.-806    	; 0xabc <handle_button_events+0xd8>
     de2:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     de6:	83 30       	cpi	r24, 0x03	; 3
     de8:	20 f4       	brcc	.+8      	; 0xdf2 <handle_button_events+0x40e>
     dea:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     dee:	8f 5f       	subi	r24, 0xFF	; 255
     df0:	ec cf       	rjmp	.-40     	; 0xdca <handle_button_events+0x3e6>
     df2:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
     df6:	eb cf       	rjmp	.-42     	; 0xdce <handle_button_events+0x3ea>
     df8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     dfc:	90 e1       	ldi	r25, 0x10	; 16
     dfe:	89 27       	eor	r24, r25
     e00:	86 ce       	rjmp	.-756    	; 0xb0e <handle_button_events+0x12a>
     e02:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     e06:	92 e0       	ldi	r25, 0x02	; 2
     e08:	89 27       	eor	r24, r25
     e0a:	8a ce       	rjmp	.-748    	; 0xb20 <handle_button_events+0x13c>
     e0c:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e10:	84 30       	cpi	r24, 0x04	; 4
     e12:	08 f0       	brcs	.+2      	; 0xe16 <handle_button_events+0x432>
     e14:	8a ce       	rjmp	.-748    	; 0xb2a <handle_button_events+0x146>
     e16:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     e1a:	84 ff       	sbrs	r24, 4
     e1c:	86 ce       	rjmp	.-756    	; 0xb2a <handle_button_events+0x146>
     e1e:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e22:	81 30       	cpi	r24, 0x01	; 1
     e24:	09 f4       	brne	.+2      	; 0xe28 <handle_button_events+0x444>
     e26:	81 ce       	rjmp	.-766    	; 0xb2a <handle_button_events+0x146>
     e28:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e2c:	8f 5f       	subi	r24, 0xFF	; 255
     e2e:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     e32:	7b ce       	rjmp	.-778    	; 0xb2a <handle_button_events+0x146>
     e34:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     e38:	8f 7e       	andi	r24, 0xEF	; 239
     e3a:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     e3e:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     e42:	80 68       	ori	r24, 0x80	; 128
     e44:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     e48:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e4c:	85 ff       	sbrs	r24, 5
     e4e:	0f c0       	rjmp	.+30     	; 0xe6e <handle_button_events+0x48a>
     e50:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e54:	8f 7d       	andi	r24, 0xDF	; 223
     e56:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     e5a:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
     e5e:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     e62:	60 91 38 01 	lds	r22, 0x0138	; 0x800138 <frz_temp_set>
     e66:	81 e4       	ldi	r24, 0x41	; 65
     e68:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     e6c:	5e ce       	rjmp	.-836    	; 0xb2a <handle_button_events+0x146>
     e6e:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     e72:	83 30       	cpi	r24, 0x03	; 3
     e74:	50 f4       	brcc	.+20     	; 0xe8a <handle_button_events+0x4a6>
     e76:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     e7a:	8f 5f       	subi	r24, 0xFF	; 255
     e7c:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     e80:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     e84:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     e88:	ec cf       	rjmp	.-40     	; 0xe62 <handle_button_events+0x47e>
     e8a:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <frz_temp_val>
     e8e:	f8 cf       	rjmp	.-16     	; 0xe80 <handle_button_events+0x49c>
     e90:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e94:	84 30       	cpi	r24, 0x04	; 4
     e96:	08 f0       	brcs	.+2      	; 0xe9a <handle_button_events+0x4b6>
     e98:	68 ce       	rjmp	.-816    	; 0xb6a <handle_button_events+0x186>
     e9a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     e9e:	84 ff       	sbrs	r24, 4
     ea0:	64 ce       	rjmp	.-824    	; 0xb6a <handle_button_events+0x186>
     ea2:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     ea6:	81 30       	cpi	r24, 0x01	; 1
     ea8:	09 f4       	brne	.+2      	; 0xeac <handle_button_events+0x4c8>
     eaa:	5f ce       	rjmp	.-834    	; 0xb6a <handle_button_events+0x186>
     eac:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     eb0:	8f 5f       	subi	r24, 0xFF	; 255
     eb2:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     eb6:	59 ce       	rjmp	.-846    	; 0xb6a <handle_button_events+0x186>
     eb8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ebc:	90 e2       	ldi	r25, 0x20	; 32
     ebe:	89 27       	eor	r24, r25
     ec0:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     ec4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ec8:	85 ff       	sbrs	r24, 5
     eca:	4f ce       	rjmp	.-866    	; 0xb6a <handle_button_events+0x186>
     ecc:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
     ed0:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     ed4:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     ed8:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     edc:	84 e0       	ldi	r24, 0x04	; 4
     ede:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     ee2:	88 e7       	ldi	r24, 0x78	; 120
     ee4:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <defrost_tmr3>
     ee8:	85 e0       	ldi	r24, 0x05	; 5
     eea:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <defrost_tmr5>
     eee:	3d ce       	rjmp	.-902    	; 0xb6a <handle_button_events+0x186>
     ef0:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     ef4:	84 30       	cpi	r24, 0x04	; 4
     ef6:	08 f0       	brcs	.+2      	; 0xefa <handle_button_events+0x516>
     ef8:	57 ce       	rjmp	.-850    	; 0xba8 <handle_button_events+0x1c4>
     efa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     efe:	84 ff       	sbrs	r24, 4
     f00:	53 ce       	rjmp	.-858    	; 0xba8 <handle_button_events+0x1c4>
     f02:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     f06:	81 30       	cpi	r24, 0x01	; 1
     f08:	09 f4       	brne	.+2      	; 0xf0c <handle_button_events+0x528>
     f0a:	4e ce       	rjmp	.-868    	; 0xba8 <handle_button_events+0x1c4>
     f0c:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     f10:	8f 5f       	subi	r24, 0xFF	; 255
     f12:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     f16:	48 ce       	rjmp	.-880    	; 0xba8 <handle_button_events+0x1c4>
     f18:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     f1c:	91 e0       	ldi	r25, 0x01	; 1
     f1e:	89 27       	eor	r24, r25
     f20:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     f24:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     f28:	80 ff       	sbrs	r24, 0
     f2a:	3e ce       	rjmp	.-900    	; 0xba8 <handle_button_events+0x1c4>
     f2c:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     f30:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     f34:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     f38:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     f3c:	84 e0       	ldi	r24, 0x04	; 4
     f3e:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     f42:	80 ef       	ldi	r24, 0xF0	; 240
     f44:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <defrost_tmr1>
     f48:	8c e3       	ldi	r24, 0x3C	; 60
     f4a:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <defrost_tmr2>
     f4e:	2c ce       	rjmp	.-936    	; 0xba8 <handle_button_events+0x1c4>
     f50:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     f54:	8b 7f       	andi	r24, 0xFB	; 251
     f56:	75 ce       	rjmp	.-790    	; 0xc42 <handle_button_events+0x25e>
     f58:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     f5c:	81 60       	ori	r24, 0x01	; 1
     f5e:	7a ce       	rjmp	.-780    	; 0xc54 <handle_button_events+0x270>

00000f60 <btn_branch_press>:
     f60:	fc 01       	movw	r30, r24
     f62:	cc 9b       	sbis	0x19, 4	; 25
     f64:	4e c0       	rjmp	.+156    	; 0x1002 <btn_branch_press+0xa2>
     f66:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     f6a:	81 fd       	sbrc	r24, 1
     f6c:	04 c0       	rjmp	.+8      	; 0xf76 <btn_branch_press+0x16>
     f6e:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     f72:	83 ff       	sbrs	r24, 3
     f74:	4a c0       	rjmp	.+148    	; 0x100a <btn_branch_press+0xaa>
     f76:	80 81       	ld	r24, Z
     f78:	91 81       	ldd	r25, Z+1	; 0x01
     f7a:	a2 81       	ldd	r26, Z+2	; 0x02
     f7c:	b3 81       	ldd	r27, Z+3	; 0x03
     f7e:	8f 3f       	cpi	r24, 0xFF	; 255
     f80:	9f 4f       	sbci	r25, 0xFF	; 255
     f82:	af 4f       	sbci	r26, 0xFF	; 255
     f84:	bf 4f       	sbci	r27, 0xFF	; 255
     f86:	59 f0       	breq	.+22     	; 0xf9e <btn_branch_press+0x3e>
     f88:	80 81       	ld	r24, Z
     f8a:	91 81       	ldd	r25, Z+1	; 0x01
     f8c:	a2 81       	ldd	r26, Z+2	; 0x02
     f8e:	b3 81       	ldd	r27, Z+3	; 0x03
     f90:	01 96       	adiw	r24, 0x01	; 1
     f92:	a1 1d       	adc	r26, r1
     f94:	b1 1d       	adc	r27, r1
     f96:	80 83       	st	Z, r24
     f98:	91 83       	std	Z+1, r25	; 0x01
     f9a:	a2 83       	std	Z+2, r26	; 0x02
     f9c:	b3 83       	std	Z+3, r27	; 0x03
     f9e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     fa2:	81 ff       	sbrs	r24, 1
     fa4:	1f c0       	rjmp	.+62     	; 0xfe4 <btn_branch_press+0x84>
     fa6:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     faa:	86 ff       	sbrs	r24, 6
     fac:	1b c0       	rjmp	.+54     	; 0xfe4 <btn_branch_press+0x84>
     fae:	80 81       	ld	r24, Z
     fb0:	91 81       	ldd	r25, Z+1	; 0x01
     fb2:	a2 81       	ldd	r26, Z+2	; 0x02
     fb4:	b3 81       	ldd	r27, Z+3	; 0x03
     fb6:	40 97       	sbiw	r24, 0x10	; 16
     fb8:	a1 05       	cpc	r26, r1
     fba:	b1 05       	cpc	r27, r1
     fbc:	98 f0       	brcs	.+38     	; 0xfe4 <btn_branch_press+0x84>
     fbe:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     fc2:	80 64       	ori	r24, 0x40	; 64
     fc4:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     fc8:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     fcc:	8f 7b       	andi	r24, 0xBF	; 191
     fce:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     fd2:	10 82       	st	Z, r1
     fd4:	11 82       	std	Z+1, r1	; 0x01
     fd6:	12 82       	std	Z+2, r1	; 0x02
     fd8:	13 82       	std	Z+3, r1	; 0x03
     fda:	40 e0       	ldi	r20, 0x00	; 0
     fdc:	60 e0       	ldi	r22, 0x00	; 0
     fde:	8f e0       	ldi	r24, 0x0F	; 15
     fe0:	0c 94 de 00 	jmp	0x1bc	; 0x1bc <buzzer_beep>
     fe4:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     fe8:	83 ff       	sbrs	r24, 3
     fea:	0f c0       	rjmp	.+30     	; 0x100a <btn_branch_press+0xaa>
     fec:	80 81       	ld	r24, Z
     fee:	91 81       	ldd	r25, Z+1	; 0x01
     ff0:	a2 81       	ldd	r26, Z+2	; 0x02
     ff2:	b3 81       	ldd	r27, Z+3	; 0x03
     ff4:	40 97       	sbiw	r24, 0x10	; 16
     ff6:	a1 05       	cpc	r26, r1
     ff8:	b1 05       	cpc	r27, r1
     ffa:	38 f0       	brcs	.+14     	; 0x100a <btn_branch_press+0xaa>
     ffc:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    1000:	ec cf       	rjmp	.-40     	; 0xfda <btn_branch_press+0x7a>
    1002:	10 82       	st	Z, r1
    1004:	11 82       	std	Z+1, r1	; 0x01
    1006:	12 82       	std	Z+2, r1	; 0x02
    1008:	13 82       	std	Z+3, r1	; 0x03
    100a:	08 95       	ret

0000100c <button_scan_poll>:
    100c:	cf 93       	push	r28
    100e:	cc 9b       	sbis	0x19, 4	; 25
    1010:	17 c0       	rjmp	.+46     	; 0x1040 <button_scan_poll+0x34>
    1012:	90 91 3e 01 	lds	r25, 0x013E	; 0x80013e <state_flags>
    1016:	91 fd       	sbrc	r25, 1
    1018:	13 c0       	rjmp	.+38     	; 0x1040 <button_scan_poll+0x34>
    101a:	c0 91 3b 01 	lds	r28, 0x013B	; 0x80013b <sensor_status>
    101e:	c3 fb       	bst	r28, 3
    1020:	cc 27       	eor	r28, r28
    1022:	c0 f9       	bld	r28, 0
    1024:	91 e0       	ldi	r25, 0x01	; 1
    1026:	c9 27       	eor	r28, r25
    1028:	c1 70       	andi	r28, 0x01	; 1
    102a:	81 30       	cpi	r24, 0x01	; 1
    102c:	b1 f1       	breq	.+108    	; 0x109a <button_scan_poll+0x8e>
    102e:	50 f0       	brcs	.+20     	; 0x1044 <button_scan_poll+0x38>
    1030:	82 30       	cpi	r24, 0x02	; 2
    1032:	09 f4       	brne	.+2      	; 0x1036 <button_scan_poll+0x2a>
    1034:	5c c0       	rjmp	.+184    	; 0x10ee <button_scan_poll+0xe2>
    1036:	87 30       	cpi	r24, 0x07	; 7
    1038:	09 f4       	brne	.+2      	; 0x103c <button_scan_poll+0x30>
    103a:	83 c0       	rjmp	.+262    	; 0x1142 <button_scan_poll+0x136>
    103c:	cf 91       	pop	r28
    103e:	08 95       	ret
    1040:	c0 e0       	ldi	r28, 0x00	; 0
    1042:	f2 cf       	rjmp	.-28     	; 0x1028 <button_scan_poll+0x1c>
    1044:	84 e4       	ldi	r24, 0x44	; 68
    1046:	91 e0       	ldi	r25, 0x01	; 1
    1048:	0e 94 b0 07 	call	0xf60	; 0xf60 <btn_branch_press>
    104c:	cc 23       	and	r28, r28
    104e:	09 f1       	breq	.+66     	; 0x1092 <button_scan_poll+0x86>
    1050:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1054:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1058:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    105c:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1060:	8f 3f       	cpi	r24, 0xFF	; 255
    1062:	9f 4f       	sbci	r25, 0xFF	; 255
    1064:	af 4f       	sbci	r26, 0xFF	; 255
    1066:	bf 4f       	sbci	r27, 0xFF	; 255
    1068:	49 f3       	breq	.-46     	; 0x103c <button_scan_poll+0x30>
    106a:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    106e:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1072:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1076:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    107a:	01 96       	adiw	r24, 0x01	; 1
    107c:	a1 1d       	adc	r26, r1
    107e:	b1 1d       	adc	r27, r1
    1080:	80 93 50 01 	sts	0x0150, r24	; 0x800150 <btn_hold_cnt+0x4>
    1084:	90 93 51 01 	sts	0x0151, r25	; 0x800151 <btn_hold_cnt+0x5>
    1088:	a0 93 52 01 	sts	0x0152, r26	; 0x800152 <btn_hold_cnt+0x6>
    108c:	b0 93 53 01 	sts	0x0153, r27	; 0x800153 <btn_hold_cnt+0x7>
    1090:	d5 cf       	rjmp	.-86     	; 0x103c <button_scan_poll+0x30>
    1092:	81 e0       	ldi	r24, 0x01	; 1
    1094:	cf 91       	pop	r28
    1096:	0c 94 ed 00 	jmp	0x1da	; 0x1da <btn_key_event>
    109a:	80 e6       	ldi	r24, 0x60	; 96
    109c:	91 e0       	ldi	r25, 0x01	; 1
    109e:	0e 94 b0 07 	call	0xf60	; 0xf60 <btn_branch_press>
    10a2:	cc 23       	and	r28, r28
    10a4:	11 f1       	breq	.+68     	; 0x10ea <button_scan_poll+0xde>
    10a6:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    10aa:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    10ae:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    10b2:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    10b6:	8f 3f       	cpi	r24, 0xFF	; 255
    10b8:	9f 4f       	sbci	r25, 0xFF	; 255
    10ba:	af 4f       	sbci	r26, 0xFF	; 255
    10bc:	bf 4f       	sbci	r27, 0xFF	; 255
    10be:	09 f4       	brne	.+2      	; 0x10c2 <button_scan_poll+0xb6>
    10c0:	bd cf       	rjmp	.-134    	; 0x103c <button_scan_poll+0x30>
    10c2:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    10c6:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    10ca:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    10ce:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    10d2:	01 96       	adiw	r24, 0x01	; 1
    10d4:	a1 1d       	adc	r26, r1
    10d6:	b1 1d       	adc	r27, r1
    10d8:	80 93 58 01 	sts	0x0158, r24	; 0x800158 <btn_hold_cnt+0xc>
    10dc:	90 93 59 01 	sts	0x0159, r25	; 0x800159 <btn_hold_cnt+0xd>
    10e0:	a0 93 5a 01 	sts	0x015A, r26	; 0x80015a <btn_hold_cnt+0xe>
    10e4:	b0 93 5b 01 	sts	0x015B, r27	; 0x80015b <btn_hold_cnt+0xf>
    10e8:	a9 cf       	rjmp	.-174    	; 0x103c <button_scan_poll+0x30>
    10ea:	83 e0       	ldi	r24, 0x03	; 3
    10ec:	d3 cf       	rjmp	.-90     	; 0x1094 <button_scan_poll+0x88>
    10ee:	8c e5       	ldi	r24, 0x5C	; 92
    10f0:	91 e0       	ldi	r25, 0x01	; 1
    10f2:	0e 94 b0 07 	call	0xf60	; 0xf60 <btn_branch_press>
    10f6:	cc 23       	and	r28, r28
    10f8:	11 f1       	breq	.+68     	; 0x113e <button_scan_poll+0x132>
    10fa:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    10fe:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1102:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1106:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    110a:	8f 3f       	cpi	r24, 0xFF	; 255
    110c:	9f 4f       	sbci	r25, 0xFF	; 255
    110e:	af 4f       	sbci	r26, 0xFF	; 255
    1110:	bf 4f       	sbci	r27, 0xFF	; 255
    1112:	09 f4       	brne	.+2      	; 0x1116 <button_scan_poll+0x10a>
    1114:	93 cf       	rjmp	.-218    	; 0x103c <button_scan_poll+0x30>
    1116:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    111a:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    111e:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1122:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1126:	01 96       	adiw	r24, 0x01	; 1
    1128:	a1 1d       	adc	r26, r1
    112a:	b1 1d       	adc	r27, r1
    112c:	80 93 54 01 	sts	0x0154, r24	; 0x800154 <btn_hold_cnt+0x8>
    1130:	90 93 55 01 	sts	0x0155, r25	; 0x800155 <btn_hold_cnt+0x9>
    1134:	a0 93 56 01 	sts	0x0156, r26	; 0x800156 <btn_hold_cnt+0xa>
    1138:	b0 93 57 01 	sts	0x0157, r27	; 0x800157 <btn_hold_cnt+0xb>
    113c:	7f cf       	rjmp	.-258    	; 0x103c <button_scan_poll+0x30>
    113e:	82 e0       	ldi	r24, 0x02	; 2
    1140:	a9 cf       	rjmp	.-174    	; 0x1094 <button_scan_poll+0x88>
    1142:	88 e4       	ldi	r24, 0x48	; 72
    1144:	91 e0       	ldi	r25, 0x01	; 1
    1146:	0e 94 b0 07 	call	0xf60	; 0xf60 <btn_branch_press>
    114a:	cc 23       	and	r28, r28
    114c:	11 f1       	breq	.+68     	; 0x1192 <button_scan_poll+0x186>
    114e:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    1152:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1156:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    115a:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    115e:	8f 3f       	cpi	r24, 0xFF	; 255
    1160:	9f 4f       	sbci	r25, 0xFF	; 255
    1162:	af 4f       	sbci	r26, 0xFF	; 255
    1164:	bf 4f       	sbci	r27, 0xFF	; 255
    1166:	09 f4       	brne	.+2      	; 0x116a <button_scan_poll+0x15e>
    1168:	69 cf       	rjmp	.-302    	; 0x103c <button_scan_poll+0x30>
    116a:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    116e:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1172:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    1176:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    117a:	01 96       	adiw	r24, 0x01	; 1
    117c:	a1 1d       	adc	r26, r1
    117e:	b1 1d       	adc	r27, r1
    1180:	80 93 4c 01 	sts	0x014C, r24	; 0x80014c <btn_hold_cnt>
    1184:	90 93 4d 01 	sts	0x014D, r25	; 0x80014d <btn_hold_cnt+0x1>
    1188:	a0 93 4e 01 	sts	0x014E, r26	; 0x80014e <btn_hold_cnt+0x2>
    118c:	b0 93 4f 01 	sts	0x014F, r27	; 0x80014f <btn_hold_cnt+0x3>
    1190:	55 cf       	rjmp	.-342    	; 0x103c <button_scan_poll+0x30>
    1192:	80 e0       	ldi	r24, 0x00	; 0
    1194:	7f cf       	rjmp	.-258    	; 0x1094 <button_scan_poll+0x88>

00001196 <check_door_switches>:
    1196:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
    119a:	82 33       	cpi	r24, 0x32	; 50
    119c:	30 f5       	brcc	.+76     	; 0x11ea <check_door_switches+0x54>
    119e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11a2:	88 60       	ori	r24, 0x08	; 8
    11a4:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    11a8:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
    11ac:	82 33       	cpi	r24, 0x32	; 50
    11ae:	08 f5       	brcc	.+66     	; 0x11f2 <check_door_switches+0x5c>
    11b0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11b4:	80 61       	ori	r24, 0x10	; 16
    11b6:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    11ba:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11be:	88 71       	andi	r24, 0x18	; 24
    11c0:	e1 f4       	brne	.+56     	; 0x11fa <check_door_switches+0x64>
    11c2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11c6:	8d 7f       	andi	r24, 0xFD	; 253
    11c8:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    11cc:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
    11d0:	10 92 ef 00 	sts	0x00EF, r1	; 0x8000ef <door_closed_flag>
    11d4:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    11d8:	8f 7b       	andi	r24, 0xBF	; 191
    11da:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    11de:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    11e2:	8f 7b       	andi	r24, 0xBF	; 191
    11e4:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    11e8:	08 95       	ret
    11ea:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11ee:	87 7f       	andi	r24, 0xF7	; 247
    11f0:	d9 cf       	rjmp	.-78     	; 0x11a4 <check_door_switches+0xe>
    11f2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11f6:	8f 7e       	andi	r24, 0xEF	; 239
    11f8:	de cf       	rjmp	.-68     	; 0x11b6 <check_door_switches+0x20>
    11fa:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    11fe:	82 60       	ori	r24, 0x02	; 2
    1200:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    1204:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
    1208:	88 30       	cpi	r24, 0x08	; 8
    120a:	28 f0       	brcs	.+10     	; 0x1216 <check_door_switches+0x80>
    120c:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1210:	81 60       	ori	r24, 0x01	; 1
    1212:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    1216:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
    121a:	8c 33       	cpi	r24, 0x3C	; 60
    121c:	80 f0       	brcs	.+32     	; 0x123e <check_door_switches+0xa8>
    121e:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    1222:	86 fd       	sbrc	r24, 6
    1224:	0c c0       	rjmp	.+24     	; 0x123e <check_door_switches+0xa8>
    1226:	4c e3       	ldi	r20, 0x3C	; 60
    1228:	62 e3       	ldi	r22, 0x32	; 50
    122a:	82 e3       	ldi	r24, 0x32	; 50
    122c:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1230:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
    1234:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1238:	80 64       	ori	r24, 0x40	; 64
    123a:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    123e:	08 95       	ret

00001240 <__vector_4>:
    1240:	1f 92       	push	r1
    1242:	0f 92       	push	r0
    1244:	0f b6       	in	r0, 0x3f	; 63
    1246:	0f 92       	push	r0
    1248:	11 24       	eor	r1, r1
    124a:	2f 93       	push	r18
    124c:	3f 93       	push	r19
    124e:	4f 93       	push	r20
    1250:	5f 93       	push	r21
    1252:	6f 93       	push	r22
    1254:	7f 93       	push	r23
    1256:	8f 93       	push	r24
    1258:	9f 93       	push	r25
    125a:	af 93       	push	r26
    125c:	bf 93       	push	r27
    125e:	ef 93       	push	r30
    1260:	ff 93       	push	r31
    1262:	84 b5       	in	r24, 0x24	; 36
    1264:	81 54       	subi	r24, 0x41	; 65
    1266:	84 bd       	out	0x24, r24	; 36
    1268:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
    126c:	8f 5f       	subi	r24, 0xFF	; 255
    126e:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <wdt_clear_flag>
    1272:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
    1276:	88 23       	and	r24, r24
    1278:	19 f0       	breq	.+6      	; 0x1280 <__vector_4+0x40>
    127a:	a8 95       	wdr
    127c:	10 92 28 01 	sts	0x0128, r1	; 0x800128 <wdt_timeout_cnt>
    1280:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
    1284:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
    1288:	89 2b       	or	r24, r25
    128a:	49 f0       	breq	.+18     	; 0x129e <__vector_4+0x5e>
    128c:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
    1290:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
    1294:	01 97       	sbiw	r24, 0x01	; 1
    1296:	90 93 ea 00 	sts	0x00EA, r25	; 0x8000ea <delay_cnt16+0x1>
    129a:	80 93 e9 00 	sts	0x00E9, r24	; 0x8000e9 <delay_cnt16>
    129e:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    12a2:	81 60       	ori	r24, 0x01	; 1
    12a4:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    12a8:	80 91 c6 00 	lds	r24, 0x00C6	; 0x8000c6 <btn_sm_state>
    12ac:	8f 3e       	cpi	r24, 0xEF	; 239
    12ae:	09 f4       	brne	.+2      	; 0x12b2 <__vector_4+0x72>
    12b0:	2c c1       	rjmp	.+600    	; 0x150a <__vector_4+0x2ca>
    12b2:	80 f4       	brcc	.+32     	; 0x12d4 <__vector_4+0x94>
    12b4:	8f 3b       	cpi	r24, 0xBF	; 191
    12b6:	59 f1       	breq	.+86     	; 0x130e <__vector_4+0xce>
    12b8:	8f 3d       	cpi	r24, 0xDF	; 223
    12ba:	09 f4       	brne	.+2      	; 0x12be <__vector_4+0x7e>
    12bc:	1d c1       	rjmp	.+570    	; 0x14f8 <__vector_4+0x2b8>
    12be:	8f 37       	cpi	r24, 0x7F	; 127
    12c0:	81 f4       	brne	.+32     	; 0x12e2 <__vector_4+0xa2>
    12c2:	87 e0       	ldi	r24, 0x07	; 7
    12c4:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    12c8:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <btn_scan_hi>
    12cc:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    12d0:	8f eb       	ldi	r24, 0xBF	; 191
    12d2:	25 c0       	rjmp	.+74     	; 0x131e <__vector_4+0xde>
    12d4:	8b 3f       	cpi	r24, 0xFB	; 251
    12d6:	09 f4       	brne	.+2      	; 0x12da <__vector_4+0x9a>
    12d8:	2a c1       	rjmp	.+596    	; 0x152e <__vector_4+0x2ee>
    12da:	58 f4       	brcc	.+22     	; 0x12f2 <__vector_4+0xb2>
    12dc:	87 3f       	cpi	r24, 0xF7	; 247
    12de:	09 f4       	brne	.+2      	; 0x12e2 <__vector_4+0xa2>
    12e0:	1d c1       	rjmp	.+570    	; 0x151c <__vector_4+0x2dc>
    12e2:	8f eb       	ldi	r24, 0xBF	; 191
    12e4:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
    12e8:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
    12ec:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    12f0:	18 c0       	rjmp	.+48     	; 0x1322 <__vector_4+0xe2>
    12f2:	8d 3f       	cpi	r24, 0xFD	; 253
    12f4:	09 f4       	brne	.+2      	; 0x12f8 <__vector_4+0xb8>
    12f6:	24 c1       	rjmp	.+584    	; 0x1540 <__vector_4+0x300>
    12f8:	8e 3f       	cpi	r24, 0xFE	; 254
    12fa:	99 f7       	brne	.-26     	; 0x12e2 <__vector_4+0xa2>
    12fc:	86 e0       	ldi	r24, 0x06	; 6
    12fe:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1302:	80 91 c4 00 	lds	r24, 0x00C4	; 0x8000c4 <btn_scan_lo>
    1306:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    130a:	8f e7       	ldi	r24, 0x7F	; 127
    130c:	08 c0       	rjmp	.+16     	; 0x131e <__vector_4+0xde>
    130e:	80 e0       	ldi	r24, 0x00	; 0
    1310:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1314:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
    1318:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    131c:	8f ed       	ldi	r24, 0xDF	; 223
    131e:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
    1322:	20 91 c6 00 	lds	r18, 0x00C6	; 0x8000c6 <btn_sm_state>
    1326:	40 91 c5 00 	lds	r20, 0x00C5	; 0x8000c5 <btn_adc_mux>
    132a:	ae 98       	cbi	0x15, 6	; 21
    132c:	90 e0       	ldi	r25, 0x00	; 0
    132e:	80 e0       	ldi	r24, 0x00	; 0
    1330:	50 e0       	ldi	r21, 0x00	; 0
    1332:	ba 01       	movw	r22, r20
    1334:	08 2e       	mov	r0, r24
    1336:	02 c0       	rjmp	.+4      	; 0x133c <__vector_4+0xfc>
    1338:	75 95       	asr	r23
    133a:	67 95       	ror	r22
    133c:	0a 94       	dec	r0
    133e:	e2 f7       	brpl	.-8      	; 0x1338 <__vector_4+0xf8>
    1340:	60 ff       	sbrs	r22, 0
    1342:	07 c1       	rjmp	.+526    	; 0x1552 <__vector_4+0x312>
    1344:	a9 9a       	sbi	0x15, 1	; 21
    1346:	a8 9a       	sbi	0x15, 0	; 21
    1348:	a8 98       	cbi	0x15, 0	; 21
    134a:	01 96       	adiw	r24, 0x01	; 1
    134c:	88 30       	cpi	r24, 0x08	; 8
    134e:	91 05       	cpc	r25, r1
    1350:	81 f7       	brne	.-32     	; 0x1332 <__vector_4+0xf2>
    1352:	90 e0       	ldi	r25, 0x00	; 0
    1354:	80 e0       	ldi	r24, 0x00	; 0
    1356:	30 e0       	ldi	r19, 0x00	; 0
    1358:	a9 01       	movw	r20, r18
    135a:	08 2e       	mov	r0, r24
    135c:	02 c0       	rjmp	.+4      	; 0x1362 <__vector_4+0x122>
    135e:	55 95       	asr	r21
    1360:	47 95       	ror	r20
    1362:	0a 94       	dec	r0
    1364:	e2 f7       	brpl	.-8      	; 0x135e <__vector_4+0x11e>
    1366:	40 ff       	sbrs	r20, 0
    1368:	f6 c0       	rjmp	.+492    	; 0x1556 <__vector_4+0x316>
    136a:	a9 9a       	sbi	0x15, 1	; 21
    136c:	a8 9a       	sbi	0x15, 0	; 21
    136e:	a8 98       	cbi	0x15, 0	; 21
    1370:	01 96       	adiw	r24, 0x01	; 1
    1372:	88 30       	cpi	r24, 0x08	; 8
    1374:	91 05       	cpc	r25, r1
    1376:	81 f7       	brne	.-32     	; 0x1358 <__vector_4+0x118>
    1378:	ae 9a       	sbi	0x15, 6	; 21
    137a:	a9 98       	cbi	0x15, 1	; 21
    137c:	a8 98       	cbi	0x15, 0	; 21
    137e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1382:	80 ff       	sbrs	r24, 0
    1384:	ea c0       	rjmp	.+468    	; 0x155a <__vector_4+0x31a>
    1386:	95 98       	cbi	0x12, 5	; 18
    1388:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    138c:	83 ff       	sbrs	r24, 3
    138e:	e7 c0       	rjmp	.+462    	; 0x155e <__vector_4+0x31e>
    1390:	96 98       	cbi	0x12, 6	; 18
    1392:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1396:	84 ff       	sbrs	r24, 4
    1398:	e4 c0       	rjmp	.+456    	; 0x1562 <__vector_4+0x322>
    139a:	c2 98       	cbi	0x18, 2	; 24
    139c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    13a0:	81 ff       	sbrs	r24, 1
    13a2:	e1 c0       	rjmp	.+450    	; 0x1566 <__vector_4+0x326>
    13a4:	c4 98       	cbi	0x18, 4	; 24
    13a6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    13aa:	82 ff       	sbrs	r24, 2
    13ac:	de c0       	rjmp	.+444    	; 0x156a <__vector_4+0x32a>
    13ae:	c1 98       	cbi	0x18, 1	; 24
    13b0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    13b4:	85 ff       	sbrs	r24, 5
    13b6:	db c0       	rjmp	.+438    	; 0x156e <__vector_4+0x32e>
    13b8:	c0 98       	cbi	0x18, 0	; 24
    13ba:	36 99       	sbic	0x06, 6	; 6
    13bc:	39 c0       	rjmp	.+114    	; 0x1430 <__vector_4+0x1f0>
    13be:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    13c2:	84 30       	cpi	r24, 0x04	; 4
    13c4:	08 f0       	brcs	.+2      	; 0x13c8 <__vector_4+0x188>
    13c6:	d5 c0       	rjmp	.+426    	; 0x1572 <__vector_4+0x332>
    13c8:	85 b1       	in	r24, 0x05	; 5
    13ca:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <adc_ch_prev>
    13ce:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    13d2:	86 fd       	sbrc	r24, 6
    13d4:	2d c0       	rjmp	.+90     	; 0x1430 <__vector_4+0x1f0>
    13d6:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <adc_ch_prev>
    13da:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
    13de:	f0 e0       	ldi	r31, 0x00	; 0
    13e0:	ee 0f       	add	r30, r30
    13e2:	ff 1f       	adc	r31, r31
    13e4:	eb 5f       	subi	r30, 0xFB	; 251
    13e6:	fe 4f       	sbci	r31, 0xFE	; 254
    13e8:	20 81       	ld	r18, Z
    13ea:	31 81       	ldd	r19, Z+1	; 0x01
    13ec:	82 0f       	add	r24, r18
    13ee:	93 2f       	mov	r25, r19
    13f0:	91 1d       	adc	r25, r1
    13f2:	91 83       	std	Z+1, r25	; 0x01
    13f4:	80 83       	st	Z, r24
    13f6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    13fa:	8f 5f       	subi	r24, 0xFF	; 255
    13fc:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <adc_ch_idx>
    1400:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    1404:	84 30       	cpi	r24, 0x04	; 4
    1406:	60 f0       	brcs	.+24     	; 0x1420 <__vector_4+0x1e0>
    1408:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <adc_ch_idx>
    140c:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    1410:	8f 5f       	subi	r24, 0xFF	; 255
    1412:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <adc_scan_state>
    1416:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    141a:	80 64       	ori	r24, 0x40	; 64
    141c:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1420:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
    1424:	f0 e0       	ldi	r31, 0x00	; 0
    1426:	e0 5a       	subi	r30, 0xA0	; 160
    1428:	ff 4f       	sbci	r31, 0xFF	; 255
    142a:	80 81       	ld	r24, Z
    142c:	87 b9       	out	0x07, r24	; 7
    142e:	36 9a       	sbi	0x06, 6	; 6
    1430:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1434:	81 ff       	sbrs	r24, 1
    1436:	0b c0       	rjmp	.+22     	; 0x144e <__vector_4+0x20e>
    1438:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
    143c:	81 11       	cpse	r24, r1
    143e:	9c c0       	rjmp	.+312    	; 0x1578 <__vector_4+0x338>
    1440:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
    1444:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1448:	8d 7f       	andi	r24, 0xFD	; 253
    144a:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    144e:	80 91 af 00 	lds	r24, 0x00AF	; 0x8000af <scan_enable_flag>
    1452:	80 fd       	sbrc	r24, 0
    1454:	9a c0       	rjmp	.+308    	; 0x158a <__vector_4+0x34a>
    1456:	84 99       	sbic	0x10, 4	; 16
    1458:	95 c0       	rjmp	.+298    	; 0x1584 <__vector_4+0x344>
    145a:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
    145e:	8f 3f       	cpi	r24, 0xFF	; 255
    1460:	29 f0       	breq	.+10     	; 0x146c <__vector_4+0x22c>
    1462:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
    1466:	8f 5f       	subi	r24, 0xFF	; 255
    1468:	80 93 f4 00 	sts	0x00F4, r24	; 0x8000f4 <door1_debounce>
    146c:	83 99       	sbic	0x10, 3	; 16
    146e:	8f c0       	rjmp	.+286    	; 0x158e <__vector_4+0x34e>
    1470:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
    1474:	8f 3f       	cpi	r24, 0xFF	; 255
    1476:	29 f0       	breq	.+10     	; 0x1482 <__vector_4+0x242>
    1478:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
    147c:	8f 5f       	subi	r24, 0xFF	; 255
    147e:	80 93 f3 00 	sts	0x00F3, r24	; 0x8000f3 <door2_debounce>
    1482:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <tick_10>
    1486:	8f 5f       	subi	r24, 0xFF	; 255
    1488:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <tick_10>
    148c:	8a 30       	cpi	r24, 0x0A	; 10
    148e:	18 f1       	brcs	.+70     	; 0x14d6 <__vector_4+0x296>
    1490:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <tick_10>
    1494:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    1498:	88 23       	and	r24, r24
    149a:	29 f0       	breq	.+10     	; 0x14a6 <__vector_4+0x266>
    149c:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    14a0:	81 50       	subi	r24, 0x01	; 1
    14a2:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <beep_on_cnt>
    14a6:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    14aa:	88 23       	and	r24, r24
    14ac:	29 f0       	breq	.+10     	; 0x14b8 <__vector_4+0x278>
    14ae:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    14b2:	81 50       	subi	r24, 0x01	; 1
    14b4:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <beep_off_cnt>
    14b8:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    14bc:	8f 5f       	subi	r24, 0xFF	; 255
    14be:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <tick_100>
    14c2:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    14c6:	82 33       	cpi	r24, 0x32	; 50
    14c8:	09 f0       	breq	.+2      	; 0x14cc <__vector_4+0x28c>
    14ca:	64 c0       	rjmp	.+200    	; 0x1594 <__vector_4+0x354>
    14cc:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    14d0:	82 60       	ori	r24, 0x02	; 2
    14d2:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    14d6:	ff 91       	pop	r31
    14d8:	ef 91       	pop	r30
    14da:	bf 91       	pop	r27
    14dc:	af 91       	pop	r26
    14de:	9f 91       	pop	r25
    14e0:	8f 91       	pop	r24
    14e2:	7f 91       	pop	r23
    14e4:	6f 91       	pop	r22
    14e6:	5f 91       	pop	r21
    14e8:	4f 91       	pop	r20
    14ea:	3f 91       	pop	r19
    14ec:	2f 91       	pop	r18
    14ee:	0f 90       	pop	r0
    14f0:	0f be       	out	0x3f, r0	; 63
    14f2:	0f 90       	pop	r0
    14f4:	1f 90       	pop	r1
    14f6:	18 95       	reti
    14f8:	81 e0       	ldi	r24, 0x01	; 1
    14fa:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    14fe:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <btn_state+0x1>
    1502:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    1506:	8f ee       	ldi	r24, 0xEF	; 239
    1508:	0a cf       	rjmp	.-492    	; 0x131e <__vector_4+0xde>
    150a:	82 e0       	ldi	r24, 0x02	; 2
    150c:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1510:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <btn_state+0x2>
    1514:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    1518:	87 ef       	ldi	r24, 0xF7	; 247
    151a:	01 cf       	rjmp	.-510    	; 0x131e <__vector_4+0xde>
    151c:	83 e0       	ldi	r24, 0x03	; 3
    151e:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1522:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <btn_state+0x3>
    1526:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    152a:	8b ef       	ldi	r24, 0xFB	; 251
    152c:	f8 ce       	rjmp	.-528    	; 0x131e <__vector_4+0xde>
    152e:	84 e0       	ldi	r24, 0x04	; 4
    1530:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1534:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <btn_state+0x4>
    1538:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    153c:	8d ef       	ldi	r24, 0xFD	; 253
    153e:	ef ce       	rjmp	.-546    	; 0x131e <__vector_4+0xde>
    1540:	85 e0       	ldi	r24, 0x05	; 5
    1542:	0e 94 06 08 	call	0x100c	; 0x100c <button_scan_poll>
    1546:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <btn_state+0x5>
    154a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    154e:	8e ef       	ldi	r24, 0xFE	; 254
    1550:	e6 ce       	rjmp	.-564    	; 0x131e <__vector_4+0xde>
    1552:	a9 98       	cbi	0x15, 1	; 21
    1554:	f8 ce       	rjmp	.-528    	; 0x1346 <__vector_4+0x106>
    1556:	a9 98       	cbi	0x15, 1	; 21
    1558:	09 cf       	rjmp	.-494    	; 0x136c <__vector_4+0x12c>
    155a:	95 9a       	sbi	0x12, 5	; 18
    155c:	15 cf       	rjmp	.-470    	; 0x1388 <__vector_4+0x148>
    155e:	96 9a       	sbi	0x12, 6	; 18
    1560:	18 cf       	rjmp	.-464    	; 0x1392 <__vector_4+0x152>
    1562:	c2 9a       	sbi	0x18, 2	; 24
    1564:	1b cf       	rjmp	.-458    	; 0x139c <__vector_4+0x15c>
    1566:	c4 9a       	sbi	0x18, 4	; 24
    1568:	1e cf       	rjmp	.-452    	; 0x13a6 <__vector_4+0x166>
    156a:	c1 9a       	sbi	0x18, 1	; 24
    156c:	21 cf       	rjmp	.-446    	; 0x13b0 <__vector_4+0x170>
    156e:	c0 9a       	sbi	0x18, 0	; 24
    1570:	24 cf       	rjmp	.-440    	; 0x13ba <__vector_4+0x17a>
    1572:	85 b1       	in	r24, 0x05	; 5
    1574:	80 95       	com	r24
    1576:	29 cf       	rjmp	.-430    	; 0x13ca <__vector_4+0x18a>
    1578:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
    157c:	81 50       	subi	r24, 0x01	; 1
    157e:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
    1582:	65 cf       	rjmp	.-310    	; 0x144e <__vector_4+0x20e>
    1584:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
    1588:	71 cf       	rjmp	.-286    	; 0x146c <__vector_4+0x22c>
    158a:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
    158e:	10 92 f3 00 	sts	0x00F3, r1	; 0x8000f3 <door2_debounce>
    1592:	77 cf       	rjmp	.-274    	; 0x1482 <__vector_4+0x242>
    1594:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    1598:	84 36       	cpi	r24, 0x64	; 100
    159a:	08 f4       	brcc	.+2      	; 0x159e <__vector_4+0x35e>
    159c:	9c cf       	rjmp	.-200    	; 0x14d6 <__vector_4+0x296>
    159e:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <tick_100>
    15a2:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    15a6:	81 60       	ori	r24, 0x01	; 1
    15a8:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    15ac:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    15b0:	8d 7f       	andi	r24, 0xFD	; 253
    15b2:	8f cf       	rjmp	.-226    	; 0x14d2 <__vector_4+0x292>

000015b4 <__vector_11>:
    15b4:	1f 92       	push	r1
    15b6:	0f 92       	push	r0
    15b8:	0f b6       	in	r0, 0x3f	; 63
    15ba:	0f 92       	push	r0
    15bc:	11 24       	eor	r1, r1
    15be:	2f 93       	push	r18
    15c0:	3f 93       	push	r19
    15c2:	8f 93       	push	r24
    15c4:	9f 93       	push	r25
    15c6:	ef 93       	push	r30
    15c8:	ff 93       	push	r31
    15ca:	9c b1       	in	r25, 0x0c	; 12
    15cc:	90 93 a7 00 	sts	0x00A7, r25	; 0x8000a7 <uart_rx_byte>
    15d0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    15d4:	80 fd       	sbrc	r24, 0
    15d6:	4e c0       	rjmp	.+156    	; 0x1674 <__vector_11+0xc0>
    15d8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    15dc:	81 fd       	sbrc	r24, 1
    15de:	08 c0       	rjmp	.+16     	; 0x15f0 <__vector_11+0x3c>
    15e0:	80 ef       	ldi	r24, 0xF0	; 240
    15e2:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
    15e6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    15ea:	82 60       	ori	r24, 0x02	; 2
    15ec:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    15f0:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    15f4:	80 31       	cpi	r24, 0x10	; 16
    15f6:	30 f4       	brcc	.+12     	; 0x1604 <__vector_11+0x50>
    15f8:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    15fc:	f0 e0       	ldi	r31, 0x00	; 0
    15fe:	e2 57       	subi	r30, 0x72	; 114
    1600:	ff 4f       	sbci	r31, 0xFF	; 255
    1602:	90 83       	st	Z, r25
    1604:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
    1608:	8f 5f       	subi	r24, 0xFF	; 255
    160a:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <proto_cnt_c>
    160e:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
    1612:	85 30       	cpi	r24, 0x05	; 5
    1614:	48 f0       	brcs	.+18     	; 0x1628 <__vector_11+0x74>
    1616:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    161a:	83 ff       	sbrs	r24, 3
    161c:	36 c0       	rjmp	.+108    	; 0x168a <__vector_11+0xd6>
    161e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1622:	87 7f       	andi	r24, 0xF7	; 247
    1624:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1628:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <proto_cnt_a>
    162c:	30 91 a3 00 	lds	r19, 0x00A3	; 0x8000a3 <proto_cnt_b>
    1630:	20 91 a2 00 	lds	r18, 0x00A2	; 0x8000a2 <proto_cnt_c>
    1634:	90 91 a1 00 	lds	r25, 0x00A1	; 0x8000a1 <proto_cnt_d>
    1638:	83 0f       	add	r24, r19
    163a:	82 0f       	add	r24, r18
    163c:	89 0f       	add	r24, r25
    163e:	8f 3f       	cpi	r24, 0xFF	; 255
    1640:	91 f4       	brne	.+36     	; 0x1666 <__vector_11+0xb2>
    1642:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1646:	8d 7c       	andi	r24, 0xCD	; 205
    1648:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    164c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1650:	81 60       	ori	r24, 0x01	; 1
    1652:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1656:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    165a:	83 fd       	sbrc	r24, 3
    165c:	09 c0       	rjmp	.+18     	; 0x1670 <__vector_11+0xbc>
    165e:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    1662:	87 ff       	sbrs	r24, 7
    1664:	05 c0       	rjmp	.+10     	; 0x1670 <__vector_11+0xbc>
    1666:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    166a:	8e 7f       	andi	r24, 0xFE	; 254
    166c:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1670:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
    1674:	ff 91       	pop	r31
    1676:	ef 91       	pop	r30
    1678:	9f 91       	pop	r25
    167a:	8f 91       	pop	r24
    167c:	3f 91       	pop	r19
    167e:	2f 91       	pop	r18
    1680:	0f 90       	pop	r0
    1682:	0f be       	out	0x3f, r0	; 63
    1684:	0f 90       	pop	r0
    1686:	1f 90       	pop	r1
    1688:	18 95       	reti
    168a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    168e:	88 60       	ori	r24, 0x08	; 8
    1690:	c9 cf       	rjmp	.-110    	; 0x1624 <__vector_11+0x70>

00001692 <__vector_12>:
    1692:	1f 92       	push	r1
    1694:	0f 92       	push	r0
    1696:	0f b6       	in	r0, 0x3f	; 63
    1698:	0f 92       	push	r0
    169a:	11 24       	eor	r1, r1
    169c:	8f 93       	push	r24
    169e:	9f 93       	push	r25
    16a0:	ef 93       	push	r30
    16a2:	ff 93       	push	r31
    16a4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    16a8:	86 ff       	sbrs	r24, 6
    16aa:	11 c0       	rjmp	.+34     	; 0x16ce <__vector_12+0x3c>
    16ac:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    16b0:	8c b9       	out	0x0c, r24	; 12
    16b2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    16b6:	8f 7b       	andi	r24, 0xBF	; 191
    16b8:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    16bc:	ff 91       	pop	r31
    16be:	ef 91       	pop	r30
    16c0:	9f 91       	pop	r25
    16c2:	8f 91       	pop	r24
    16c4:	0f 90       	pop	r0
    16c6:	0f be       	out	0x3f, r0	; 63
    16c8:	0f 90       	pop	r0
    16ca:	1f 90       	pop	r1
    16cc:	18 95       	reti
    16ce:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    16d2:	82 ff       	sbrs	r24, 2
    16d4:	0a c0       	rjmp	.+20     	; 0x16ea <__vector_12+0x58>
    16d6:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
    16da:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    16de:	8c b9       	out	0x0c, r24	; 12
    16e0:	55 98       	cbi	0x0a, 5	; 10
    16e2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    16e6:	8b 7f       	andi	r24, 0xFB	; 251
    16e8:	e7 cf       	rjmp	.-50     	; 0x16b8 <__vector_12+0x26>
    16ea:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    16ee:	88 30       	cpi	r24, 0x08	; 8
    16f0:	10 f0       	brcs	.+4      	; 0x16f6 <__vector_12+0x64>
    16f2:	55 98       	cbi	0x0a, 5	; 10
    16f4:	e3 cf       	rjmp	.-58     	; 0x16bc <__vector_12+0x2a>
    16f6:	e0 91 a0 00 	lds	r30, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    16fa:	f0 e0       	ldi	r31, 0x00	; 0
    16fc:	ea 57       	subi	r30, 0x7A	; 122
    16fe:	ff 4f       	sbci	r31, 0xFF	; 255
    1700:	90 81       	ld	r25, Z
    1702:	90 93 a6 00 	sts	0x00A6, r25	; 0x8000a6 <proto_rx_byte>
    1706:	9c b9       	out	0x0c, r25	; 12
    1708:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    170c:	8f 5f       	subi	r24, 0xFF	; 255
    170e:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    1712:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
    1716:	89 1b       	sub	r24, r25
    1718:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    171c:	cf cf       	rjmp	.-98     	; 0x16bc <__vector_12+0x2a>

0000171e <main>:
    171e:	e0 ef       	ldi	r30, 0xF0	; 240
    1720:	ff e3       	ldi	r31, 0x3F	; 63
    1722:	e4 91       	lpm	r30, Z
    1724:	e1 bf       	out	0x31, r30	; 49
    1726:	80 e5       	ldi	r24, 0x50	; 80
    1728:	9f ef       	ldi	r25, 0xFF	; 255
    172a:	01 97       	sbiw	r24, 0x01	; 1
    172c:	09 f0       	breq	.+2      	; 0x1730 <main+0x12>
    172e:	37 c1       	rjmp	.+622    	; 0x199e <main+0x280>
    1730:	8f e0       	ldi	r24, 0x0F	; 15
    1732:	81 bd       	out	0x21, r24	; 33
    1734:	84 e0       	ldi	r24, 0x04	; 4
    1736:	85 bd       	out	0x25, r24	; 37
    1738:	8f eb       	ldi	r24, 0xBF	; 191
    173a:	84 bd       	out	0x24, r24	; 36
    173c:	89 b7       	in	r24, 0x39	; 57
    173e:	80 64       	ori	r24, 0x40	; 64
    1740:	89 bf       	out	0x39, r24	; 57
    1742:	86 e8       	ldi	r24, 0x86	; 134
    1744:	86 b9       	out	0x06, r24	; 6
    1746:	91 e6       	ldi	r25, 0x61	; 97
    1748:	97 b9       	out	0x07, r25	; 7
    174a:	36 9a       	sbi	0x06, 6	; 6
    174c:	1a ba       	out	0x1a, r1	; 26
    174e:	1b ba       	out	0x1b, r1	; 27
    1750:	9f e3       	ldi	r25, 0x3F	; 63
    1752:	97 bb       	out	0x17, r25	; 23
    1754:	97 ef       	ldi	r25, 0xF7	; 247
    1756:	98 bb       	out	0x18, r25	; 24
    1758:	c3 9a       	sbi	0x18, 3	; 24
    175a:	c1 9a       	sbi	0x18, 1	; 24
    175c:	93 ec       	ldi	r25, 0xC3	; 195
    175e:	94 bb       	out	0x14, r25	; 20
    1760:	9c eb       	ldi	r25, 0xBC	; 188
    1762:	95 bb       	out	0x15, r25	; 21
    1764:	af 98       	cbi	0x15, 7	; 21
    1766:	92 e6       	ldi	r25, 0x62	; 98
    1768:	91 bb       	out	0x11, r25	; 17
    176a:	93 e6       	ldi	r25, 0x63	; 99
    176c:	92 bb       	out	0x12, r25	; 18
    176e:	93 e3       	ldi	r25, 0x33	; 51
    1770:	99 b9       	out	0x09, r25	; 9
    1772:	92 e0       	ldi	r25, 0x02	; 2
    1774:	9b b9       	out	0x0b, r25	; 11
    1776:	98 e9       	ldi	r25, 0x98	; 152
    1778:	9a b9       	out	0x0a, r25	; 10
    177a:	80 bd       	out	0x20, r24	; 32
    177c:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <reset_state_flag>
    1780:	10 92 3f 01 	sts	0x013F, r1	; 0x80013f <alarm_flags>
    1784:	10 92 3d 01 	sts	0x013D, r1	; 0x80013d <defrost_flags>
    1788:	8f e7       	ldi	r24, 0x7F	; 127
    178a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    178e:	8a 3a       	cpi	r24, 0xAA	; 170
    1790:	01 f1       	breq	.+64     	; 0x17d2 <main+0xb4>
    1792:	60 e0       	ldi	r22, 0x00	; 0
    1794:	8b e4       	ldi	r24, 0x4B	; 75
    1796:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    179a:	60 e0       	ldi	r22, 0x00	; 0
    179c:	89 e1       	ldi	r24, 0x19	; 25
    179e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17a2:	6a ea       	ldi	r22, 0xAA	; 170
    17a4:	8f e7       	ldi	r24, 0x7F	; 127
    17a6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17aa:	60 e0       	ldi	r22, 0x00	; 0
    17ac:	85 e0       	ldi	r24, 0x05	; 5
    17ae:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17b2:	62 e0       	ldi	r22, 0x02	; 2
    17b4:	81 e4       	ldi	r24, 0x41	; 65
    17b6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17ba:	6d e0       	ldi	r22, 0x0D	; 13
    17bc:	8f e0       	ldi	r24, 0x0F	; 15
    17be:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17c2:	60 e0       	ldi	r22, 0x00	; 0
    17c4:	8d e2       	ldi	r24, 0x2D	; 45
    17c6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17ca:	60 e0       	ldi	r22, 0x00	; 0
    17cc:	87 e3       	ldi	r24, 0x37	; 55
    17ce:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17d2:	8b e4       	ldi	r24, 0x4B	; 75
    17d4:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    17d8:	80 ff       	sbrs	r24, 0
    17da:	e3 c0       	rjmp	.+454    	; 0x19a2 <main+0x284>
    17dc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    17e0:	86 60       	ori	r24, 0x06	; 6
    17e2:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    17e6:	89 e1       	ldi	r24, 0x19	; 25
    17e8:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    17ec:	81 30       	cpi	r24, 0x01	; 1
    17ee:	09 f0       	breq	.+2      	; 0x17f2 <main+0xd4>
    17f0:	dc c0       	rjmp	.+440    	; 0x19aa <main+0x28c>
    17f2:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    17f6:	81 60       	ori	r24, 0x01	; 1
    17f8:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    17fc:	85 e0       	ldi	r24, 0x05	; 5
    17fe:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1802:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    1806:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    180a:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    180e:	81 e4       	ldi	r24, 0x41	; 65
    1810:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1814:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    1818:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    181c:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1820:	8f e0       	ldi	r24, 0x0F	; 15
    1822:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1826:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    182a:	8d e2       	ldi	r24, 0x2D	; 45
    182c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1830:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    1834:	87 e3       	ldi	r24, 0x37	; 55
    1836:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    183a:	80 ff       	sbrs	r24, 0
    183c:	ba c0       	rjmp	.+372    	; 0x19b2 <main+0x294>
    183e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1842:	82 60       	ori	r24, 0x02	; 2
    1844:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1848:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <work_minutes>
    184c:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1850:	80 ff       	sbrs	r24, 0
    1852:	b3 c0       	rjmp	.+358    	; 0x19ba <main+0x29c>
    1854:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1858:	82 fd       	sbrc	r24, 2
    185a:	af c0       	rjmp	.+350    	; 0x19ba <main+0x29c>
    185c:	85 e0       	ldi	r24, 0x05	; 5
    185e:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    1862:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
    1866:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    186a:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    186e:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    1872:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    1876:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    187a:	87 7f       	andi	r24, 0xF7	; 247
    187c:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1880:	90 e0       	ldi	r25, 0x00	; 0
    1882:	80 e0       	ldi	r24, 0x00	; 0
    1884:	fc 01       	movw	r30, r24
    1886:	e5 57       	subi	r30, 0x75	; 117
    1888:	ff 4f       	sbci	r31, 0xFF	; 255
    188a:	e4 91       	lpm	r30, Z
    188c:	dc 01       	movw	r26, r24
    188e:	a4 5e       	subi	r26, 0xE4	; 228
    1890:	be 4f       	sbci	r27, 0xFE	; 254
    1892:	ec 93       	st	X, r30
    1894:	01 96       	adiw	r24, 0x01	; 1
    1896:	88 30       	cpi	r24, 0x08	; 8
    1898:	91 05       	cpc	r25, r1
    189a:	a1 f7       	brne	.-24     	; 0x1884 <main+0x166>
    189c:	e3 e9       	ldi	r30, 0x93	; 147
    189e:	f0 e0       	ldi	r31, 0x00	; 0
    18a0:	e4 91       	lpm	r30, Z
    18a2:	e0 93 13 01 	sts	0x0113, r30	; 0x800113 <alarm_blink_phase>
    18a6:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
    18aa:	78 94       	sei
    18ac:	f4 e0       	ldi	r31, 0x04	; 4
    18ae:	3f 2e       	mov	r3, r31
    18b0:	a4 e0       	ldi	r26, 0x04	; 4
    18b2:	4a 2e       	mov	r4, r26
    18b4:	bc e3       	ldi	r27, 0x3C	; 60
    18b6:	5b 2e       	mov	r5, r27
    18b8:	c6 e0       	ldi	r28, 0x06	; 6
    18ba:	ac 2e       	mov	r10, r28
    18bc:	dc e3       	ldi	r29, 0x3C	; 60
    18be:	ed 2e       	mov	r14, r29
    18c0:	f1 2c       	mov	r15, r1
    18c2:	00 ee       	ldi	r16, 0xE0	; 224
    18c4:	11 e0       	ldi	r17, 0x01	; 1
    18c6:	8c ed       	ldi	r24, 0xDC	; 220
    18c8:	c8 2e       	mov	r12, r24
    18ca:	85 e0       	ldi	r24, 0x05	; 5
    18cc:	d8 2e       	mov	r13, r24
    18ce:	e4 e1       	ldi	r30, 0x14	; 20
    18d0:	6e 2e       	mov	r6, r30
    18d2:	cf e1       	ldi	r28, 0x1F	; 31
    18d4:	4e e1       	ldi	r20, 0x1E	; 30
    18d6:	b4 2e       	mov	r11, r20
    18d8:	5d e1       	ldi	r21, 0x1D	; 29
    18da:	95 2e       	mov	r9, r21
    18dc:	6c e1       	ldi	r22, 0x1C	; 28
    18de:	76 2e       	mov	r7, r22
    18e0:	7e ef       	ldi	r23, 0xFE	; 254
    18e2:	87 2e       	mov	r8, r23
    18e4:	df ef       	ldi	r29, 0xFF	; 255
    18e6:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    18ea:	88 23       	and	r24, r24
    18ec:	31 f1       	breq	.+76     	; 0x193a <main+0x21c>
    18ee:	90 e0       	ldi	r25, 0x00	; 0
    18f0:	80 e0       	ldi	r24, 0x00	; 0
    18f2:	fc 01       	movw	r30, r24
    18f4:	ee 0f       	add	r30, r30
    18f6:	ff 1f       	adc	r31, r31
    18f8:	ee 0f       	add	r30, r30
    18fa:	ff 1f       	adc	r31, r31
    18fc:	e4 5b       	subi	r30, 0xB4	; 180
    18fe:	fe 4f       	sbci	r31, 0xFE	; 254
    1900:	10 82       	st	Z, r1
    1902:	11 82       	std	Z+1, r1	; 0x01
    1904:	12 82       	std	Z+2, r1	; 0x02
    1906:	13 82       	std	Z+3, r1	; 0x03
    1908:	01 96       	adiw	r24, 0x01	; 1
    190a:	86 30       	cpi	r24, 0x06	; 6
    190c:	91 05       	cpc	r25, r1
    190e:	89 f7       	brne	.-30     	; 0x18f2 <main+0x1d4>
    1910:	10 92 48 01 	sts	0x0148, r1	; 0x800148 <btn_mode_cnt_a0>
    1914:	10 92 49 01 	sts	0x0149, r1	; 0x800149 <btn_mode_cnt_a0+0x1>
    1918:	10 92 4a 01 	sts	0x014A, r1	; 0x80014a <btn_mode_cnt_a0+0x2>
    191c:	10 92 4b 01 	sts	0x014B, r1	; 0x80014b <btn_mode_cnt_a0+0x3>
    1920:	10 92 44 01 	sts	0x0144, r1	; 0x800144 <btn_mode_cnt_a4>
    1924:	10 92 45 01 	sts	0x0145, r1	; 0x800145 <btn_mode_cnt_a4+0x1>
    1928:	10 92 46 01 	sts	0x0146, r1	; 0x800146 <btn_mode_cnt_a4+0x2>
    192c:	10 92 47 01 	sts	0x0147, r1	; 0x800147 <btn_mode_cnt_a4+0x3>
    1930:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    1934:	81 50       	subi	r24, 0x01	; 1
    1936:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    193a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    193e:	80 fd       	sbrc	r24, 0
    1940:	7b c1       	rjmp	.+758    	; 0x1c38 <main+0x51a>
    1942:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1946:	86 fd       	sbrc	r24, 6
    1948:	7e c0       	rjmp	.+252    	; 0x1a46 <main+0x328>
    194a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    194e:	84 fd       	sbrc	r24, 4
    1950:	c5 c3       	rjmp	.+1930   	; 0x20dc <main+0x9be>
    1952:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1956:	81 11       	cpse	r24, r1
    1958:	a2 c3       	rjmp	.+1860   	; 0x209e <main+0x980>
    195a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    195e:	87 fd       	sbrc	r24, 7
    1960:	9e c3       	rjmp	.+1852   	; 0x209e <main+0x980>
    1962:	e0 91 fa 00 	lds	r30, 0x00FA	; 0x8000fa <sec_cnt>
    1966:	e4 31       	cpi	r30, 0x14	; 20
    1968:	08 f0       	brcs	.+2      	; 0x196c <main+0x24e>
    196a:	51 c0       	rjmp	.+162    	; 0x1a0e <main+0x2f0>
    196c:	f0 e0       	ldi	r31, 0x00	; 0
    196e:	e5 54       	subi	r30, 0x45	; 69
    1970:	f3 4f       	sbci	r31, 0xF3	; 243
    1972:	0c 94 9f 19 	jmp	0x333e	; 0x333e <__tablejump2__>
    1976:	05 0d       	add	r16, r5
    1978:	07 0d       	add	r16, r7
    197a:	e2 0c       	add	r14, r2
    197c:	07 0d       	add	r16, r7
    197e:	05 0d       	add	r16, r5
    1980:	e8 0c       	add	r14, r8
    1982:	07 0d       	add	r16, r7
    1984:	05 0d       	add	r16, r5
    1986:	f9 0c       	add	r15, r9
    1988:	07 0d       	add	r16, r7
    198a:	05 0d       	add	r16, r5
    198c:	fd 0c       	add	r15, r13
    198e:	07 0d       	add	r16, r7
    1990:	05 0d       	add	r16, r5
    1992:	1c 10       	cpse	r1, r12
    1994:	07 0d       	add	r16, r7
    1996:	07 0d       	add	r16, r7
    1998:	07 0d       	add	r16, r7
    199a:	07 0d       	add	r16, r7
    199c:	20 10       	cpse	r2, r0
    199e:	a8 95       	wdr
    19a0:	c4 ce       	rjmp	.-632    	; 0x172a <main+0xc>
    19a2:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    19a6:	89 7f       	andi	r24, 0xF9	; 249
    19a8:	1c cf       	rjmp	.-456    	; 0x17e2 <main+0xc4>
    19aa:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    19ae:	8e 7f       	andi	r24, 0xFE	; 254
    19b0:	23 cf       	rjmp	.-442    	; 0x17f8 <main+0xda>
    19b2:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    19b6:	8d 7f       	andi	r24, 0xFD	; 253
    19b8:	45 cf       	rjmp	.-374    	; 0x1844 <main+0x126>
    19ba:	83 e0       	ldi	r24, 0x03	; 3
    19bc:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    19c0:	82 e0       	ldi	r24, 0x02	; 2
    19c2:	4f cf       	rjmp	.-354    	; 0x1862 <main+0x144>
    19c4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19c8:	80 62       	ori	r24, 0x20	; 32
    19ca:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    19ce:	1f c0       	rjmp	.+62     	; 0x1a0e <main+0x2f0>
    19d0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    19d4:	83 ff       	sbrs	r24, 3
    19d6:	09 c0       	rjmp	.+18     	; 0x19ea <main+0x2cc>
    19d8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19dc:	8f 7e       	andi	r24, 0xEF	; 239
    19de:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    19e2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19e6:	82 60       	ori	r24, 0x02	; 2
    19e8:	f0 cf       	rjmp	.-32     	; 0x19ca <main+0x2ac>
    19ea:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19ee:	80 61       	ori	r24, 0x10	; 16
    19f0:	f6 cf       	rjmp	.-20     	; 0x19de <main+0x2c0>
    19f2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19f6:	88 60       	ori	r24, 0x08	; 8
    19f8:	e8 cf       	rjmp	.-48     	; 0x19ca <main+0x2ac>
    19fa:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    19fe:	84 ff       	sbrs	r24, 4
    1a00:	b2 c6       	rjmp	.+3428   	; 0x2766 <main+0x1048>
    1a02:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a06:	8b 7f       	andi	r24, 0xFB	; 251
    1a08:	e0 cf       	rjmp	.-64     	; 0x19ca <main+0x2ac>
    1a0a:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    1a0e:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1a12:	87 ff       	sbrs	r24, 7
    1a14:	18 c0       	rjmp	.+48     	; 0x1a46 <main+0x328>
    1a16:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1a1a:	8f 77       	andi	r24, 0x7F	; 127
    1a1c:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    1a20:	60 91 2e 01 	lds	r22, 0x012E	; 0x80012e <defrost_counter>
    1a24:	8f e0       	ldi	r24, 0x0F	; 15
    1a26:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1a2a:	60 91 30 01 	lds	r22, 0x0130	; 0x800130 <defrost_retry_cnt>
    1a2e:	8d e2       	ldi	r24, 0x2D	; 45
    1a30:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1a34:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    1a38:	88 31       	cpi	r24, 0x18	; 24
    1a3a:	28 f4       	brcc	.+10     	; 0x1a46 <main+0x328>
    1a3c:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    1a40:	8f 5f       	subi	r24, 0xFF	; 255
    1a42:	80 93 31 01 	sts	0x0131, r24	; 0x800131 <save_cycle_cnt>
    1a46:	0e 94 cb 08 	call	0x1196	; 0x1196 <check_door_switches>
    1a4a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1a4e:	83 ff       	sbrs	r24, 3
    1a50:	3c c0       	rjmp	.+120    	; 0x1aca <main+0x3ac>
    1a52:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1a56:	8b 3f       	cpi	r24, 0xFB	; 251
    1a58:	08 f0       	brcs	.+2      	; 0x1a5c <main+0x33e>
    1a5a:	b4 c7       	rjmp	.+3944   	; 0x29c4 <main+0x12a6>
    1a5c:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1a60:	85 30       	cpi	r24, 0x05	; 5
    1a62:	08 f4       	brcc	.+2      	; 0x1a66 <main+0x348>
    1a64:	af c7       	rjmp	.+3934   	; 0x29c4 <main+0x12a6>
    1a66:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1a6a:	8e 7f       	andi	r24, 0xFE	; 254
    1a6c:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1a70:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    1a74:	8b 3f       	cpi	r24, 0xFB	; 251
    1a76:	08 f0       	brcs	.+2      	; 0x1a7a <main+0x35c>
    1a78:	a9 c7       	rjmp	.+3922   	; 0x29cc <main+0x12ae>
    1a7a:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    1a7e:	85 30       	cpi	r24, 0x05	; 5
    1a80:	08 f4       	brcc	.+2      	; 0x1a84 <main+0x366>
    1a82:	a4 c7       	rjmp	.+3912   	; 0x29cc <main+0x12ae>
    1a84:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1a88:	8b 7f       	andi	r24, 0xFB	; 251
    1a8a:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1a8e:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1a92:	8b 3f       	cpi	r24, 0xFB	; 251
    1a94:	08 f0       	brcs	.+2      	; 0x1a98 <main+0x37a>
    1a96:	9e c7       	rjmp	.+3900   	; 0x29d4 <main+0x12b6>
    1a98:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1a9c:	85 30       	cpi	r24, 0x05	; 5
    1a9e:	08 f4       	brcc	.+2      	; 0x1aa2 <main+0x384>
    1aa0:	99 c7       	rjmp	.+3890   	; 0x29d4 <main+0x12b6>
    1aa2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1aa6:	87 7f       	andi	r24, 0xF7	; 247
    1aa8:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1aac:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1ab0:	8b 3f       	cpi	r24, 0xFB	; 251
    1ab2:	08 f0       	brcs	.+2      	; 0x1ab6 <main+0x398>
    1ab4:	93 c7       	rjmp	.+3878   	; 0x29dc <main+0x12be>
    1ab6:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1aba:	85 30       	cpi	r24, 0x05	; 5
    1abc:	08 f4       	brcc	.+2      	; 0x1ac0 <main+0x3a2>
    1abe:	8e c7       	rjmp	.+3868   	; 0x29dc <main+0x12be>
    1ac0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1ac4:	8f 7e       	andi	r24, 0xEF	; 239
    1ac6:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1aca:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1ace:	8f 36       	cpi	r24, 0x6F	; 111
    1ad0:	08 f4       	brcc	.+2      	; 0x1ad4 <main+0x3b6>
    1ad2:	88 c7       	rjmp	.+3856   	; 0x29e4 <main+0x12c6>
    1ad4:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
    1ad8:	88 31       	cpi	r24, 0x18	; 24
    1ada:	68 f0       	brcs	.+26     	; 0x1af6 <main+0x3d8>
    1adc:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
    1ae0:	81 11       	cpse	r24, r1
    1ae2:	09 c0       	rjmp	.+18     	; 0x1af6 <main+0x3d8>
    1ae4:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
    1ae8:	8c 33       	cpi	r24, 0x3C	; 60
    1aea:	28 f0       	brcs	.+10     	; 0x1af6 <main+0x3d8>
    1aec:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1af0:	80 64       	ori	r24, 0x40	; 64
    1af2:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1af6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1afa:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <alarm_mask_copy>
    1afe:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    1b02:	88 23       	and	r24, r24
    1b04:	39 f1       	breq	.+78     	; 0x1b54 <main+0x436>
    1b06:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1b0a:	84 ff       	sbrs	r24, 4
    1b0c:	23 c0       	rjmp	.+70     	; 0x1b54 <main+0x436>
    1b0e:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1b12:	82 fd       	sbrc	r24, 2
    1b14:	74 c7       	rjmp	.+3816   	; 0x29fe <main+0x12e0>
    1b16:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1b1a:	8f 5f       	subi	r24, 0xFF	; 255
    1b1c:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_blink_idx>
    1b20:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1b24:	88 30       	cpi	r24, 0x08	; 8
    1b26:	10 f0       	brcs	.+4      	; 0x1b2c <main+0x40e>
    1b28:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_blink_idx>
    1b2c:	e0 91 f5 00 	lds	r30, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1b30:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    1b34:	f0 e0       	ldi	r31, 0x00	; 0
    1b36:	ec 59       	subi	r30, 0x9C	; 156
    1b38:	ff 4f       	sbci	r31, 0xFF	; 255
    1b3a:	90 81       	ld	r25, Z
    1b3c:	89 23       	and	r24, r25
    1b3e:	29 f0       	breq	.+10     	; 0x1b4a <main+0x42c>
    1b40:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1b44:	84 60       	ori	r24, 0x04	; 4
    1b46:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    1b4a:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1b4e:	8f 7e       	andi	r24, 0xEF	; 239
    1b50:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    1b54:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    1b58:	84 30       	cpi	r24, 0x04	; 4
    1b5a:	08 f0       	brcs	.+2      	; 0x1b5e <main+0x440>
    1b5c:	56 c7       	rjmp	.+3756   	; 0x2a0a <main+0x12ec>
    1b5e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1b62:	8f 77       	andi	r24, 0x7F	; 127
    1b64:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1b68:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1b6c:	83 ff       	sbrs	r24, 3
    1b6e:	64 c0       	rjmp	.+200    	; 0x1c38 <main+0x51a>
    1b70:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1b74:	81 fd       	sbrc	r24, 1
    1b76:	60 c0       	rjmp	.+192    	; 0x1c38 <main+0x51a>
    1b78:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1b7c:	82 60       	ori	r24, 0x02	; 2
    1b7e:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    1b82:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1b86:	8f 39       	cpi	r24, 0x9F	; 159
    1b88:	c0 f0       	brcs	.+48     	; 0x1bba <main+0x49c>
    1b8a:	60 e0       	ldi	r22, 0x00	; 0
    1b8c:	89 e1       	ldi	r24, 0x19	; 25
    1b8e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1b92:	60 e0       	ldi	r22, 0x00	; 0
    1b94:	8b e4       	ldi	r24, 0x4B	; 75
    1b96:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1b9a:	60 e0       	ldi	r22, 0x00	; 0
    1b9c:	85 e0       	ldi	r24, 0x05	; 5
    1b9e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1ba2:	62 e0       	ldi	r22, 0x02	; 2
    1ba4:	81 e4       	ldi	r24, 0x41	; 65
    1ba6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1baa:	6d e0       	ldi	r22, 0x0D	; 13
    1bac:	8f e0       	ldi	r24, 0x0F	; 15
    1bae:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1bb2:	60 e0       	ldi	r22, 0x00	; 0
    1bb4:	87 e3       	ldi	r24, 0x37	; 55
    1bb6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1bba:	8b e4       	ldi	r24, 0x4B	; 75
    1bbc:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1bc0:	80 ff       	sbrs	r24, 0
    1bc2:	2b c7       	rjmp	.+3670   	; 0x2a1a <main+0x12fc>
    1bc4:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1bc8:	86 60       	ori	r24, 0x06	; 6
    1bca:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    1bce:	89 e1       	ldi	r24, 0x19	; 25
    1bd0:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1bd4:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    1bd8:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
    1bdc:	81 30       	cpi	r24, 0x01	; 1
    1bde:	09 f0       	breq	.+2      	; 0x1be2 <main+0x4c4>
    1be0:	20 c7       	rjmp	.+3648   	; 0x2a22 <main+0x1304>
    1be2:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1be6:	81 60       	ori	r24, 0x01	; 1
    1be8:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1bec:	85 e0       	ldi	r24, 0x05	; 5
    1bee:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1bf2:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    1bf6:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1bfa:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1bfe:	81 e4       	ldi	r24, 0x41	; 65
    1c00:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1c04:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    1c08:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1c0c:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1c10:	8f e0       	ldi	r24, 0x0F	; 15
    1c12:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1c16:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    1c1a:	8d e2       	ldi	r24, 0x2D	; 45
    1c1c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1c20:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    1c24:	87 e3       	ldi	r24, 0x37	; 55
    1c26:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1c2a:	80 ff       	sbrs	r24, 0
    1c2c:	fe c6       	rjmp	.+3580   	; 0x2a2a <main+0x130c>
    1c2e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1c32:	82 60       	ori	r24, 0x02	; 2
    1c34:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1c38:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1c3c:	80 fd       	sbrc	r24, 0
    1c3e:	48 c0       	rjmp	.+144    	; 0x1cd0 <main+0x5b2>
    1c40:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1c44:	83 ff       	sbrs	r24, 3
    1c46:	fd c6       	rjmp	.+3578   	; 0x2a42 <main+0x1324>
    1c48:	80 92 1c 01 	sts	0x011C, r8	; 0x80011c <disp_seg>
    1c4c:	d0 93 1d 01 	sts	0x011D, r29	; 0x80011d <disp_seg+0x1>
    1c50:	d0 93 1e 01 	sts	0x011E, r29	; 0x80011e <disp_seg+0x2>
    1c54:	d0 93 1f 01 	sts	0x011F, r29	; 0x80011f <disp_seg+0x3>
    1c58:	d0 93 20 01 	sts	0x0120, r29	; 0x800120 <disp_seg+0x4>
    1c5c:	d0 93 21 01 	sts	0x0121, r29	; 0x800121 <disp_seg+0x5>
    1c60:	d0 93 22 01 	sts	0x0122, r29	; 0x800122 <disp_seg+0x6>
    1c64:	d0 93 23 01 	sts	0x0123, r29	; 0x800123 <disp_seg+0x7>
    1c68:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    1c6c:	81 30       	cpi	r24, 0x01	; 1
    1c6e:	81 f5       	brne	.+96     	; 0x1cd0 <main+0x5b2>
    1c70:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1c74:	83 fd       	sbrc	r24, 3
    1c76:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    1c7a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1c7e:	82 fd       	sbrc	r24, 2
    1c80:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    1c84:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1c88:	80 fd       	sbrc	r24, 0
    1c8a:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    1c8e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1c92:	84 fd       	sbrc	r24, 4
    1c94:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    1c98:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1c9c:	87 fd       	sbrc	r24, 7
    1c9e:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    1ca2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1ca6:	86 fd       	sbrc	r24, 6
    1ca8:	04 c0       	rjmp	.+8      	; 0x1cb2 <main+0x594>
    1caa:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1cae:	86 ff       	sbrs	r24, 6
    1cb0:	c0 c6       	rjmp	.+3456   	; 0x2a32 <main+0x1314>
    1cb2:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1cb6:	8d 7f       	andi	r24, 0xFD	; 253
    1cb8:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    1cbc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1cc0:	88 23       	and	r24, r24
    1cc2:	09 f4       	brne	.+2      	; 0x1cc6 <main+0x5a8>
    1cc4:	ba c6       	rjmp	.+3444   	; 0x2a3a <main+0x131c>
    1cc6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1cca:	8d 7f       	andi	r24, 0xFD	; 253
    1ccc:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    1cd0:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1cd4:	80 93 c4 00 	sts	0x00C4, r24	; 0x8000c4 <btn_scan_lo>
    1cd8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    1cdc:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <btn_scan_hi>
    1ce0:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    1ce4:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <btn_state>
    1ce8:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    1cec:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <btn_state+0x1>
    1cf0:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    1cf4:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <btn_state+0x2>
    1cf8:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    1cfc:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <btn_state+0x3>
    1d00:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    1d04:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <btn_state+0x4>
    1d08:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    1d0c:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <btn_state+0x5>
    1d10:	88 e0       	ldi	r24, 0x08	; 8
    1d12:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1d16:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1d1a:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1d1e:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1d22:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1d26:	89 2b       	or	r24, r25
    1d28:	8a 2b       	or	r24, r26
    1d2a:	8b 2b       	or	r24, r27
    1d2c:	c9 f4       	brne	.+50     	; 0x1d60 <main+0x642>
    1d2e:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1d32:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1d36:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1d3a:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1d3e:	89 2b       	or	r24, r25
    1d40:	8a 2b       	or	r24, r26
    1d42:	8b 2b       	or	r24, r27
    1d44:	69 f4       	brne	.+26     	; 0x1d60 <main+0x642>
    1d46:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1d4a:	80 fd       	sbrc	r24, 0
    1d4c:	09 c0       	rjmp	.+18     	; 0x1d60 <main+0x642>
    1d4e:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1d52:	82 ff       	sbrs	r24, 2
    1d54:	05 c0       	rjmp	.+10     	; 0x1d60 <main+0x642>
    1d56:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1d5a:	8b 7f       	andi	r24, 0xFB	; 251
    1d5c:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    1d60:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    1d64:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1d68:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    1d6c:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    1d70:	8b 3f       	cpi	r24, 0xFB	; 251
    1d72:	91 05       	cpc	r25, r1
    1d74:	a1 05       	cpc	r26, r1
    1d76:	b1 05       	cpc	r27, r1
    1d78:	10 f4       	brcc	.+4      	; 0x1d7e <main+0x660>
    1d7a:	0c 94 49 17 	jmp	0x2e92	; 0x2e92 <main+0x1774>
    1d7e:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1d82:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1d86:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1d8a:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1d8e:	89 2b       	or	r24, r25
    1d90:	8a 2b       	or	r24, r26
    1d92:	8b 2b       	or	r24, r27
    1d94:	11 f0       	breq	.+4      	; 0x1d9a <main+0x67c>
    1d96:	0c 94 49 17 	jmp	0x2e92	; 0x2e92 <main+0x1774>
    1d9a:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1d9e:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1da2:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1da6:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1daa:	89 2b       	or	r24, r25
    1dac:	8a 2b       	or	r24, r26
    1dae:	8b 2b       	or	r24, r27
    1db0:	11 f0       	breq	.+4      	; 0x1db6 <main+0x698>
    1db2:	0c 94 49 17 	jmp	0x2e92	; 0x2e92 <main+0x1774>
    1db6:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1dba:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1dbe:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1dc2:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1dc6:	89 2b       	or	r24, r25
    1dc8:	8a 2b       	or	r24, r26
    1dca:	8b 2b       	or	r24, r27
    1dcc:	11 f0       	breq	.+4      	; 0x1dd2 <main+0x6b4>
    1dce:	0c 94 49 17 	jmp	0x2e92	; 0x2e92 <main+0x1774>
    1dd2:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1dd6:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <service_flags>
    1dda:	89 2b       	or	r24, r25
    1ddc:	80 fd       	sbrc	r24, 0
    1dde:	03 c0       	rjmp	.+6      	; 0x1de6 <main+0x6c8>
    1de0:	89 e0       	ldi	r24, 0x09	; 9
    1de2:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1de6:	80 91 5c 01 	lds	r24, 0x015C	; 0x80015c <btn_hold_cnt+0x10>
    1dea:	90 91 5d 01 	lds	r25, 0x015D	; 0x80015d <btn_hold_cnt+0x11>
    1dee:	a0 91 5e 01 	lds	r26, 0x015E	; 0x80015e <btn_hold_cnt+0x12>
    1df2:	b0 91 5f 01 	lds	r27, 0x015F	; 0x80015f <btn_hold_cnt+0x13>
    1df6:	8b 3f       	cpi	r24, 0xFB	; 251
    1df8:	91 05       	cpc	r25, r1
    1dfa:	a1 05       	cpc	r26, r1
    1dfc:	b1 05       	cpc	r27, r1
    1dfe:	80 f1       	brcs	.+96     	; 0x1e60 <main+0x742>
    1e00:	80 91 60 01 	lds	r24, 0x0160	; 0x800160 <btn_hold_cnt+0x14>
    1e04:	90 91 61 01 	lds	r25, 0x0161	; 0x800161 <btn_hold_cnt+0x15>
    1e08:	a0 91 62 01 	lds	r26, 0x0162	; 0x800162 <btn_hold_cnt+0x16>
    1e0c:	b0 91 63 01 	lds	r27, 0x0163	; 0x800163 <btn_hold_cnt+0x17>
    1e10:	8b 3f       	cpi	r24, 0xFB	; 251
    1e12:	91 05       	cpc	r25, r1
    1e14:	a1 05       	cpc	r26, r1
    1e16:	b1 05       	cpc	r27, r1
    1e18:	18 f1       	brcs	.+70     	; 0x1e60 <main+0x742>
    1e1a:	80 91 48 01 	lds	r24, 0x0148	; 0x800148 <btn_mode_cnt_a0>
    1e1e:	90 91 49 01 	lds	r25, 0x0149	; 0x800149 <btn_mode_cnt_a0+0x1>
    1e22:	a0 91 4a 01 	lds	r26, 0x014A	; 0x80014a <btn_mode_cnt_a0+0x2>
    1e26:	b0 91 4b 01 	lds	r27, 0x014B	; 0x80014b <btn_mode_cnt_a0+0x3>
    1e2a:	89 2b       	or	r24, r25
    1e2c:	8a 2b       	or	r24, r26
    1e2e:	8b 2b       	or	r24, r27
    1e30:	b9 f4       	brne	.+46     	; 0x1e60 <main+0x742>
    1e32:	80 91 44 01 	lds	r24, 0x0144	; 0x800144 <btn_mode_cnt_a4>
    1e36:	90 91 45 01 	lds	r25, 0x0145	; 0x800145 <btn_mode_cnt_a4+0x1>
    1e3a:	a0 91 46 01 	lds	r26, 0x0146	; 0x800146 <btn_mode_cnt_a4+0x2>
    1e3e:	b0 91 47 01 	lds	r27, 0x0147	; 0x800147 <btn_mode_cnt_a4+0x3>
    1e42:	89 2b       	or	r24, r25
    1e44:	8a 2b       	or	r24, r26
    1e46:	8b 2b       	or	r24, r27
    1e48:	59 f4       	brne	.+22     	; 0x1e60 <main+0x742>
    1e4a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1e4e:	80 fd       	sbrc	r24, 0
    1e50:	07 c0       	rjmp	.+14     	; 0x1e60 <main+0x742>
    1e52:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1e56:	82 fd       	sbrc	r24, 2
    1e58:	03 c0       	rjmp	.+6      	; 0x1e60 <main+0x742>
    1e5a:	81 e0       	ldi	r24, 0x01	; 1
    1e5c:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1e60:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    1e64:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1e68:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    1e6c:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    1e70:	8d 32       	cpi	r24, 0x2D	; 45
    1e72:	91 40       	sbci	r25, 0x01	; 1
    1e74:	a1 05       	cpc	r26, r1
    1e76:	b1 05       	cpc	r27, r1
    1e78:	60 f1       	brcs	.+88     	; 0x1ed2 <main+0x7b4>
    1e7a:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1e7e:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1e82:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1e86:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1e8a:	8d 32       	cpi	r24, 0x2D	; 45
    1e8c:	91 40       	sbci	r25, 0x01	; 1
    1e8e:	a1 05       	cpc	r26, r1
    1e90:	b1 05       	cpc	r27, r1
    1e92:	f8 f0       	brcs	.+62     	; 0x1ed2 <main+0x7b4>
    1e94:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1e98:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1e9c:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1ea0:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1ea4:	89 2b       	or	r24, r25
    1ea6:	8a 2b       	or	r24, r26
    1ea8:	8b 2b       	or	r24, r27
    1eaa:	99 f4       	brne	.+38     	; 0x1ed2 <main+0x7b4>
    1eac:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1eb0:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1eb4:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1eb8:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1ebc:	89 2b       	or	r24, r25
    1ebe:	8a 2b       	or	r24, r26
    1ec0:	8b 2b       	or	r24, r27
    1ec2:	39 f4       	brne	.+14     	; 0x1ed2 <main+0x7b4>
    1ec4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1ec8:	83 70       	andi	r24, 0x03	; 3
    1eca:	19 f4       	brne	.+6      	; 0x1ed2 <main+0x7b4>
    1ecc:	85 e0       	ldi	r24, 0x05	; 5
    1ece:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1ed2:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1ed6:	80 ff       	sbrs	r24, 0
    1ed8:	07 c0       	rjmp	.+14     	; 0x1ee8 <main+0x7ca>
    1eda:	0e 94 c7 01 	call	0x38e	; 0x38e <update_timers_1sec>
    1ede:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1ee2:	8e 7f       	andi	r24, 0xFE	; 254
    1ee4:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    1ee8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1eec:	86 ff       	sbrs	r24, 6
    1eee:	44 c0       	rjmp	.+136    	; 0x1f78 <main+0x85a>
    1ef0:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    1ef4:	8f 3f       	cpi	r24, 0xFF	; 255
    1ef6:	b1 f5       	brne	.+108    	; 0x1f64 <main+0x846>
    1ef8:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <adc_scan_state>
    1efc:	10 92 0d 01 	sts	0x010D, r1	; 0x80010d <alarm_mask_copy>
    1f00:	90 e0       	ldi	r25, 0x00	; 0
    1f02:	80 e0       	ldi	r24, 0x00	; 0
    1f04:	fc 01       	movw	r30, r24
    1f06:	ee 0f       	add	r30, r30
    1f08:	ff 1f       	adc	r31, r31
    1f0a:	eb 5f       	subi	r30, 0xFB	; 251
    1f0c:	fe 4f       	sbci	r31, 0xFE	; 254
    1f0e:	20 81       	ld	r18, Z
    1f10:	31 81       	ldd	r19, Z+1	; 0x01
    1f12:	30 93 0e 01 	sts	0x010E, r19	; 0x80010e <adc_temp_val>
    1f16:	11 82       	std	Z+1, r1	; 0x01
    1f18:	10 82       	st	Z, r1
    1f1a:	20 91 42 01 	lds	r18, 0x0142	; 0x800142 <task_flags>
    1f1e:	23 ff       	sbrs	r18, 3
    1f20:	02 c0       	rjmp	.+4      	; 0x1f26 <main+0x808>
    1f22:	0c 94 d2 17 	jmp	0x2fa4	; 0x2fa4 <main+0x1886>
    1f26:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    1f2a:	fc 01       	movw	r30, r24
    1f2c:	ef 5f       	subi	r30, 0xFF	; 255
    1f2e:	fe 4f       	sbci	r31, 0xFE	; 254
    1f30:	20 83       	st	Z, r18
    1f32:	01 96       	adiw	r24, 0x01	; 1
    1f34:	84 30       	cpi	r24, 0x04	; 4
    1f36:	91 05       	cpc	r25, r1
    1f38:	29 f7       	brne	.-54     	; 0x1f04 <main+0x7e6>
    1f3a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1f3e:	88 60       	ori	r24, 0x08	; 8
    1f40:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1f44:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <sensor_filtered>
    1f48:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <sensor4_raw>
    1f4c:	80 91 02 01 	lds	r24, 0x0102	; 0x800102 <sensor_filtered+0x1>
    1f50:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <sensor1_raw>
    1f54:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <sensor_filtered+0x2>
    1f58:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <sensor3_raw>
    1f5c:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <sensor_filtered+0x3>
    1f60:	80 93 35 01 	sts	0x0135, r24	; 0x800135 <sensor2_raw>
    1f64:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1f68:	80 62       	ori	r24, 0x20	; 32
    1f6a:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1f6e:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1f72:	8f 7b       	andi	r24, 0xBF	; 191
    1f74:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1f78:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1f7c:	85 ff       	sbrs	r24, 5
    1f7e:	07 c0       	rjmp	.+14     	; 0x1f8e <main+0x870>
    1f80:	0e 94 f2 04 	call	0x9e4	; 0x9e4 <handle_button_events>
    1f84:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1f88:	8f 7d       	andi	r24, 0xDF	; 223
    1f8a:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1f8e:	83 b7       	in	r24, 0x33	; 51
    1f90:	8a 36       	cpi	r24, 0x6A	; 106
    1f92:	79 f4       	brne	.+30     	; 0x1fb2 <main+0x894>
    1f94:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    1f98:	81 11       	cpse	r24, r1
    1f9a:	0b c0       	rjmp	.+22     	; 0x1fb2 <main+0x894>
    1f9c:	88 e6       	ldi	r24, 0x68	; 104
    1f9e:	83 bf       	out	0x33, r24	; 51
    1fa0:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1fa4:	88 23       	and	r24, r24
    1fa6:	29 f0       	breq	.+10     	; 0x1fb2 <main+0x894>
    1fa8:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1fac:	81 50       	subi	r24, 0x01	; 1
    1fae:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <beep_repeats>
    1fb2:	83 b7       	in	r24, 0x33	; 51
    1fb4:	88 36       	cpi	r24, 0x68	; 104
    1fb6:	81 f4       	brne	.+32     	; 0x1fd8 <main+0x8ba>
    1fb8:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    1fbc:	81 11       	cpse	r24, r1
    1fbe:	0c c0       	rjmp	.+24     	; 0x1fd8 <main+0x8ba>
    1fc0:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1fc4:	88 23       	and	r24, r24
    1fc6:	41 f0       	breq	.+16     	; 0x1fd8 <main+0x8ba>
    1fc8:	40 91 a8 00 	lds	r20, 0x00A8	; 0x8000a8 <beep_repeats>
    1fcc:	60 91 a9 00 	lds	r22, 0x00A9	; 0x8000a9 <beep_off_saved>
    1fd0:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <beep_on_saved>
    1fd4:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1fd8:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
    1fdc:	8f 5f       	subi	r24, 0xFF	; 255
    1fde:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <wdt_timeout_cnt>
    1fe2:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
    1fe6:	88 23       	and	r24, r24
    1fe8:	19 f0       	breq	.+6      	; 0x1ff0 <main+0x8d2>
    1fea:	a8 95       	wdr
    1fec:	10 92 27 01 	sts	0x0127, r1	; 0x800127 <wdt_clear_flag>
    1ff0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1ff4:	80 ff       	sbrs	r24, 0
    1ff6:	02 c0       	rjmp	.+4      	; 0x1ffc <main+0x8de>
    1ff8:	0c 94 fd 17 	jmp	0x2ffa	; 0x2ffa <main+0x18dc>
    1ffc:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2000:	8e 7f       	andi	r24, 0xFE	; 254
    2002:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2006:	8f e3       	ldi	r24, 0x3F	; 63
    2008:	87 bb       	out	0x17, r24	; 23
    200a:	82 e6       	ldi	r24, 0x62	; 98
    200c:	81 bb       	out	0x11, r24	; 17
    200e:	8f e0       	ldi	r24, 0x0F	; 15
    2010:	81 bd       	out	0x21, r24	; 33
    2012:	35 bc       	out	0x25, r3	; 37
    2014:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2018:	83 fd       	sbrc	r24, 3
    201a:	02 c0       	rjmp	.+4      	; 0x2020 <main+0x902>
    201c:	0c 94 81 18 	jmp	0x3102	; 0x3102 <main+0x19e4>
    2020:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2024:	87 7f       	andi	r24, 0xF7	; 247
    2026:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    202a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    202e:	80 fd       	sbrc	r24, 0
    2030:	02 c0       	rjmp	.+4      	; 0x2036 <main+0x918>
    2032:	0c 94 75 18 	jmp	0x30ea	; 0x30ea <main+0x19cc>
    2036:	ff cf       	rjmp	.-2      	; 0x2036 <main+0x918>
    2038:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    203c:	81 60       	ori	r24, 0x01	; 1
    203e:	c5 cc       	rjmp	.-1654   	; 0x19ca <main+0x2ac>
    2040:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2044:	8f 39       	cpi	r24, 0x9F	; 159
    2046:	c0 f0       	brcs	.+48     	; 0x2078 <main+0x95a>
    2048:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    204c:	81 60       	ori	r24, 0x01	; 1
    204e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2052:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    2056:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    205a:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    205e:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    2062:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2066:	80 61       	ori	r24, 0x10	; 16
    2068:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    206c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    2070:	80 61       	ori	r24, 0x10	; 16
    2072:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    2076:	cb cc       	rjmp	.-1642   	; 0x1a0e <main+0x2f0>
    2078:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    207c:	8e 7f       	andi	r24, 0xFE	; 254
    207e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2082:	a0 92 ec 00 	sts	0x00EC, r10	; 0x8000ec <door_close_cnt3>
    2086:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    208a:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    208e:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    2092:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    2096:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    209a:	8f 7e       	andi	r24, 0xEF	; 239
    209c:	e5 cf       	rjmp	.-54     	; 0x2068 <main+0x94a>
    209e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20a2:	87 fd       	sbrc	r24, 7
    20a4:	b4 cc       	rjmp	.-1688   	; 0x1a0e <main+0x2f0>
    20a6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    20aa:	8e 7f       	andi	r24, 0xFE	; 254
    20ac:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    20b0:	8f e0       	ldi	r24, 0x0F	; 15
    20b2:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
    20b6:	d0 92 e4 00 	sts	0x00E4, r13	; 0x8000e4 <timer_16_c+0x1>
    20ba:	c0 92 e3 00 	sts	0x00E3, r12	; 0x8000e3 <timer_16_c>
    20be:	d0 92 e2 00 	sts	0x00E2, r13	; 0x8000e2 <timer_16_d+0x1>
    20c2:	c0 92 e1 00 	sts	0x00E1, r12	; 0x8000e1 <timer_16_d>
    20c6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20ca:	8f 7e       	andi	r24, 0xEF	; 239
    20cc:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    20d0:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20d4:	80 68       	ori	r24, 0x80	; 128
    20d6:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20da:	99 cc       	rjmp	.-1742   	; 0x1a0e <main+0x2f0>
    20dc:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20e0:	82 fd       	sbrc	r24, 2
    20e2:	ee c1       	rjmp	.+988    	; 0x24c0 <main+0xda2>
    20e4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    20e8:	89 70       	andi	r24, 0x09	; 9
    20ea:	09 f0       	breq	.+2      	; 0x20ee <main+0x9d0>
    20ec:	68 c3       	rjmp	.+1744   	; 0x27be <main+0x10a0>
    20ee:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    20f2:	80 fd       	sbrc	r24, 0
    20f4:	3d c1       	rjmp	.+634    	; 0x2370 <main+0xc52>
    20f6:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    20fa:	85 30       	cpi	r24, 0x05	; 5
    20fc:	08 f0       	brcs	.+2      	; 0x2100 <main+0x9e2>
    20fe:	84 e0       	ldi	r24, 0x04	; 4
    2100:	90 e0       	ldi	r25, 0x00	; 0
    2102:	fc 01       	movw	r30, r24
    2104:	e5 58       	subi	r30, 0x85	; 133
    2106:	ff 4f       	sbci	r31, 0xFF	; 255
    2108:	20 81       	ld	r18, Z
    210a:	20 93 19 01 	sts	0x0119, r18	; 0x800119 <frz_damper_lo>
    210e:	8a 58       	subi	r24, 0x8A	; 138
    2110:	9f 4f       	sbci	r25, 0xFF	; 255
    2112:	fc 01       	movw	r30, r24
    2114:	80 81       	ld	r24, Z
    2116:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    211a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    211e:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    2122:	98 17       	cp	r25, r24
    2124:	50 f4       	brcc	.+20     	; 0x213a <main+0xa1c>
    2126:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    212a:	88 60       	ori	r24, 0x08	; 8
    212c:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    2130:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2134:	80 62       	ori	r24, 0x20	; 32
    2136:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    213a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    213e:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    2142:	89 17       	cp	r24, r25
    2144:	70 f4       	brcc	.+28     	; 0x2162 <main+0xa44>
    2146:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    214a:	83 ff       	sbrs	r24, 3
    214c:	0a c0       	rjmp	.+20     	; 0x2162 <main+0xa44>
    214e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2152:	87 7f       	andi	r24, 0xF7	; 247
    2154:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    2158:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    215c:	8f 7d       	andi	r24, 0xDF	; 223
    215e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2162:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2166:	83 fd       	sbrc	r24, 3
    2168:	0d c0       	rjmp	.+26     	; 0x2184 <main+0xa66>
    216a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    216e:	85 ff       	sbrs	r24, 5
    2170:	09 c0       	rjmp	.+18     	; 0x2184 <main+0xa66>
    2172:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2176:	80 ff       	sbrs	r24, 0
    2178:	fd c0       	rjmp	.+506    	; 0x2374 <main+0xc56>
    217a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    217e:	8f 7d       	andi	r24, 0xDF	; 223
    2180:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2184:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2188:	80 fd       	sbrc	r24, 0
    218a:	f8 c0       	rjmp	.+496    	; 0x237c <main+0xc5e>
    218c:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    2190:	85 30       	cpi	r24, 0x05	; 5
    2192:	08 f0       	brcs	.+2      	; 0x2196 <main+0xa78>
    2194:	84 e0       	ldi	r24, 0x04	; 4
    2196:	90 e0       	ldi	r25, 0x00	; 0
    2198:	fc 01       	movw	r30, r24
    219a:	ef 58       	subi	r30, 0x8F	; 143
    219c:	ff 4f       	sbci	r31, 0xFF	; 255
    219e:	20 81       	ld	r18, Z
    21a0:	20 93 17 01 	sts	0x0117, r18	; 0x800117 <frz_fan_lo>
    21a4:	84 59       	subi	r24, 0x94	; 148
    21a6:	9f 4f       	sbci	r25, 0xFF	; 255
    21a8:	fc 01       	movw	r30, r24
    21aa:	80 81       	ld	r24, Z
    21ac:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    21b0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    21b4:	82 fd       	sbrc	r24, 2
    21b6:	e4 c0       	rjmp	.+456    	; 0x2380 <main+0xc62>
    21b8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    21bc:	80 ff       	sbrs	r24, 0
    21be:	e0 c0       	rjmp	.+448    	; 0x2380 <main+0xc62>
    21c0:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    21c4:	85 fd       	sbrc	r24, 5
    21c6:	dc c0       	rjmp	.+440    	; 0x2380 <main+0xc62>
    21c8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    21cc:	80 ff       	sbrs	r24, 0
    21ce:	11 c0       	rjmp	.+34     	; 0x21f2 <main+0xad4>
    21d0:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    21d4:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    21d8:	98 17       	cp	r25, r24
    21da:	58 f0       	brcs	.+22     	; 0x21f2 <main+0xad4>
    21dc:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    21e0:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    21e4:	89 2b       	or	r24, r25
    21e6:	29 f4       	brne	.+10     	; 0x21f2 <main+0xad4>
    21e8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    21ec:	82 60       	ori	r24, 0x02	; 2
    21ee:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    21f2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    21f6:	80 ff       	sbrs	r24, 0
    21f8:	06 c0       	rjmp	.+12     	; 0x2206 <main+0xae8>
    21fa:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    21fe:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    2202:	89 17       	cp	r24, r25
    2204:	70 f0       	brcs	.+28     	; 0x2222 <main+0xb04>
    2206:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    220a:	8d 7f       	andi	r24, 0xFD	; 253
    220c:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2210:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2214:	8f 7e       	andi	r24, 0xEF	; 239
    2216:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    221a:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    221e:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    2222:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2226:	81 ff       	sbrs	r24, 1
    2228:	09 c0       	rjmp	.+18     	; 0x223c <main+0xb1e>
    222a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    222e:	83 fd       	sbrc	r24, 3
    2230:	cd c0       	rjmp	.+410    	; 0x23cc <main+0xcae>
    2232:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2236:	80 61       	ori	r24, 0x10	; 16
    2238:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    223c:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2240:	80 ff       	sbrs	r24, 0
    2242:	37 c0       	rjmp	.+110    	; 0x22b2 <main+0xb94>
    2244:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2248:	81 fd       	sbrc	r24, 1
    224a:	33 c0       	rjmp	.+102    	; 0x22b2 <main+0xb94>
    224c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2250:	83 71       	andi	r24, 0x13	; 19
    2252:	80 31       	cpi	r24, 0x10	; 16
    2254:	a9 f4       	brne	.+42     	; 0x2280 <main+0xb62>
    2256:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    225a:	87 fd       	sbrc	r24, 7
    225c:	bb c0       	rjmp	.+374    	; 0x23d4 <main+0xcb6>
    225e:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    2262:	80 68       	ori	r24, 0x80	; 128
    2264:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_flags>
    2268:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    226c:	82 60       	ori	r24, 0x02	; 2
    226e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2272:	8f e0       	ldi	r24, 0x0F	; 15
    2274:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    2278:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    227c:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2280:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    2284:	87 fd       	sbrc	r24, 7
    2286:	15 c0       	rjmp	.+42     	; 0x22b2 <main+0xb94>
    2288:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    228c:	81 fd       	sbrc	r24, 1
    228e:	11 c0       	rjmp	.+34     	; 0x22b2 <main+0xb94>
    2290:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2294:	80 fd       	sbrc	r24, 0
    2296:	0d c0       	rjmp	.+26     	; 0x22b2 <main+0xb94>
    2298:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    229c:	81 fd       	sbrc	r24, 1
    229e:	09 c0       	rjmp	.+18     	; 0x22b2 <main+0xb94>
    22a0:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    22a4:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    22a8:	01 96       	adiw	r24, 0x01	; 1
    22aa:	90 93 de 00 	sts	0x00DE, r25	; 0x8000de <comp_timer_16+0x1>
    22ae:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <comp_timer_16>
    22b2:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    22b6:	88 23       	and	r24, r24
    22b8:	b9 f0       	breq	.+46     	; 0x22e8 <main+0xbca>
    22ba:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22be:	82 71       	andi	r24, 0x12	; 18
    22c0:	80 31       	cpi	r24, 0x10	; 16
    22c2:	91 f4       	brne	.+36     	; 0x22e8 <main+0xbca>
    22c4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    22c8:	81 fd       	sbrc	r24, 1
    22ca:	0e c0       	rjmp	.+28     	; 0x22e8 <main+0xbca>
    22cc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22d0:	80 fd       	sbrc	r24, 0
    22d2:	0a c0       	rjmp	.+20     	; 0x22e8 <main+0xbca>
    22d4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22d8:	82 60       	ori	r24, 0x02	; 2
    22da:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22de:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    22e2:	81 50       	subi	r24, 0x01	; 1
    22e4:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    22e8:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    22ec:	80 fd       	sbrc	r24, 0
    22ee:	3f c2       	rjmp	.+1150   	; 0x276e <main+0x1050>
    22f0:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    22f4:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    22f8:	80 3e       	cpi	r24, 0xE0	; 224
    22fa:	91 05       	cpc	r25, r1
    22fc:	c8 f0       	brcs	.+50     	; 0x2330 <main+0xc12>
    22fe:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2302:	82 71       	andi	r24, 0x12	; 18
    2304:	80 31       	cpi	r24, 0x10	; 16
    2306:	a1 f4       	brne	.+40     	; 0x2330 <main+0xc12>
    2308:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    230c:	81 fd       	sbrc	r24, 1
    230e:	10 c0       	rjmp	.+32     	; 0x2330 <main+0xc12>
    2310:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2314:	80 fd       	sbrc	r24, 0
    2316:	0c c0       	rjmp	.+24     	; 0x2330 <main+0xc12>
    2318:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    231c:	82 60       	ori	r24, 0x02	; 2
    231e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2322:	8f e0       	ldi	r24, 0x0F	; 15
    2324:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    2328:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    232c:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2330:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2334:	84 ff       	sbrs	r24, 4
    2336:	12 c0       	rjmp	.+36     	; 0x235c <main+0xc3e>
    2338:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    233c:	88 23       	and	r24, r24
    233e:	71 f0       	breq	.+28     	; 0x235c <main+0xc3e>
    2340:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2344:	81 fd       	sbrc	r24, 1
    2346:	0a c0       	rjmp	.+20     	; 0x235c <main+0xc3e>
    2348:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    234c:	83 70       	andi	r24, 0x03	; 3
    234e:	83 30       	cpi	r24, 0x03	; 3
    2350:	29 f4       	brne	.+10     	; 0x235c <main+0xc3e>
    2352:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2356:	8d 7f       	andi	r24, 0xFD	; 253
    2358:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    235c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2360:	81 ff       	sbrs	r24, 1
    2362:	40 c0       	rjmp	.+128    	; 0x23e4 <main+0xcc6>
    2364:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2368:	8e 7f       	andi	r24, 0xFE	; 254
    236a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    236e:	3a c0       	rjmp	.+116    	; 0x23e4 <main+0xcc6>
    2370:	84 e0       	ldi	r24, 0x04	; 4
    2372:	c3 ce       	rjmp	.-634    	; 0x20fa <main+0x9dc>
    2374:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2378:	80 62       	ori	r24, 0x20	; 32
    237a:	02 cf       	rjmp	.-508    	; 0x2180 <main+0xa62>
    237c:	84 e0       	ldi	r24, 0x04	; 4
    237e:	08 cf       	rjmp	.-496    	; 0x2190 <main+0xa72>
    2380:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2384:	80 ff       	sbrs	r24, 0
    2386:	07 c0       	rjmp	.+14     	; 0x2396 <main+0xc78>
    2388:	90 91 16 01 	lds	r25, 0x0116	; 0x800116 <frz_fan_hi>
    238c:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    2390:	98 17       	cp	r25, r24
    2392:	08 f0       	brcs	.+2      	; 0x2396 <main+0xc78>
    2394:	38 cf       	rjmp	.-400    	; 0x2206 <main+0xae8>
    2396:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    239a:	84 ff       	sbrs	r24, 4
    239c:	0c c0       	rjmp	.+24     	; 0x23b6 <main+0xc98>
    239e:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    23a2:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    23a6:	89 2b       	or	r24, r25
    23a8:	31 f0       	breq	.+12     	; 0x23b6 <main+0xc98>
    23aa:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    23ae:	8d 7f       	andi	r24, 0xFD	; 253
    23b0:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    23b4:	36 cf       	rjmp	.-404    	; 0x2222 <main+0xb04>
    23b6:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    23ba:	82 60       	ori	r24, 0x02	; 2
    23bc:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    23c0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    23c4:	8f 7e       	andi	r24, 0xEF	; 239
    23c6:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    23ca:	2b cf       	rjmp	.-426    	; 0x2222 <main+0xb04>
    23cc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    23d0:	8f 7e       	andi	r24, 0xEF	; 239
    23d2:	32 cf       	rjmp	.-412    	; 0x2238 <main+0xb1a>
    23d4:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    23d8:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    23dc:	88 37       	cpi	r24, 0x78	; 120
    23de:	91 05       	cpc	r25, r1
    23e0:	08 f0       	brcs	.+2      	; 0x23e4 <main+0xcc6>
    23e2:	4e cf       	rjmp	.-356    	; 0x2280 <main+0xb62>
    23e4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    23e8:	80 ff       	sbrs	r24, 0
    23ea:	1d c0       	rjmp	.+58     	; 0x2426 <main+0xd08>
    23ec:	10 92 e8 00 	sts	0x00E8, r1	; 0x8000e8 <timer_16_a+0x1>
    23f0:	10 92 e7 00 	sts	0x00E7, r1	; 0x8000e7 <timer_16_a>
    23f4:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
    23f8:	88 23       	and	r24, r24
    23fa:	61 f0       	breq	.+24     	; 0x2414 <main+0xcf6>
    23fc:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    2400:	80 33       	cpi	r24, 0x30	; 48
    2402:	88 f4       	brcc	.+34     	; 0x2426 <main+0xd08>
    2404:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
    2408:	81 11       	cpse	r24, r1
    240a:	0d c0       	rjmp	.+26     	; 0x2426 <main+0xd08>
    240c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2410:	89 70       	andi	r24, 0x09	; 9
    2412:	49 f4       	brne	.+18     	; 0x2426 <main+0xd08>
    2414:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2418:	8e 7f       	andi	r24, 0xFE	; 254
    241a:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    241e:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2422:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    2426:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    242a:	85 ff       	sbrs	r24, 5
    242c:	1d c0       	rjmp	.+58     	; 0x2468 <main+0xd4a>
    242e:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
    2432:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
    2436:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
    243a:	88 23       	and	r24, r24
    243c:	61 f0       	breq	.+24     	; 0x2456 <main+0xd38>
    243e:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    2442:	85 38       	cpi	r24, 0x85	; 133
    2444:	88 f4       	brcc	.+34     	; 0x2468 <main+0xd4a>
    2446:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
    244a:	81 11       	cpse	r24, r1
    244c:	0d c0       	rjmp	.+26     	; 0x2468 <main+0xd4a>
    244e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2452:	89 70       	andi	r24, 0x09	; 9
    2454:	49 f4       	brne	.+18     	; 0x2468 <main+0xd4a>
    2456:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    245a:	8f 7d       	andi	r24, 0xDF	; 223
    245c:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2460:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    2464:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    2468:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    246c:	8c 70       	andi	r24, 0x0C	; 12
    246e:	41 f5       	brne	.+80     	; 0x24c0 <main+0xda2>
    2470:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2474:	85 fd       	sbrc	r24, 5
    2476:	24 c0       	rjmp	.+72     	; 0x24c0 <main+0xda2>
    2478:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <defrost_counter>
    247c:	80 91 d0 00 	lds	r24, 0x00D0	; 0x8000d0 <stage_timeout_val>
    2480:	98 17       	cp	r25, r24
    2482:	f0 f0       	brcs	.+60     	; 0x24c0 <main+0xda2>
    2484:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2488:	80 ff       	sbrs	r24, 0
    248a:	1a c0       	rjmp	.+52     	; 0x24c0 <main+0xda2>
    248c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2490:	81 72       	andi	r24, 0x21	; 33
    2492:	b1 f4       	brne	.+44     	; 0x24c0 <main+0xda2>
    2494:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2498:	86 fd       	sbrc	r24, 6
    249a:	12 c0       	rjmp	.+36     	; 0x24c0 <main+0xda2>
    249c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    24a0:	84 60       	ori	r24, 0x04	; 4
    24a2:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    24a6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    24aa:	81 7f       	andi	r24, 0xF1	; 241
    24ac:	82 60       	ori	r24, 0x02	; 2
    24ae:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    24b2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    24b6:	82 ff       	sbrs	r24, 2
    24b8:	01 c2       	rjmp	.+1026   	; 0x28bc <main+0x119e>
    24ba:	85 e0       	ldi	r24, 0x05	; 5
    24bc:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
    24c0:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    24c4:	82 ff       	sbrs	r24, 2
    24c6:	23 c1       	rjmp	.+582    	; 0x270e <main+0xff0>
    24c8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    24cc:	8c 7f       	andi	r24, 0xFC	; 252
    24ce:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    24d2:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    24d6:	e5 30       	cpi	r30, 0x05	; 5
    24d8:	08 f0       	brcs	.+2      	; 0x24dc <main+0xdbe>
    24da:	e4 e0       	ldi	r30, 0x04	; 4
    24dc:	f0 e0       	ldi	r31, 0x00	; 0
    24de:	e0 58       	subi	r30, 0x80	; 128
    24e0:	ff 4f       	sbci	r31, 0xFF	; 255
    24e2:	80 81       	ld	r24, Z
    24e4:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    24e8:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    24ec:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    24f0:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    24f4:	e5 30       	cpi	r30, 0x05	; 5
    24f6:	08 f0       	brcs	.+2      	; 0x24fa <main+0xddc>
    24f8:	e4 e0       	ldi	r30, 0x04	; 4
    24fa:	f0 e0       	ldi	r31, 0x00	; 0
    24fc:	ef 58       	subi	r30, 0x8F	; 143
    24fe:	ff 4f       	sbci	r31, 0xFF	; 255
    2500:	80 81       	ld	r24, Z
    2502:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    2506:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    250a:	e5 30       	cpi	r30, 0x05	; 5
    250c:	08 f0       	brcs	.+2      	; 0x2510 <main+0xdf2>
    250e:	e4 e0       	ldi	r30, 0x04	; 4
    2510:	f0 e0       	ldi	r31, 0x00	; 0
    2512:	e4 59       	subi	r30, 0x94	; 148
    2514:	ff 4f       	sbci	r31, 0xFF	; 255
    2516:	80 81       	ld	r24, Z
    2518:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    251c:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2520:	e5 30       	cpi	r30, 0x05	; 5
    2522:	08 f0       	brcs	.+2      	; 0x2526 <main+0xe08>
    2524:	e4 e0       	ldi	r30, 0x04	; 4
    2526:	f0 e0       	ldi	r31, 0x00	; 0
    2528:	e5 58       	subi	r30, 0x85	; 133
    252a:	ff 4f       	sbci	r31, 0xFF	; 255
    252c:	80 81       	ld	r24, Z
    252e:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    2532:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2536:	e5 30       	cpi	r30, 0x05	; 5
    2538:	08 f0       	brcs	.+2      	; 0x253c <main+0xe1e>
    253a:	e4 e0       	ldi	r30, 0x04	; 4
    253c:	f0 e0       	ldi	r31, 0x00	; 0
    253e:	ea 58       	subi	r30, 0x8A	; 138
    2540:	ff 4f       	sbci	r31, 0xFF	; 255
    2542:	80 81       	ld	r24, Z
    2544:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    2548:	90 91 36 01 	lds	r25, 0x0136	; 0x800136 <sensor1_raw>
    254c:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    2550:	89 17       	cp	r24, r25
    2552:	08 f0       	brcs	.+2      	; 0x2556 <main+0xe38>
    2554:	b6 c1       	rjmp	.+876    	; 0x28c2 <main+0x11a4>
    2556:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    255a:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
    255e:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
    2562:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2566:	81 7f       	andi	r24, 0xF1	; 241
    2568:	82 60       	ori	r24, 0x02	; 2
    256a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    256e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2572:	86 70       	andi	r24, 0x06	; 6
    2574:	82 30       	cpi	r24, 0x02	; 2
    2576:	21 f5       	brne	.+72     	; 0x25c0 <main+0xea2>
    2578:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    257c:	83 fd       	sbrc	r24, 3
    257e:	b3 c1       	rjmp	.+870    	; 0x28e6 <main+0x11c8>
    2580:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2584:	85 60       	ori	r24, 0x05	; 5
    2586:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    258a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    258e:	8f 7e       	andi	r24, 0xEF	; 239
    2590:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2594:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    2598:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    259c:	98 17       	cp	r25, r24
    259e:	28 f4       	brcc	.+10     	; 0x25aa <main+0xe8c>
    25a0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25a4:	80 62       	ori	r24, 0x20	; 32
    25a6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    25aa:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    25ae:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    25b2:	89 17       	cp	r24, r25
    25b4:	28 f4       	brcc	.+10     	; 0x25c0 <main+0xea2>
    25b6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25ba:	8f 7d       	andi	r24, 0xDF	; 223
    25bc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    25c0:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    25c4:	8c 7f       	andi	r24, 0xFC	; 252
    25c6:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    25ca:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    25ce:	8f 39       	cpi	r24, 0x9F	; 159
    25d0:	20 f0       	brcs	.+8      	; 0x25da <main+0xebc>
    25d2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    25d6:	84 ff       	sbrs	r24, 4
    25d8:	18 c0       	rjmp	.+48     	; 0x260a <main+0xeec>
    25da:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    25de:	88 23       	and	r24, r24
    25e0:	a1 f0       	breq	.+40     	; 0x260a <main+0xeec>
    25e2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    25e6:	82 ff       	sbrs	r24, 2
    25e8:	10 c0       	rjmp	.+32     	; 0x260a <main+0xeec>
    25ea:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    25ee:	81 7f       	andi	r24, 0xF1	; 241
    25f0:	84 60       	ori	r24, 0x04	; 4
    25f2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    25f6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25fa:	8a 7f       	andi	r24, 0xFA	; 250
    25fc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2600:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2604:	88 60       	ori	r24, 0x08	; 8
    2606:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    260a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    260e:	82 ff       	sbrs	r24, 2
    2610:	1e c0       	rjmp	.+60     	; 0x264e <main+0xf30>
    2612:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2616:	84 fd       	sbrc	r24, 4
    2618:	1a c0       	rjmp	.+52     	; 0x264e <main+0xf30>
    261a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    261e:	82 fd       	sbrc	r24, 2
    2620:	04 c0       	rjmp	.+8      	; 0x262a <main+0xf0c>
    2622:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2626:	80 fd       	sbrc	r24, 0
    2628:	12 c0       	rjmp	.+36     	; 0x264e <main+0xf30>
    262a:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    262e:	84 30       	cpi	r24, 0x04	; 4
    2630:	08 f0       	brcs	.+2      	; 0x2634 <main+0xf16>
    2632:	62 c1       	rjmp	.+708    	; 0x28f8 <main+0x11da>
    2634:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2638:	8f 39       	cpi	r24, 0x9F	; 159
    263a:	48 f4       	brcc	.+18     	; 0x264e <main+0xf30>
    263c:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    2640:	81 11       	cpse	r24, r1
    2642:	05 c0       	rjmp	.+10     	; 0x264e <main+0xf30>
    2644:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    2648:	8f 5f       	subi	r24, 0xFF	; 255
    264a:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    264e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2652:	81 7f       	andi	r24, 0xF1	; 241
    2654:	88 60       	ori	r24, 0x08	; 8
    2656:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    265a:	a0 92 14 01 	sts	0x0114, r10	; 0x800114 <defrost_work_state>
    265e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2662:	82 7c       	andi	r24, 0xC2	; 194
    2664:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2668:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    266c:	82 fd       	sbrc	r24, 2
    266e:	51 c1       	rjmp	.+674    	; 0x2912 <main+0x11f4>
    2670:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2674:	81 60       	ori	r24, 0x01	; 1
    2676:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    267a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    267e:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    2682:	98 17       	cp	r25, r24
    2684:	c0 f0       	brcs	.+48     	; 0x26b6 <main+0xf98>
    2686:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    268a:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    268e:	89 2b       	or	r24, r25
    2690:	91 f4       	brne	.+36     	; 0x26b6 <main+0xf98>
    2692:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2696:	8c 70       	andi	r24, 0x0C	; 12
    2698:	71 f0       	breq	.+28     	; 0x26b6 <main+0xf98>
    269a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    269e:	83 fd       	sbrc	r24, 3
    26a0:	3c c1       	rjmp	.+632    	; 0x291a <main+0x11fc>
    26a2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    26a6:	80 61       	ori	r24, 0x10	; 16
    26a8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    26ac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    26b0:	80 62       	ori	r24, 0x20	; 32
    26b2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    26b6:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    26ba:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    26be:	89 17       	cp	r24, r25
    26c0:	68 f0       	brcs	.+26     	; 0x26dc <main+0xfbe>
    26c2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    26c6:	8c 70       	andi	r24, 0x0C	; 12
    26c8:	49 f0       	breq	.+18     	; 0x26dc <main+0xfbe>
    26ca:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    26ce:	8f 7c       	andi	r24, 0xCF	; 207
    26d0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    26d4:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    26d8:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    26dc:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    26e0:	8c 7f       	andi	r24, 0xFC	; 252
    26e2:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    26e6:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    26ea:	88 23       	and	r24, r24
    26ec:	09 f4       	brne	.+2      	; 0x26f0 <main+0xfd2>
    26ee:	19 c1       	rjmp	.+562    	; 0x2922 <main+0x1204>
    26f0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    26f4:	83 ff       	sbrs	r24, 3
    26f6:	0b c0       	rjmp	.+22     	; 0x270e <main+0xff0>
    26f8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    26fc:	81 7f       	andi	r24, 0xF1	; 241
    26fe:	88 60       	ori	r24, 0x08	; 8
    2700:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2704:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2708:	82 7f       	andi	r24, 0xF2	; 242
    270a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    270e:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2712:	83 30       	cpi	r24, 0x03	; 3
    2714:	09 f0       	breq	.+2      	; 0x2718 <main+0xffa>
    2716:	4e c1       	rjmp	.+668    	; 0x29b4 <main+0x1296>
    2718:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    271c:	83 30       	cpi	r24, 0x03	; 3
    271e:	09 f0       	breq	.+2      	; 0x2722 <main+0x1004>
    2720:	49 c1       	rjmp	.+658    	; 0x29b4 <main+0x1296>
    2722:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2726:	89 70       	andi	r24, 0x09	; 9
    2728:	09 f0       	breq	.+2      	; 0x272c <main+0x100e>
    272a:	44 c1       	rjmp	.+648    	; 0x29b4 <main+0x1296>
    272c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2730:	80 62       	ori	r24, 0x20	; 32
    2732:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2736:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    273a:	81 ff       	sbrs	r24, 1
    273c:	3f c1       	rjmp	.+638    	; 0x29bc <main+0x129e>
    273e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2742:	80 64       	ori	r24, 0x40	; 64
    2744:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2748:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    274c:	80 ff       	sbrs	r24, 0
    274e:	59 c9       	rjmp	.-3406   	; 0x1a02 <main+0x2e4>
    2750:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2754:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    2758:	89 2b       	or	r24, r25
    275a:	29 f0       	breq	.+10     	; 0x2766 <main+0x1048>
    275c:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2760:	8b 34       	cpi	r24, 0x4B	; 75
    2762:	08 f0       	brcs	.+2      	; 0x2766 <main+0x1048>
    2764:	4e c9       	rjmp	.-3428   	; 0x1a02 <main+0x2e4>
    2766:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    276a:	84 60       	ori	r24, 0x04	; 4
    276c:	2e c9       	rjmp	.-3492   	; 0x19ca <main+0x2ac>
    276e:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    2772:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    2776:	88 37       	cpi	r24, 0x78	; 120
    2778:	91 05       	cpc	r25, r1
    277a:	08 f4       	brcc	.+2      	; 0x277e <main+0x1060>
    277c:	d9 cd       	rjmp	.-1102   	; 0x2330 <main+0xc12>
    277e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2782:	82 71       	andi	r24, 0x12	; 18
    2784:	80 31       	cpi	r24, 0x10	; 16
    2786:	09 f0       	breq	.+2      	; 0x278a <main+0x106c>
    2788:	d3 cd       	rjmp	.-1114   	; 0x2330 <main+0xc12>
    278a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    278e:	81 fd       	sbrc	r24, 1
    2790:	cf cd       	rjmp	.-1122   	; 0x2330 <main+0xc12>
    2792:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2796:	80 fd       	sbrc	r24, 0
    2798:	cb cd       	rjmp	.-1130   	; 0x2330 <main+0xc12>
    279a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    279e:	82 60       	ori	r24, 0x02	; 2
    27a0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    27a4:	8f e0       	ldi	r24, 0x0F	; 15
    27a6:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    27aa:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    27ae:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    27b2:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    27b6:	8e 7f       	andi	r24, 0xFE	; 254
    27b8:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    27bc:	b9 cd       	rjmp	.-1166   	; 0x2330 <main+0xc12>
    27be:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    27c2:	e5 30       	cpi	r30, 0x05	; 5
    27c4:	08 f0       	brcs	.+2      	; 0x27c8 <main+0x10aa>
    27c6:	e4 e0       	ldi	r30, 0x04	; 4
    27c8:	f0 e0       	ldi	r31, 0x00	; 0
    27ca:	e0 58       	subi	r30, 0x80	; 128
    27cc:	ff 4f       	sbci	r31, 0xFF	; 255
    27ce:	80 81       	ld	r24, Z
    27d0:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    27d4:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    27d8:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    27dc:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    27e0:	e5 30       	cpi	r30, 0x05	; 5
    27e2:	08 f0       	brcs	.+2      	; 0x27e6 <main+0x10c8>
    27e4:	e4 e0       	ldi	r30, 0x04	; 4
    27e6:	f0 e0       	ldi	r31, 0x00	; 0
    27e8:	ef 58       	subi	r30, 0x8F	; 143
    27ea:	ff 4f       	sbci	r31, 0xFF	; 255
    27ec:	80 81       	ld	r24, Z
    27ee:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    27f2:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    27f6:	e5 30       	cpi	r30, 0x05	; 5
    27f8:	08 f0       	brcs	.+2      	; 0x27fc <main+0x10de>
    27fa:	e4 e0       	ldi	r30, 0x04	; 4
    27fc:	f0 e0       	ldi	r31, 0x00	; 0
    27fe:	e4 59       	subi	r30, 0x94	; 148
    2800:	ff 4f       	sbci	r31, 0xFF	; 255
    2802:	80 81       	ld	r24, Z
    2804:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    2808:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    280c:	e5 30       	cpi	r30, 0x05	; 5
    280e:	08 f0       	brcs	.+2      	; 0x2812 <main+0x10f4>
    2810:	e4 e0       	ldi	r30, 0x04	; 4
    2812:	f0 e0       	ldi	r31, 0x00	; 0
    2814:	e5 58       	subi	r30, 0x85	; 133
    2816:	ff 4f       	sbci	r31, 0xFF	; 255
    2818:	80 81       	ld	r24, Z
    281a:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    281e:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2822:	e5 30       	cpi	r30, 0x05	; 5
    2824:	08 f0       	brcs	.+2      	; 0x2828 <main+0x110a>
    2826:	e4 e0       	ldi	r30, 0x04	; 4
    2828:	f0 e0       	ldi	r31, 0x00	; 0
    282a:	ea 58       	subi	r30, 0x8A	; 138
    282c:	ff 4f       	sbci	r31, 0xFF	; 255
    282e:	80 81       	ld	r24, Z
    2830:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    2834:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2838:	86 7d       	andi	r24, 0xD6	; 214
    283a:	81 60       	ori	r24, 0x01	; 1
    283c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2840:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
    2844:	88 23       	and	r24, r24
    2846:	89 f0       	breq	.+34     	; 0x286a <main+0x114c>
    2848:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
    284c:	81 11       	cpse	r24, r1
    284e:	0d c0       	rjmp	.+26     	; 0x286a <main+0x114c>
    2850:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2854:	8a 7e       	andi	r24, 0xEA	; 234
    2856:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    285a:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    285e:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2862:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    2866:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    286a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    286e:	80 ff       	sbrs	r24, 0
    2870:	1d c0       	rjmp	.+58     	; 0x28ac <main+0x118e>
    2872:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2876:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    287a:	89 2b       	or	r24, r25
    287c:	21 f0       	breq	.+8      	; 0x2886 <main+0x1168>
    287e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2882:	8b 34       	cpi	r24, 0x4B	; 75
    2884:	98 f4       	brcc	.+38     	; 0x28ac <main+0x118e>
    2886:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    288a:	84 60       	ori	r24, 0x04	; 4
    288c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2890:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2894:	80 ff       	sbrs	r24, 0
    2896:	0e c0       	rjmp	.+28     	; 0x28b4 <main+0x1196>
    2898:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    289c:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    28a0:	89 2b       	or	r24, r25
    28a2:	41 f4       	brne	.+16     	; 0x28b4 <main+0x1196>
    28a4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28a8:	80 61       	ori	r24, 0x10	; 16
    28aa:	5f cd       	rjmp	.-1346   	; 0x236a <main+0xc4c>
    28ac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28b0:	8b 7f       	andi	r24, 0xFB	; 251
    28b2:	ec cf       	rjmp	.-40     	; 0x288c <main+0x116e>
    28b4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28b8:	8f 7e       	andi	r24, 0xEF	; 239
    28ba:	57 cd       	rjmp	.-1362   	; 0x236a <main+0xc4c>
    28bc:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    28c0:	ff cd       	rjmp	.-1026   	; 0x24c0 <main+0xda2>
    28c2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    28c6:	81 7f       	andi	r24, 0xF1	; 241
    28c8:	84 60       	ori	r24, 0x04	; 4
    28ca:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    28ce:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28d2:	8a 7c       	andi	r24, 0xCA	; 202
    28d4:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    28d8:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    28dc:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    28e0:	60 92 14 01 	sts	0x0114, r6	; 0x800114 <defrost_work_state>
    28e4:	44 ce       	rjmp	.-888    	; 0x256e <main+0xe50>
    28e6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28ea:	81 60       	ori	r24, 0x01	; 1
    28ec:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    28f0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    28f4:	8b 7e       	andi	r24, 0xEB	; 235
    28f6:	4c ce       	rjmp	.-872    	; 0x2590 <main+0xe72>
    28f8:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    28fc:	8f 39       	cpi	r24, 0x9F	; 159
    28fe:	08 f4       	brcc	.+2      	; 0x2902 <main+0x11e4>
    2900:	a6 ce       	rjmp	.-692    	; 0x264e <main+0xf30>
    2902:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    2906:	88 23       	and	r24, r24
    2908:	09 f4       	brne	.+2      	; 0x290c <main+0x11ee>
    290a:	a1 ce       	rjmp	.-702    	; 0x264e <main+0xf30>
    290c:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <defrost_retry_cnt>
    2910:	9e ce       	rjmp	.-708    	; 0x264e <main+0xf30>
    2912:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2916:	8e 7f       	andi	r24, 0xFE	; 254
    2918:	ae ce       	rjmp	.-676    	; 0x2676 <main+0xf58>
    291a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    291e:	8f 7e       	andi	r24, 0xEF	; 239
    2920:	c3 ce       	rjmp	.-634    	; 0x26a8 <main+0xf8a>
    2922:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2926:	83 ff       	sbrs	r24, 3
    2928:	f2 ce       	rjmp	.-540    	; 0x270e <main+0xff0>
    292a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    292e:	87 7f       	andi	r24, 0xF7	; 247
    2930:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2934:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2938:	83 7f       	andi	r24, 0xF3	; 243
    293a:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    293e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2942:	8f 7d       	andi	r24, 0xDF	; 223
    2944:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2948:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
    294c:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
    2950:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
    2954:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    2958:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <frz_exit_thr>
    295c:	98 17       	cp	r25, r24
    295e:	e0 f0       	brcs	.+56     	; 0x2998 <main+0x127a>
    2960:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    2964:	8a 38       	cpi	r24, 0x8A	; 138
    2966:	c0 f0       	brcs	.+48     	; 0x2998 <main+0x127a>
    2968:	10 92 d1 00 	sts	0x00D1, r1	; 0x8000d1 <precool_time_val>
    296c:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <comp_run_min>
    2970:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2974:	8f 7c       	andi	r24, 0xCF	; 207
    2976:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    297a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    297e:	82 fd       	sbrc	r24, 2
    2980:	15 c0       	rjmp	.+42     	; 0x29ac <main+0x128e>
    2982:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2986:	81 60       	ori	r24, 0x01	; 1
    2988:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    298c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2990:	8b 7f       	andi	r24, 0xFB	; 251
    2992:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2996:	bb ce       	rjmp	.-650    	; 0x270e <main+0xff0>
    2998:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    299c:	82 50       	subi	r24, 0x02	; 2
    299e:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    29a2:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    29a6:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    29aa:	e2 cf       	rjmp	.-60     	; 0x2970 <main+0x1252>
    29ac:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    29b0:	8e 7f       	andi	r24, 0xFE	; 254
    29b2:	ea cf       	rjmp	.-44     	; 0x2988 <main+0x126a>
    29b4:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    29b8:	8f 7d       	andi	r24, 0xDF	; 223
    29ba:	bb ce       	rjmp	.-650    	; 0x2732 <main+0x1014>
    29bc:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    29c0:	8f 7b       	andi	r24, 0xBF	; 191
    29c2:	c0 ce       	rjmp	.-640    	; 0x2744 <main+0x1026>
    29c4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29c8:	81 60       	ori	r24, 0x01	; 1
    29ca:	50 c8       	rjmp	.-3936   	; 0x1a6c <main+0x34e>
    29cc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29d0:	84 60       	ori	r24, 0x04	; 4
    29d2:	5b c8       	rjmp	.-3914   	; 0x1a8a <main+0x36c>
    29d4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29d8:	88 60       	ori	r24, 0x08	; 8
    29da:	66 c8       	rjmp	.-3892   	; 0x1aa8 <main+0x38a>
    29dc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29e0:	80 61       	ori	r24, 0x10	; 16
    29e2:	71 c8       	rjmp	.-3870   	; 0x1ac6 <main+0x3a8>
    29e4:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    29e8:	83 36       	cpi	r24, 0x63	; 99
    29ea:	08 f0       	brcs	.+2      	; 0x29ee <main+0x12d0>
    29ec:	84 c8       	rjmp	.-3832   	; 0x1af6 <main+0x3d8>
    29ee:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29f2:	8f 7b       	andi	r24, 0xBF	; 191
    29f4:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    29f8:	50 92 f7 00 	sts	0x00F7, r5	; 0x8000f7 <high_temp_mute>
    29fc:	7c c8       	rjmp	.-3848   	; 0x1af6 <main+0x3d8>
    29fe:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    2a02:	8b 7f       	andi	r24, 0xFB	; 251
    2a04:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    2a08:	a5 c8       	rjmp	.-3766   	; 0x1b54 <main+0x436>
    2a0a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2a0e:	80 68       	ori	r24, 0x80	; 128
    2a10:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    2a14:	40 92 30 01 	sts	0x0130, r4	; 0x800130 <defrost_retry_cnt>
    2a18:	a7 c8       	rjmp	.-3762   	; 0x1b68 <main+0x44a>
    2a1a:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2a1e:	89 7f       	andi	r24, 0xF9	; 249
    2a20:	d4 c8       	rjmp	.-3672   	; 0x1bca <main+0x4ac>
    2a22:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2a26:	8e 7f       	andi	r24, 0xFE	; 254
    2a28:	df c8       	rjmp	.-3650   	; 0x1be8 <main+0x4ca>
    2a2a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2a2e:	8d 7f       	andi	r24, 0xFD	; 253
    2a30:	01 c9       	rjmp	.-3582   	; 0x1c34 <main+0x516>
    2a32:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2a36:	82 60       	ori	r24, 0x02	; 2
    2a38:	3f c9       	rjmp	.-3458   	; 0x1cb8 <main+0x59a>
    2a3a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2a3e:	82 60       	ori	r24, 0x02	; 2
    2a40:	45 c9       	rjmp	.-3446   	; 0x1ccc <main+0x5ae>
    2a42:	c0 93 1c 01 	sts	0x011C, r28	; 0x80011c <disp_seg>
    2a46:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    2a4a:	c0 93 1e 01 	sts	0x011E, r28	; 0x80011e <disp_seg+0x2>
    2a4e:	c0 93 1f 01 	sts	0x011F, r28	; 0x80011f <disp_seg+0x3>
    2a52:	c0 93 20 01 	sts	0x0120, r28	; 0x800120 <disp_seg+0x4>
    2a56:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    2a5a:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    2a5e:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    2a62:	b0 92 1e 01 	sts	0x011E, r11	; 0x80011e <disp_seg+0x2>
    2a66:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2a6a:	82 30       	cpi	r24, 0x02	; 2
    2a6c:	81 f1       	breq	.+96     	; 0x2ace <main+0x13b0>
    2a6e:	83 30       	cpi	r24, 0x03	; 3
    2a70:	91 f1       	breq	.+100    	; 0x2ad6 <main+0x13b8>
    2a72:	81 30       	cpi	r24, 0x01	; 1
    2a74:	a1 f5       	brne	.+104    	; 0x2ade <main+0x13c0>
    2a76:	8f e0       	ldi	r24, 0x0F	; 15
    2a78:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2a7c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2a80:	81 fd       	sbrc	r24, 1
    2a82:	90 92 1f 01 	sts	0x011F, r9	; 0x80011f <disp_seg+0x3>
    2a86:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2a8a:	82 fd       	sbrc	r24, 2
    2a8c:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    2a90:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2a94:	80 fd       	sbrc	r24, 0
    2a96:	70 92 1e 01 	sts	0x011E, r7	; 0x80011e <disp_seg+0x2>
    2a9a:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    2a9e:	82 30       	cpi	r24, 0x02	; 2
    2aa0:	11 f1       	breq	.+68     	; 0x2ae6 <main+0x13c8>
    2aa2:	83 30       	cpi	r24, 0x03	; 3
    2aa4:	09 f4       	brne	.+2      	; 0x2aa8 <main+0x138a>
    2aa6:	f0 c0       	rjmp	.+480    	; 0x2c88 <main+0x156a>
    2aa8:	81 30       	cpi	r24, 0x01	; 1
    2aaa:	09 f0       	breq	.+2      	; 0x2aae <main+0x1390>
    2aac:	f6 c0       	rjmp	.+492    	; 0x2c9a <main+0x157c>
    2aae:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2ab2:	80 61       	ori	r24, 0x10	; 16
    2ab4:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2ab8:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2abc:	8f 7e       	andi	r24, 0xEF	; 239
    2abe:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2ac2:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2ac6:	80 61       	ori	r24, 0x10	; 16
    2ac8:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2acc:	1e c0       	rjmp	.+60     	; 0x2b0a <main+0x13ec>
    2ace:	8f e0       	ldi	r24, 0x0F	; 15
    2ad0:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2ad4:	d3 cf       	rjmp	.-90     	; 0x2a7c <main+0x135e>
    2ad6:	8f e0       	ldi	r24, 0x0F	; 15
    2ad8:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2adc:	cf cf       	rjmp	.-98     	; 0x2a7c <main+0x135e>
    2ade:	8f e0       	ldi	r24, 0x0F	; 15
    2ae0:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2ae4:	cb cf       	rjmp	.-106    	; 0x2a7c <main+0x135e>
    2ae6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2aea:	80 61       	ori	r24, 0x10	; 16
    2aec:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2af0:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2af4:	80 61       	ori	r24, 0x10	; 16
    2af6:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2afa:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2afe:	80 61       	ori	r24, 0x10	; 16
    2b00:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2b04:	8f e0       	ldi	r24, 0x0F	; 15
    2b06:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2b0a:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    2b0e:	81 30       	cpi	r24, 0x01	; 1
    2b10:	09 f0       	breq	.+2      	; 0x2b14 <main+0x13f6>
    2b12:	d5 c0       	rjmp	.+426    	; 0x2cbe <main+0x15a0>
    2b14:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b18:	83 ff       	sbrs	r24, 3
    2b1a:	05 c0       	rjmp	.+10     	; 0x2b26 <main+0x1408>
    2b1c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2b20:	80 6e       	ori	r24, 0xE0	; 224
    2b22:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2b26:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b2a:	82 ff       	sbrs	r24, 2
    2b2c:	05 c0       	rjmp	.+10     	; 0x2b38 <main+0x141a>
    2b2e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2b32:	80 6e       	ori	r24, 0xE0	; 224
    2b34:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2b38:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b3c:	80 ff       	sbrs	r24, 0
    2b3e:	05 c0       	rjmp	.+10     	; 0x2b4a <main+0x142c>
    2b40:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2b44:	80 6e       	ori	r24, 0xE0	; 224
    2b46:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2b4a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b4e:	84 ff       	sbrs	r24, 4
    2b50:	05 c0       	rjmp	.+10     	; 0x2b5c <main+0x143e>
    2b52:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2b56:	80 6e       	ori	r24, 0xE0	; 224
    2b58:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2b5c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b60:	87 ff       	sbrs	r24, 7
    2b62:	05 c0       	rjmp	.+10     	; 0x2b6e <main+0x1450>
    2b64:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2b68:	80 6e       	ori	r24, 0xE0	; 224
    2b6a:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2b6e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2b72:	86 fd       	sbrc	r24, 6
    2b74:	04 c0       	rjmp	.+8      	; 0x2b7e <main+0x1460>
    2b76:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2b7a:	86 ff       	sbrs	r24, 6
    2b7c:	c6 c0       	rjmp	.+396    	; 0x2d0a <main+0x15ec>
    2b7e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2b82:	8d 7f       	andi	r24, 0xFD	; 253
    2b84:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2b88:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2b8c:	88 23       	and	r24, r24
    2b8e:	21 f0       	breq	.+8      	; 0x2b98 <main+0x147a>
    2b90:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2b94:	82 ff       	sbrs	r24, 2
    2b96:	05 c0       	rjmp	.+10     	; 0x2ba2 <main+0x1484>
    2b98:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2b9c:	81 72       	andi	r24, 0x21	; 33
    2b9e:	09 f4       	brne	.+2      	; 0x2ba2 <main+0x1484>
    2ba0:	b8 c0       	rjmp	.+368    	; 0x2d12 <main+0x15f4>
    2ba2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2ba6:	82 60       	ori	r24, 0x02	; 2
    2ba8:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2bac:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2bb0:	85 ff       	sbrs	r24, 5
    2bb2:	b3 c0       	rjmp	.+358    	; 0x2d1a <main+0x15fc>
    2bb4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2bb8:	8b 7f       	andi	r24, 0xFB	; 251
    2bba:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2bbe:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2bc2:	88 60       	ori	r24, 0x08	; 8
    2bc4:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2bc8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2bcc:	88 60       	ori	r24, 0x08	; 8
    2bce:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2bd2:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2bd6:	88 60       	ori	r24, 0x08	; 8
    2bd8:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2bdc:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2be0:	88 60       	ori	r24, 0x08	; 8
    2be2:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2be6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2bea:	80 ff       	sbrs	r24, 0
    2bec:	9a c0       	rjmp	.+308    	; 0x2d22 <main+0x1604>
    2bee:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2bf2:	8b 7f       	andi	r24, 0xFB	; 251
    2bf4:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2bf8:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2bfc:	88 60       	ori	r24, 0x08	; 8
    2bfe:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2c02:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2c06:	88 60       	ori	r24, 0x08	; 8
    2c08:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2c0c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2c10:	88 60       	ori	r24, 0x08	; 8
    2c12:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2c16:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2c1a:	88 60       	ori	r24, 0x08	; 8
    2c1c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2c20:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2c24:	81 72       	andi	r24, 0x21	; 33
    2c26:	81 32       	cpi	r24, 0x21	; 33
    2c28:	09 f0       	breq	.+2      	; 0x2c2c <main+0x150e>
    2c2a:	7f c0       	rjmp	.+254    	; 0x2d2a <main+0x160c>
    2c2c:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2c30:	82 30       	cpi	r24, 0x02	; 2
    2c32:	09 f0       	breq	.+2      	; 0x2c36 <main+0x1518>
    2c34:	7a c0       	rjmp	.+244    	; 0x2d2a <main+0x160c>
    2c36:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2c3a:	83 7f       	andi	r24, 0xF3	; 243
    2c3c:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2c40:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2c44:	88 60       	ori	r24, 0x08	; 8
    2c46:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2c4a:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2c4e:	88 60       	ori	r24, 0x08	; 8
    2c50:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2c54:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2c58:	83 7f       	andi	r24, 0xF3	; 243
    2c5a:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2c5e:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2c62:	87 7f       	andi	r24, 0xF7	; 247
    2c64:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2c68:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2c6c:	87 7f       	andi	r24, 0xF7	; 247
    2c6e:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2c72:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2c76:	88 60       	ori	r24, 0x08	; 8
    2c78:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2c7c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2c80:	88 60       	ori	r24, 0x08	; 8
    2c82:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2c86:	24 c8       	rjmp	.-4024   	; 0x1cd0 <main+0x5b2>
    2c88:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2c8c:	8f 7e       	andi	r24, 0xEF	; 239
    2c8e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2c92:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2c96:	80 61       	ori	r24, 0x10	; 16
    2c98:	12 cf       	rjmp	.-476    	; 0x2abe <main+0x13a0>
    2c9a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2c9e:	80 61       	ori	r24, 0x10	; 16
    2ca0:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2ca4:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2ca8:	80 61       	ori	r24, 0x10	; 16
    2caa:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2cae:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2cb2:	8f 7e       	andi	r24, 0xEF	; 239
    2cb4:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2cb8:	90 92 1d 01 	sts	0x011D, r9	; 0x80011d <disp_seg+0x1>
    2cbc:	26 cf       	rjmp	.-436    	; 0x2b0a <main+0x13ec>
    2cbe:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    2cc2:	81 11       	cpse	r24, r1
    2cc4:	61 cf       	rjmp	.-318    	; 0x2b88 <main+0x146a>
    2cc6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2cca:	8f 71       	andi	r24, 0x1F	; 31
    2ccc:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2cd0:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2cd4:	8f 71       	andi	r24, 0x1F	; 31
    2cd6:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2cda:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2cde:	8f 71       	andi	r24, 0x1F	; 31
    2ce0:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2ce4:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2ce8:	8f 71       	andi	r24, 0x1F	; 31
    2cea:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2cee:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2cf2:	8f 71       	andi	r24, 0x1F	; 31
    2cf4:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2cf8:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2cfc:	8f 71       	andi	r24, 0x1F	; 31
    2cfe:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2d02:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2d06:	81 11       	cpse	r24, r1
    2d08:	3a cf       	rjmp	.-396    	; 0x2b7e <main+0x1460>
    2d0a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2d0e:	82 60       	ori	r24, 0x02	; 2
    2d10:	39 cf       	rjmp	.-398    	; 0x2b84 <main+0x1466>
    2d12:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2d16:	8d 7f       	andi	r24, 0xFD	; 253
    2d18:	47 cf       	rjmp	.-370    	; 0x2ba8 <main+0x148a>
    2d1a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2d1e:	8c 60       	ori	r24, 0x0C	; 12
    2d20:	51 cf       	rjmp	.-350    	; 0x2bc4 <main+0x14a6>
    2d22:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2d26:	84 60       	ori	r24, 0x04	; 4
    2d28:	65 cf       	rjmp	.-310    	; 0x2bf4 <main+0x14d6>
    2d2a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2d2e:	85 ff       	sbrs	r24, 5
    2d30:	26 c0       	rjmp	.+76     	; 0x2d7e <main+0x1660>
    2d32:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2d36:	82 30       	cpi	r24, 0x02	; 2
    2d38:	11 f5       	brne	.+68     	; 0x2d7e <main+0x1660>
    2d3a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2d3e:	83 7f       	andi	r24, 0xF3	; 243
    2d40:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2d44:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2d48:	88 60       	ori	r24, 0x08	; 8
    2d4a:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2d4e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2d52:	88 60       	ori	r24, 0x08	; 8
    2d54:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2d58:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2d5c:	87 7f       	andi	r24, 0xF7	; 247
    2d5e:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d62:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2d66:	84 60       	ori	r24, 0x04	; 4
    2d68:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d6c:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2d70:	88 60       	ori	r24, 0x08	; 8
    2d72:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2d76:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2d7a:	88 60       	ori	r24, 0x08	; 8
    2d7c:	78 cf       	rjmp	.-272    	; 0x2c6e <main+0x1550>
    2d7e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2d82:	80 ff       	sbrs	r24, 0
    2d84:	1c c0       	rjmp	.+56     	; 0x2dbe <main+0x16a0>
    2d86:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2d8a:	82 30       	cpi	r24, 0x02	; 2
    2d8c:	c1 f4       	brne	.+48     	; 0x2dbe <main+0x16a0>
    2d8e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2d92:	8c 60       	ori	r24, 0x0C	; 12
    2d94:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2d98:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2d9c:	88 60       	ori	r24, 0x08	; 8
    2d9e:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2da2:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2da6:	88 60       	ori	r24, 0x08	; 8
    2da8:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2dac:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2db0:	8b 7f       	andi	r24, 0xFB	; 251
    2db2:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2db6:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2dba:	88 60       	ori	r24, 0x08	; 8
    2dbc:	4e cf       	rjmp	.-356    	; 0x2c5a <main+0x153c>
    2dbe:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2dc2:	81 72       	andi	r24, 0x21	; 33
    2dc4:	81 32       	cpi	r24, 0x21	; 33
    2dc6:	59 f5       	brne	.+86     	; 0x2e1e <main+0x1700>
    2dc8:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2dcc:	81 30       	cpi	r24, 0x01	; 1
    2dce:	39 f5       	brne	.+78     	; 0x2e1e <main+0x1700>
    2dd0:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2dd4:	83 7f       	andi	r24, 0xF3	; 243
    2dd6:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2dda:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2dde:	87 7f       	andi	r24, 0xF7	; 247
    2de0:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2de4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2de8:	87 7f       	andi	r24, 0xF7	; 247
    2dea:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2dee:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2df2:	83 7f       	andi	r24, 0xF3	; 243
    2df4:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2df8:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2dfc:	87 7f       	andi	r24, 0xF7	; 247
    2dfe:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2e02:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2e06:	87 7f       	andi	r24, 0xF7	; 247
    2e08:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2e0c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2e10:	87 7f       	andi	r24, 0xF7	; 247
    2e12:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2e16:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2e1a:	87 7f       	andi	r24, 0xF7	; 247
    2e1c:	32 cf       	rjmp	.-412    	; 0x2c82 <main+0x1564>
    2e1e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2e22:	85 ff       	sbrs	r24, 5
    2e24:	12 c0       	rjmp	.+36     	; 0x2e4a <main+0x172c>
    2e26:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2e2a:	81 30       	cpi	r24, 0x01	; 1
    2e2c:	71 f4       	brne	.+28     	; 0x2e4a <main+0x172c>
    2e2e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2e32:	83 7f       	andi	r24, 0xF3	; 243
    2e34:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2e38:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2e3c:	87 7f       	andi	r24, 0xF7	; 247
    2e3e:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e42:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2e46:	87 7f       	andi	r24, 0xF7	; 247
    2e48:	85 cf       	rjmp	.-246    	; 0x2d54 <main+0x1636>
    2e4a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2e4e:	80 fd       	sbrc	r24, 0
    2e50:	02 c0       	rjmp	.+4      	; 0x2e56 <main+0x1738>
    2e52:	0c 94 68 0e 	jmp	0x1cd0	; 0x1cd0 <main+0x5b2>
    2e56:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2e5a:	81 30       	cpi	r24, 0x01	; 1
    2e5c:	11 f0       	breq	.+4      	; 0x2e62 <main+0x1744>
    2e5e:	0c 94 68 0e 	jmp	0x1cd0	; 0x1cd0 <main+0x5b2>
    2e62:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2e66:	8c 60       	ori	r24, 0x0C	; 12
    2e68:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2e6c:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2e70:	88 60       	ori	r24, 0x08	; 8
    2e72:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e76:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2e7a:	88 60       	ori	r24, 0x08	; 8
    2e7c:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2e80:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2e84:	8b 7f       	andi	r24, 0xFB	; 251
    2e86:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2e8a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2e8e:	88 60       	ori	r24, 0x08	; 8
    2e90:	b1 cf       	rjmp	.-158    	; 0x2df4 <main+0x16d6>
    2e92:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2e96:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2e9a:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2e9e:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    2ea2:	8b 3f       	cpi	r24, 0xFB	; 251
    2ea4:	91 05       	cpc	r25, r1
    2ea6:	a1 05       	cpc	r26, r1
    2ea8:	b1 05       	cpc	r27, r1
    2eaa:	98 f1       	brcs	.+102    	; 0x2f12 <main+0x17f4>
    2eac:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    2eb0:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2eb4:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2eb8:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2ebc:	89 2b       	or	r24, r25
    2ebe:	8a 2b       	or	r24, r26
    2ec0:	8b 2b       	or	r24, r27
    2ec2:	39 f5       	brne	.+78     	; 0x2f12 <main+0x17f4>
    2ec4:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2ec8:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2ecc:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2ed0:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2ed4:	89 2b       	or	r24, r25
    2ed6:	8a 2b       	or	r24, r26
    2ed8:	8b 2b       	or	r24, r27
    2eda:	d9 f4       	brne	.+54     	; 0x2f12 <main+0x17f4>
    2edc:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    2ee0:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    2ee4:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    2ee8:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    2eec:	89 2b       	or	r24, r25
    2eee:	8a 2b       	or	r24, r26
    2ef0:	8b 2b       	or	r24, r27
    2ef2:	79 f4       	brne	.+30     	; 0x2f12 <main+0x17f4>
    2ef4:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2ef8:	85 ff       	sbrs	r24, 5
    2efa:	02 c0       	rjmp	.+4      	; 0x2f00 <main+0x17e2>
    2efc:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f00:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2f04:	80 ff       	sbrs	r24, 0
    2f06:	02 c0       	rjmp	.+4      	; 0x2f0c <main+0x17ee>
    2f08:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f0c:	83 e0       	ldi	r24, 0x03	; 3
    2f0e:	0c 94 f1 0e 	jmp	0x1de2	; 0x1de2 <main+0x6c4>
    2f12:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    2f16:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    2f1a:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    2f1e:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    2f22:	8b 3f       	cpi	r24, 0xFB	; 251
    2f24:	91 05       	cpc	r25, r1
    2f26:	a1 05       	cpc	r26, r1
    2f28:	b1 05       	cpc	r27, r1
    2f2a:	10 f4       	brcc	.+4      	; 0x2f30 <main+0x1812>
    2f2c:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f30:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2f34:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2f38:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2f3c:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    2f40:	8b 3f       	cpi	r24, 0xFB	; 251
    2f42:	91 05       	cpc	r25, r1
    2f44:	a1 05       	cpc	r26, r1
    2f46:	b1 05       	cpc	r27, r1
    2f48:	10 f4       	brcc	.+4      	; 0x2f4e <main+0x1830>
    2f4a:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f4e:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    2f52:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2f56:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2f5a:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2f5e:	89 2b       	or	r24, r25
    2f60:	8a 2b       	or	r24, r26
    2f62:	8b 2b       	or	r24, r27
    2f64:	11 f0       	breq	.+4      	; 0x2f6a <main+0x184c>
    2f66:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f6a:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2f6e:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2f72:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2f76:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2f7a:	89 2b       	or	r24, r25
    2f7c:	8a 2b       	or	r24, r26
    2f7e:	8b 2b       	or	r24, r27
    2f80:	11 f0       	breq	.+4      	; 0x2f86 <main+0x1868>
    2f82:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f86:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2f8a:	80 ff       	sbrs	r24, 0
    2f8c:	02 c0       	rjmp	.+4      	; 0x2f92 <main+0x1874>
    2f8e:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f92:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2f96:	82 ff       	sbrs	r24, 2
    2f98:	02 c0       	rjmp	.+4      	; 0x2f9e <main+0x1880>
    2f9a:	0c 94 f3 0e 	jmp	0x1de6	; 0x1de6 <main+0x6c8>
    2f9e:	81 e0       	ldi	r24, 0x01	; 1
    2fa0:	0c 94 f1 0e 	jmp	0x1de2	; 0x1de2 <main+0x6c4>
    2fa4:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2fa8:	2f 3f       	cpi	r18, 0xFF	; 255
    2faa:	81 f0       	breq	.+32     	; 0x2fcc <main+0x18ae>
    2fac:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2fb0:	fc 01       	movw	r30, r24
    2fb2:	ef 5f       	subi	r30, 0xFF	; 255
    2fb4:	fe 4f       	sbci	r31, 0xFE	; 254
    2fb6:	40 81       	ld	r20, Z
    2fb8:	30 e0       	ldi	r19, 0x00	; 0
    2fba:	2f 5f       	subi	r18, 0xFF	; 255
    2fbc:	3f 4f       	sbci	r19, 0xFF	; 255
    2fbe:	42 17       	cp	r20, r18
    2fc0:	13 06       	cpc	r1, r19
    2fc2:	21 f0       	breq	.+8      	; 0x2fcc <main+0x18ae>
    2fc4:	18 f0       	brcs	.+6      	; 0x2fcc <main+0x18ae>
    2fc6:	20 81       	ld	r18, Z
    2fc8:	21 50       	subi	r18, 0x01	; 1
    2fca:	20 83       	st	Z, r18
    2fcc:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2fd0:	22 23       	and	r18, r18
    2fd2:	11 f4       	brne	.+4      	; 0x2fd8 <main+0x18ba>
    2fd4:	0c 94 99 0f 	jmp	0x1f32	; 0x1f32 <main+0x814>
    2fd8:	fc 01       	movw	r30, r24
    2fda:	ef 5f       	subi	r30, 0xFF	; 255
    2fdc:	fe 4f       	sbci	r31, 0xFE	; 254
    2fde:	40 81       	ld	r20, Z
    2fe0:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2fe4:	21 50       	subi	r18, 0x01	; 1
    2fe6:	33 0b       	sbc	r19, r19
    2fe8:	42 17       	cp	r20, r18
    2fea:	13 06       	cpc	r1, r19
    2fec:	10 f0       	brcs	.+4      	; 0x2ff2 <main+0x18d4>
    2fee:	0c 94 99 0f 	jmp	0x1f32	; 0x1f32 <main+0x814>
    2ff2:	20 81       	ld	r18, Z
    2ff4:	2f 5f       	subi	r18, 0xFF	; 255
    2ff6:	0c 94 98 0f 	jmp	0x1f30	; 0x1f30 <main+0x812>
    2ffa:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    2ffe:	83 30       	cpi	r24, 0x03	; 3
    3000:	09 f4       	brne	.+2      	; 0x3004 <main+0x18e6>
    3002:	44 c0       	rjmp	.+136    	; 0x308c <main+0x196e>
    3004:	40 f4       	brcc	.+16     	; 0x3016 <main+0x18f8>
    3006:	81 30       	cpi	r24, 0x01	; 1
    3008:	29 f1       	breq	.+74     	; 0x3054 <main+0x1936>
    300a:	82 30       	cpi	r24, 0x02	; 2
    300c:	e9 f1       	breq	.+122    	; 0x3088 <main+0x196a>
    300e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    3012:	8e 7f       	andi	r24, 0xFE	; 254
    3014:	34 c0       	rjmp	.+104    	; 0x307e <main+0x1960>
    3016:	84 30       	cpi	r24, 0x04	; 4
    3018:	09 f4       	brne	.+2      	; 0x301c <main+0x18fe>
    301a:	48 c0       	rjmp	.+144    	; 0x30ac <main+0x198e>
    301c:	85 30       	cpi	r24, 0x05	; 5
    301e:	b9 f7       	brne	.-18     	; 0x300e <main+0x18f0>
    3020:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    3024:	8a 32       	cpi	r24, 0x2A	; 42
    3026:	68 f4       	brcc	.+26     	; 0x3042 <main+0x1924>
    3028:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    302c:	88 30       	cpi	r24, 0x08	; 8
    302e:	08 f0       	brcs	.+2      	; 0x3032 <main+0x1914>
    3030:	49 c0       	rjmp	.+146    	; 0x30c4 <main+0x19a6>
    3032:	e0 91 a3 00 	lds	r30, 0x00A3	; 0x8000a3 <proto_cnt_b>
    3036:	f0 e0       	ldi	r31, 0x00	; 0
    3038:	ea 57       	subi	r30, 0x7A	; 122
    303a:	ff 4f       	sbci	r31, 0xFF	; 255
    303c:	80 81       	ld	r24, Z
    303e:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    3042:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    3046:	80 fd       	sbrc	r24, 0
    3048:	3f c0       	rjmp	.+126    	; 0x30c8 <main+0x19aa>
    304a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    304e:	8b 78       	andi	r24, 0x8B	; 139
    3050:	0c 94 01 10 	jmp	0x2002	; 0x2002 <main+0x8e4>
    3054:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    3058:	86 30       	cpi	r24, 0x06	; 6
    305a:	10 f0       	brcs	.+4      	; 0x3060 <main+0x1942>
    305c:	0c 94 fe 0f 	jmp	0x1ffc	; 0x1ffc <main+0x8de>
    3060:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    3064:	80 31       	cpi	r24, 0x10	; 16
    3066:	70 f4       	brcc	.+28     	; 0x3084 <main+0x1966>
    3068:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    306c:	f0 e0       	ldi	r31, 0x00	; 0
    306e:	e2 57       	subi	r30, 0x72	; 114
    3070:	ff 4f       	sbci	r31, 0xFF	; 255
    3072:	80 81       	ld	r24, Z
    3074:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    3078:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    307c:	80 64       	ori	r24, 0x40	; 64
    307e:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    3082:	df cf       	rjmp	.-66     	; 0x3042 <main+0x1924>
    3084:	80 e0       	ldi	r24, 0x00	; 0
    3086:	f6 cf       	rjmp	.-20     	; 0x3074 <main+0x1956>
    3088:	8a ea       	ldi	r24, 0xAA	; 170
    308a:	f4 cf       	rjmp	.-24     	; 0x3074 <main+0x1956>
    308c:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_buf>
    3090:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    3094:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    3098:	80 95       	com	r24
    309a:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    309e:	81 e0       	ldi	r24, 0x01	; 1
    30a0:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    30a4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    30a8:	80 65       	ori	r24, 0x50	; 80
    30aa:	e9 cf       	rjmp	.-46     	; 0x307e <main+0x1960>
    30ac:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    30b0:	8f 77       	andi	r24, 0x7F	; 127
    30b2:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <proto_tick_snap>
    30b6:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    30ba:	88 23       	and	r24, r24
    30bc:	b9 f3       	breq	.-18     	; 0x30ac <main+0x198e>
    30be:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    30c2:	d8 cf       	rjmp	.-80     	; 0x3074 <main+0x1956>
    30c4:	80 e0       	ldi	r24, 0x00	; 0
    30c6:	bb cf       	rjmp	.-138    	; 0x303e <main+0x1920>
    30c8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    30cc:	80 73       	andi	r24, 0x30	; 48
    30ce:	51 f4       	brne	.+20     	; 0x30e4 <main+0x19c6>
    30d0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    30d4:	84 60       	ori	r24, 0x04	; 4
    30d6:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    30da:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    30de:	80 95       	com	r24
    30e0:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    30e4:	55 9a       	sbi	0x0a, 5	; 10
    30e6:	0c 94 03 10 	jmp	0x2006	; 0x2006 <main+0x8e8>
    30ea:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    30ee:	81 60       	ori	r24, 0x01	; 1
    30f0:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    30f4:	b0 92 2c 01 	sts	0x012C, r11	; 0x80012c <test_timer>
    30f8:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    30fc:	81 e0       	ldi	r24, 0x01	; 1
    30fe:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    3102:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    3106:	80 fd       	sbrc	r24, 0
    3108:	02 c0       	rjmp	.+4      	; 0x310e <main+0x19f0>
    310a:	0c 94 73 0c 	jmp	0x18e6	; 0x18e6 <main+0x1c8>
    310e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    3112:	8f 7b       	andi	r24, 0xBF	; 191
    3114:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    3118:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    311c:	82 30       	cpi	r24, 0x02	; 2
    311e:	09 f4       	brne	.+2      	; 0x3122 <main+0x1a04>
    3120:	3f c0       	rjmp	.+126    	; 0x31a0 <main+0x1a82>
    3122:	30 f5       	brcc	.+76     	; 0x3170 <main+0x1a52>
    3124:	81 30       	cpi	r24, 0x01	; 1
    3126:	11 f0       	breq	.+4      	; 0x312c <main+0x1a0e>
    3128:	0c 94 69 0c 	jmp	0x18d2	; 0x18d2 <main+0x1b4>
    312c:	30 e0       	ldi	r19, 0x00	; 0
    312e:	20 e0       	ldi	r18, 0x00	; 0
    3130:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    3134:	86 95       	lsr	r24
    3136:	81 70       	andi	r24, 0x01	; 1
    3138:	81 95       	neg	r24
    313a:	f9 01       	movw	r30, r18
    313c:	e4 5e       	subi	r30, 0xE4	; 228
    313e:	fe 4f       	sbci	r31, 0xFE	; 254
    3140:	80 83       	st	Z, r24
    3142:	2f 5f       	subi	r18, 0xFF	; 255
    3144:	3f 4f       	sbci	r19, 0xFF	; 255
    3146:	28 30       	cpi	r18, 0x08	; 8
    3148:	31 05       	cpc	r19, r1
    314a:	91 f7       	brne	.-28     	; 0x3130 <main+0x1a12>
    314c:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    3150:	84 ff       	sbrs	r24, 4
    3152:	02 c0       	rjmp	.+4      	; 0x3158 <main+0x1a3a>
    3154:	0c 94 67 0c 	jmp	0x18ce	; 0x18ce <main+0x1b0>
    3158:	40 e0       	ldi	r20, 0x00	; 0
    315a:	60 e0       	ldi	r22, 0x00	; 0
    315c:	8f ef       	ldi	r24, 0xFF	; 255
    315e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    3162:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    3166:	80 61       	ori	r24, 0x10	; 16
    3168:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <test_init_flags>
    316c:	0c 94 67 0c 	jmp	0x18ce	; 0x18ce <main+0x1b0>
    3170:	83 30       	cpi	r24, 0x03	; 3
    3172:	89 f1       	breq	.+98     	; 0x31d6 <main+0x1ab8>
    3174:	84 30       	cpi	r24, 0x04	; 4
    3176:	11 f0       	breq	.+4      	; 0x317c <main+0x1a5e>
    3178:	0c 94 69 0c 	jmp	0x18d2	; 0x18d2 <main+0x1b4>
    317c:	8f ef       	ldi	r24, 0xFF	; 255
    317e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    3182:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    3186:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    318a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    318e:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    3192:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    3196:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    319a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    319e:	17 c0       	rjmp	.+46     	; 0x31ce <main+0x1ab0>
    31a0:	8f ef       	ldi	r24, 0xFF	; 255
    31a2:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    31a6:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    31aa:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    31ae:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    31b2:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    31b6:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    31ba:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    31be:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    31c2:	87 ef       	ldi	r24, 0xF7	; 247
    31c4:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    31c8:	8b ef       	ldi	r24, 0xFB	; 251
    31ca:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    31ce:	0e 94 cb 08 	call	0x1196	; 0x1196 <check_door_switches>
    31d2:	0c 94 67 0c 	jmp	0x18ce	; 0x18ce <main+0x1b0>
    31d6:	0e 94 cb 08 	call	0x1196	; 0x1196 <check_door_switches>
    31da:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
    31de:	85 30       	cpi	r24, 0x05	; 5
    31e0:	09 f4       	brne	.+2      	; 0x31e4 <main+0x1ac6>
    31e2:	4b c0       	rjmp	.+150    	; 0x327a <main+0x1b5c>
    31e4:	08 f0       	brcs	.+2      	; 0x31e8 <main+0x1aca>
    31e6:	41 c0       	rjmp	.+130    	; 0x326a <main+0x1b4c>
    31e8:	83 30       	cpi	r24, 0x03	; 3
    31ea:	09 f4       	brne	.+2      	; 0x31ee <main+0x1ad0>
    31ec:	4b c0       	rjmp	.+150    	; 0x3284 <main+0x1b66>
    31ee:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <adc_temp_val>
    31f2:	8e 31       	cpi	r24, 0x1E	; 30
    31f4:	08 f0       	brcs	.+2      	; 0x31f8 <main+0x1ada>
    31f6:	58 c0       	rjmp	.+176    	; 0x32a8 <main+0x1b8a>
    31f8:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <disp_seg+0x2>
    31fc:	98 60       	ori	r25, 0x08	; 8
    31fe:	90 93 1e 01 	sts	0x011E, r25	; 0x80011e <disp_seg+0x2>
    3202:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    3206:	9c 60       	ori	r25, 0x0C	; 12
    3208:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    320c:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    3210:	98 60       	ori	r25, 0x08	; 8
    3212:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    3216:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    321a:	98 60       	ori	r25, 0x08	; 8
    321c:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    3220:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    3224:	80 ff       	sbrs	r24, 0
    3226:	34 c0       	rjmp	.+104    	; 0x3290 <main+0x1b72>
    3228:	98 60       	ori	r25, 0x08	; 8
    322a:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    322e:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    3232:	81 ff       	sbrs	r24, 1
    3234:	2f c0       	rjmp	.+94     	; 0x3294 <main+0x1b76>
    3236:	98 60       	ori	r25, 0x08	; 8
    3238:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    323c:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    3240:	82 ff       	sbrs	r24, 2
    3242:	2a c0       	rjmp	.+84     	; 0x3298 <main+0x1b7a>
    3244:	94 60       	ori	r25, 0x04	; 4
    3246:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    324a:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    324e:	83 ff       	sbrs	r24, 3
    3250:	25 c0       	rjmp	.+74     	; 0x329c <main+0x1b7e>
    3252:	98 60       	ori	r25, 0x08	; 8
    3254:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    3258:	84 ff       	sbrs	r24, 4
    325a:	22 c0       	rjmp	.+68     	; 0x32a0 <main+0x1b82>
    325c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    3260:	88 60       	ori	r24, 0x08	; 8
    3262:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    3266:	0c 94 67 0c 	jmp	0x18ce	; 0x18ce <main+0x1b0>
    326a:	87 30       	cpi	r24, 0x07	; 7
    326c:	71 f0       	breq	.+28     	; 0x328a <main+0x1b6c>
    326e:	89 30       	cpi	r24, 0x09	; 9
    3270:	09 f0       	breq	.+2      	; 0x3274 <main+0x1b56>
    3272:	bd cf       	rjmp	.-134    	; 0x31ee <main+0x1ad0>
    3274:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <test_sensor+0x2>
    3278:	02 c0       	rjmp	.+4      	; 0x327e <main+0x1b60>
    327a:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <test_sensor+0x1>
    327e:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <adc_temp_val>
    3282:	b5 cf       	rjmp	.-150    	; 0x31ee <main+0x1ad0>
    3284:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <test_sensor>
    3288:	fa cf       	rjmp	.-12     	; 0x327e <main+0x1b60>
    328a:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <test_sensor+0x3>
    328e:	f7 cf       	rjmp	.-18     	; 0x327e <main+0x1b60>
    3290:	97 7f       	andi	r25, 0xF7	; 247
    3292:	cb cf       	rjmp	.-106    	; 0x322a <main+0x1b0c>
    3294:	97 7f       	andi	r25, 0xF7	; 247
    3296:	d0 cf       	rjmp	.-96     	; 0x3238 <main+0x1b1a>
    3298:	9b 7f       	andi	r25, 0xFB	; 251
    329a:	d5 cf       	rjmp	.-86     	; 0x3246 <main+0x1b28>
    329c:	97 7f       	andi	r25, 0xF7	; 247
    329e:	da cf       	rjmp	.-76     	; 0x3254 <main+0x1b36>
    32a0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    32a4:	87 7f       	andi	r24, 0xF7	; 247
    32a6:	dd cf       	rjmp	.-70     	; 0x3262 <main+0x1b44>
    32a8:	8e 51       	subi	r24, 0x1E	; 30
    32aa:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <disp_seg+0x6>
    32ae:	98 60       	ori	r25, 0x08	; 8
    32b0:	90 93 22 01 	sts	0x0122, r25	; 0x800122 <disp_seg+0x6>
    32b4:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    32b8:	98 60       	ori	r25, 0x08	; 8
    32ba:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    32be:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    32c2:	94 60       	ori	r25, 0x04	; 4
    32c4:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    32c8:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    32cc:	98 60       	ori	r25, 0x08	; 8
    32ce:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    32d2:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    32d6:	98 60       	ori	r25, 0x08	; 8
    32d8:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    32dc:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    32e0:	80 ff       	sbrs	r24, 0
    32e2:	21 c0       	rjmp	.+66     	; 0x3326 <main+0x1c08>
    32e4:	97 7f       	andi	r25, 0xF7	; 247
    32e6:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    32ea:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    32ee:	81 ff       	sbrs	r24, 1
    32f0:	1c c0       	rjmp	.+56     	; 0x332a <main+0x1c0c>
    32f2:	97 7f       	andi	r25, 0xF7	; 247
    32f4:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    32f8:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    32fc:	82 ff       	sbrs	r24, 2
    32fe:	17 c0       	rjmp	.+46     	; 0x332e <main+0x1c10>
    3300:	9b 7f       	andi	r25, 0xFB	; 251
    3302:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    3306:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    330a:	83 ff       	sbrs	r24, 3
    330c:	12 c0       	rjmp	.+36     	; 0x3332 <main+0x1c14>
    330e:	97 7f       	andi	r25, 0xF7	; 247
    3310:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    3314:	84 ff       	sbrs	r24, 4
    3316:	0f c0       	rjmp	.+30     	; 0x3336 <main+0x1c18>
    3318:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    331c:	87 7f       	andi	r24, 0xF7	; 247
    331e:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    3322:	0c 94 67 0c 	jmp	0x18ce	; 0x18ce <main+0x1b0>
    3326:	98 60       	ori	r25, 0x08	; 8
    3328:	de cf       	rjmp	.-68     	; 0x32e6 <main+0x1bc8>
    332a:	98 60       	ori	r25, 0x08	; 8
    332c:	e3 cf       	rjmp	.-58     	; 0x32f4 <main+0x1bd6>
    332e:	94 60       	ori	r25, 0x04	; 4
    3330:	e8 cf       	rjmp	.-48     	; 0x3302 <main+0x1be4>
    3332:	98 60       	ori	r25, 0x08	; 8
    3334:	ed cf       	rjmp	.-38     	; 0x3310 <main+0x1bf2>
    3336:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    333a:	88 60       	ori	r24, 0x08	; 8
    333c:	f0 cf       	rjmp	.-32     	; 0x331e <main+0x1c00>

0000333e <__tablejump2__>:
    333e:	ee 0f       	add	r30, r30
    3340:	ff 1f       	adc	r31, r31
    3342:	05 90       	lpm	r0, Z+
    3344:	f4 91       	lpm	r31, Z
    3346:	e0 2d       	mov	r30, r0
    3348:	09 94       	ijmp

0000334a <_exit>:
    334a:	f8 94       	cli

0000334c <__stop_program>:
    334c:	ff cf       	rjmp	.-2      	; 0x334c <__stop_program>
