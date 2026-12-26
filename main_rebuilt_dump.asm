
D:\Users\andrey\Documents\Arduino\avrdudeprog33\12\.\main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 ab 00 	jmp	0x156	; 0x156 <__ctors_end>
       4:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       8:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      10:	0c 94 cf 04 	jmp	0x99e	; 0x99e <__vector_4>
      14:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      18:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      1c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      20:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      24:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      28:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      2c:	0c 94 87 06 	jmp	0xd0e	; 0xd0e <__vector_11>
      30:	0c 94 f6 06 	jmp	0xdec	; 0xdec <__vector_12>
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
      ec:	c2 c4       	rjmp	.+2436   	; 0xa72 <__vector_4+0xd4>
      ee:	c5 c8       	rjmp	.-3702   	; 0xfffff27a <__eeprom_end+0xff7ef27a>
      f0:	c9 ca       	rjmp	.-2670   	; 0xfffff684 <__eeprom_end+0xff7ef684>
      f2:	ff 01       	movw	r30, r30
      f4:	02 04       	cpc	r0, r2
      f6:	08 10       	cpse	r0, r8
      f8:	20 40       	sbci	r18, 0x00	; 0
      fa:	80 2a       	or	r8, r16
      fc:	02 01       	movw	r0, r4
      fe:	0f 00       	.word	0x000f	; ????
     100:	00 d1       	rcall	.+512    	; 0x302 <update_timers_1sec+0x64>
     102:	00 c3       	rjmp	.+1536   	; 0x704 <__stack+0x2a5>
     104:	00 c7       	rjmp	.+3584   	; 0xf06 <main+0x8e>
     106:	00 c8       	rjmp	.-4096   	; 0xfffff108 <__eeprom_end+0xff7ef108>
     108:	00 c6       	rjmp	.+3072   	; 0xd0a <__vector_4+0x36c>
     10a:	00 c5       	rjmp	.+2560   	; 0xb0c <__vector_4+0x16e>
     10c:	00 c2       	rjmp	.+1024   	; 0x50e <__stack+0xaf>
     10e:	00 d1       	rcall	.+512    	; 0x310 <update_timers_1sec+0x72>
     110:	01 d2       	rcall	.+1026   	; 0x514 <__stack+0xb5>
     112:	01 d3       	rcall	.+1538   	; 0x716 <__stack+0x2b7>
     114:	01 d4       	rcall	.+2050   	; 0x918 <check_door_switches+0x24>
     116:	01 d5       	rcall	.+2562   	; 0xb1a <__vector_4+0x17c>
     118:	01 d6       	rcall	.+3074   	; 0xd1c <__vector_11+0xe>
     11a:	01 bc       	out	0x21, r0	; 33
     11c:	00 20       	and	r0, r0
     11e:	02 df       	rcall	.-508    	; 0xffffff24 <__eeprom_end+0xff7eff24>
     120:	00 db       	rcall	.-2560   	; 0xfffff722 <__eeprom_end+0xff7ef722>
     122:	01 bc       	out	0x21, r0	; 33
     124:	01 e3       	ldi	r16, 0x31	; 49
     126:	01 d6       	rcall	.+3074   	; 0xd2a <__vector_11+0x1c>
     128:	00 e7       	ldi	r16, 0x70	; 112
     12a:	01 cd       	rjmp	.-1534   	; 0xfffffb2e <__eeprom_end+0xff7efb2e>
     12c:	00 e4       	ldi	r16, 0x40	; 64
     12e:	01 be       	out	0x31, r0	; 49
     130:	00 f1       	brcs	.+64     	; 0x172 <__do_copy_data+0x10>
     132:	01 c6       	rjmp	.+3074   	; 0xd36 <__vector_11+0x28>
     134:	01 da       	rcall	.-3070   	; 0xfffff538 <__eeprom_end+0xff7ef538>
     136:	01 dc       	rcall	.-2046   	; 0xfffff93a <__eeprom_end+0xff7ef93a>
     138:	01 d9       	rcall	.-3582   	; 0xfffff33c <__eeprom_end+0xff7ef33c>
     13a:	01 ed       	ldi	r16, 0xD1	; 209
     13c:	01 e8       	ldi	r16, 0x81	; 129
     13e:	01 e9       	ldi	r16, 0x91	; 145
     140:	01 ea       	ldi	r16, 0xA1	; 161
     142:	01 ec       	ldi	r16, 0xC1	; 193
     144:	01 d0       	rcall	.+2      	; 0x148 <__trampolines_end+0xf4>
     146:	01 d4       	rcall	.+2050   	; 0x94a <check_door_switches+0x56>
     148:	00 d5       	rcall	.+2560   	; 0xb4a <__vector_4+0x1ac>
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
     168:	ee ee       	ldi	r30, 0xEE	; 238
     16a:	f8 e2       	ldi	r31, 0x28	; 40
     16c:	02 c0       	rjmp	.+4      	; 0x172 <__do_copy_data+0x10>
     16e:	05 90       	lpm	r0, Z+
     170:	0d 92       	st	X+, r0
     172:	a0 37       	cpi	r26, 0x70	; 112
     174:	b1 07       	cpc	r27, r17
     176:	d9 f7       	brne	.-10     	; 0x16e <__do_copy_data+0xc>

00000178 <__do_clear_bss>:
     178:	21 e0       	ldi	r18, 0x01	; 1
     17a:	a0 e7       	ldi	r26, 0x70	; 112
     17c:	b0 e0       	ldi	r27, 0x00	; 0
     17e:	01 c0       	rjmp	.+2      	; 0x182 <.do_clear_bss_start>

00000180 <.do_clear_bss_loop>:
     180:	1d 92       	st	X+, r1

00000182 <.do_clear_bss_start>:
     182:	ab 34       	cpi	r26, 0x4B	; 75
     184:	b2 07       	cpc	r27, r18
     186:	e1 f7       	brne	.-8      	; 0x180 <.do_clear_bss_loop>
     188:	0e 94 3c 07 	call	0xe78	; 0xe78 <main>
     18c:	0c 94 75 14 	jmp	0x28ea	; 0x28ea <_exit>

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
     1bc:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     1c0:	60 93 95 00 	sts	0x0095, r22	; 0x800095 <beep_off_cnt>
     1c4:	80 93 94 00 	sts	0x0094, r24	; 0x800094 <beep_on_saved>
     1c8:	60 93 93 00 	sts	0x0093, r22	; 0x800093 <beep_off_saved>
     1cc:	40 93 92 00 	sts	0x0092, r20	; 0x800092 <beep_repeats>
     1d0:	8a e6       	ldi	r24, 0x6A	; 106
     1d2:	83 bf       	out	0x33, r24	; 51
     1d4:	8f eb       	ldi	r24, 0xBF	; 191
     1d6:	8c bf       	out	0x3c, r24	; 60
     1d8:	08 95       	ret

000001da <button_scan_poll>:
     1da:	0f 93       	push	r16
     1dc:	1f 93       	push	r17
     1de:	cf 93       	push	r28
     1e0:	df 93       	push	r29
     1e2:	09 b3       	in	r16, 0x19	; 25
     1e4:	00 71       	andi	r16, 0x10	; 16
     1e6:	86 30       	cpi	r24, 0x06	; 6
     1e8:	08 f0       	brcs	.+2      	; 0x1ec <button_scan_poll+0x12>
     1ea:	51 c0       	rjmp	.+162    	; 0x28e <button_scan_poll+0xb4>
     1ec:	94 e0       	ldi	r25, 0x04	; 4
     1ee:	89 9f       	mul	r24, r25
     1f0:	e0 01       	movw	r28, r0
     1f2:	11 24       	eor	r1, r1
     1f4:	cd 5c       	subi	r28, 0xCD	; 205
     1f6:	de 4f       	sbci	r29, 0xFE	; 254
     1f8:	00 23       	and	r16, r16
     1fa:	e9 f0       	breq	.+58     	; 0x236 <button_scan_poll+0x5c>
     1fc:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
     200:	91 fd       	sbrc	r25, 1
     202:	04 c0       	rjmp	.+8      	; 0x20c <button_scan_poll+0x32>
     204:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <sensor_status>
     208:	93 ff       	sbrs	r25, 3
     20a:	15 c0       	rjmp	.+42     	; 0x236 <button_scan_poll+0x5c>
     20c:	48 81       	ld	r20, Y
     20e:	59 81       	ldd	r21, Y+1	; 0x01
     210:	6a 81       	ldd	r22, Y+2	; 0x02
     212:	7b 81       	ldd	r23, Y+3	; 0x03
     214:	4f 3f       	cpi	r20, 0xFF	; 255
     216:	5f 4f       	sbci	r21, 0xFF	; 255
     218:	6f 4f       	sbci	r22, 0xFF	; 255
     21a:	7f 4f       	sbci	r23, 0xFF	; 255
     21c:	61 f0       	breq	.+24     	; 0x236 <button_scan_poll+0x5c>
     21e:	48 81       	ld	r20, Y
     220:	59 81       	ldd	r21, Y+1	; 0x01
     222:	6a 81       	ldd	r22, Y+2	; 0x02
     224:	7b 81       	ldd	r23, Y+3	; 0x03
     226:	4f 5f       	subi	r20, 0xFF	; 255
     228:	5f 4f       	sbci	r21, 0xFF	; 255
     22a:	6f 4f       	sbci	r22, 0xFF	; 255
     22c:	7f 4f       	sbci	r23, 0xFF	; 255
     22e:	48 83       	st	Y, r20
     230:	59 83       	std	Y+1, r21	; 0x01
     232:	6a 83       	std	Y+2, r22	; 0x02
     234:	7b 83       	std	Y+3, r23	; 0x03
     236:	48 81       	ld	r20, Y
     238:	59 81       	ldd	r21, Y+1	; 0x01
     23a:	6a 81       	ldd	r22, Y+2	; 0x02
     23c:	7b 81       	ldd	r23, Y+3	; 0x03
     23e:	40 31       	cpi	r20, 0x10	; 16
     240:	51 05       	cpc	r21, r1
     242:	61 05       	cpc	r22, r1
     244:	71 05       	cpc	r23, r1
     246:	c1 f4       	brne	.+48     	; 0x278 <button_scan_poll+0x9e>
     248:	18 2f       	mov	r17, r24
     24a:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
     24e:	40 e0       	ldi	r20, 0x00	; 0
     250:	60 e0       	ldi	r22, 0x00	; 0
     252:	8f e0       	ldi	r24, 0x0F	; 15
     254:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     258:	81 e0       	ldi	r24, 0x01	; 1
     25a:	90 e0       	ldi	r25, 0x00	; 0
     25c:	01 c0       	rjmp	.+2      	; 0x260 <button_scan_poll+0x86>
     25e:	88 0f       	add	r24, r24
     260:	1a 95       	dec	r17
     262:	ea f7       	brpl	.-6      	; 0x25e <button_scan_poll+0x84>
     264:	90 91 b2 00 	lds	r25, 0x00B2	; 0x8000b2 <btn_edge_flags>
     268:	98 2b       	or	r25, r24
     26a:	90 93 b2 00 	sts	0x00B2, r25	; 0x8000b2 <btn_edge_flags>
     26e:	90 91 b1 00 	lds	r25, 0x00B1	; 0x8000b1 <btn_latch_flags>
     272:	89 2b       	or	r24, r25
     274:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     278:	01 11       	cpse	r16, r1
     27a:	04 c0       	rjmp	.+8      	; 0x284 <button_scan_poll+0xaa>
     27c:	18 82       	st	Y, r1
     27e:	19 82       	std	Y+1, r1	; 0x01
     280:	1a 82       	std	Y+2, r1	; 0x02
     282:	1b 82       	std	Y+3, r1	; 0x03
     284:	df 91       	pop	r29
     286:	cf 91       	pop	r28
     288:	1f 91       	pop	r17
     28a:	0f 91       	pop	r16
     28c:	08 95       	ret
     28e:	cb e2       	ldi	r28, 0x2B	; 43
     290:	d1 e0       	ldi	r29, 0x01	; 1
     292:	86 30       	cpi	r24, 0x06	; 6
     294:	09 f0       	breq	.+2      	; 0x298 <button_scan_poll+0xbe>
     296:	b0 cf       	rjmp	.-160    	; 0x1f8 <button_scan_poll+0x1e>
     298:	cf e2       	ldi	r28, 0x2F	; 47
     29a:	d1 e0       	ldi	r29, 0x01	; 1
     29c:	ad cf       	rjmp	.-166    	; 0x1f8 <button_scan_poll+0x1e>

0000029e <update_timers_1sec>:
     29e:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     2a2:	8f 5f       	subi	r24, 0xFF	; 255
     2a4:	80 93 e2 00 	sts	0x00E2, r24	; 0x8000e2 <sec_cnt>
     2a8:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     2ac:	88 23       	and	r24, r24
     2ae:	29 f0       	breq	.+10     	; 0x2ba <update_timers_1sec+0x1c>
     2b0:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     2b4:	81 50       	subi	r24, 0x01	; 1
     2b6:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     2ba:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     2be:	81 11       	cpse	r24, r1
     2c0:	ec c1       	rjmp	.+984    	; 0x69a <__stack+0x23b>
     2c2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     2c6:	81 72       	andi	r24, 0x21	; 33
     2c8:	19 f0       	breq	.+6      	; 0x2d0 <update_timers_1sec+0x32>
     2ca:	82 e0       	ldi	r24, 0x02	; 2
     2cc:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <defrost_tmr4>
     2d0:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     2d4:	81 11       	cpse	r24, r1
     2d6:	e5 c1       	rjmp	.+970    	; 0x6a2 <__stack+0x243>
     2d8:	81 e0       	ldi	r24, 0x01	; 1
     2da:	80 93 9b 00 	sts	0x009B, r24	; 0x80009b <buzzer_timer>
     2de:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     2e2:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     2e6:	89 2b       	or	r24, r25
     2e8:	49 f0       	breq	.+18     	; 0x2fc <update_timers_1sec+0x5e>
     2ea:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     2ee:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     2f2:	01 97       	sbiw	r24, 0x01	; 1
     2f4:	90 93 d0 00 	sts	0x00D0, r25	; 0x8000d0 <timer_16_a+0x1>
     2f8:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <timer_16_a>
     2fc:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     300:	80 ff       	sbrs	r24, 0
     302:	d3 c1       	rjmp	.+934    	; 0x6aa <__stack+0x24b>
     304:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     308:	8f 3f       	cpi	r24, 0xFF	; 255
     30a:	09 f4       	brne	.+2      	; 0x30e <update_timers_1sec+0x70>
     30c:	ce c1       	rjmp	.+924    	; 0x6aa <__stack+0x24b>
     30e:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     312:	8f 5f       	subi	r24, 0xFF	; 255
     314:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <btn1_hold_timer>
     318:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     31c:	81 ff       	sbrs	r24, 1
     31e:	c8 c1       	rjmp	.+912    	; 0x6b0 <__stack+0x251>
     320:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     324:	8f 3f       	cpi	r24, 0xFF	; 255
     326:	09 f4       	brne	.+2      	; 0x32a <update_timers_1sec+0x8c>
     328:	c3 c1       	rjmp	.+902    	; 0x6b0 <__stack+0x251>
     32a:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     32e:	8f 5f       	subi	r24, 0xFF	; 255
     330:	80 93 a5 00 	sts	0x00A5, r24	; 0x8000a5 <btn2_hold_timer>
     334:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     338:	88 23       	and	r24, r24
     33a:	29 f0       	breq	.+10     	; 0x346 <update_timers_1sec+0xa8>
     33c:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     340:	81 50       	subi	r24, 0x01	; 1
     342:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <defrost_lock_cnt>
     346:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     34a:	8f 3f       	cpi	r24, 0xFF	; 255
     34c:	29 f0       	breq	.+10     	; 0x358 <update_timers_1sec+0xba>
     34e:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     352:	8f 5f       	subi	r24, 0xFF	; 255
     354:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <test_hold_cnt>
     358:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     35c:	80 ff       	sbrs	r24, 0
     35e:	05 c0       	rjmp	.+10     	; 0x36a <update_timers_1sec+0xcc>
     360:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <test_elapsed>
     364:	8f 5f       	subi	r24, 0xFF	; 255
     366:	80 93 a3 00 	sts	0x00A3, r24	; 0x8000a3 <test_elapsed>
     36a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     36e:	86 70       	andi	r24, 0x06	; 6
     370:	82 30       	cpi	r24, 0x02	; 2
     372:	39 f4       	brne	.+14     	; 0x382 <update_timers_1sec+0xe4>
     374:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     378:	84 60       	ori	r24, 0x04	; 4
     37a:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     37e:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
     382:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     386:	82 fd       	sbrc	r24, 2
     388:	1d c0       	rjmp	.+58     	; 0x3c4 <update_timers_1sec+0x126>
     38a:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     38e:	80 ff       	sbrs	r24, 0
     390:	19 c0       	rjmp	.+50     	; 0x3c4 <update_timers_1sec+0x126>
     392:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     396:	82 fd       	sbrc	r24, 2
     398:	15 c0       	rjmp	.+42     	; 0x3c4 <update_timers_1sec+0x126>
     39a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     39e:	82 fd       	sbrc	r24, 2
     3a0:	11 c0       	rjmp	.+34     	; 0x3c4 <update_timers_1sec+0x126>
     3a2:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     3a6:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     3aa:	07 97       	sbiw	r24, 0x07	; 7
     3ac:	58 f0       	brcs	.+22     	; 0x3c4 <update_timers_1sec+0x126>
     3ae:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     3b2:	84 60       	ori	r24, 0x04	; 4
     3b4:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     3b8:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
     3bc:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
     3c0:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
     3c4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     3c8:	82 fd       	sbrc	r24, 2
     3ca:	75 c1       	rjmp	.+746    	; 0x6b6 <__stack+0x257>
     3cc:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     3d0:	80 ff       	sbrs	r24, 0
     3d2:	71 c1       	rjmp	.+738    	; 0x6b6 <__stack+0x257>
     3d4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     3d8:	82 fd       	sbrc	r24, 2
     3da:	6d c1       	rjmp	.+730    	; 0x6b6 <__stack+0x257>
     3dc:	82 e3       	ldi	r24, 0x32	; 50
     3de:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
     3e2:	84 e0       	ldi	r24, 0x04	; 4
     3e4:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     3e8:	88 e0       	ldi	r24, 0x08	; 8
     3ea:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
     3ee:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     3f2:	82 ff       	sbrs	r24, 2
     3f4:	10 c0       	rjmp	.+32     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3f6:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     3fa:	80 ff       	sbrs	r24, 0
     3fc:	0c c0       	rjmp	.+24     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3fe:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
     402:	89 31       	cpi	r24, 0x19	; 25
     404:	40 f0       	brcs	.+16     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     406:	82 e0       	ldi	r24, 0x02	; 2
     408:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <defrost_flag_2>
     40c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     410:	88 60       	ori	r24, 0x08	; 8
     412:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
     416:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
     41a:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
     41e:	89 2b       	or	r24, r25
     420:	69 f0       	breq	.+26     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     422:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     426:	80 ff       	sbrs	r24, 0
     428:	09 c0       	rjmp	.+18     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     42a:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
     42e:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
     432:	01 97       	sbiw	r24, 0x01	; 1
     434:	90 93 cc 00 	sts	0x00CC, r25	; 0x8000cc <timer_16_c+0x1>
     438:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <timer_16_c>
     43c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     440:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     444:	89 2b       	or	r24, r25
     446:	49 f0       	breq	.+18     	; 0x45a <__LOCK_REGION_LENGTH__+0x5a>
     448:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     44c:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     450:	01 97       	sbiw	r24, 0x01	; 1
     452:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <timer_16_d+0x1>
     456:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <timer_16_d>
     45a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     45e:	80 fd       	sbrc	r24, 0
     460:	32 c1       	rjmp	.+612    	; 0x6c6 <__stack+0x267>
     462:	8a e0       	ldi	r24, 0x0A	; 10
     464:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
     468:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
     46c:	81 11       	cpse	r24, r1
     46e:	2f c1       	rjmp	.+606    	; 0x6ce <__stack+0x26f>
     470:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     474:	80 64       	ori	r24, 0x40	; 64
     476:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
     47a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     47e:	81 fd       	sbrc	r24, 1
     480:	2a c1       	rjmp	.+596    	; 0x6d6 <__stack+0x277>
     482:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
     486:	84 35       	cpi	r24, 0x54	; 84
     488:	48 f0       	brcs	.+18     	; 0x49c <__stack+0x3d>
     48a:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
     48e:	90 91 c2 00 	lds	r25, 0x00C2	; 0x8000c2 <uptime_lo>
     492:	84 55       	subi	r24, 0x54	; 84
     494:	90 36       	cpi	r25, 0x60	; 96
     496:	a0 f4       	brcc	.+40     	; 0x4c0 <__stack+0x61>
     498:	81 30       	cpi	r24, 0x01	; 1
     49a:	90 f4       	brcc	.+36     	; 0x4c0 <__stack+0x61>
     49c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     4a0:	82 fd       	sbrc	r24, 2
     4a2:	0e c0       	rjmp	.+28     	; 0x4c0 <__stack+0x61>
     4a4:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
     4a8:	8f 5f       	subi	r24, 0xFF	; 255
     4aa:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <uptime_lo>
     4ae:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
     4b2:	81 11       	cpse	r24, r1
     4b4:	05 c0       	rjmp	.+10     	; 0x4c0 <__stack+0x61>
     4b6:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
     4ba:	8f 5f       	subi	r24, 0xFF	; 255
     4bc:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <uptime_hi>
     4c0:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     4c4:	80 ff       	sbrs	r24, 0
     4c6:	05 c0       	rjmp	.+10     	; 0x4d2 <__stack+0x73>
     4c8:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     4cc:	80 61       	ori	r24, 0x10	; 16
     4ce:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     4d2:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
     4d6:	81 11       	cpse	r24, r1
     4d8:	0e c1       	rjmp	.+540    	; 0x6f6 <__stack+0x297>
     4da:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
     4de:	8f 7d       	andi	r24, 0xDF	; 223
     4e0:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <flags_0202>
     4e4:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     4e8:	8e 31       	cpi	r24, 0x1E	; 30
     4ea:	48 f0       	brcs	.+18     	; 0x4fe <__stack+0x9f>
     4ec:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     4f0:	80 fd       	sbrc	r24, 0
     4f2:	05 c0       	rjmp	.+10     	; 0x4fe <__stack+0x9f>
     4f4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     4f8:	82 60       	ori	r24, 0x02	; 2
     4fa:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
     4fe:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     502:	8c 33       	cpi	r24, 0x3C	; 60
     504:	08 f4       	brcc	.+2      	; 0x508 <__stack+0xa9>
     506:	a1 c1       	rjmp	.+834    	; 0x84a <__stack+0x3eb>
     508:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <sec_cnt>
     50c:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
     510:	8f 5f       	subi	r24, 0xFF	; 255
     512:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <min_cnt>
     516:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     51a:	82 ff       	sbrs	r24, 2
     51c:	09 c0       	rjmp	.+18     	; 0x530 <__stack+0xd1>
     51e:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
     522:	8f 30       	cpi	r24, 0x0F	; 15
     524:	28 f4       	brcc	.+10     	; 0x530 <__stack+0xd1>
     526:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
     52a:	8f 5f       	subi	r24, 0xFF	; 255
     52c:	80 93 9d 00 	sts	0x009D, r24	; 0x80009d <start_delay_15>
     530:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     534:	83 fd       	sbrc	r24, 3
     536:	e3 c0       	rjmp	.+454    	; 0x6fe <__stack+0x29f>
     538:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
     53c:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
     540:	8c 33       	cpi	r24, 0x3C	; 60
     542:	08 f0       	brcs	.+2      	; 0x546 <__stack+0xe7>
     544:	e2 c0       	rjmp	.+452    	; 0x70a <__stack+0x2ab>
     546:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
     54a:	8f 5f       	subi	r24, 0xFF	; 255
     54c:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <defrost_accum_min>
     550:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
     554:	88 23       	and	r24, r24
     556:	29 f0       	breq	.+10     	; 0x562 <__stack+0x103>
     558:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
     55c:	81 50       	subi	r24, 0x01	; 1
     55e:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <defrost_work_state>
     562:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
     566:	88 23       	and	r24, r24
     568:	09 f4       	brne	.+2      	; 0x56c <__stack+0x10d>
     56a:	de c0       	rjmp	.+444    	; 0x728 <__stack+0x2c9>
     56c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     570:	80 fd       	sbrc	r24, 0
     572:	da c0       	rjmp	.+436    	; 0x728 <__stack+0x2c9>
     574:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
     578:	81 50       	subi	r24, 0x01	; 1
     57a:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
     57e:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
     582:	88 23       	and	r24, r24
     584:	49 f0       	breq	.+18     	; 0x598 <__stack+0x139>
     586:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     58a:	80 ff       	sbrs	r24, 0
     58c:	05 c0       	rjmp	.+10     	; 0x598 <__stack+0x139>
     58e:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
     592:	81 50       	subi	r24, 0x01	; 1
     594:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
     598:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     59c:	80 fd       	sbrc	r24, 0
     59e:	d7 c0       	rjmp	.+430    	; 0x74e <__stack+0x2ef>
     5a0:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
     5a4:	88 23       	and	r24, r24
     5a6:	29 f0       	breq	.+10     	; 0x5b2 <__stack+0x153>
     5a8:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
     5ac:	81 50       	subi	r24, 0x01	; 1
     5ae:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <door_close_cnt4>
     5b2:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     5b6:	82 fd       	sbrc	r24, 2
     5b8:	16 c0       	rjmp	.+44     	; 0x5e6 <__stack+0x187>
     5ba:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     5be:	86 fd       	sbrc	r24, 6
     5c0:	12 c0       	rjmp	.+36     	; 0x5e6 <__stack+0x187>
     5c2:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
     5c6:	88 23       	and	r24, r24
     5c8:	29 f0       	breq	.+10     	; 0x5d4 <__stack+0x175>
     5ca:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
     5ce:	81 50       	subi	r24, 0x01	; 1
     5d0:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <defrost_tmr1>
     5d4:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
     5d8:	88 23       	and	r24, r24
     5da:	29 f0       	breq	.+10     	; 0x5e6 <__stack+0x187>
     5dc:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
     5e0:	81 50       	subi	r24, 0x01	; 1
     5e2:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <defrost_tmr3>
     5e6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     5ea:	80 ff       	sbrs	r24, 0
     5ec:	bb c0       	rjmp	.+374    	; 0x764 <__stack+0x305>
     5ee:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     5f2:	80 33       	cpi	r24, 0x30	; 48
     5f4:	08 f0       	brcs	.+2      	; 0x5f8 <__stack+0x199>
     5f6:	b6 c0       	rjmp	.+364    	; 0x764 <__stack+0x305>
     5f8:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     5fc:	82 fd       	sbrc	r24, 2
     5fe:	b2 c0       	rjmp	.+356    	; 0x764 <__stack+0x305>
     600:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
     604:	88 23       	and	r24, r24
     606:	29 f0       	breq	.+10     	; 0x612 <__stack+0x1b3>
     608:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
     60c:	81 50       	subi	r24, 0x01	; 1
     60e:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <defrost_tmr2>
     612:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     616:	85 ff       	sbrs	r24, 5
     618:	a7 c0       	rjmp	.+334    	; 0x768 <__stack+0x309>
     61a:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     61e:	85 38       	cpi	r24, 0x85	; 133
     620:	08 f0       	brcs	.+2      	; 0x624 <__stack+0x1c5>
     622:	a2 c0       	rjmp	.+324    	; 0x768 <__stack+0x309>
     624:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     628:	82 fd       	sbrc	r24, 2
     62a:	9e c0       	rjmp	.+316    	; 0x768 <__stack+0x309>
     62c:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
     630:	88 23       	and	r24, r24
     632:	29 f0       	breq	.+10     	; 0x63e <__stack+0x1df>
     634:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
     638:	81 50       	subi	r24, 0x01	; 1
     63a:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <defrost_tmr5>
     63e:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
     642:	88 23       	and	r24, r24
     644:	49 f0       	breq	.+18     	; 0x658 <__stack+0x1f9>
     646:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     64a:	89 70       	andi	r24, 0x09	; 9
     64c:	29 f0       	breq	.+10     	; 0x658 <__stack+0x1f9>
     64e:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
     652:	81 50       	subi	r24, 0x01	; 1
     654:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
     658:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
     65c:	88 23       	and	r24, r24
     65e:	49 f0       	breq	.+18     	; 0x672 <__stack+0x213>
     660:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     664:	89 70       	andi	r24, 0x09	; 9
     666:	29 f0       	breq	.+10     	; 0x672 <__stack+0x213>
     668:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
     66c:	81 50       	subi	r24, 0x01	; 1
     66e:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
     672:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
     676:	81 30       	cpi	r24, 0x01	; 1
     678:	09 f0       	breq	.+2      	; 0x67c <__stack+0x21d>
     67a:	78 c0       	rjmp	.+240    	; 0x76c <__stack+0x30d>
     67c:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
     680:	8a e1       	ldi	r24, 0x1A	; 26
     682:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
     686:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     68a:	82 ff       	sbrs	r24, 2
     68c:	74 c0       	rjmp	.+232    	; 0x776 <__stack+0x317>
     68e:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <alarm_blink_phase>
     692:	84 e2       	ldi	r24, 0x24	; 36
     694:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
     698:	6e c0       	rjmp	.+220    	; 0x776 <__stack+0x317>
     69a:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     69e:	81 50       	subi	r24, 0x01	; 1
     6a0:	15 ce       	rjmp	.-982    	; 0x2cc <update_timers_1sec+0x2e>
     6a2:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     6a6:	81 50       	subi	r24, 0x01	; 1
     6a8:	18 ce       	rjmp	.-976    	; 0x2da <update_timers_1sec+0x3c>
     6aa:	10 92 a6 00 	sts	0x00A6, r1	; 0x8000a6 <btn1_hold_timer>
     6ae:	34 ce       	rjmp	.-920    	; 0x318 <update_timers_1sec+0x7a>
     6b0:	10 92 a5 00 	sts	0x00A5, r1	; 0x8000a5 <btn2_hold_timer>
     6b4:	3f ce       	rjmp	.-898    	; 0x334 <update_timers_1sec+0x96>
     6b6:	89 e1       	ldi	r24, 0x19	; 25
     6b8:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
     6bc:	83 e0       	ldi	r24, 0x03	; 3
     6be:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     6c2:	84 e0       	ldi	r24, 0x04	; 4
     6c4:	92 ce       	rjmp	.-732    	; 0x3ea <update_timers_1sec+0x14c>
     6c6:	86 e0       	ldi	r24, 0x06	; 6
     6c8:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
     6cc:	cd ce       	rjmp	.-614    	; 0x468 <__stack+0x9>
     6ce:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     6d2:	8f 7b       	andi	r24, 0xBF	; 191
     6d4:	d0 ce       	rjmp	.-608    	; 0x476 <__stack+0x17>
     6d6:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     6da:	8c 33       	cpi	r24, 0x3C	; 60
     6dc:	28 f4       	brcc	.+10     	; 0x6e8 <__stack+0x289>
     6de:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     6e2:	8f 5f       	subi	r24, 0xFF	; 255
     6e4:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <door_open_timer>
     6e8:	10 92 c2 00 	sts	0x00C2, r1	; 0x8000c2 <uptime_lo>
     6ec:	10 92 c1 00 	sts	0x00C1, r1	; 0x8000c1 <uptime_hi>
     6f0:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
     6f4:	e5 ce       	rjmp	.-566    	; 0x4c0 <__stack+0x61>
     6f6:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
     6fa:	81 50       	subi	r24, 0x01	; 1
     6fc:	f1 ce       	rjmp	.-542    	; 0x4e0 <__stack+0x81>
     6fe:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <heating_time_cnt>
     702:	8f 5f       	subi	r24, 0xFF	; 255
     704:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <heating_time_cnt>
     708:	19 cf       	rjmp	.-462    	; 0x53c <__stack+0xdd>
     70a:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
     70e:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
     712:	8f 3f       	cpi	r24, 0xFF	; 255
     714:	31 f0       	breq	.+12     	; 0x722 <__stack+0x2c3>
     716:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
     71a:	8f 5f       	subi	r24, 0xFF	; 255
     71c:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     720:	17 cf       	rjmp	.-466    	; 0x550 <__stack+0xf1>
     722:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
     726:	14 cf       	rjmp	.-472    	; 0x550 <__stack+0xf1>
     728:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
     72c:	81 11       	cpse	r24, r1
     72e:	27 cf       	rjmp	.-434    	; 0x57e <__stack+0x11f>
     730:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     734:	87 ff       	sbrs	r24, 7
     736:	23 cf       	rjmp	.-442    	; 0x57e <__stack+0x11f>
     738:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     73c:	8f 77       	andi	r24, 0x7F	; 127
     73e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
     742:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     746:	80 61       	ori	r24, 0x10	; 16
     748:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     74c:	18 cf       	rjmp	.-464    	; 0x57e <__stack+0x11f>
     74e:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
     752:	88 23       	and	r24, r24
     754:	09 f4       	brne	.+2      	; 0x758 <__stack+0x2f9>
     756:	2d cf       	rjmp	.-422    	; 0x5b2 <__stack+0x153>
     758:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
     75c:	81 50       	subi	r24, 0x01	; 1
     75e:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt2>
     762:	27 cf       	rjmp	.-434    	; 0x5b2 <__stack+0x153>
     764:	8c e3       	ldi	r24, 0x3C	; 60
     766:	53 cf       	rjmp	.-346    	; 0x60e <__stack+0x1af>
     768:	85 e0       	ldi	r24, 0x05	; 5
     76a:	67 cf       	rjmp	.-306    	; 0x63a <__stack+0x1db>
     76c:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
     770:	81 30       	cpi	r24, 0x01	; 1
     772:	09 f4       	brne	.+2      	; 0x776 <__stack+0x317>
     774:	8c cf       	rjmp	.-232    	; 0x68e <__stack+0x22f>
     776:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     77a:	88 30       	cpi	r24, 0x08	; 8
     77c:	98 f1       	brcs	.+102    	; 0x7e4 <__stack+0x385>
     77e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     782:	81 fd       	sbrc	r24, 1
     784:	98 c0       	rjmp	.+304    	; 0x8b6 <__stack+0x457>
     786:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     78a:	80 fd       	sbrc	r24, 0
     78c:	94 c0       	rjmp	.+296    	; 0x8b6 <__stack+0x457>
     78e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     792:	81 fd       	sbrc	r24, 1
     794:	90 c0       	rjmp	.+288    	; 0x8b6 <__stack+0x457>
     796:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <timer_16_b>
     79a:	90 91 ce 00 	lds	r25, 0x00CE	; 0x8000ce <timer_16_b+0x1>
     79e:	01 96       	adiw	r24, 0x01	; 1
     7a0:	90 93 ce 00 	sts	0x00CE, r25	; 0x8000ce <timer_16_b+0x1>
     7a4:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <timer_16_b>
     7a8:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
     7ac:	88 23       	and	r24, r24
     7ae:	49 f0       	breq	.+18     	; 0x7c2 <__stack+0x363>
     7b0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     7b4:	81 ff       	sbrs	r24, 1
     7b6:	05 c0       	rjmp	.+10     	; 0x7c2 <__stack+0x363>
     7b8:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
     7bc:	81 50       	subi	r24, 0x01	; 1
     7be:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
     7c2:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
     7c6:	87 ff       	sbrs	r24, 7
     7c8:	0d c0       	rjmp	.+26     	; 0x7e4 <__stack+0x385>
     7ca:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     7ce:	81 fd       	sbrc	r24, 1
     7d0:	77 c0       	rjmp	.+238    	; 0x8c0 <__stack+0x461>
     7d2:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <timer_16_comp>
     7d6:	90 91 c4 00 	lds	r25, 0x00C4	; 0x8000c4 <timer_16_comp+0x1>
     7da:	01 96       	adiw	r24, 0x01	; 1
     7dc:	90 93 c4 00 	sts	0x00C4, r25	; 0x8000c4 <timer_16_comp+0x1>
     7e0:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <timer_16_comp>
     7e4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     7e8:	85 ff       	sbrs	r24, 5
     7ea:	09 c0       	rjmp	.+18     	; 0x7fe <__stack+0x39f>
     7ec:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
     7f0:	8f 3f       	cpi	r24, 0xFF	; 255
     7f2:	29 f0       	breq	.+10     	; 0x7fe <__stack+0x39f>
     7f4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
     7f8:	8f 5f       	subi	r24, 0xFF	; 255
     7fa:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <comp_off_timer>
     7fe:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
     802:	88 23       	and	r24, r24
     804:	29 f0       	breq	.+10     	; 0x810 <__stack+0x3b1>
     806:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
     80a:	81 50       	subi	r24, 0x01	; 1
     80c:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <defrost_delay_cnt>
     810:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
     814:	88 23       	and	r24, r24
     816:	29 f0       	breq	.+10     	; 0x822 <__stack+0x3c3>
     818:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
     81c:	81 50       	subi	r24, 0x01	; 1
     81e:	80 93 df 00 	sts	0x00DF, r24	; 0x8000df <high_temp_mute>
     822:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     826:	8f 36       	cpi	r24, 0x6F	; 111
     828:	08 f0       	brcs	.+2      	; 0x82c <__stack+0x3cd>
     82a:	4f c0       	rjmp	.+158    	; 0x8ca <__stack+0x46b>
     82c:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <temp_alarm_delay>
     830:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     834:	80 ff       	sbrs	r24, 0
     836:	09 c0       	rjmp	.+18     	; 0x84a <__stack+0x3eb>
     838:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
     83c:	81 11       	cpse	r24, r1
     83e:	50 c0       	rjmp	.+160    	; 0x8e0 <__stack+0x481>
     840:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     844:	88 60       	ori	r24, 0x08	; 8
     846:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
     84a:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
     84e:	8c 33       	cpi	r24, 0x3C	; 60
     850:	88 f1       	brcs	.+98     	; 0x8b4 <__stack+0x455>
     852:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <min_cnt>
     856:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     85a:	80 68       	ori	r24, 0x80	; 128
     85c:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     860:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
     864:	8f 3f       	cpi	r24, 0xFF	; 255
     866:	41 f0       	breq	.+16     	; 0x878 <__stack+0x419>
     868:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     86c:	82 fd       	sbrc	r24, 2
     86e:	04 c0       	rjmp	.+8      	; 0x878 <__stack+0x419>
     870:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     874:	81 72       	andi	r24, 0x21	; 33
     876:	d1 f1       	breq	.+116    	; 0x8ec <__stack+0x48d>
     878:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     87c:	82 ff       	sbrs	r24, 2
     87e:	08 c0       	rjmp	.+16     	; 0x890 <__stack+0x431>
     880:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
     884:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
     888:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
     88c:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
     890:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     894:	8f 3f       	cpi	r24, 0xFF	; 255
     896:	29 f0       	breq	.+10     	; 0x8a2 <__stack+0x443>
     898:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     89c:	8f 5f       	subi	r24, 0xFF	; 255
     89e:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <work_minutes>
     8a2:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
     8a6:	8f 3f       	cpi	r24, 0xFF	; 255
     8a8:	29 f0       	breq	.+10     	; 0x8b4 <__stack+0x455>
     8aa:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
     8ae:	8f 5f       	subi	r24, 0xFF	; 255
     8b0:	80 93 e0 00 	sts	0x00E0, r24	; 0x8000e0 <high_temp_cnt>
     8b4:	08 95       	ret
     8b6:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
     8ba:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
     8be:	74 cf       	rjmp	.-280    	; 0x7a8 <__stack+0x349>
     8c0:	10 92 c4 00 	sts	0x00C4, r1	; 0x8000c4 <timer_16_comp+0x1>
     8c4:	10 92 c3 00 	sts	0x00C3, r1	; 0x8000c3 <timer_16_comp>
     8c8:	8d cf       	rjmp	.-230    	; 0x7e4 <__stack+0x385>
     8ca:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
     8ce:	8f 3f       	cpi	r24, 0xFF	; 255
     8d0:	09 f4       	brne	.+2      	; 0x8d4 <__stack+0x475>
     8d2:	ae cf       	rjmp	.-164    	; 0x830 <__stack+0x3d1>
     8d4:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
     8d8:	8f 5f       	subi	r24, 0xFF	; 255
     8da:	80 93 de 00 	sts	0x00DE, r24	; 0x8000de <temp_alarm_delay>
     8de:	a8 cf       	rjmp	.-176    	; 0x830 <__stack+0x3d1>
     8e0:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
     8e4:	81 50       	subi	r24, 0x01	; 1
     8e6:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
     8ea:	af cf       	rjmp	.-162    	; 0x84a <__stack+0x3eb>
     8ec:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
     8f0:	8f 5f       	subi	r24, 0xFF	; 255
     8f2:	cc cf       	rjmp	.-104    	; 0x88c <__stack+0x42d>

000008f4 <check_door_switches>:
     8f4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     8f8:	82 33       	cpi	r24, 0x32	; 50
     8fa:	30 f5       	brcc	.+76     	; 0x948 <check_door_switches+0x54>
     8fc:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     900:	88 60       	ori	r24, 0x08	; 8
     902:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     906:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     90a:	82 33       	cpi	r24, 0x32	; 50
     90c:	08 f5       	brcc	.+66     	; 0x950 <check_door_switches+0x5c>
     90e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     912:	80 61       	ori	r24, 0x10	; 16
     914:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     918:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     91c:	88 71       	andi	r24, 0x18	; 24
     91e:	e1 f4       	brne	.+56     	; 0x958 <check_door_switches+0x64>
     920:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     924:	8d 7f       	andi	r24, 0xFD	; 253
     926:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     92a:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     92e:	10 92 d7 00 	sts	0x00D7, r1	; 0x8000d7 <door_closed_flag>
     932:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     936:	8f 7b       	andi	r24, 0xBF	; 191
     938:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     93c:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     940:	8f 7b       	andi	r24, 0xBF	; 191
     942:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     946:	08 95       	ret
     948:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     94c:	87 7f       	andi	r24, 0xF7	; 247
     94e:	d9 cf       	rjmp	.-78     	; 0x902 <check_door_switches+0xe>
     950:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     954:	8f 7e       	andi	r24, 0xEF	; 239
     956:	de cf       	rjmp	.-68     	; 0x914 <check_door_switches+0x20>
     958:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
     95c:	82 60       	ori	r24, 0x02	; 2
     95e:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
     962:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     966:	88 30       	cpi	r24, 0x08	; 8
     968:	28 f0       	brcs	.+10     	; 0x974 <check_door_switches+0x80>
     96a:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     96e:	81 60       	ori	r24, 0x01	; 1
     970:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     974:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     978:	8c 33       	cpi	r24, 0x3C	; 60
     97a:	80 f0       	brcs	.+32     	; 0x99c <check_door_switches+0xa8>
     97c:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     980:	86 fd       	sbrc	r24, 6
     982:	0c c0       	rjmp	.+24     	; 0x99c <check_door_switches+0xa8>
     984:	4c e3       	ldi	r20, 0x3C	; 60
     986:	62 e3       	ldi	r22, 0x32	; 50
     988:	82 e3       	ldi	r24, 0x32	; 50
     98a:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     98e:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     992:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     996:	80 64       	ori	r24, 0x40	; 64
     998:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     99c:	08 95       	ret

0000099e <__vector_4>:
     99e:	1f 92       	push	r1
     9a0:	0f 92       	push	r0
     9a2:	0f b6       	in	r0, 0x3f	; 63
     9a4:	0f 92       	push	r0
     9a6:	11 24       	eor	r1, r1
     9a8:	2f 93       	push	r18
     9aa:	3f 93       	push	r19
     9ac:	4f 93       	push	r20
     9ae:	5f 93       	push	r21
     9b0:	6f 93       	push	r22
     9b2:	7f 93       	push	r23
     9b4:	8f 93       	push	r24
     9b6:	9f 93       	push	r25
     9b8:	af 93       	push	r26
     9ba:	bf 93       	push	r27
     9bc:	ef 93       	push	r30
     9be:	ff 93       	push	r31
     9c0:	84 b5       	in	r24, 0x24	; 36
     9c2:	81 54       	subi	r24, 0x41	; 65
     9c4:	84 bd       	out	0x24, r24	; 36
     9c6:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
     9ca:	8f 5f       	subi	r24, 0xFF	; 255
     9cc:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <wdt_clear_flag>
     9d0:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
     9d4:	88 23       	and	r24, r24
     9d6:	19 f0       	breq	.+6      	; 0x9de <__vector_4+0x40>
     9d8:	a8 95       	wdr
     9da:	10 92 10 01 	sts	0x0110, r1	; 0x800110 <wdt_timeout_cnt>
     9de:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     9e2:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     9e6:	89 2b       	or	r24, r25
     9e8:	49 f0       	breq	.+18     	; 0x9fc <__vector_4+0x5e>
     9ea:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     9ee:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     9f2:	01 97       	sbiw	r24, 0x01	; 1
     9f4:	90 93 d2 00 	sts	0x00D2, r25	; 0x8000d2 <delay_cnt16+0x1>
     9f8:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <delay_cnt16>
     9fc:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
     a00:	81 60       	ori	r24, 0x01	; 1
     a02:	80 93 9a 00 	sts	0x009A, r24	; 0x80009a <periodic_flags>
     a06:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <btn_sm_state>
     a0a:	8f 3e       	cpi	r24, 0xEF	; 239
     a0c:	09 f4       	brne	.+2      	; 0xa10 <__vector_4+0x72>
     a0e:	2a c1       	rjmp	.+596    	; 0xc64 <__vector_4+0x2c6>
     a10:	80 f4       	brcc	.+32     	; 0xa32 <__vector_4+0x94>
     a12:	8f 3b       	cpi	r24, 0xBF	; 191
     a14:	59 f1       	breq	.+86     	; 0xa6c <__vector_4+0xce>
     a16:	8f 3d       	cpi	r24, 0xDF	; 223
     a18:	09 f4       	brne	.+2      	; 0xa1c <__vector_4+0x7e>
     a1a:	1b c1       	rjmp	.+566    	; 0xc52 <__vector_4+0x2b4>
     a1c:	8f 37       	cpi	r24, 0x7F	; 127
     a1e:	81 f4       	brne	.+32     	; 0xa40 <__vector_4+0xa2>
     a20:	87 e0       	ldi	r24, 0x07	; 7
     a22:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a26:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <btn_scan_hi>
     a2a:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     a2e:	8f eb       	ldi	r24, 0xBF	; 191
     a30:	25 c0       	rjmp	.+74     	; 0xa7c <__vector_4+0xde>
     a32:	8b 3f       	cpi	r24, 0xFB	; 251
     a34:	09 f4       	brne	.+2      	; 0xa38 <__vector_4+0x9a>
     a36:	28 c1       	rjmp	.+592    	; 0xc88 <__vector_4+0x2ea>
     a38:	58 f4       	brcc	.+22     	; 0xa50 <__vector_4+0xb2>
     a3a:	87 3f       	cpi	r24, 0xF7	; 247
     a3c:	09 f4       	brne	.+2      	; 0xa40 <__vector_4+0xa2>
     a3e:	1b c1       	rjmp	.+566    	; 0xc76 <__vector_4+0x2d8>
     a40:	8f eb       	ldi	r24, 0xBF	; 191
     a42:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     a46:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     a4a:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     a4e:	18 c0       	rjmp	.+48     	; 0xa80 <__vector_4+0xe2>
     a50:	8d 3f       	cpi	r24, 0xFD	; 253
     a52:	09 f4       	brne	.+2      	; 0xa56 <__vector_4+0xb8>
     a54:	22 c1       	rjmp	.+580    	; 0xc9a <__vector_4+0x2fc>
     a56:	8e 3f       	cpi	r24, 0xFE	; 254
     a58:	99 f7       	brne	.-26     	; 0xa40 <__vector_4+0xa2>
     a5a:	86 e0       	ldi	r24, 0x06	; 6
     a5c:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a60:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <btn_scan_lo>
     a64:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     a68:	8f e7       	ldi	r24, 0x7F	; 127
     a6a:	08 c0       	rjmp	.+16     	; 0xa7c <__vector_4+0xde>
     a6c:	80 e0       	ldi	r24, 0x00	; 0
     a6e:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a72:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     a76:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     a7a:	8f ed       	ldi	r24, 0xDF	; 223
     a7c:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     a80:	20 91 b0 00 	lds	r18, 0x00B0	; 0x8000b0 <btn_sm_state>
     a84:	40 91 af 00 	lds	r20, 0x00AF	; 0x8000af <btn_adc_mux>
     a88:	ae 98       	cbi	0x15, 6	; 21
     a8a:	90 e0       	ldi	r25, 0x00	; 0
     a8c:	80 e0       	ldi	r24, 0x00	; 0
     a8e:	50 e0       	ldi	r21, 0x00	; 0
     a90:	ba 01       	movw	r22, r20
     a92:	08 2e       	mov	r0, r24
     a94:	02 c0       	rjmp	.+4      	; 0xa9a <__vector_4+0xfc>
     a96:	75 95       	asr	r23
     a98:	67 95       	ror	r22
     a9a:	0a 94       	dec	r0
     a9c:	e2 f7       	brpl	.-8      	; 0xa96 <__vector_4+0xf8>
     a9e:	60 ff       	sbrs	r22, 0
     aa0:	05 c1       	rjmp	.+522    	; 0xcac <__vector_4+0x30e>
     aa2:	a9 9a       	sbi	0x15, 1	; 21
     aa4:	a8 9a       	sbi	0x15, 0	; 21
     aa6:	a8 98       	cbi	0x15, 0	; 21
     aa8:	01 96       	adiw	r24, 0x01	; 1
     aaa:	88 30       	cpi	r24, 0x08	; 8
     aac:	91 05       	cpc	r25, r1
     aae:	81 f7       	brne	.-32     	; 0xa90 <__vector_4+0xf2>
     ab0:	90 e0       	ldi	r25, 0x00	; 0
     ab2:	80 e0       	ldi	r24, 0x00	; 0
     ab4:	30 e0       	ldi	r19, 0x00	; 0
     ab6:	a9 01       	movw	r20, r18
     ab8:	08 2e       	mov	r0, r24
     aba:	02 c0       	rjmp	.+4      	; 0xac0 <__vector_4+0x122>
     abc:	55 95       	asr	r21
     abe:	47 95       	ror	r20
     ac0:	0a 94       	dec	r0
     ac2:	e2 f7       	brpl	.-8      	; 0xabc <__vector_4+0x11e>
     ac4:	40 ff       	sbrs	r20, 0
     ac6:	f4 c0       	rjmp	.+488    	; 0xcb0 <__vector_4+0x312>
     ac8:	a9 9a       	sbi	0x15, 1	; 21
     aca:	a8 9a       	sbi	0x15, 0	; 21
     acc:	a8 98       	cbi	0x15, 0	; 21
     ace:	01 96       	adiw	r24, 0x01	; 1
     ad0:	88 30       	cpi	r24, 0x08	; 8
     ad2:	91 05       	cpc	r25, r1
     ad4:	81 f7       	brne	.-32     	; 0xab6 <__vector_4+0x118>
     ad6:	ae 9a       	sbi	0x15, 6	; 21
     ad8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     adc:	80 ff       	sbrs	r24, 0
     ade:	ea c0       	rjmp	.+468    	; 0xcb4 <__vector_4+0x316>
     ae0:	95 98       	cbi	0x12, 5	; 18
     ae2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     ae6:	83 ff       	sbrs	r24, 3
     ae8:	e7 c0       	rjmp	.+462    	; 0xcb8 <__vector_4+0x31a>
     aea:	96 98       	cbi	0x12, 6	; 18
     aec:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     af0:	84 ff       	sbrs	r24, 4
     af2:	e4 c0       	rjmp	.+456    	; 0xcbc <__vector_4+0x31e>
     af4:	c2 98       	cbi	0x18, 2	; 24
     af6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     afa:	81 ff       	sbrs	r24, 1
     afc:	e1 c0       	rjmp	.+450    	; 0xcc0 <__vector_4+0x322>
     afe:	c4 98       	cbi	0x18, 4	; 24
     b00:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b04:	82 ff       	sbrs	r24, 2
     b06:	de c0       	rjmp	.+444    	; 0xcc4 <__vector_4+0x326>
     b08:	c1 98       	cbi	0x18, 1	; 24
     b0a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     b0e:	85 ff       	sbrs	r24, 5
     b10:	db c0       	rjmp	.+438    	; 0xcc8 <__vector_4+0x32a>
     b12:	c0 98       	cbi	0x18, 0	; 24
     b14:	36 99       	sbic	0x06, 6	; 6
     b16:	39 c0       	rjmp	.+114    	; 0xb8a <__vector_4+0x1ec>
     b18:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     b1c:	84 30       	cpi	r24, 0x04	; 4
     b1e:	08 f0       	brcs	.+2      	; 0xb22 <__vector_4+0x184>
     b20:	d5 c0       	rjmp	.+426    	; 0xccc <__vector_4+0x32e>
     b22:	85 b1       	in	r24, 0x05	; 5
     b24:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <adc_ch_prev>
     b28:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     b2c:	86 fd       	sbrc	r24, 6
     b2e:	2d c0       	rjmp	.+90     	; 0xb8a <__vector_4+0x1ec>
     b30:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <adc_ch_prev>
     b34:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     b38:	f0 e0       	ldi	r31, 0x00	; 0
     b3a:	ee 0f       	add	r30, r30
     b3c:	ff 1f       	adc	r31, r31
     b3e:	e3 51       	subi	r30, 0x13	; 19
     b40:	ff 4f       	sbci	r31, 0xFF	; 255
     b42:	20 81       	ld	r18, Z
     b44:	31 81       	ldd	r19, Z+1	; 0x01
     b46:	82 0f       	add	r24, r18
     b48:	93 2f       	mov	r25, r19
     b4a:	91 1d       	adc	r25, r1
     b4c:	91 83       	std	Z+1, r25	; 0x01
     b4e:	80 83       	st	Z, r24
     b50:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     b54:	8f 5f       	subi	r24, 0xFF	; 255
     b56:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <adc_ch_idx>
     b5a:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     b5e:	84 30       	cpi	r24, 0x04	; 4
     b60:	60 f0       	brcs	.+24     	; 0xb7a <__vector_4+0x1dc>
     b62:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <adc_ch_idx>
     b66:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
     b6a:	8f 5f       	subi	r24, 0xFF	; 255
     b6c:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <adc_scan_state>
     b70:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     b74:	80 64       	ori	r24, 0x40	; 64
     b76:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     b7a:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     b7e:	f0 e0       	ldi	r31, 0x00	; 0
     b80:	e0 5a       	subi	r30, 0xA0	; 160
     b82:	ff 4f       	sbci	r31, 0xFF	; 255
     b84:	80 81       	ld	r24, Z
     b86:	87 b9       	out	0x07, r24	; 7
     b88:	36 9a       	sbi	0x06, 6	; 6
     b8a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     b8e:	81 ff       	sbrs	r24, 1
     b90:	0b c0       	rjmp	.+22     	; 0xba8 <__vector_4+0x20a>
     b92:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     b96:	81 11       	cpse	r24, r1
     b98:	9c c0       	rjmp	.+312    	; 0xcd2 <__vector_4+0x334>
     b9a:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     b9e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     ba2:	8d 7f       	andi	r24, 0xFD	; 253
     ba4:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     ba8:	80 91 99 00 	lds	r24, 0x0099	; 0x800099 <scan_enable_flag>
     bac:	80 fd       	sbrc	r24, 0
     bae:	9a c0       	rjmp	.+308    	; 0xce4 <__vector_4+0x346>
     bb0:	84 99       	sbic	0x10, 4	; 16
     bb2:	95 c0       	rjmp	.+298    	; 0xcde <__vector_4+0x340>
     bb4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     bb8:	8f 3f       	cpi	r24, 0xFF	; 255
     bba:	29 f0       	breq	.+10     	; 0xbc6 <__vector_4+0x228>
     bbc:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     bc0:	8f 5f       	subi	r24, 0xFF	; 255
     bc2:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <door1_debounce>
     bc6:	83 99       	sbic	0x10, 3	; 16
     bc8:	8f c0       	rjmp	.+286    	; 0xce8 <__vector_4+0x34a>
     bca:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     bce:	8f 3f       	cpi	r24, 0xFF	; 255
     bd0:	29 f0       	breq	.+10     	; 0xbdc <__vector_4+0x23e>
     bd2:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     bd6:	8f 5f       	subi	r24, 0xFF	; 255
     bd8:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <door2_debounce>
     bdc:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <tick_10>
     be0:	8f 5f       	subi	r24, 0xFF	; 255
     be2:	80 93 e4 00 	sts	0x00E4, r24	; 0x8000e4 <tick_10>
     be6:	8a 30       	cpi	r24, 0x0A	; 10
     be8:	18 f1       	brcs	.+70     	; 0xc30 <__vector_4+0x292>
     bea:	10 92 e4 00 	sts	0x00E4, r1	; 0x8000e4 <tick_10>
     bee:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     bf2:	88 23       	and	r24, r24
     bf4:	29 f0       	breq	.+10     	; 0xc00 <__vector_4+0x262>
     bf6:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     bfa:	81 50       	subi	r24, 0x01	; 1
     bfc:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     c00:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     c04:	88 23       	and	r24, r24
     c06:	29 f0       	breq	.+10     	; 0xc12 <__vector_4+0x274>
     c08:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     c0c:	81 50       	subi	r24, 0x01	; 1
     c0e:	80 93 95 00 	sts	0x0095, r24	; 0x800095 <beep_off_cnt>
     c12:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     c16:	8f 5f       	subi	r24, 0xFF	; 255
     c18:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <tick_100>
     c1c:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     c20:	82 33       	cpi	r24, 0x32	; 50
     c22:	09 f0       	breq	.+2      	; 0xc26 <__vector_4+0x288>
     c24:	64 c0       	rjmp	.+200    	; 0xcee <__vector_4+0x350>
     c26:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     c2a:	82 60       	ori	r24, 0x02	; 2
     c2c:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     c30:	ff 91       	pop	r31
     c32:	ef 91       	pop	r30
     c34:	bf 91       	pop	r27
     c36:	af 91       	pop	r26
     c38:	9f 91       	pop	r25
     c3a:	8f 91       	pop	r24
     c3c:	7f 91       	pop	r23
     c3e:	6f 91       	pop	r22
     c40:	5f 91       	pop	r21
     c42:	4f 91       	pop	r20
     c44:	3f 91       	pop	r19
     c46:	2f 91       	pop	r18
     c48:	0f 90       	pop	r0
     c4a:	0f be       	out	0x3f, r0	; 63
     c4c:	0f 90       	pop	r0
     c4e:	1f 90       	pop	r1
     c50:	18 95       	reti
     c52:	81 e0       	ldi	r24, 0x01	; 1
     c54:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c58:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <btn_state+0x1>
     c5c:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     c60:	8f ee       	ldi	r24, 0xEF	; 239
     c62:	0c cf       	rjmp	.-488    	; 0xa7c <__vector_4+0xde>
     c64:	82 e0       	ldi	r24, 0x02	; 2
     c66:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c6a:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
     c6e:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     c72:	87 ef       	ldi	r24, 0xF7	; 247
     c74:	03 cf       	rjmp	.-506    	; 0xa7c <__vector_4+0xde>
     c76:	83 e0       	ldi	r24, 0x03	; 3
     c78:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c7c:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <btn_state+0x3>
     c80:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     c84:	8b ef       	ldi	r24, 0xFB	; 251
     c86:	fa ce       	rjmp	.-524    	; 0xa7c <__vector_4+0xde>
     c88:	84 e0       	ldi	r24, 0x04	; 4
     c8a:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c8e:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <btn_state+0x4>
     c92:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     c96:	8d ef       	ldi	r24, 0xFD	; 253
     c98:	f1 ce       	rjmp	.-542    	; 0xa7c <__vector_4+0xde>
     c9a:	85 e0       	ldi	r24, 0x05	; 5
     c9c:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     ca0:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <btn_state+0x5>
     ca4:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     ca8:	8e ef       	ldi	r24, 0xFE	; 254
     caa:	e8 ce       	rjmp	.-560    	; 0xa7c <__vector_4+0xde>
     cac:	a9 98       	cbi	0x15, 1	; 21
     cae:	fa ce       	rjmp	.-524    	; 0xaa4 <__vector_4+0x106>
     cb0:	a9 98       	cbi	0x15, 1	; 21
     cb2:	0b cf       	rjmp	.-490    	; 0xaca <__vector_4+0x12c>
     cb4:	95 9a       	sbi	0x12, 5	; 18
     cb6:	15 cf       	rjmp	.-470    	; 0xae2 <__vector_4+0x144>
     cb8:	96 9a       	sbi	0x12, 6	; 18
     cba:	18 cf       	rjmp	.-464    	; 0xaec <__vector_4+0x14e>
     cbc:	c2 9a       	sbi	0x18, 2	; 24
     cbe:	1b cf       	rjmp	.-458    	; 0xaf6 <__vector_4+0x158>
     cc0:	c4 9a       	sbi	0x18, 4	; 24
     cc2:	1e cf       	rjmp	.-452    	; 0xb00 <__vector_4+0x162>
     cc4:	c1 9a       	sbi	0x18, 1	; 24
     cc6:	21 cf       	rjmp	.-446    	; 0xb0a <__vector_4+0x16c>
     cc8:	c0 9a       	sbi	0x18, 0	; 24
     cca:	24 cf       	rjmp	.-440    	; 0xb14 <__vector_4+0x176>
     ccc:	85 b1       	in	r24, 0x05	; 5
     cce:	80 95       	com	r24
     cd0:	29 cf       	rjmp	.-430    	; 0xb24 <__vector_4+0x186>
     cd2:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     cd6:	81 50       	subi	r24, 0x01	; 1
     cd8:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     cdc:	65 cf       	rjmp	.-310    	; 0xba8 <__vector_4+0x20a>
     cde:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     ce2:	71 cf       	rjmp	.-286    	; 0xbc6 <__vector_4+0x228>
     ce4:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     ce8:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <door2_debounce>
     cec:	77 cf       	rjmp	.-274    	; 0xbdc <__vector_4+0x23e>
     cee:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     cf2:	84 36       	cpi	r24, 0x64	; 100
     cf4:	08 f4       	brcc	.+2      	; 0xcf8 <__vector_4+0x35a>
     cf6:	9c cf       	rjmp	.-200    	; 0xc30 <__vector_4+0x292>
     cf8:	10 92 e3 00 	sts	0x00E3, r1	; 0x8000e3 <tick_100>
     cfc:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     d00:	81 60       	ori	r24, 0x01	; 1
     d02:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     d06:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     d0a:	8d 7f       	andi	r24, 0xFD	; 253
     d0c:	8f cf       	rjmp	.-226    	; 0xc2c <__vector_4+0x28e>

00000d0e <__vector_11>:
     d0e:	1f 92       	push	r1
     d10:	0f 92       	push	r0
     d12:	0f b6       	in	r0, 0x3f	; 63
     d14:	0f 92       	push	r0
     d16:	11 24       	eor	r1, r1
     d18:	2f 93       	push	r18
     d1a:	3f 93       	push	r19
     d1c:	8f 93       	push	r24
     d1e:	9f 93       	push	r25
     d20:	ef 93       	push	r30
     d22:	ff 93       	push	r31
     d24:	9c b1       	in	r25, 0x0c	; 12
     d26:	90 93 91 00 	sts	0x0091, r25	; 0x800091 <uart_rx_byte>
     d2a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     d2e:	80 fd       	sbrc	r24, 0
     d30:	4e c0       	rjmp	.+156    	; 0xdce <__vector_11+0xc0>
     d32:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     d36:	81 fd       	sbrc	r24, 1
     d38:	08 c0       	rjmp	.+16     	; 0xd4a <__vector_11+0x3c>
     d3a:	80 ef       	ldi	r24, 0xF0	; 240
     d3c:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     d40:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     d44:	82 60       	ori	r24, 0x02	; 2
     d46:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     d4a:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
     d4e:	80 31       	cpi	r24, 0x10	; 16
     d50:	30 f4       	brcc	.+12     	; 0xd5e <__vector_11+0x50>
     d52:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
     d56:	f0 e0       	ldi	r31, 0x00	; 0
     d58:	e8 58       	subi	r30, 0x88	; 136
     d5a:	ff 4f       	sbci	r31, 0xFF	; 255
     d5c:	90 83       	st	Z, r25
     d5e:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     d62:	8f 5f       	subi	r24, 0xFF	; 255
     d64:	80 93 8c 00 	sts	0x008C, r24	; 0x80008c <proto_cnt_c>
     d68:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     d6c:	85 30       	cpi	r24, 0x05	; 5
     d6e:	48 f0       	brcs	.+18     	; 0xd82 <__vector_11+0x74>
     d70:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     d74:	83 ff       	sbrs	r24, 3
     d76:	36 c0       	rjmp	.+108    	; 0xde4 <__vector_11+0xd6>
     d78:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     d7c:	87 7f       	andi	r24, 0xF7	; 247
     d7e:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     d82:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_cnt_a>
     d86:	30 91 8d 00 	lds	r19, 0x008D	; 0x80008d <proto_cnt_b>
     d8a:	20 91 8c 00 	lds	r18, 0x008C	; 0x80008c <proto_cnt_c>
     d8e:	90 91 8b 00 	lds	r25, 0x008B	; 0x80008b <proto_cnt_d>
     d92:	83 0f       	add	r24, r19
     d94:	82 0f       	add	r24, r18
     d96:	89 0f       	add	r24, r25
     d98:	8f 3f       	cpi	r24, 0xFF	; 255
     d9a:	91 f4       	brne	.+36     	; 0xdc0 <__vector_11+0xb2>
     d9c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     da0:	8d 7c       	andi	r24, 0xCD	; 205
     da2:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     da6:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     daa:	81 60       	ori	r24, 0x01	; 1
     dac:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     db0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     db4:	83 fd       	sbrc	r24, 3
     db6:	09 c0       	rjmp	.+18     	; 0xdca <__vector_11+0xbc>
     db8:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
     dbc:	87 ff       	sbrs	r24, 7
     dbe:	05 c0       	rjmp	.+10     	; 0xdca <__vector_11+0xbc>
     dc0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     dc4:	8e 7f       	andi	r24, 0xFE	; 254
     dc6:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     dca:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     dce:	ff 91       	pop	r31
     dd0:	ef 91       	pop	r30
     dd2:	9f 91       	pop	r25
     dd4:	8f 91       	pop	r24
     dd6:	3f 91       	pop	r19
     dd8:	2f 91       	pop	r18
     dda:	0f 90       	pop	r0
     ddc:	0f be       	out	0x3f, r0	; 63
     dde:	0f 90       	pop	r0
     de0:	1f 90       	pop	r1
     de2:	18 95       	reti
     de4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     de8:	88 60       	ori	r24, 0x08	; 8
     dea:	c9 cf       	rjmp	.-110    	; 0xd7e <__vector_11+0x70>

00000dec <__vector_12>:
     dec:	1f 92       	push	r1
     dee:	0f 92       	push	r0
     df0:	0f b6       	in	r0, 0x3f	; 63
     df2:	0f 92       	push	r0
     df4:	11 24       	eor	r1, r1
     df6:	8f 93       	push	r24
     df8:	9f 93       	push	r25
     dfa:	ef 93       	push	r30
     dfc:	ff 93       	push	r31
     dfe:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     e02:	86 ff       	sbrs	r24, 6
     e04:	11 c0       	rjmp	.+34     	; 0xe28 <__vector_12+0x3c>
     e06:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
     e0a:	8c b9       	out	0x0c, r24	; 12
     e0c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     e10:	8f 7b       	andi	r24, 0xBF	; 191
     e12:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     e16:	ff 91       	pop	r31
     e18:	ef 91       	pop	r30
     e1a:	9f 91       	pop	r25
     e1c:	8f 91       	pop	r24
     e1e:	0f 90       	pop	r0
     e20:	0f be       	out	0x3f, r0	; 63
     e22:	0f 90       	pop	r0
     e24:	1f 90       	pop	r1
     e26:	18 95       	reti
     e28:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     e2c:	82 ff       	sbrs	r24, 2
     e2e:	0a c0       	rjmp	.+20     	; 0xe44 <__vector_12+0x58>
     e30:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     e34:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
     e38:	8c b9       	out	0x0c, r24	; 12
     e3a:	55 98       	cbi	0x0a, 5	; 10
     e3c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     e40:	8b 7f       	andi	r24, 0xFB	; 251
     e42:	e7 cf       	rjmp	.-50     	; 0xe12 <__vector_12+0x26>
     e44:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     e48:	88 30       	cpi	r24, 0x08	; 8
     e4a:	10 f0       	brcs	.+4      	; 0xe50 <__vector_12+0x64>
     e4c:	55 98       	cbi	0x0a, 5	; 10
     e4e:	e3 cf       	rjmp	.-58     	; 0xe16 <__vector_12+0x2a>
     e50:	e0 91 8a 00 	lds	r30, 0x008A	; 0x80008a <spi_byte_cnt>
     e54:	f0 e0       	ldi	r31, 0x00	; 0
     e56:	e0 59       	subi	r30, 0x90	; 144
     e58:	ff 4f       	sbci	r31, 0xFF	; 255
     e5a:	90 81       	ld	r25, Z
     e5c:	90 93 90 00 	sts	0x0090, r25	; 0x800090 <proto_rx_byte>
     e60:	9c b9       	out	0x0c, r25	; 12
     e62:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     e66:	8f 5f       	subi	r24, 0xFF	; 255
     e68:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
     e6c:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     e70:	89 1b       	sub	r24, r25
     e72:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
     e76:	cf cf       	rjmp	.-98     	; 0xe16 <__vector_12+0x2a>

00000e78 <main>:
     e78:	e0 ef       	ldi	r30, 0xF0	; 240
     e7a:	ff e3       	ldi	r31, 0x3F	; 63
     e7c:	e4 91       	lpm	r30, Z
     e7e:	e1 bf       	out	0x31, r30	; 49
     e80:	80 e5       	ldi	r24, 0x50	; 80
     e82:	9f ef       	ldi	r25, 0xFF	; 255
     e84:	01 97       	sbiw	r24, 0x01	; 1
     e86:	09 f0       	breq	.+2      	; 0xe8a <main+0x12>
     e88:	29 c1       	rjmp	.+594    	; 0x10dc <main+0x264>
     e8a:	8f e0       	ldi	r24, 0x0F	; 15
     e8c:	81 bd       	out	0x21, r24	; 33
     e8e:	84 e0       	ldi	r24, 0x04	; 4
     e90:	85 bd       	out	0x25, r24	; 37
     e92:	8f eb       	ldi	r24, 0xBF	; 191
     e94:	84 bd       	out	0x24, r24	; 36
     e96:	89 b7       	in	r24, 0x39	; 57
     e98:	80 64       	ori	r24, 0x40	; 64
     e9a:	89 bf       	out	0x39, r24	; 57
     e9c:	81 e6       	ldi	r24, 0x61	; 97
     e9e:	87 b9       	out	0x07, r24	; 7
     ea0:	86 e8       	ldi	r24, 0x86	; 134
     ea2:	86 b9       	out	0x06, r24	; 6
     ea4:	1a ba       	out	0x1a, r1	; 26
     ea6:	1b ba       	out	0x1b, r1	; 27
     ea8:	9f e3       	ldi	r25, 0x3F	; 63
     eaa:	97 bb       	out	0x17, r25	; 23
     eac:	97 ef       	ldi	r25, 0xF7	; 247
     eae:	98 bb       	out	0x18, r25	; 24
     eb0:	c3 9a       	sbi	0x18, 3	; 24
     eb2:	c1 9a       	sbi	0x18, 1	; 24
     eb4:	93 ec       	ldi	r25, 0xC3	; 195
     eb6:	94 bb       	out	0x14, r25	; 20
     eb8:	9c eb       	ldi	r25, 0xBC	; 188
     eba:	95 bb       	out	0x15, r25	; 21
     ebc:	af 98       	cbi	0x15, 7	; 21
     ebe:	92 e6       	ldi	r25, 0x62	; 98
     ec0:	91 bb       	out	0x11, r25	; 17
     ec2:	93 e6       	ldi	r25, 0x63	; 99
     ec4:	92 bb       	out	0x12, r25	; 18
     ec6:	93 e3       	ldi	r25, 0x33	; 51
     ec8:	99 b9       	out	0x09, r25	; 9
     eca:	92 e0       	ldi	r25, 0x02	; 2
     ecc:	9b b9       	out	0x0b, r25	; 11
     ece:	98 e9       	ldi	r25, 0x98	; 152
     ed0:	9a b9       	out	0x0a, r25	; 10
     ed2:	80 bd       	out	0x20, r24	; 32
     ed4:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <reset_state_flag>
     ed8:	10 92 26 01 	sts	0x0126, r1	; 0x800126 <alarm_flags>
     edc:	10 92 24 01 	sts	0x0124, r1	; 0x800124 <defrost_flags>
     ee0:	8f e7       	ldi	r24, 0x7F	; 127
     ee2:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     ee6:	8a 3a       	cpi	r24, 0xAA	; 170
     ee8:	01 f1       	breq	.+64     	; 0xf2a <main+0xb2>
     eea:	60 e0       	ldi	r22, 0x00	; 0
     eec:	8b e4       	ldi	r24, 0x4B	; 75
     eee:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     ef2:	60 e0       	ldi	r22, 0x00	; 0
     ef4:	89 e1       	ldi	r24, 0x19	; 25
     ef6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     efa:	6a ea       	ldi	r22, 0xAA	; 170
     efc:	8f e7       	ldi	r24, 0x7F	; 127
     efe:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f02:	60 e0       	ldi	r22, 0x00	; 0
     f04:	85 e0       	ldi	r24, 0x05	; 5
     f06:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f0a:	62 e0       	ldi	r22, 0x02	; 2
     f0c:	81 e4       	ldi	r24, 0x41	; 65
     f0e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f12:	6d e0       	ldi	r22, 0x0D	; 13
     f14:	8f e0       	ldi	r24, 0x0F	; 15
     f16:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f1a:	60 e0       	ldi	r22, 0x00	; 0
     f1c:	8d e2       	ldi	r24, 0x2D	; 45
     f1e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f22:	60 e0       	ldi	r22, 0x00	; 0
     f24:	87 e3       	ldi	r24, 0x37	; 55
     f26:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f2a:	8b e4       	ldi	r24, 0x4B	; 75
     f2c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f30:	80 ff       	sbrs	r24, 0
     f32:	d6 c0       	rjmp	.+428    	; 0x10e0 <main+0x268>
     f34:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     f38:	86 60       	ori	r24, 0x06	; 6
     f3a:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <sensor_status>
     f3e:	89 e1       	ldi	r24, 0x19	; 25
     f40:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f44:	81 30       	cpi	r24, 0x01	; 1
     f46:	09 f0       	breq	.+2      	; 0xf4a <main+0xd2>
     f48:	cf c0       	rjmp	.+414    	; 0x10e8 <main+0x270>
     f4a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     f4e:	81 60       	ori	r24, 0x01	; 1
     f50:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     f54:	85 e0       	ldi	r24, 0x05	; 5
     f56:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f5a:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     f5e:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     f62:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     f66:	81 e4       	ldi	r24, 0x41	; 65
     f68:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f6c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     f70:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
     f74:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     f78:	8f e0       	ldi	r24, 0x0F	; 15
     f7a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f7e:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     f82:	8d e2       	ldi	r24, 0x2D	; 45
     f84:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f88:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     f8c:	87 e3       	ldi	r24, 0x37	; 55
     f8e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f92:	80 ff       	sbrs	r24, 0
     f94:	ad c0       	rjmp	.+346    	; 0x10f0 <main+0x278>
     f96:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     f9a:	82 60       	ori	r24, 0x02	; 2
     f9c:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     fa0:	10 92 19 01 	sts	0x0119, r1	; 0x800119 <work_minutes>
     fa4:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     fa8:	80 ff       	sbrs	r24, 0
     faa:	a6 c0       	rjmp	.+332    	; 0x10f8 <main+0x280>
     fac:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     fb0:	82 fd       	sbrc	r24, 2
     fb2:	a2 c0       	rjmp	.+324    	; 0x10f8 <main+0x280>
     fb4:	85 e0       	ldi	r24, 0x05	; 5
     fb6:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     fba:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
     fbe:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
     fc2:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
     fc6:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
     fca:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
     fce:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     fd2:	87 7f       	andi	r24, 0xF7	; 247
     fd4:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     fd8:	90 e0       	ldi	r25, 0x00	; 0
     fda:	80 e0       	ldi	r24, 0x00	; 0
     fdc:	fc 01       	movw	r30, r24
     fde:	e5 57       	subi	r30, 0x75	; 117
     fe0:	ff 4f       	sbci	r31, 0xFF	; 255
     fe2:	e4 91       	lpm	r30, Z
     fe4:	dc 01       	movw	r26, r24
     fe6:	ac 5f       	subi	r26, 0xFC	; 252
     fe8:	be 4f       	sbci	r27, 0xFE	; 254
     fea:	ec 93       	st	X, r30
     fec:	01 96       	adiw	r24, 0x01	; 1
     fee:	88 30       	cpi	r24, 0x08	; 8
     ff0:	91 05       	cpc	r25, r1
     ff2:	a1 f7       	brne	.-24     	; 0xfdc <main+0x164>
     ff4:	e3 e9       	ldi	r30, 0x93	; 147
     ff6:	f0 e0       	ldi	r31, 0x00	; 0
     ff8:	e4 91       	lpm	r30, Z
     ffa:	e0 93 fb 00 	sts	0x00FB, r30	; 0x8000fb <alarm_blink_phase>
     ffe:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
    1002:	78 94       	sei
    1004:	e4 e0       	ldi	r30, 0x04	; 4
    1006:	de 2e       	mov	r13, r30
    1008:	f4 e0       	ldi	r31, 0x04	; 4
    100a:	cf 2e       	mov	r12, r31
    100c:	dc e3       	ldi	r29, 0x3C	; 60
    100e:	a6 e0       	ldi	r26, 0x06	; 6
    1010:	ba 2e       	mov	r11, r26
    1012:	0c e3       	ldi	r16, 0x3C	; 60
    1014:	10 e0       	ldi	r17, 0x00	; 0
    1016:	b0 ee       	ldi	r27, 0xE0	; 224
    1018:	eb 2e       	mov	r14, r27
    101a:	ff 24       	eor	r15, r15
    101c:	f3 94       	inc	r15
    101e:	c4 e1       	ldi	r28, 0x14	; 20
    1020:	ac 2e       	mov	r10, r28
    1022:	60 ee       	ldi	r22, 0xE0	; 224
    1024:	96 2e       	mov	r9, r22
    1026:	7c ed       	ldi	r23, 0xDC	; 220
    1028:	87 2e       	mov	r8, r23
    102a:	cf e1       	ldi	r28, 0x1F	; 31
    102c:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
    1030:	88 23       	and	r24, r24
    1032:	31 f1       	breq	.+76     	; 0x1080 <main+0x208>
    1034:	90 e0       	ldi	r25, 0x00	; 0
    1036:	80 e0       	ldi	r24, 0x00	; 0
    1038:	fc 01       	movw	r30, r24
    103a:	ee 0f       	add	r30, r30
    103c:	ff 1f       	adc	r31, r31
    103e:	ee 0f       	add	r30, r30
    1040:	ff 1f       	adc	r31, r31
    1042:	ed 5c       	subi	r30, 0xCD	; 205
    1044:	fe 4f       	sbci	r31, 0xFE	; 254
    1046:	10 82       	st	Z, r1
    1048:	11 82       	std	Z+1, r1	; 0x01
    104a:	12 82       	std	Z+2, r1	; 0x02
    104c:	13 82       	std	Z+3, r1	; 0x03
    104e:	01 96       	adiw	r24, 0x01	; 1
    1050:	86 30       	cpi	r24, 0x06	; 6
    1052:	91 05       	cpc	r25, r1
    1054:	89 f7       	brne	.-30     	; 0x1038 <main+0x1c0>
    1056:	10 92 2f 01 	sts	0x012F, r1	; 0x80012f <btn_aux_cnt>
    105a:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <btn_aux_cnt+0x1>
    105e:	10 92 31 01 	sts	0x0131, r1	; 0x800131 <btn_aux_cnt+0x2>
    1062:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <btn_aux_cnt+0x3>
    1066:	10 92 2b 01 	sts	0x012B, r1	; 0x80012b <btn_aux2_cnt>
    106a:	10 92 2c 01 	sts	0x012C, r1	; 0x80012c <btn_aux2_cnt+0x1>
    106e:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <btn_aux2_cnt+0x2>
    1072:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <btn_aux2_cnt+0x3>
    1076:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
    107a:	81 50       	subi	r24, 0x01	; 1
    107c:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
    1080:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1084:	80 fd       	sbrc	r24, 0
    1086:	84 c1       	rjmp	.+776    	; 0x1390 <main+0x518>
    1088:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    108c:	86 fd       	sbrc	r24, 6
    108e:	87 c0       	rjmp	.+270    	; 0x119e <main+0x326>
    1090:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1094:	84 fd       	sbrc	r24, 4
    1096:	8d c3       	rjmp	.+1818   	; 0x17b2 <main+0x93a>
    1098:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    109c:	81 11       	cpse	r24, r1
    109e:	6d c3       	rjmp	.+1754   	; 0x177a <main+0x902>
    10a0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    10a4:	87 fd       	sbrc	r24, 7
    10a6:	69 c3       	rjmp	.+1746   	; 0x177a <main+0x902>
    10a8:	e0 91 e2 00 	lds	r30, 0x00E2	; 0x8000e2 <sec_cnt>
    10ac:	e0 31       	cpi	r30, 0x10	; 16
    10ae:	08 f0       	brcs	.+2      	; 0x10b2 <main+0x23a>
    10b0:	5a c0       	rjmp	.+180    	; 0x1166 <main+0x2ee>
    10b2:	f0 e0       	ldi	r31, 0x00	; 0
    10b4:	e2 5a       	subi	r30, 0xA2	; 162
    10b6:	f7 4f       	sbci	r31, 0xF7	; 247
    10b8:	0c 94 6f 14 	jmp	0x28de	; 0x28de <__tablejump2__>
    10bc:	a8 08       	sbc	r10, r8
    10be:	b3 08       	sbc	r11, r3
    10c0:	81 08       	sbc	r8, r1
    10c2:	b3 08       	sbc	r11, r3
    10c4:	a8 08       	sbc	r10, r8
    10c6:	87 08       	sbc	r8, r7
    10c8:	98 08       	sbc	r9, r8
    10ca:	a8 08       	sbc	r10, r8
    10cc:	98 08       	sbc	r9, r8
    10ce:	a8 08       	sbc	r10, r8
    10d0:	9c 08       	sbc	r9, r12
    10d2:	a8 08       	sbc	r10, r8
    10d4:	a0 08       	sbc	r10, r0
    10d6:	a8 08       	sbc	r10, r8
    10d8:	a8 08       	sbc	r10, r8
    10da:	b9 0b       	sbc	r27, r25
    10dc:	a8 95       	wdr
    10de:	d2 ce       	rjmp	.-604    	; 0xe84 <main+0xc>
    10e0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    10e4:	89 7f       	andi	r24, 0xF9	; 249
    10e6:	29 cf       	rjmp	.-430    	; 0xf3a <main+0xc2>
    10e8:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    10ec:	8e 7f       	andi	r24, 0xFE	; 254
    10ee:	30 cf       	rjmp	.-416    	; 0xf50 <main+0xd8>
    10f0:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    10f4:	8d 7f       	andi	r24, 0xFD	; 253
    10f6:	52 cf       	rjmp	.-348    	; 0xf9c <main+0x124>
    10f8:	83 e0       	ldi	r24, 0x03	; 3
    10fa:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
    10fe:	82 e0       	ldi	r24, 0x02	; 2
    1100:	5c cf       	rjmp	.-328    	; 0xfba <main+0x142>
    1102:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1106:	80 62       	ori	r24, 0x20	; 32
    1108:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    110c:	23 c0       	rjmp	.+70     	; 0x1154 <main+0x2dc>
    110e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1112:	83 fd       	sbrc	r24, 3
    1114:	09 c0       	rjmp	.+18     	; 0x1128 <main+0x2b0>
    1116:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    111a:	80 61       	ori	r24, 0x10	; 16
    111c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1120:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1124:	82 60       	ori	r24, 0x02	; 2
    1126:	f0 cf       	rjmp	.-32     	; 0x1108 <main+0x290>
    1128:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    112c:	8f 7e       	andi	r24, 0xEF	; 239
    112e:	f6 cf       	rjmp	.-20     	; 0x111c <main+0x2a4>
    1130:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1134:	88 60       	ori	r24, 0x08	; 8
    1136:	e8 cf       	rjmp	.-48     	; 0x1108 <main+0x290>
    1138:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    113c:	84 fd       	sbrc	r24, 4
    113e:	04 c0       	rjmp	.+8      	; 0x1148 <main+0x2d0>
    1140:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1144:	84 60       	ori	r24, 0x04	; 4
    1146:	e0 cf       	rjmp	.-64     	; 0x1108 <main+0x290>
    1148:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    114c:	8b 7f       	andi	r24, 0xFB	; 251
    114e:	dc cf       	rjmp	.-72     	; 0x1108 <main+0x290>
    1150:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
    1154:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    1158:	8f 30       	cpi	r24, 0x0F	; 15
    115a:	28 f0       	brcs	.+10     	; 0x1166 <main+0x2ee>
    115c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1160:	80 61       	ori	r24, 0x10	; 16
    1162:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1166:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    116a:	87 ff       	sbrs	r24, 7
    116c:	18 c0       	rjmp	.+48     	; 0x119e <main+0x326>
    116e:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1172:	8f 77       	andi	r24, 0x7F	; 127
    1174:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
    1178:	60 91 15 01 	lds	r22, 0x0115	; 0x800115 <defrost_counter>
    117c:	8f e0       	ldi	r24, 0x0F	; 15
    117e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1182:	60 91 17 01 	lds	r22, 0x0117	; 0x800117 <defrost_retry_cnt>
    1186:	8d e2       	ldi	r24, 0x2D	; 45
    1188:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    118c:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
    1190:	88 31       	cpi	r24, 0x18	; 24
    1192:	28 f4       	brcc	.+10     	; 0x119e <main+0x326>
    1194:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
    1198:	8f 5f       	subi	r24, 0xFF	; 255
    119a:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <save_cycle_cnt>
    119e:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    11a2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    11a6:	83 ff       	sbrs	r24, 3
    11a8:	3c c0       	rjmp	.+120    	; 0x1222 <main+0x3aa>
    11aa:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    11ae:	8b 3f       	cpi	r24, 0xFB	; 251
    11b0:	08 f0       	brcs	.+2      	; 0x11b4 <main+0x33c>
    11b2:	17 c7       	rjmp	.+3630   	; 0x1fe2 <main+0x116a>
    11b4:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    11b8:	85 30       	cpi	r24, 0x05	; 5
    11ba:	08 f4       	brcc	.+2      	; 0x11be <main+0x346>
    11bc:	12 c7       	rjmp	.+3620   	; 0x1fe2 <main+0x116a>
    11be:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    11c2:	8e 7f       	andi	r24, 0xFE	; 254
    11c4:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    11c8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    11cc:	8b 3f       	cpi	r24, 0xFB	; 251
    11ce:	08 f0       	brcs	.+2      	; 0x11d2 <main+0x35a>
    11d0:	0c c7       	rjmp	.+3608   	; 0x1fea <main+0x1172>
    11d2:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    11d6:	85 30       	cpi	r24, 0x05	; 5
    11d8:	08 f4       	brcc	.+2      	; 0x11dc <main+0x364>
    11da:	07 c7       	rjmp	.+3598   	; 0x1fea <main+0x1172>
    11dc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    11e0:	8b 7f       	andi	r24, 0xFB	; 251
    11e2:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    11e6:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
    11ea:	8b 3f       	cpi	r24, 0xFB	; 251
    11ec:	08 f0       	brcs	.+2      	; 0x11f0 <main+0x378>
    11ee:	01 c7       	rjmp	.+3586   	; 0x1ff2 <main+0x117a>
    11f0:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
    11f4:	85 30       	cpi	r24, 0x05	; 5
    11f6:	08 f4       	brcc	.+2      	; 0x11fa <main+0x382>
    11f8:	fc c6       	rjmp	.+3576   	; 0x1ff2 <main+0x117a>
    11fa:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    11fe:	87 7f       	andi	r24, 0xF7	; 247
    1200:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1204:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1208:	8b 3f       	cpi	r24, 0xFB	; 251
    120a:	08 f0       	brcs	.+2      	; 0x120e <main+0x396>
    120c:	f6 c6       	rjmp	.+3564   	; 0x1ffa <main+0x1182>
    120e:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1212:	85 30       	cpi	r24, 0x05	; 5
    1214:	08 f4       	brcc	.+2      	; 0x1218 <main+0x3a0>
    1216:	f1 c6       	rjmp	.+3554   	; 0x1ffa <main+0x1182>
    1218:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    121c:	8f 7e       	andi	r24, 0xEF	; 239
    121e:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1222:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1226:	8f 36       	cpi	r24, 0x6F	; 111
    1228:	08 f4       	brcc	.+2      	; 0x122c <main+0x3b4>
    122a:	eb c6       	rjmp	.+3542   	; 0x2002 <main+0x118a>
    122c:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    1230:	88 31       	cpi	r24, 0x18	; 24
    1232:	68 f0       	brcs	.+26     	; 0x124e <main+0x3d6>
    1234:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1238:	81 11       	cpse	r24, r1
    123a:	09 c0       	rjmp	.+18     	; 0x124e <main+0x3d6>
    123c:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    1240:	8c 33       	cpi	r24, 0x3C	; 60
    1242:	28 f0       	brcs	.+10     	; 0x124e <main+0x3d6>
    1244:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1248:	80 64       	ori	r24, 0x40	; 64
    124a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    124e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1252:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_mask_copy>
    1256:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
    125a:	88 23       	and	r24, r24
    125c:	39 f1       	breq	.+78     	; 0x12ac <main+0x434>
    125e:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    1262:	84 ff       	sbrs	r24, 4
    1264:	23 c0       	rjmp	.+70     	; 0x12ac <main+0x434>
    1266:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    126a:	82 fd       	sbrc	r24, 2
    126c:	d7 c6       	rjmp	.+3502   	; 0x201c <main+0x11a4>
    126e:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
    1272:	8f 5f       	subi	r24, 0xFF	; 255
    1274:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <alarm_blink_idx>
    1278:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
    127c:	88 30       	cpi	r24, 0x08	; 8
    127e:	10 f0       	brcs	.+4      	; 0x1284 <main+0x40c>
    1280:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <alarm_blink_idx>
    1284:	e0 91 dd 00 	lds	r30, 0x00DD	; 0x8000dd <alarm_blink_idx>
    1288:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
    128c:	f0 e0       	ldi	r31, 0x00	; 0
    128e:	ec 59       	subi	r30, 0x9C	; 156
    1290:	ff 4f       	sbci	r31, 0xFF	; 255
    1292:	90 81       	ld	r25, Z
    1294:	89 23       	and	r24, r25
    1296:	29 f0       	breq	.+10     	; 0x12a2 <main+0x42a>
    1298:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    129c:	84 60       	ori	r24, 0x04	; 4
    129e:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    12a2:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    12a6:	8f 7e       	andi	r24, 0xEF	; 239
    12a8:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    12ac:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    12b0:	84 30       	cpi	r24, 0x04	; 4
    12b2:	08 f0       	brcs	.+2      	; 0x12b6 <main+0x43e>
    12b4:	b9 c6       	rjmp	.+3442   	; 0x2028 <main+0x11b0>
    12b6:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    12ba:	8f 77       	andi	r24, 0x7F	; 127
    12bc:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    12c0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    12c4:	83 ff       	sbrs	r24, 3
    12c6:	64 c0       	rjmp	.+200    	; 0x1390 <main+0x518>
    12c8:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    12cc:	81 fd       	sbrc	r24, 1
    12ce:	60 c0       	rjmp	.+192    	; 0x1390 <main+0x518>
    12d0:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    12d4:	82 60       	ori	r24, 0x02	; 2
    12d6:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
    12da:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    12de:	8f 39       	cpi	r24, 0x9F	; 159
    12e0:	c0 f0       	brcs	.+48     	; 0x1312 <main+0x49a>
    12e2:	60 e0       	ldi	r22, 0x00	; 0
    12e4:	89 e1       	ldi	r24, 0x19	; 25
    12e6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    12ea:	60 e0       	ldi	r22, 0x00	; 0
    12ec:	8b e4       	ldi	r24, 0x4B	; 75
    12ee:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    12f2:	60 e0       	ldi	r22, 0x00	; 0
    12f4:	85 e0       	ldi	r24, 0x05	; 5
    12f6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    12fa:	62 e0       	ldi	r22, 0x02	; 2
    12fc:	81 e4       	ldi	r24, 0x41	; 65
    12fe:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1302:	6d e0       	ldi	r22, 0x0D	; 13
    1304:	8f e0       	ldi	r24, 0x0F	; 15
    1306:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    130a:	60 e0       	ldi	r22, 0x00	; 0
    130c:	87 e3       	ldi	r24, 0x37	; 55
    130e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1312:	8b e4       	ldi	r24, 0x4B	; 75
    1314:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1318:	80 ff       	sbrs	r24, 0
    131a:	8e c6       	rjmp	.+3356   	; 0x2038 <main+0x11c0>
    131c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    1320:	86 60       	ori	r24, 0x06	; 6
    1322:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <sensor_status>
    1326:	89 e1       	ldi	r24, 0x19	; 25
    1328:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    132c:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <cfg_val_19>
    1330:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <cfg_val_19>
    1334:	81 30       	cpi	r24, 0x01	; 1
    1336:	09 f0       	breq	.+2      	; 0x133a <main+0x4c2>
    1338:	83 c6       	rjmp	.+3334   	; 0x2040 <main+0x11c8>
    133a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    133e:	81 60       	ori	r24, 0x01	; 1
    1340:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1344:	85 e0       	ldi	r24, 0x05	; 5
    1346:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    134a:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    134e:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1352:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    1356:	81 e4       	ldi	r24, 0x41	; 65
    1358:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    135c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
    1360:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1364:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    1368:	8f e0       	ldi	r24, 0x0F	; 15
    136a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    136e:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
    1372:	8d e2       	ldi	r24, 0x2D	; 45
    1374:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1378:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    137c:	87 e3       	ldi	r24, 0x37	; 55
    137e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1382:	80 ff       	sbrs	r24, 0
    1384:	61 c6       	rjmp	.+3266   	; 0x2048 <main+0x11d0>
    1386:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    138a:	82 60       	ori	r24, 0x02	; 2
    138c:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1390:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1394:	80 fd       	sbrc	r24, 0
    1396:	4c c0       	rjmp	.+152    	; 0x1430 <main+0x5b8>
    1398:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    139c:	83 ff       	sbrs	r24, 3
    139e:	60 c6       	rjmp	.+3264   	; 0x2060 <main+0x11e8>
    13a0:	8e ef       	ldi	r24, 0xFE	; 254
    13a2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    13a6:	8f ef       	ldi	r24, 0xFF	; 255
    13a8:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    13ac:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    13b0:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    13b4:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    13b8:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    13bc:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    13c0:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    13c4:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    13c8:	81 30       	cpi	r24, 0x01	; 1
    13ca:	91 f5       	brne	.+100    	; 0x1430 <main+0x5b8>
    13cc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13d0:	83 ff       	sbrs	r24, 3
    13d2:	03 c0       	rjmp	.+6      	; 0x13da <main+0x562>
    13d4:	8e e1       	ldi	r24, 0x1E	; 30
    13d6:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    13da:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13de:	82 fd       	sbrc	r24, 2
    13e0:	c0 93 05 01 	sts	0x0105, r28	; 0x800105 <disp_seg+0x1>
    13e4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13e8:	80 fd       	sbrc	r24, 0
    13ea:	c0 93 0b 01 	sts	0x010B, r28	; 0x80010b <disp_seg+0x7>
    13ee:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13f2:	84 fd       	sbrc	r24, 4
    13f4:	c0 93 0a 01 	sts	0x010A, r28	; 0x80010a <disp_seg+0x6>
    13f8:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    13fc:	87 fd       	sbrc	r24, 7
    13fe:	c0 93 09 01 	sts	0x0109, r28	; 0x800109 <disp_seg+0x5>
    1402:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1406:	86 fd       	sbrc	r24, 6
    1408:	04 c0       	rjmp	.+8      	; 0x1412 <main+0x59a>
    140a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    140e:	86 ff       	sbrs	r24, 6
    1410:	1f c6       	rjmp	.+3134   	; 0x2050 <main+0x11d8>
    1412:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1416:	8d 7f       	andi	r24, 0xFD	; 253
    1418:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    141c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1420:	88 23       	and	r24, r24
    1422:	09 f4       	brne	.+2      	; 0x1426 <main+0x5ae>
    1424:	19 c6       	rjmp	.+3122   	; 0x2058 <main+0x11e0>
    1426:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    142a:	8d 7f       	andi	r24, 0xFD	; 253
    142c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1430:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1434:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <btn_scan_lo>
    1438:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    143c:	80 93 ad 00 	sts	0x00AD, r24	; 0x8000ad <btn_scan_hi>
    1440:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1444:	80 93 a7 00 	sts	0x00A7, r24	; 0x8000a7 <btn_state>
    1448:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    144c:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <btn_state+0x1>
    1450:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
    1454:	80 93 a9 00 	sts	0x00A9, r24	; 0x8000a9 <btn_state+0x2>
    1458:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    145c:	80 93 aa 00 	sts	0x00AA, r24	; 0x8000aa <btn_state+0x3>
    1460:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    1464:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <btn_state+0x4>
    1468:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    146c:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <btn_state+0x5>
    1470:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    1474:	80 ff       	sbrs	r24, 0
    1476:	07 c0       	rjmp	.+14     	; 0x1486 <main+0x60e>
    1478:	0e 94 4f 01 	call	0x29e	; 0x29e <update_timers_1sec>
    147c:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    1480:	8e 7f       	andi	r24, 0xFE	; 254
    1482:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    1486:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    148a:	86 ff       	sbrs	r24, 6
    148c:	46 c0       	rjmp	.+140    	; 0x151a <main+0x6a2>
    148e:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
    1492:	8f 3f       	cpi	r24, 0xFF	; 255
    1494:	c1 f5       	brne	.+112    	; 0x1506 <main+0x68e>
    1496:	10 92 f7 00 	sts	0x00F7, r1	; 0x8000f7 <adc_scan_state>
    149a:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_mask_copy>
    149e:	90 e0       	ldi	r25, 0x00	; 0
    14a0:	80 e0       	ldi	r24, 0x00	; 0
    14a2:	fc 01       	movw	r30, r24
    14a4:	ee 0f       	add	r30, r30
    14a6:	ff 1f       	adc	r31, r31
    14a8:	e3 51       	subi	r30, 0x13	; 19
    14aa:	ff 4f       	sbci	r31, 0xFF	; 255
    14ac:	20 81       	ld	r18, Z
    14ae:	31 81       	ldd	r19, Z+1	; 0x01
    14b0:	36 95       	lsr	r19
    14b2:	27 95       	ror	r18
    14b4:	20 93 f6 00 	sts	0x00F6, r18	; 0x8000f6 <adc_temp_val>
    14b8:	11 82       	std	Z+1, r1	; 0x01
    14ba:	10 82       	st	Z, r1
    14bc:	20 91 29 01 	lds	r18, 0x0129	; 0x800129 <task_flags>
    14c0:	23 ff       	sbrs	r18, 3
    14c2:	02 c0       	rjmp	.+4      	; 0x14c8 <main+0x650>
    14c4:	0c 94 5f 12 	jmp	0x24be	; 0x24be <main+0x1646>
    14c8:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    14cc:	fc 01       	movw	r30, r24
    14ce:	e7 51       	subi	r30, 0x17	; 23
    14d0:	ff 4f       	sbci	r31, 0xFF	; 255
    14d2:	20 83       	st	Z, r18
    14d4:	01 96       	adiw	r24, 0x01	; 1
    14d6:	84 30       	cpi	r24, 0x04	; 4
    14d8:	91 05       	cpc	r25, r1
    14da:	19 f7       	brne	.-58     	; 0x14a2 <main+0x62a>
    14dc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    14e0:	88 60       	ori	r24, 0x08	; 8
    14e2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    14e6:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <sensor_filtered>
    14ea:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <sensor1_raw>
    14ee:	80 91 ea 00 	lds	r24, 0x00EA	; 0x8000ea <sensor_filtered+0x1>
    14f2:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <sensor2_raw>
    14f6:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <sensor_filtered+0x2>
    14fa:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <sensor3_raw>
    14fe:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <sensor_filtered+0x3>
    1502:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <sensor4_raw>
    1506:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    150a:	80 62       	ori	r24, 0x20	; 32
    150c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1510:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1514:	8f 7b       	andi	r24, 0xBF	; 191
    1516:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    151a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    151e:	85 ff       	sbrs	r24, 5
    1520:	d9 c0       	rjmp	.+434    	; 0x16d4 <main+0x85c>
    1522:	90 91 a8 00 	lds	r25, 0x00A8	; 0x8000a8 <btn_state+0x1>
    1526:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
    152a:	98 13       	cpse	r25, r24
    152c:	0c 94 8a 12 	jmp	0x2514	; 0x2514 <main+0x169c>
    1530:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1534:	8f 3f       	cpi	r24, 0xFF	; 255
    1536:	29 f0       	breq	.+10     	; 0x1542 <main+0x6ca>
    1538:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    153c:	8f 5f       	subi	r24, 0xFF	; 255
    153e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    1542:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1546:	80 ff       	sbrs	r24, 0
    1548:	2b c0       	rjmp	.+86     	; 0x15a0 <main+0x728>
    154a:	82 e0       	ldi	r24, 0x02	; 2
    154c:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
    1550:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1554:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1558:	8e 7f       	andi	r24, 0xFE	; 254
    155a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    155e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1562:	84 60       	ori	r24, 0x04	; 4
    1564:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1568:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    156c:	80 fd       	sbrc	r24, 0
    156e:	11 c0       	rjmp	.+34     	; 0x1592 <main+0x71a>
    1570:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1574:	80 fd       	sbrc	r24, 0
    1576:	e6 c7       	rjmp	.+4044   	; 0x2544 <main+0x16cc>
    1578:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    157c:	82 60       	ori	r24, 0x02	; 2
    157e:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1582:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <btn_hold_cnt+0x4>
    1586:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <btn_hold_cnt+0x5>
    158a:	10 92 39 01 	sts	0x0139, r1	; 0x800139 <btn_hold_cnt+0x6>
    158e:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <btn_hold_cnt+0x7>
    1592:	60 91 25 01 	lds	r22, 0x0125	; 0x800125 <state_flags>
    1596:	66 95       	lsr	r22
    1598:	61 70       	andi	r22, 0x01	; 1
    159a:	87 e3       	ldi	r24, 0x37	; 55
    159c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    15a0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    15a4:	81 ff       	sbrs	r24, 1
    15a6:	28 c0       	rjmp	.+80     	; 0x15f8 <main+0x780>
    15a8:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    15ac:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    15b0:	8d 7f       	andi	r24, 0xFD	; 253
    15b2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    15b6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    15ba:	84 60       	ori	r24, 0x04	; 4
    15bc:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    15c0:	40 e0       	ldi	r20, 0x00	; 0
    15c2:	60 e0       	ldi	r22, 0x00	; 0
    15c4:	8f e0       	ldi	r24, 0x0F	; 15
    15c6:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    15ca:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    15ce:	80 fd       	sbrc	r24, 0
    15d0:	c2 c7       	rjmp	.+3972   	; 0x2556 <main+0x16de>
    15d2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    15d6:	83 30       	cpi	r24, 0x03	; 3
    15d8:	08 f0       	brcs	.+2      	; 0x15dc <main+0x764>
    15da:	ba c7       	rjmp	.+3956   	; 0x2550 <main+0x16d8>
    15dc:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    15e0:	8f 5f       	subi	r24, 0xFF	; 255
    15e2:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    15e6:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    15ea:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    15ee:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    15f2:	85 e0       	ldi	r24, 0x05	; 5
    15f4:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    15f8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    15fc:	82 ff       	sbrs	r24, 2
    15fe:	28 c0       	rjmp	.+80     	; 0x1650 <main+0x7d8>
    1600:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1604:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1608:	8b 7f       	andi	r24, 0xFB	; 251
    160a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    160e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1612:	84 60       	ori	r24, 0x04	; 4
    1614:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1618:	40 e0       	ldi	r20, 0x00	; 0
    161a:	60 e0       	ldi	r22, 0x00	; 0
    161c:	8f e0       	ldi	r24, 0x0F	; 15
    161e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1622:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1626:	80 fd       	sbrc	r24, 0
    1628:	a8 c7       	rjmp	.+3920   	; 0x257a <main+0x1702>
    162a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    162e:	83 30       	cpi	r24, 0x03	; 3
    1630:	08 f0       	brcs	.+2      	; 0x1634 <main+0x7bc>
    1632:	a0 c7       	rjmp	.+3904   	; 0x2574 <main+0x16fc>
    1634:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1638:	8f 5f       	subi	r24, 0xFF	; 255
    163a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    163e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1642:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
    1646:	60 91 1e 01 	lds	r22, 0x011E	; 0x80011e <frz_temp_val>
    164a:	81 e4       	ldi	r24, 0x41	; 65
    164c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1650:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1654:	83 ff       	sbrs	r24, 3
    1656:	1c c0       	rjmp	.+56     	; 0x1690 <main+0x818>
    1658:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    165c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1660:	80 fd       	sbrc	r24, 0
    1662:	16 c0       	rjmp	.+44     	; 0x1690 <main+0x818>
    1664:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1668:	87 7f       	andi	r24, 0xF7	; 247
    166a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    166e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1672:	80 61       	ori	r24, 0x10	; 16
    1674:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1678:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    167c:	82 60       	ori	r24, 0x02	; 2
    167e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1682:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1686:	8e 31       	cpi	r24, 0x1E	; 30
    1688:	19 f4       	brne	.+6      	; 0x1690 <main+0x818>
    168a:	81 e0       	ldi	r24, 0x01	; 1
    168c:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    1690:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1694:	87 ff       	sbrs	r24, 7
    1696:	19 c0       	rjmp	.+50     	; 0x16ca <main+0x852>
    1698:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    169c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    16a0:	80 fd       	sbrc	r24, 0
    16a2:	13 c0       	rjmp	.+38     	; 0x16ca <main+0x852>
    16a4:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    16a8:	83 30       	cpi	r24, 0x03	; 3
    16aa:	08 f0       	brcs	.+2      	; 0x16ae <main+0x836>
    16ac:	75 c7       	rjmp	.+3818   	; 0x2598 <main+0x1720>
    16ae:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    16b2:	8f 5f       	subi	r24, 0xFF	; 255
    16b4:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    16b8:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    16bc:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    16c0:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    16c4:	85 e0       	ldi	r24, 0x05	; 5
    16c6:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    16ca:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    16ce:	8f 7d       	andi	r24, 0xDF	; 223
    16d0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    16d4:	83 b7       	in	r24, 0x33	; 51
    16d6:	8a 36       	cpi	r24, 0x6A	; 106
    16d8:	79 f4       	brne	.+30     	; 0x16f8 <main+0x880>
    16da:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
    16de:	81 11       	cpse	r24, r1
    16e0:	0b c0       	rjmp	.+22     	; 0x16f8 <main+0x880>
    16e2:	88 e6       	ldi	r24, 0x68	; 104
    16e4:	83 bf       	out	0x33, r24	; 51
    16e6:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    16ea:	88 23       	and	r24, r24
    16ec:	29 f0       	breq	.+10     	; 0x16f8 <main+0x880>
    16ee:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    16f2:	81 50       	subi	r24, 0x01	; 1
    16f4:	80 93 92 00 	sts	0x0092, r24	; 0x800092 <beep_repeats>
    16f8:	83 b7       	in	r24, 0x33	; 51
    16fa:	88 36       	cpi	r24, 0x68	; 104
    16fc:	81 f4       	brne	.+32     	; 0x171e <main+0x8a6>
    16fe:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
    1702:	81 11       	cpse	r24, r1
    1704:	0c c0       	rjmp	.+24     	; 0x171e <main+0x8a6>
    1706:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    170a:	88 23       	and	r24, r24
    170c:	41 f0       	breq	.+16     	; 0x171e <main+0x8a6>
    170e:	40 91 92 00 	lds	r20, 0x0092	; 0x800092 <beep_repeats>
    1712:	60 91 93 00 	lds	r22, 0x0093	; 0x800093 <beep_off_saved>
    1716:	80 91 94 00 	lds	r24, 0x0094	; 0x800094 <beep_on_saved>
    171a:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    171e:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
    1722:	8f 5f       	subi	r24, 0xFF	; 255
    1724:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <wdt_timeout_cnt>
    1728:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
    172c:	88 23       	and	r24, r24
    172e:	19 f0       	breq	.+6      	; 0x1736 <main+0x8be>
    1730:	a8 95       	wdr
    1732:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <wdt_clear_flag>
    1736:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    173a:	80 fd       	sbrc	r24, 0
    173c:	30 c7       	rjmp	.+3680   	; 0x259e <main+0x1726>
    173e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    1742:	8e 7f       	andi	r24, 0xFE	; 254
    1744:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    1748:	8f e3       	ldi	r24, 0x3F	; 63
    174a:	87 bb       	out	0x17, r24	; 23
    174c:	82 e6       	ldi	r24, 0x62	; 98
    174e:	81 bb       	out	0x11, r24	; 17
    1750:	8f e0       	ldi	r24, 0x0F	; 15
    1752:	81 bd       	out	0x21, r24	; 33
    1754:	d5 bc       	out	0x25, r13	; 37
    1756:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    175a:	83 ff       	sbrs	r24, 3
    175c:	a2 c7       	rjmp	.+3908   	; 0x26a2 <main+0x182a>
    175e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1762:	87 7f       	andi	r24, 0xF7	; 247
    1764:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1768:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    176c:	80 ff       	sbrs	r24, 0
    176e:	8c c7       	rjmp	.+3864   	; 0x2688 <main+0x1810>
    1770:	ff cf       	rjmp	.-2      	; 0x1770 <main+0x8f8>
    1772:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1776:	81 60       	ori	r24, 0x01	; 1
    1778:	c7 cc       	rjmp	.-1650   	; 0x1108 <main+0x290>
    177a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    177e:	87 fd       	sbrc	r24, 7
    1780:	f2 cc       	rjmp	.-1564   	; 0x1166 <main+0x2ee>
    1782:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1786:	8e 7f       	andi	r24, 0xFE	; 254
    1788:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    178c:	8f e0       	ldi	r24, 0x0F	; 15
    178e:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
    1792:	80 92 d6 00 	sts	0x00D6, r8	; 0x8000d6 <door_close_cnt1>
    1796:	85 e0       	ldi	r24, 0x05	; 5
    1798:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt2>
    179c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17a0:	8f 7e       	andi	r24, 0xEF	; 239
    17a2:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    17a6:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    17aa:	80 68       	ori	r24, 0x80	; 128
    17ac:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    17b0:	da cc       	rjmp	.-1612   	; 0x1166 <main+0x2ee>
    17b2:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    17b6:	82 fd       	sbrc	r24, 2
    17b8:	af c1       	rjmp	.+862    	; 0x1b18 <main+0xca0>
    17ba:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    17be:	89 70       	andi	r24, 0x09	; 9
    17c0:	09 f0       	breq	.+2      	; 0x17c4 <main+0x94c>
    17c2:	1d c3       	rjmp	.+1594   	; 0x1dfe <main+0xf86>
    17c4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    17c8:	80 fd       	sbrc	r24, 0
    17ca:	fe c0       	rjmp	.+508    	; 0x19c8 <main+0xb50>
    17cc:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    17d0:	96 51       	subi	r25, 0x16	; 22
    17d2:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    17d6:	81 51       	subi	r24, 0x11	; 17
    17d8:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    17dc:	29 17       	cp	r18, r25
    17de:	50 f4       	brcc	.+20     	; 0x17f4 <main+0x97c>
    17e0:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
    17e4:	98 60       	ori	r25, 0x08	; 8
    17e6:	90 93 25 01 	sts	0x0125, r25	; 0x800125 <state_flags>
    17ea:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    17ee:	90 62       	ori	r25, 0x20	; 32
    17f0:	90 93 11 01 	sts	0x0111, r25	; 0x800111 <output_state>
    17f4:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    17f8:	89 17       	cp	r24, r25
    17fa:	70 f4       	brcc	.+28     	; 0x1818 <main+0x9a0>
    17fc:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1800:	83 ff       	sbrs	r24, 3
    1802:	0a c0       	rjmp	.+20     	; 0x1818 <main+0x9a0>
    1804:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1808:	87 7f       	andi	r24, 0xF7	; 247
    180a:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    180e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1812:	8f 7d       	andi	r24, 0xDF	; 223
    1814:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1818:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    181c:	80 fd       	sbrc	r24, 0
    181e:	d7 c0       	rjmp	.+430    	; 0x19ce <main+0xb56>
    1820:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    1824:	9c 50       	subi	r25, 0x0C	; 12
    1826:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    182a:	87 50       	subi	r24, 0x07	; 7
    182c:	20 91 da 00 	lds	r18, 0x00DA	; 0x8000da <mode_state>
    1830:	22 fd       	sbrc	r18, 2
    1832:	19 c0       	rjmp	.+50     	; 0x1866 <main+0x9ee>
    1834:	20 91 9c 00 	lds	r18, 0x009C	; 0x80009c <sensor_valid_flags>
    1838:	20 ff       	sbrs	r18, 0
    183a:	15 c0       	rjmp	.+42     	; 0x1866 <main+0x9ee>
    183c:	20 91 24 01 	lds	r18, 0x0124	; 0x800124 <defrost_flags>
    1840:	25 fd       	sbrc	r18, 5
    1842:	11 c0       	rjmp	.+34     	; 0x1866 <main+0x9ee>
    1844:	20 91 11 01 	lds	r18, 0x0111	; 0x800111 <output_state>
    1848:	20 ff       	sbrs	r18, 0
    184a:	0d c0       	rjmp	.+26     	; 0x1866 <main+0x9ee>
    184c:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    1850:	29 17       	cp	r18, r25
    1852:	48 f0       	brcs	.+18     	; 0x1866 <main+0x9ee>
    1854:	90 91 26 01 	lds	r25, 0x0126	; 0x800126 <alarm_flags>
    1858:	91 11       	cpse	r25, r1
    185a:	05 c0       	rjmp	.+10     	; 0x1866 <main+0x9ee>
    185c:	90 91 24 01 	lds	r25, 0x0124	; 0x800124 <defrost_flags>
    1860:	92 60       	ori	r25, 0x02	; 2
    1862:	90 93 24 01 	sts	0x0124, r25	; 0x800124 <defrost_flags>
    1866:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    186a:	90 ff       	sbrs	r25, 0
    186c:	b3 c0       	rjmp	.+358    	; 0x19d4 <main+0xb5c>
    186e:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1872:	89 17       	cp	r24, r25
    1874:	08 f0       	brcs	.+2      	; 0x1878 <main+0xa00>
    1876:	ae c0       	rjmp	.+348    	; 0x19d4 <main+0xb5c>
    1878:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    187c:	8d 7f       	andi	r24, 0xFD	; 253
    187e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1882:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1886:	8f 7e       	andi	r24, 0xEF	; 239
    1888:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    188c:	10 93 c6 00 	sts	0x00C6, r17	; 0x8000c6 <comp_timer_16+0x1>
    1890:	00 93 c5 00 	sts	0x00C5, r16	; 0x8000c5 <comp_timer_16>
    1894:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1898:	80 ff       	sbrs	r24, 0
    189a:	37 c0       	rjmp	.+110    	; 0x190a <main+0xa92>
    189c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    18a0:	81 fd       	sbrc	r24, 1
    18a2:	33 c0       	rjmp	.+102    	; 0x190a <main+0xa92>
    18a4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18a8:	83 71       	andi	r24, 0x13	; 19
    18aa:	80 31       	cpi	r24, 0x10	; 16
    18ac:	a9 f4       	brne	.+42     	; 0x18d8 <main+0xa60>
    18ae:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    18b2:	87 fd       	sbrc	r24, 7
    18b4:	bb c0       	rjmp	.+374    	; 0x1a2c <main+0xbb4>
    18b6:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    18ba:	80 68       	ori	r24, 0x80	; 128
    18bc:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <comp_flags>
    18c0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18c4:	82 60       	ori	r24, 0x02	; 2
    18c6:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    18ca:	8f e0       	ldi	r24, 0x0F	; 15
    18cc:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    18d0:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    18d4:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    18d8:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    18dc:	87 fd       	sbrc	r24, 7
    18de:	15 c0       	rjmp	.+42     	; 0x190a <main+0xa92>
    18e0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    18e4:	81 fd       	sbrc	r24, 1
    18e6:	11 c0       	rjmp	.+34     	; 0x190a <main+0xa92>
    18e8:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    18ec:	80 fd       	sbrc	r24, 0
    18ee:	0d c0       	rjmp	.+26     	; 0x190a <main+0xa92>
    18f0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18f4:	81 fd       	sbrc	r24, 1
    18f6:	09 c0       	rjmp	.+18     	; 0x190a <main+0xa92>
    18f8:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    18fc:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1900:	01 96       	adiw	r24, 0x01	; 1
    1902:	90 93 c6 00 	sts	0x00C6, r25	; 0x8000c6 <comp_timer_16+0x1>
    1906:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <comp_timer_16>
    190a:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    190e:	88 23       	and	r24, r24
    1910:	b9 f0       	breq	.+46     	; 0x1940 <main+0xac8>
    1912:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1916:	82 71       	andi	r24, 0x12	; 18
    1918:	80 31       	cpi	r24, 0x10	; 16
    191a:	91 f4       	brne	.+36     	; 0x1940 <main+0xac8>
    191c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1920:	81 fd       	sbrc	r24, 1
    1922:	0e c0       	rjmp	.+28     	; 0x1940 <main+0xac8>
    1924:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1928:	80 fd       	sbrc	r24, 0
    192a:	0a c0       	rjmp	.+20     	; 0x1940 <main+0xac8>
    192c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1930:	82 60       	ori	r24, 0x02	; 2
    1932:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1936:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    193a:	81 50       	subi	r24, 0x01	; 1
    193c:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1940:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1944:	80 fd       	sbrc	r24, 0
    1946:	33 c2       	rjmp	.+1126   	; 0x1dae <main+0xf36>
    1948:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    194c:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1950:	80 3e       	cpi	r24, 0xE0	; 224
    1952:	91 05       	cpc	r25, r1
    1954:	c8 f0       	brcs	.+50     	; 0x1988 <main+0xb10>
    1956:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    195a:	82 71       	andi	r24, 0x12	; 18
    195c:	80 31       	cpi	r24, 0x10	; 16
    195e:	a1 f4       	brne	.+40     	; 0x1988 <main+0xb10>
    1960:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1964:	81 fd       	sbrc	r24, 1
    1966:	10 c0       	rjmp	.+32     	; 0x1988 <main+0xb10>
    1968:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    196c:	80 fd       	sbrc	r24, 0
    196e:	0c c0       	rjmp	.+24     	; 0x1988 <main+0xb10>
    1970:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1974:	82 60       	ori	r24, 0x02	; 2
    1976:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    197a:	8f e0       	ldi	r24, 0x0F	; 15
    197c:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1980:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    1984:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1988:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    198c:	84 ff       	sbrs	r24, 4
    198e:	12 c0       	rjmp	.+36     	; 0x19b4 <main+0xb3c>
    1990:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1994:	88 23       	and	r24, r24
    1996:	71 f0       	breq	.+28     	; 0x19b4 <main+0xb3c>
    1998:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    199c:	81 fd       	sbrc	r24, 1
    199e:	0a c0       	rjmp	.+20     	; 0x19b4 <main+0xb3c>
    19a0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19a4:	83 70       	andi	r24, 0x03	; 3
    19a6:	83 30       	cpi	r24, 0x03	; 3
    19a8:	29 f4       	brne	.+10     	; 0x19b4 <main+0xb3c>
    19aa:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19ae:	8d 7f       	andi	r24, 0xFD	; 253
    19b0:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    19b4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19b8:	81 ff       	sbrs	r24, 1
    19ba:	40 c0       	rjmp	.+128    	; 0x1a3c <main+0xbc4>
    19bc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19c0:	8e 7f       	andi	r24, 0xFE	; 254
    19c2:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    19c6:	3a c0       	rjmp	.+116    	; 0x1a3c <main+0xbc4>
    19c8:	83 ef       	ldi	r24, 0xF3	; 243
    19ca:	9e ee       	ldi	r25, 0xEE	; 238
    19cc:	05 cf       	rjmp	.-502    	; 0x17d8 <main+0x960>
    19ce:	8d ef       	ldi	r24, 0xFD	; 253
    19d0:	98 ef       	ldi	r25, 0xF8	; 248
    19d2:	2c cf       	rjmp	.-424    	; 0x182c <main+0x9b4>
    19d4:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    19d8:	84 fd       	sbrc	r24, 4
    19da:	18 c0       	rjmp	.+48     	; 0x1a0c <main+0xb94>
    19dc:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    19e0:	82 60       	ori	r24, 0x02	; 2
    19e2:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    19e6:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    19ea:	8f 7e       	andi	r24, 0xEF	; 239
    19ec:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    19f0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    19f4:	81 ff       	sbrs	r24, 1
    19f6:	4e cf       	rjmp	.-356    	; 0x1894 <main+0xa1c>
    19f8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    19fc:	83 fd       	sbrc	r24, 3
    19fe:	12 c0       	rjmp	.+36     	; 0x1a24 <main+0xbac>
    1a00:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a04:	80 61       	ori	r24, 0x10	; 16
    1a06:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1a0a:	44 cf       	rjmp	.-376    	; 0x1894 <main+0xa1c>
    1a0c:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1a10:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1a14:	89 2b       	or	r24, r25
    1a16:	11 f3       	breq	.-60     	; 0x19dc <main+0xb64>
    1a18:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1a1c:	8d 7f       	andi	r24, 0xFD	; 253
    1a1e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1a22:	e6 cf       	rjmp	.-52     	; 0x19f0 <main+0xb78>
    1a24:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a28:	8f 7e       	andi	r24, 0xEF	; 239
    1a2a:	ed cf       	rjmp	.-38     	; 0x1a06 <main+0xb8e>
    1a2c:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1a30:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1a34:	88 37       	cpi	r24, 0x78	; 120
    1a36:	91 05       	cpc	r25, r1
    1a38:	08 f0       	brcs	.+2      	; 0x1a3c <main+0xbc4>
    1a3a:	4e cf       	rjmp	.-356    	; 0x18d8 <main+0xa60>
    1a3c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1a40:	80 ff       	sbrs	r24, 0
    1a42:	1d c0       	rjmp	.+58     	; 0x1a7e <main+0xc06>
    1a44:	10 92 d0 00 	sts	0x00D0, r1	; 0x8000d0 <timer_16_a+0x1>
    1a48:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <timer_16_a>
    1a4c:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    1a50:	88 23       	and	r24, r24
    1a52:	61 f0       	breq	.+24     	; 0x1a6c <main+0xbf4>
    1a54:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1a58:	80 33       	cpi	r24, 0x30	; 48
    1a5a:	88 f4       	brcc	.+34     	; 0x1a7e <main+0xc06>
    1a5c:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1a60:	81 11       	cpse	r24, r1
    1a62:	0d c0       	rjmp	.+26     	; 0x1a7e <main+0xc06>
    1a64:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a68:	89 70       	andi	r24, 0x09	; 9
    1a6a:	49 f4       	brne	.+18     	; 0x1a7e <main+0xc06>
    1a6c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1a70:	8e 7f       	andi	r24, 0xFE	; 254
    1a72:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
    1a76:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1a7a:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    1a7e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1a82:	85 ff       	sbrs	r24, 5
    1a84:	1d c0       	rjmp	.+58     	; 0x1ac0 <main+0xc48>
    1a86:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    1a8a:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    1a8e:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    1a92:	88 23       	and	r24, r24
    1a94:	61 f0       	breq	.+24     	; 0x1aae <main+0xc36>
    1a96:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    1a9a:	80 33       	cpi	r24, 0x30	; 48
    1a9c:	88 f4       	brcc	.+34     	; 0x1ac0 <main+0xc48>
    1a9e:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1aa2:	81 11       	cpse	r24, r1
    1aa4:	0d c0       	rjmp	.+26     	; 0x1ac0 <main+0xc48>
    1aa6:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1aaa:	89 70       	andi	r24, 0x09	; 9
    1aac:	49 f4       	brne	.+18     	; 0x1ac0 <main+0xc48>
    1aae:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1ab2:	8f 7d       	andi	r24, 0xDF	; 223
    1ab4:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
    1ab8:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1abc:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    1ac0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1ac4:	8c 70       	andi	r24, 0x0C	; 12
    1ac6:	41 f5       	brne	.+80     	; 0x1b18 <main+0xca0>
    1ac8:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1acc:	85 fd       	sbrc	r24, 5
    1ace:	24 c0       	rjmp	.+72     	; 0x1b18 <main+0xca0>
    1ad0:	90 91 15 01 	lds	r25, 0x0115	; 0x800115 <defrost_counter>
    1ad4:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <stage_timeout_val>
    1ad8:	98 17       	cp	r25, r24
    1ada:	f0 f0       	brcs	.+60     	; 0x1b18 <main+0xca0>
    1adc:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ae0:	80 ff       	sbrs	r24, 0
    1ae2:	1a c0       	rjmp	.+52     	; 0x1b18 <main+0xca0>
    1ae4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1ae8:	81 72       	andi	r24, 0x21	; 33
    1aea:	b1 f4       	brne	.+44     	; 0x1b18 <main+0xca0>
    1aec:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1af0:	86 fd       	sbrc	r24, 6
    1af2:	12 c0       	rjmp	.+36     	; 0x1b18 <main+0xca0>
    1af4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1af8:	84 60       	ori	r24, 0x04	; 4
    1afa:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1afe:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b02:	81 7f       	andi	r24, 0xF1	; 241
    1b04:	82 60       	ori	r24, 0x02	; 2
    1b06:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1b0a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1b0e:	82 ff       	sbrs	r24, 2
    1b10:	e0 c1       	rjmp	.+960    	; 0x1ed2 <main+0x105a>
    1b12:	85 e0       	ldi	r24, 0x05	; 5
    1b14:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <defrost_work_state>
    1b18:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1b1c:	82 ff       	sbrs	r24, 2
    1b1e:	0e c1       	rjmp	.+540    	; 0x1d3c <main+0xec4>
    1b20:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1b24:	8c 7f       	andi	r24, 0xFC	; 252
    1b26:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1b2a:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1b2e:	e3 70       	andi	r30, 0x03	; 3
    1b30:	f0 e0       	ldi	r31, 0x00	; 0
    1b32:	e4 59       	subi	r30, 0x94	; 148
    1b34:	ff 4f       	sbci	r31, 0xFF	; 255
    1b36:	80 81       	ld	r24, Z
    1b38:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    1b3c:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1b40:	e3 70       	andi	r30, 0x03	; 3
    1b42:	f0 e0       	ldi	r31, 0x00	; 0
    1b44:	e4 59       	subi	r30, 0x94	; 148
    1b46:	ff 4f       	sbci	r31, 0xFF	; 255
    1b48:	80 81       	ld	r24, Z
    1b4a:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    1b4e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1b52:	8c 50       	subi	r24, 0x0C	; 12
    1b54:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    1b58:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1b5c:	87 50       	subi	r24, 0x07	; 7
    1b5e:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    1b62:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1b66:	86 51       	subi	r24, 0x16	; 22
    1b68:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    1b6c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1b70:	81 51       	subi	r24, 0x11	; 17
    1b72:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    1b76:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <sensor1_raw>
    1b7a:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <ff_thr_lo>
    1b7e:	89 17       	cp	r24, r25
    1b80:	08 f0       	brcs	.+2      	; 0x1b84 <main+0xd0c>
    1b82:	aa c1       	rjmp	.+852    	; 0x1ed8 <main+0x1060>
    1b84:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    1b88:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    1b8c:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    1b90:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b94:	81 7f       	andi	r24, 0xF1	; 241
    1b96:	82 60       	ori	r24, 0x02	; 2
    1b98:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1b9c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ba0:	86 70       	andi	r24, 0x06	; 6
    1ba2:	82 30       	cpi	r24, 0x02	; 2
    1ba4:	21 f5       	brne	.+72     	; 0x1bee <main+0xd76>
    1ba6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1baa:	83 fd       	sbrc	r24, 3
    1bac:	a7 c1       	rjmp	.+846    	; 0x1efc <main+0x1084>
    1bae:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1bb2:	85 60       	ori	r24, 0x05	; 5
    1bb4:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1bb8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1bbc:	8f 7e       	andi	r24, 0xEF	; 239
    1bbe:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1bc2:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1bc6:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <frz_damper_lo>
    1bca:	98 17       	cp	r25, r24
    1bcc:	28 f4       	brcc	.+10     	; 0x1bd8 <main+0xd60>
    1bce:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1bd2:	80 62       	ori	r24, 0x20	; 32
    1bd4:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1bd8:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1bdc:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <frz_damper_hi>
    1be0:	89 17       	cp	r24, r25
    1be2:	28 f4       	brcc	.+10     	; 0x1bee <main+0xd76>
    1be4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1be8:	8f 7d       	andi	r24, 0xDF	; 223
    1bea:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1bee:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1bf2:	8c 7f       	andi	r24, 0xFC	; 252
    1bf4:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1bf8:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1bfc:	8f 39       	cpi	r24, 0x9F	; 159
    1bfe:	20 f0       	brcs	.+8      	; 0x1c08 <main+0xd90>
    1c00:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c04:	84 ff       	sbrs	r24, 4
    1c06:	18 c0       	rjmp	.+48     	; 0x1c38 <main+0xdc0>
    1c08:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1c0c:	88 23       	and	r24, r24
    1c0e:	a1 f0       	breq	.+40     	; 0x1c38 <main+0xdc0>
    1c10:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c14:	82 ff       	sbrs	r24, 2
    1c16:	10 c0       	rjmp	.+32     	; 0x1c38 <main+0xdc0>
    1c18:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c1c:	81 7f       	andi	r24, 0xF1	; 241
    1c1e:	84 60       	ori	r24, 0x04	; 4
    1c20:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1c24:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1c28:	8a 7f       	andi	r24, 0xFA	; 250
    1c2a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1c2e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1c32:	88 60       	ori	r24, 0x08	; 8
    1c34:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1c38:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c3c:	82 ff       	sbrs	r24, 2
    1c3e:	1e c0       	rjmp	.+60     	; 0x1c7c <main+0xe04>
    1c40:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c44:	84 fd       	sbrc	r24, 4
    1c46:	1a c0       	rjmp	.+52     	; 0x1c7c <main+0xe04>
    1c48:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1c4c:	82 fd       	sbrc	r24, 2
    1c4e:	04 c0       	rjmp	.+8      	; 0x1c58 <main+0xde0>
    1c50:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c54:	80 fd       	sbrc	r24, 0
    1c56:	12 c0       	rjmp	.+36     	; 0x1c7c <main+0xe04>
    1c58:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    1c5c:	84 30       	cpi	r24, 0x04	; 4
    1c5e:	08 f0       	brcs	.+2      	; 0x1c62 <main+0xdea>
    1c60:	56 c1       	rjmp	.+684    	; 0x1f0e <main+0x1096>
    1c62:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1c66:	8f 39       	cpi	r24, 0x9F	; 159
    1c68:	48 f4       	brcc	.+18     	; 0x1c7c <main+0xe04>
    1c6a:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1c6e:	81 11       	cpse	r24, r1
    1c70:	05 c0       	rjmp	.+10     	; 0x1c7c <main+0xe04>
    1c72:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    1c76:	8f 5f       	subi	r24, 0xFF	; 255
    1c78:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    1c7c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c80:	81 7f       	andi	r24, 0xF1	; 241
    1c82:	88 60       	ori	r24, 0x08	; 8
    1c84:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1c88:	b0 92 fc 00 	sts	0x00FC, r11	; 0x8000fc <defrost_work_state>
    1c8c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1c90:	82 7c       	andi	r24, 0xC2	; 194
    1c92:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1c96:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1c9a:	82 fd       	sbrc	r24, 2
    1c9c:	45 c1       	rjmp	.+650    	; 0x1f28 <main+0x10b0>
    1c9e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ca2:	81 60       	ori	r24, 0x01	; 1
    1ca4:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1ca8:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1cac:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <frz_fan_hi>
    1cb0:	98 17       	cp	r25, r24
    1cb2:	c0 f4       	brcc	.+48     	; 0x1ce4 <main+0xe6c>
    1cb4:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    1cb8:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    1cbc:	89 2b       	or	r24, r25
    1cbe:	91 f4       	brne	.+36     	; 0x1ce4 <main+0xe6c>
    1cc0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1cc4:	8c 70       	andi	r24, 0x0C	; 12
    1cc6:	71 f0       	breq	.+28     	; 0x1ce4 <main+0xe6c>
    1cc8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1ccc:	83 fd       	sbrc	r24, 3
    1cce:	30 c1       	rjmp	.+608    	; 0x1f30 <main+0x10b8>
    1cd0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1cd4:	80 61       	ori	r24, 0x10	; 16
    1cd6:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1cda:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1cde:	80 62       	ori	r24, 0x20	; 32
    1ce0:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1ce4:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1ce8:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <frz_fan_lo>
    1cec:	98 17       	cp	r25, r24
    1cee:	68 f0       	brcs	.+26     	; 0x1d0a <main+0xe92>
    1cf0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1cf4:	8c 70       	andi	r24, 0x0C	; 12
    1cf6:	49 f0       	breq	.+18     	; 0x1d0a <main+0xe92>
    1cf8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1cfc:	8f 7c       	andi	r24, 0xCF	; 207
    1cfe:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1d02:	10 93 ca 00 	sts	0x00CA, r17	; 0x8000ca <timer_16_d+0x1>
    1d06:	00 93 c9 00 	sts	0x00C9, r16	; 0x8000c9 <timer_16_d>
    1d0a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1d0e:	8c 7f       	andi	r24, 0xFC	; 252
    1d10:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1d14:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1d18:	88 23       	and	r24, r24
    1d1a:	09 f4       	brne	.+2      	; 0x1d1e <main+0xea6>
    1d1c:	0d c1       	rjmp	.+538    	; 0x1f38 <main+0x10c0>
    1d1e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1d22:	83 ff       	sbrs	r24, 3
    1d24:	0b c0       	rjmp	.+22     	; 0x1d3c <main+0xec4>
    1d26:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1d2a:	81 7f       	andi	r24, 0xF1	; 241
    1d2c:	88 60       	ori	r24, 0x08	; 8
    1d2e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1d32:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1d36:	82 7f       	andi	r24, 0xF2	; 242
    1d38:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1d3c:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1d40:	83 30       	cpi	r24, 0x03	; 3
    1d42:	09 f0       	breq	.+2      	; 0x1d46 <main+0xece>
    1d44:	42 c1       	rjmp	.+644    	; 0x1fca <main+0x1152>
    1d46:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1d4a:	83 30       	cpi	r24, 0x03	; 3
    1d4c:	09 f0       	breq	.+2      	; 0x1d50 <main+0xed8>
    1d4e:	3d c1       	rjmp	.+634    	; 0x1fca <main+0x1152>
    1d50:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d54:	89 70       	andi	r24, 0x09	; 9
    1d56:	09 f0       	breq	.+2      	; 0x1d5a <main+0xee2>
    1d58:	38 c1       	rjmp	.+624    	; 0x1fca <main+0x1152>
    1d5a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1d5e:	80 62       	ori	r24, 0x20	; 32
    1d60:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1d64:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1d68:	81 ff       	sbrs	r24, 1
    1d6a:	33 c1       	rjmp	.+614    	; 0x1fd2 <main+0x115a>
    1d6c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1d70:	80 64       	ori	r24, 0x40	; 64
    1d72:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1d76:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1d7a:	88 30       	cpi	r24, 0x08	; 8
    1d7c:	08 f4       	brcc	.+2      	; 0x1d80 <main+0xf08>
    1d7e:	f3 c9       	rjmp	.-3098   	; 0x1166 <main+0x2ee>
    1d80:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1d84:	80 ff       	sbrs	r24, 0
    1d86:	29 c1       	rjmp	.+594    	; 0x1fda <main+0x1162>
    1d88:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1d8c:	81 fd       	sbrc	r24, 1
    1d8e:	25 c1       	rjmp	.+586    	; 0x1fda <main+0x1162>
    1d90:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1d94:	8b 34       	cpi	r24, 0x4B	; 75
    1d96:	08 f4       	brcc	.+2      	; 0x1d9a <main+0xf22>
    1d98:	20 c1       	rjmp	.+576    	; 0x1fda <main+0x1162>
    1d9a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d9e:	84 fd       	sbrc	r24, 4
    1da0:	1c c1       	rjmp	.+568    	; 0x1fda <main+0x1162>
    1da2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1da6:	84 60       	ori	r24, 0x04	; 4
    1da8:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1dac:	dc c9       	rjmp	.-3144   	; 0x1166 <main+0x2ee>
    1dae:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1db2:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1db6:	88 37       	cpi	r24, 0x78	; 120
    1db8:	91 05       	cpc	r25, r1
    1dba:	08 f4       	brcc	.+2      	; 0x1dbe <main+0xf46>
    1dbc:	e5 cd       	rjmp	.-1078   	; 0x1988 <main+0xb10>
    1dbe:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1dc2:	82 71       	andi	r24, 0x12	; 18
    1dc4:	80 31       	cpi	r24, 0x10	; 16
    1dc6:	09 f0       	breq	.+2      	; 0x1dca <main+0xf52>
    1dc8:	df cd       	rjmp	.-1090   	; 0x1988 <main+0xb10>
    1dca:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1dce:	81 fd       	sbrc	r24, 1
    1dd0:	db cd       	rjmp	.-1098   	; 0x1988 <main+0xb10>
    1dd2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1dd6:	80 fd       	sbrc	r24, 0
    1dd8:	d7 cd       	rjmp	.-1106   	; 0x1988 <main+0xb10>
    1dda:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1dde:	82 60       	ori	r24, 0x02	; 2
    1de0:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1de4:	8f e0       	ldi	r24, 0x0F	; 15
    1de6:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1dea:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    1dee:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1df2:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1df6:	8e 7f       	andi	r24, 0xFE	; 254
    1df8:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
    1dfc:	c5 cd       	rjmp	.-1142   	; 0x1988 <main+0xb10>
    1dfe:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1e02:	e3 70       	andi	r30, 0x03	; 3
    1e04:	f0 e0       	ldi	r31, 0x00	; 0
    1e06:	e4 59       	subi	r30, 0x94	; 148
    1e08:	ff 4f       	sbci	r31, 0xFF	; 255
    1e0a:	80 81       	ld	r24, Z
    1e0c:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    1e10:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1e14:	e3 70       	andi	r30, 0x03	; 3
    1e16:	f0 e0       	ldi	r31, 0x00	; 0
    1e18:	e4 59       	subi	r30, 0x94	; 148
    1e1a:	ff 4f       	sbci	r31, 0xFF	; 255
    1e1c:	80 81       	ld	r24, Z
    1e1e:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    1e22:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1e26:	8c 50       	subi	r24, 0x0C	; 12
    1e28:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    1e2c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1e30:	87 50       	subi	r24, 0x07	; 7
    1e32:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    1e36:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1e3a:	86 51       	subi	r24, 0x16	; 22
    1e3c:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    1e40:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1e44:	81 51       	subi	r24, 0x11	; 17
    1e46:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    1e4a:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    1e4e:	88 23       	and	r24, r24
    1e50:	51 f0       	breq	.+20     	; 0x1e66 <main+0xfee>
    1e52:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1e56:	81 11       	cpse	r24, r1
    1e58:	06 c0       	rjmp	.+12     	; 0x1e66 <main+0xfee>
    1e5a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1e5e:	86 7d       	andi	r24, 0xD6	; 214
    1e60:	81 60       	ori	r24, 0x01	; 1
    1e62:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1e66:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1e6a:	88 23       	and	r24, r24
    1e6c:	69 f0       	breq	.+26     	; 0x1e88 <main+0x1010>
    1e6e:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1e72:	81 11       	cpse	r24, r1
    1e74:	09 c0       	rjmp	.+18     	; 0x1e88 <main+0x1010>
    1e76:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1e7a:	8a 7e       	andi	r24, 0xEA	; 234
    1e7c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1e80:	90 92 d4 00 	sts	0x00D4, r9	; 0x8000d4 <door_close_cnt3>
    1e84:	d0 93 d6 00 	sts	0x00D6, r29	; 0x8000d6 <door_close_cnt1>
    1e88:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1e8c:	80 ff       	sbrs	r24, 0
    1e8e:	19 c0       	rjmp	.+50     	; 0x1ec2 <main+0x104a>
    1e90:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1e94:	88 23       	and	r24, r24
    1e96:	21 f0       	breq	.+8      	; 0x1ea0 <main+0x1028>
    1e98:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1e9c:	8b 34       	cpi	r24, 0x4B	; 75
    1e9e:	88 f4       	brcc	.+34     	; 0x1ec2 <main+0x104a>
    1ea0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ea4:	84 60       	ori	r24, 0x04	; 4
    1ea6:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1eaa:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1eae:	80 ff       	sbrs	r24, 0
    1eb0:	0c c0       	rjmp	.+24     	; 0x1eca <main+0x1052>
    1eb2:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1eb6:	81 11       	cpse	r24, r1
    1eb8:	08 c0       	rjmp	.+16     	; 0x1eca <main+0x1052>
    1eba:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ebe:	80 61       	ori	r24, 0x10	; 16
    1ec0:	80 cd       	rjmp	.-1280   	; 0x19c2 <main+0xb4a>
    1ec2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ec6:	8b 7f       	andi	r24, 0xFB	; 251
    1ec8:	ee cf       	rjmp	.-36     	; 0x1ea6 <main+0x102e>
    1eca:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ece:	8f 7e       	andi	r24, 0xEF	; 239
    1ed0:	78 cd       	rjmp	.-1296   	; 0x19c2 <main+0xb4a>
    1ed2:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    1ed6:	20 ce       	rjmp	.-960    	; 0x1b18 <main+0xca0>
    1ed8:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1edc:	81 7f       	andi	r24, 0xF1	; 241
    1ede:	84 60       	ori	r24, 0x04	; 4
    1ee0:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1ee4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1ee8:	8a 7c       	andi	r24, 0xCA	; 202
    1eea:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1eee:	f0 92 cc 00 	sts	0x00CC, r15	; 0x8000cc <timer_16_c+0x1>
    1ef2:	e0 92 cb 00 	sts	0x00CB, r14	; 0x8000cb <timer_16_c>
    1ef6:	a0 92 fc 00 	sts	0x00FC, r10	; 0x8000fc <defrost_work_state>
    1efa:	50 ce       	rjmp	.-864    	; 0x1b9c <main+0xd24>
    1efc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f00:	81 60       	ori	r24, 0x01	; 1
    1f02:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1f06:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f0a:	8b 7e       	andi	r24, 0xEB	; 235
    1f0c:	58 ce       	rjmp	.-848    	; 0x1bbe <main+0xd46>
    1f0e:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1f12:	8f 39       	cpi	r24, 0x9F	; 159
    1f14:	08 f4       	brcc	.+2      	; 0x1f18 <main+0x10a0>
    1f16:	b2 ce       	rjmp	.-668    	; 0x1c7c <main+0xe04>
    1f18:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1f1c:	88 23       	and	r24, r24
    1f1e:	09 f4       	brne	.+2      	; 0x1f22 <main+0x10aa>
    1f20:	ad ce       	rjmp	.-678    	; 0x1c7c <main+0xe04>
    1f22:	10 92 17 01 	sts	0x0117, r1	; 0x800117 <defrost_retry_cnt>
    1f26:	aa ce       	rjmp	.-684    	; 0x1c7c <main+0xe04>
    1f28:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f2c:	8e 7f       	andi	r24, 0xFE	; 254
    1f2e:	ba ce       	rjmp	.-652    	; 0x1ca4 <main+0xe2c>
    1f30:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f34:	8f 7e       	andi	r24, 0xEF	; 239
    1f36:	cf ce       	rjmp	.-610    	; 0x1cd6 <main+0xe5e>
    1f38:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f3c:	83 ff       	sbrs	r24, 3
    1f3e:	fe ce       	rjmp	.-516    	; 0x1d3c <main+0xec4>
    1f40:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f44:	87 7f       	andi	r24, 0xF7	; 247
    1f46:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1f4a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1f4e:	83 7f       	andi	r24, 0xF3	; 243
    1f50:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1f54:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f58:	8f 7d       	andi	r24, 0xDF	; 223
    1f5a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1f5e:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1f62:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1f66:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1f6a:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1f6e:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <frz_exit_thr>
    1f72:	98 17       	cp	r25, r24
    1f74:	e0 f0       	brcs	.+56     	; 0x1fae <main+0x1136>
    1f76:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    1f7a:	8a 38       	cpi	r24, 0x8A	; 138
    1f7c:	c0 f0       	brcs	.+48     	; 0x1fae <main+0x1136>
    1f7e:	10 92 b9 00 	sts	0x00B9, r1	; 0x8000b9 <precool_time_val>
    1f82:	10 92 b5 00 	sts	0x00B5, r1	; 0x8000b5 <comp_run_min>
    1f86:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1f8a:	8f 7c       	andi	r24, 0xCF	; 207
    1f8c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1f90:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1f94:	82 fd       	sbrc	r24, 2
    1f96:	15 c0       	rjmp	.+42     	; 0x1fc2 <main+0x114a>
    1f98:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f9c:	81 60       	ori	r24, 0x01	; 1
    1f9e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1fa2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    1fa6:	8b 7f       	andi	r24, 0xFB	; 251
    1fa8:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <mode_state>
    1fac:	c7 ce       	rjmp	.-626    	; 0x1d3c <main+0xec4>
    1fae:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1fb2:	82 50       	subi	r24, 0x02	; 2
    1fb4:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1fb8:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1fbc:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1fc0:	e2 cf       	rjmp	.-60     	; 0x1f86 <main+0x110e>
    1fc2:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1fc6:	8e 7f       	andi	r24, 0xFE	; 254
    1fc8:	ea cf       	rjmp	.-44     	; 0x1f9e <main+0x1126>
    1fca:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1fce:	8f 7d       	andi	r24, 0xDF	; 223
    1fd0:	c7 ce       	rjmp	.-626    	; 0x1d60 <main+0xee8>
    1fd2:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1fd6:	8f 7b       	andi	r24, 0xBF	; 191
    1fd8:	cc ce       	rjmp	.-616    	; 0x1d72 <main+0xefa>
    1fda:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1fde:	8b 7f       	andi	r24, 0xFB	; 251
    1fe0:	e3 ce       	rjmp	.-570    	; 0x1da8 <main+0xf30>
    1fe2:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1fe6:	81 60       	ori	r24, 0x01	; 1
    1fe8:	ed c8       	rjmp	.-3622   	; 0x11c4 <main+0x34c>
    1fea:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1fee:	84 60       	ori	r24, 0x04	; 4
    1ff0:	f8 c8       	rjmp	.-3600   	; 0x11e2 <main+0x36a>
    1ff2:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1ff6:	88 60       	ori	r24, 0x08	; 8
    1ff8:	03 c9       	rjmp	.-3578   	; 0x1200 <main+0x388>
    1ffa:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1ffe:	80 61       	ori	r24, 0x10	; 16
    2000:	0e c9       	rjmp	.-3556   	; 0x121e <main+0x3a6>
    2002:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    2006:	83 36       	cpi	r24, 0x63	; 99
    2008:	08 f0       	brcs	.+2      	; 0x200c <main+0x1194>
    200a:	21 c9       	rjmp	.-3518   	; 0x124e <main+0x3d6>
    200c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2010:	8f 7b       	andi	r24, 0xBF	; 191
    2012:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    2016:	d0 93 df 00 	sts	0x00DF, r29	; 0x8000df <high_temp_mute>
    201a:	19 c9       	rjmp	.-3534   	; 0x124e <main+0x3d6>
    201c:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2020:	8b 7f       	andi	r24, 0xFB	; 251
    2022:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2026:	42 c9       	rjmp	.-3452   	; 0x12ac <main+0x434>
    2028:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    202c:	80 68       	ori	r24, 0x80	; 128
    202e:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    2032:	c0 92 17 01 	sts	0x0117, r12	; 0x800117 <defrost_retry_cnt>
    2036:	44 c9       	rjmp	.-3448   	; 0x12c0 <main+0x448>
    2038:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    203c:	89 7f       	andi	r24, 0xF9	; 249
    203e:	71 c9       	rjmp	.-3358   	; 0x1322 <main+0x4aa>
    2040:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    2044:	8e 7f       	andi	r24, 0xFE	; 254
    2046:	7c c9       	rjmp	.-3336   	; 0x1340 <main+0x4c8>
    2048:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    204c:	8d 7f       	andi	r24, 0xFD	; 253
    204e:	9e c9       	rjmp	.-3268   	; 0x138c <main+0x514>
    2050:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    2054:	82 60       	ori	r24, 0x02	; 2
    2056:	e0 c9       	rjmp	.-3136   	; 0x1418 <main+0x5a0>
    2058:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    205c:	82 60       	ori	r24, 0x02	; 2
    205e:	e6 c9       	rjmp	.-3124   	; 0x142c <main+0x5b4>
    2060:	c0 93 04 01 	sts	0x0104, r28	; 0x800104 <disp_seg>
    2064:	c0 93 05 01 	sts	0x0105, r28	; 0x800105 <disp_seg+0x1>
    2068:	c0 93 06 01 	sts	0x0106, r28	; 0x800106 <disp_seg+0x2>
    206c:	c0 93 07 01 	sts	0x0107, r28	; 0x800107 <disp_seg+0x3>
    2070:	c0 93 08 01 	sts	0x0108, r28	; 0x800108 <disp_seg+0x4>
    2074:	c0 93 09 01 	sts	0x0109, r28	; 0x800109 <disp_seg+0x5>
    2078:	c0 93 0a 01 	sts	0x010A, r28	; 0x80010a <disp_seg+0x6>
    207c:	c0 93 0b 01 	sts	0x010B, r28	; 0x80010b <disp_seg+0x7>
    2080:	8e e1       	ldi	r24, 0x1E	; 30
    2082:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2086:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    208a:	82 30       	cpi	r24, 0x02	; 2
    208c:	81 f1       	breq	.+96     	; 0x20ee <main+0x1276>
    208e:	83 30       	cpi	r24, 0x03	; 3
    2090:	91 f1       	breq	.+100    	; 0x20f6 <main+0x127e>
    2092:	81 30       	cpi	r24, 0x01	; 1
    2094:	a1 f5       	brne	.+104    	; 0x20fe <main+0x1286>
    2096:	8f e0       	ldi	r24, 0x0F	; 15
    2098:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    209c:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    20a0:	81 ff       	sbrs	r24, 1
    20a2:	03 c0       	rjmp	.+6      	; 0x20aa <main+0x1232>
    20a4:	8d e1       	ldi	r24, 0x1D	; 29
    20a6:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    20aa:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    20ae:	82 ff       	sbrs	r24, 2
    20b0:	03 c0       	rjmp	.+6      	; 0x20b8 <main+0x1240>
    20b2:	8e e1       	ldi	r24, 0x1E	; 30
    20b4:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    20b8:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    20bc:	80 ff       	sbrs	r24, 0
    20be:	03 c0       	rjmp	.+6      	; 0x20c6 <main+0x124e>
    20c0:	8c e1       	ldi	r24, 0x1C	; 28
    20c2:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    20c6:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    20ca:	81 30       	cpi	r24, 0x01	; 1
    20cc:	e1 f0       	breq	.+56     	; 0x2106 <main+0x128e>
    20ce:	82 30       	cpi	r24, 0x02	; 2
    20d0:	09 f4       	brne	.+2      	; 0x20d4 <main+0x125c>
    20d2:	e7 c0       	rjmp	.+462    	; 0x22a2 <main+0x142a>
    20d4:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    20d8:	81 11       	cpse	r24, r1
    20da:	f6 c0       	rjmp	.+492    	; 0x22c8 <main+0x1450>
    20dc:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    20e0:	8f 7e       	andi	r24, 0xEF	; 239
    20e2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    20e6:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    20ea:	80 61       	ori	r24, 0x10	; 16
    20ec:	14 c0       	rjmp	.+40     	; 0x2116 <main+0x129e>
    20ee:	8f e0       	ldi	r24, 0x0F	; 15
    20f0:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    20f4:	d3 cf       	rjmp	.-90     	; 0x209c <main+0x1224>
    20f6:	8f e0       	ldi	r24, 0x0F	; 15
    20f8:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    20fc:	cf cf       	rjmp	.-98     	; 0x209c <main+0x1224>
    20fe:	8f e0       	ldi	r24, 0x0F	; 15
    2100:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2104:	cb cf       	rjmp	.-106    	; 0x209c <main+0x1224>
    2106:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    210a:	80 61       	ori	r24, 0x10	; 16
    210c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2110:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    2114:	8f 7e       	andi	r24, 0xEF	; 239
    2116:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    211a:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    211e:	80 61       	ori	r24, 0x10	; 16
    2120:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2124:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    2128:	81 30       	cpi	r24, 0x01	; 1
    212a:	09 f0       	breq	.+2      	; 0x212e <main+0x12b6>
    212c:	de c0       	rjmp	.+444    	; 0x22ea <main+0x1472>
    212e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2132:	83 ff       	sbrs	r24, 3
    2134:	05 c0       	rjmp	.+10     	; 0x2140 <main+0x12c8>
    2136:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    213a:	80 6e       	ori	r24, 0xE0	; 224
    213c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2140:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2144:	82 ff       	sbrs	r24, 2
    2146:	05 c0       	rjmp	.+10     	; 0x2152 <main+0x12da>
    2148:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    214c:	80 6e       	ori	r24, 0xE0	; 224
    214e:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2152:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2156:	80 ff       	sbrs	r24, 0
    2158:	05 c0       	rjmp	.+10     	; 0x2164 <main+0x12ec>
    215a:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    215e:	80 6e       	ori	r24, 0xE0	; 224
    2160:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2164:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2168:	84 ff       	sbrs	r24, 4
    216a:	05 c0       	rjmp	.+10     	; 0x2176 <main+0x12fe>
    216c:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2170:	80 6e       	ori	r24, 0xE0	; 224
    2172:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2176:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    217a:	87 ff       	sbrs	r24, 7
    217c:	05 c0       	rjmp	.+10     	; 0x2188 <main+0x1310>
    217e:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    2182:	80 6e       	ori	r24, 0xE0	; 224
    2184:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    2188:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    218c:	86 fd       	sbrc	r24, 6
    218e:	04 c0       	rjmp	.+8      	; 0x2198 <main+0x1320>
    2190:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    2194:	86 ff       	sbrs	r24, 6
    2196:	cf c0       	rjmp	.+414    	; 0x2336 <main+0x14be>
    2198:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    219c:	8d 7f       	andi	r24, 0xFD	; 253
    219e:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    21a2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    21a6:	88 23       	and	r24, r24
    21a8:	21 f0       	breq	.+8      	; 0x21b2 <main+0x133a>
    21aa:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    21ae:	82 ff       	sbrs	r24, 2
    21b0:	05 c0       	rjmp	.+10     	; 0x21bc <main+0x1344>
    21b2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    21b6:	81 72       	andi	r24, 0x21	; 33
    21b8:	09 f4       	brne	.+2      	; 0x21bc <main+0x1344>
    21ba:	c1 c0       	rjmp	.+386    	; 0x233e <main+0x14c6>
    21bc:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    21c0:	82 60       	ori	r24, 0x02	; 2
    21c2:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    21c6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    21ca:	85 ff       	sbrs	r24, 5
    21cc:	bc c0       	rjmp	.+376    	; 0x2346 <main+0x14ce>
    21ce:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    21d2:	8b 7f       	andi	r24, 0xFB	; 251
    21d4:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    21d8:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    21dc:	88 60       	ori	r24, 0x08	; 8
    21de:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    21e2:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    21e6:	88 60       	ori	r24, 0x08	; 8
    21e8:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    21ec:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    21f0:	88 60       	ori	r24, 0x08	; 8
    21f2:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    21f6:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    21fa:	88 60       	ori	r24, 0x08	; 8
    21fc:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2200:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    2204:	80 ff       	sbrs	r24, 0
    2206:	a3 c0       	rjmp	.+326    	; 0x234e <main+0x14d6>
    2208:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    220c:	8b 7f       	andi	r24, 0xFB	; 251
    220e:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2212:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
    2216:	88 60       	ori	r24, 0x08	; 8
    2218:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    221c:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    2220:	88 60       	ori	r24, 0x08	; 8
    2222:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    2226:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    222a:	88 60       	ori	r24, 0x08	; 8
    222c:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2230:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    2234:	88 60       	ori	r24, 0x08	; 8
    2236:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    223a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    223e:	81 72       	andi	r24, 0x21	; 33
    2240:	81 32       	cpi	r24, 0x21	; 33
    2242:	09 f0       	breq	.+2      	; 0x2246 <main+0x13ce>
    2244:	88 c0       	rjmp	.+272    	; 0x2356 <main+0x14de>
    2246:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    224a:	82 30       	cpi	r24, 0x02	; 2
    224c:	09 f0       	breq	.+2      	; 0x2250 <main+0x13d8>
    224e:	83 c0       	rjmp	.+262    	; 0x2356 <main+0x14de>
    2250:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    2254:	83 7f       	andi	r24, 0xF3	; 243
    2256:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    225a:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    225e:	88 60       	ori	r24, 0x08	; 8
    2260:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2264:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    2268:	88 60       	ori	r24, 0x08	; 8
    226a:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    226e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2272:	83 7f       	andi	r24, 0xF3	; 243
    2274:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2278:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
    227c:	87 7f       	andi	r24, 0xF7	; 247
    227e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2282:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    2286:	87 7f       	andi	r24, 0xF7	; 247
    2288:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    228c:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2290:	88 60       	ori	r24, 0x08	; 8
    2292:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2296:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    229a:	88 60       	ori	r24, 0x08	; 8
    229c:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    22a0:	c7 c8       	rjmp	.-3698   	; 0x1430 <main+0x5b8>
    22a2:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    22a6:	80 61       	ori	r24, 0x10	; 16
    22a8:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    22ac:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    22b0:	80 61       	ori	r24, 0x10	; 16
    22b2:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    22b6:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    22ba:	80 61       	ori	r24, 0x10	; 16
    22bc:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    22c0:	8f e0       	ldi	r24, 0x0F	; 15
    22c2:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    22c6:	2e cf       	rjmp	.-420    	; 0x2124 <main+0x12ac>
    22c8:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    22cc:	80 61       	ori	r24, 0x10	; 16
    22ce:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    22d2:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    22d6:	80 61       	ori	r24, 0x10	; 16
    22d8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    22dc:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    22e0:	8f 7e       	andi	r24, 0xEF	; 239
    22e2:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    22e6:	8d e1       	ldi	r24, 0x1D	; 29
    22e8:	ec cf       	rjmp	.-40     	; 0x22c2 <main+0x144a>
    22ea:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    22ee:	81 11       	cpse	r24, r1
    22f0:	58 cf       	rjmp	.-336    	; 0x21a2 <main+0x132a>
    22f2:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    22f6:	8f 71       	andi	r24, 0x1F	; 31
    22f8:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    22fc:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2300:	8f 71       	andi	r24, 0x1F	; 31
    2302:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2306:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    230a:	8f 71       	andi	r24, 0x1F	; 31
    230c:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2310:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    2314:	8f 71       	andi	r24, 0x1F	; 31
    2316:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    231a:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    231e:	8f 71       	andi	r24, 0x1F	; 31
    2320:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2324:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    2328:	8f 71       	andi	r24, 0x1F	; 31
    232a:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    232e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    2332:	81 11       	cpse	r24, r1
    2334:	31 cf       	rjmp	.-414    	; 0x2198 <main+0x1320>
    2336:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    233a:	82 60       	ori	r24, 0x02	; 2
    233c:	30 cf       	rjmp	.-416    	; 0x219e <main+0x1326>
    233e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2342:	8d 7f       	andi	r24, 0xFD	; 253
    2344:	3e cf       	rjmp	.-388    	; 0x21c2 <main+0x134a>
    2346:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    234a:	8c 60       	ori	r24, 0x0C	; 12
    234c:	48 cf       	rjmp	.-368    	; 0x21de <main+0x1366>
    234e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2352:	84 60       	ori	r24, 0x04	; 4
    2354:	5c cf       	rjmp	.-328    	; 0x220e <main+0x1396>
    2356:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    235a:	85 ff       	sbrs	r24, 5
    235c:	26 c0       	rjmp	.+76     	; 0x23aa <main+0x1532>
    235e:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    2362:	82 30       	cpi	r24, 0x02	; 2
    2364:	11 f5       	brne	.+68     	; 0x23aa <main+0x1532>
    2366:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    236a:	83 7f       	andi	r24, 0xF3	; 243
    236c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2370:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    2374:	88 60       	ori	r24, 0x08	; 8
    2376:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    237a:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    237e:	88 60       	ori	r24, 0x08	; 8
    2380:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2384:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2388:	87 7f       	andi	r24, 0xF7	; 247
    238a:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    238e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    2392:	84 60       	ori	r24, 0x04	; 4
    2394:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2398:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
    239c:	88 60       	ori	r24, 0x08	; 8
    239e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    23a2:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    23a6:	88 60       	ori	r24, 0x08	; 8
    23a8:	6f cf       	rjmp	.-290    	; 0x2288 <main+0x1410>
    23aa:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    23ae:	80 ff       	sbrs	r24, 0
    23b0:	1c c0       	rjmp	.+56     	; 0x23ea <main+0x1572>
    23b2:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    23b6:	82 30       	cpi	r24, 0x02	; 2
    23b8:	c1 f4       	brne	.+48     	; 0x23ea <main+0x1572>
    23ba:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    23be:	8c 60       	ori	r24, 0x0C	; 12
    23c0:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    23c4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    23c8:	88 60       	ori	r24, 0x08	; 8
    23ca:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    23ce:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    23d2:	88 60       	ori	r24, 0x08	; 8
    23d4:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    23d8:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    23dc:	8b 7f       	andi	r24, 0xFB	; 251
    23de:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    23e2:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    23e6:	88 60       	ori	r24, 0x08	; 8
    23e8:	45 cf       	rjmp	.-374    	; 0x2274 <main+0x13fc>
    23ea:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    23ee:	81 72       	andi	r24, 0x21	; 33
    23f0:	81 32       	cpi	r24, 0x21	; 33
    23f2:	59 f5       	brne	.+86     	; 0x244a <main+0x15d2>
    23f4:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    23f8:	81 30       	cpi	r24, 0x01	; 1
    23fa:	39 f5       	brne	.+78     	; 0x244a <main+0x15d2>
    23fc:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    2400:	83 7f       	andi	r24, 0xF3	; 243
    2402:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2406:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    240a:	87 7f       	andi	r24, 0xF7	; 247
    240c:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2410:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    2414:	87 7f       	andi	r24, 0xF7	; 247
    2416:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    241a:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    241e:	83 7f       	andi	r24, 0xF3	; 243
    2420:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2424:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
    2428:	87 7f       	andi	r24, 0xF7	; 247
    242a:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    242e:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
    2432:	87 7f       	andi	r24, 0xF7	; 247
    2434:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    2438:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    243c:	87 7f       	andi	r24, 0xF7	; 247
    243e:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2442:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
    2446:	87 7f       	andi	r24, 0xF7	; 247
    2448:	29 cf       	rjmp	.-430    	; 0x229c <main+0x1424>
    244a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    244e:	85 ff       	sbrs	r24, 5
    2450:	12 c0       	rjmp	.+36     	; 0x2476 <main+0x15fe>
    2452:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    2456:	81 30       	cpi	r24, 0x01	; 1
    2458:	71 f4       	brne	.+28     	; 0x2476 <main+0x15fe>
    245a:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    245e:	83 7f       	andi	r24, 0xF3	; 243
    2460:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2464:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    2468:	87 7f       	andi	r24, 0xF7	; 247
    246a:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    246e:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    2472:	87 7f       	andi	r24, 0xF7	; 247
    2474:	85 cf       	rjmp	.-246    	; 0x2380 <main+0x1508>
    2476:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <mode_state>
    247a:	80 fd       	sbrc	r24, 0
    247c:	02 c0       	rjmp	.+4      	; 0x2482 <main+0x160a>
    247e:	0c 94 18 0a 	jmp	0x1430	; 0x1430 <main+0x5b8>
    2482:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    2486:	81 30       	cpi	r24, 0x01	; 1
    2488:	11 f0       	breq	.+4      	; 0x248e <main+0x1616>
    248a:	0c 94 18 0a 	jmp	0x1430	; 0x1430 <main+0x5b8>
    248e:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    2492:	8c 60       	ori	r24, 0x0C	; 12
    2494:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2498:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    249c:	88 60       	ori	r24, 0x08	; 8
    249e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    24a2:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    24a6:	88 60       	ori	r24, 0x08	; 8
    24a8:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    24ac:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    24b0:	8b 7f       	andi	r24, 0xFB	; 251
    24b2:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    24b6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    24ba:	88 60       	ori	r24, 0x08	; 8
    24bc:	b1 cf       	rjmp	.-158    	; 0x2420 <main+0x15a8>
    24be:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    24c2:	2f 3f       	cpi	r18, 0xFF	; 255
    24c4:	81 f0       	breq	.+32     	; 0x24e6 <main+0x166e>
    24c6:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    24ca:	fc 01       	movw	r30, r24
    24cc:	e7 51       	subi	r30, 0x17	; 23
    24ce:	ff 4f       	sbci	r31, 0xFF	; 255
    24d0:	40 81       	ld	r20, Z
    24d2:	30 e0       	ldi	r19, 0x00	; 0
    24d4:	2f 5f       	subi	r18, 0xFF	; 255
    24d6:	3f 4f       	sbci	r19, 0xFF	; 255
    24d8:	42 17       	cp	r20, r18
    24da:	13 06       	cpc	r1, r19
    24dc:	21 f0       	breq	.+8      	; 0x24e6 <main+0x166e>
    24de:	18 f0       	brcs	.+6      	; 0x24e6 <main+0x166e>
    24e0:	20 81       	ld	r18, Z
    24e2:	21 50       	subi	r18, 0x01	; 1
    24e4:	20 83       	st	Z, r18
    24e6:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    24ea:	22 23       	and	r18, r18
    24ec:	11 f4       	brne	.+4      	; 0x24f2 <main+0x167a>
    24ee:	0c 94 6a 0a 	jmp	0x14d4	; 0x14d4 <main+0x65c>
    24f2:	fc 01       	movw	r30, r24
    24f4:	e7 51       	subi	r30, 0x17	; 23
    24f6:	ff 4f       	sbci	r31, 0xFF	; 255
    24f8:	40 81       	ld	r20, Z
    24fa:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    24fe:	21 50       	subi	r18, 0x01	; 1
    2500:	33 0b       	sbc	r19, r19
    2502:	42 17       	cp	r20, r18
    2504:	13 06       	cpc	r1, r19
    2506:	10 f0       	brcs	.+4      	; 0x250c <main+0x1694>
    2508:	0c 94 6a 0a 	jmp	0x14d4	; 0x14d4 <main+0x65c>
    250c:	20 81       	ld	r18, Z
    250e:	2f 5f       	subi	r18, 0xFF	; 255
    2510:	0c 94 69 0a 	jmp	0x14d2	; 0x14d2 <main+0x65a>
    2514:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2518:	8f 7d       	andi	r24, 0xDF	; 223
    251a:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    251e:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <test_timer>
    2522:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2526:	8f 71       	andi	r24, 0x1F	; 31
    2528:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    252c:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    2530:	8c 77       	andi	r24, 0x7C	; 124
    2532:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
    2536:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    253a:	8f 7b       	andi	r24, 0xBF	; 191
    253c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2540:	0c 94 a1 0a 	jmp	0x1542	; 0x1542 <main+0x6ca>
    2544:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    2548:	8d 7f       	andi	r24, 0xFD	; 253
    254a:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    254e:	21 c8       	rjmp	.-4030   	; 0x1592 <main+0x71a>
    2550:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    2554:	48 c8       	rjmp	.-3952   	; 0x15e6 <main+0x76e>
    2556:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    255a:	84 fd       	sbrc	r24, 4
    255c:	4d c8       	rjmp	.-3942   	; 0x15f8 <main+0x780>
    255e:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2562:	81 30       	cpi	r24, 0x01	; 1
    2564:	09 f4       	brne	.+2      	; 0x2568 <main+0x16f0>
    2566:	48 c8       	rjmp	.-3952   	; 0x15f8 <main+0x780>
    2568:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    256c:	8f 5f       	subi	r24, 0xFF	; 255
    256e:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    2572:	42 c8       	rjmp	.-3964   	; 0x15f8 <main+0x780>
    2574:	10 92 1f 01 	sts	0x011F, r1	; 0x80011f <frz_temp_set>
    2578:	62 c8       	rjmp	.-3900   	; 0x163e <main+0x7c6>
    257a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    257e:	84 fd       	sbrc	r24, 4
    2580:	67 c8       	rjmp	.-3890   	; 0x1650 <main+0x7d8>
    2582:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2586:	81 30       	cpi	r24, 0x01	; 1
    2588:	09 f4       	brne	.+2      	; 0x258c <main+0x1714>
    258a:	62 c8       	rjmp	.-3900   	; 0x1650 <main+0x7d8>
    258c:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2590:	8f 5f       	subi	r24, 0xFF	; 255
    2592:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    2596:	5c c8       	rjmp	.-3912   	; 0x1650 <main+0x7d8>
    2598:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    259c:	8d c8       	rjmp	.-3814   	; 0x16b8 <main+0x840>
    259e:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
    25a2:	83 30       	cpi	r24, 0x03	; 3
    25a4:	09 f4       	brne	.+2      	; 0x25a8 <main+0x1730>
    25a6:	42 c0       	rjmp	.+132    	; 0x262c <main+0x17b4>
    25a8:	40 f4       	brcc	.+16     	; 0x25ba <main+0x1742>
    25aa:	81 30       	cpi	r24, 0x01	; 1
    25ac:	21 f1       	breq	.+72     	; 0x25f6 <main+0x177e>
    25ae:	82 30       	cpi	r24, 0x02	; 2
    25b0:	d9 f1       	breq	.+118    	; 0x2628 <main+0x17b0>
    25b2:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    25b6:	8e 7f       	andi	r24, 0xFE	; 254
    25b8:	32 c0       	rjmp	.+100    	; 0x261e <main+0x17a6>
    25ba:	84 30       	cpi	r24, 0x04	; 4
    25bc:	09 f4       	brne	.+2      	; 0x25c0 <main+0x1748>
    25be:	46 c0       	rjmp	.+140    	; 0x264c <main+0x17d4>
    25c0:	85 30       	cpi	r24, 0x05	; 5
    25c2:	b9 f7       	brne	.-18     	; 0x25b2 <main+0x173a>
    25c4:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    25c8:	8a 32       	cpi	r24, 0x2A	; 42
    25ca:	68 f4       	brcc	.+26     	; 0x25e6 <main+0x176e>
    25cc:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    25d0:	88 30       	cpi	r24, 0x08	; 8
    25d2:	08 f0       	brcs	.+2      	; 0x25d6 <main+0x175e>
    25d4:	47 c0       	rjmp	.+142    	; 0x2664 <main+0x17ec>
    25d6:	e0 91 8d 00 	lds	r30, 0x008D	; 0x80008d <proto_cnt_b>
    25da:	f0 e0       	ldi	r31, 0x00	; 0
    25dc:	e0 59       	subi	r30, 0x90	; 144
    25de:	ff 4f       	sbci	r31, 0xFF	; 255
    25e0:	80 81       	ld	r24, Z
    25e2:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    25e6:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    25ea:	80 fd       	sbrc	r24, 0
    25ec:	3d c0       	rjmp	.+122    	; 0x2668 <main+0x17f0>
    25ee:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    25f2:	8b 78       	andi	r24, 0x8B	; 139
    25f4:	a7 c8       	rjmp	.-3762   	; 0x1744 <main+0x8cc>
    25f6:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    25fa:	86 30       	cpi	r24, 0x06	; 6
    25fc:	08 f0       	brcs	.+2      	; 0x2600 <main+0x1788>
    25fe:	9f c8       	rjmp	.-3778   	; 0x173e <main+0x8c6>
    2600:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
    2604:	80 31       	cpi	r24, 0x10	; 16
    2606:	70 f4       	brcc	.+28     	; 0x2624 <main+0x17ac>
    2608:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
    260c:	f0 e0       	ldi	r31, 0x00	; 0
    260e:	e8 58       	subi	r30, 0x88	; 136
    2610:	ff 4f       	sbci	r31, 0xFF	; 255
    2612:	80 81       	ld	r24, Z
    2614:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2618:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    261c:	80 64       	ori	r24, 0x40	; 64
    261e:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2622:	e1 cf       	rjmp	.-62     	; 0x25e6 <main+0x176e>
    2624:	80 e0       	ldi	r24, 0x00	; 0
    2626:	f6 cf       	rjmp	.-20     	; 0x2614 <main+0x179c>
    2628:	8a ea       	ldi	r24, 0xAA	; 170
    262a:	f4 cf       	rjmp	.-24     	; 0x2614 <main+0x179c>
    262c:	80 91 78 00 	lds	r24, 0x0078	; 0x800078 <proto_buf>
    2630:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2634:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2638:	80 95       	com	r24
    263a:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    263e:	81 e0       	ldi	r24, 0x01	; 1
    2640:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
    2644:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2648:	80 65       	ori	r24, 0x50	; 80
    264a:	e9 cf       	rjmp	.-46     	; 0x261e <main+0x17a6>
    264c:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
    2650:	8f 77       	andi	r24, 0x7F	; 127
    2652:	80 93 88 00 	sts	0x0088, r24	; 0x800088 <proto_tick_snap>
    2656:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    265a:	88 23       	and	r24, r24
    265c:	b9 f3       	breq	.-18     	; 0x264c <main+0x17d4>
    265e:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    2662:	d8 cf       	rjmp	.-80     	; 0x2614 <main+0x179c>
    2664:	80 e0       	ldi	r24, 0x00	; 0
    2666:	bd cf       	rjmp	.-134    	; 0x25e2 <main+0x176a>
    2668:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    266c:	80 73       	andi	r24, 0x30	; 48
    266e:	51 f4       	brne	.+20     	; 0x2684 <main+0x180c>
    2670:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2674:	84 60       	ori	r24, 0x04	; 4
    2676:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    267a:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    267e:	80 95       	com	r24
    2680:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    2684:	55 9a       	sbi	0x0a, 5	; 10
    2686:	60 c8       	rjmp	.-3904   	; 0x1748 <main+0x8d0>
    2688:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    268c:	81 60       	ori	r24, 0x01	; 1
    268e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2692:	8e e1       	ldi	r24, 0x1E	; 30
    2694:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    2698:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
    269c:	81 e0       	ldi	r24, 0x01	; 1
    269e:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    26a2:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    26a6:	80 fd       	sbrc	r24, 0
    26a8:	02 c0       	rjmp	.+4      	; 0x26ae <main+0x1836>
    26aa:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b4>
    26ae:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    26b2:	8f 7b       	andi	r24, 0xBF	; 191
    26b4:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    26b8:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    26bc:	82 30       	cpi	r24, 0x02	; 2
    26be:	09 f4       	brne	.+2      	; 0x26c2 <main+0x184a>
    26c0:	3f c0       	rjmp	.+126    	; 0x2740 <main+0x18c8>
    26c2:	30 f5       	brcc	.+76     	; 0x2710 <main+0x1898>
    26c4:	30 e0       	ldi	r19, 0x00	; 0
    26c6:	20 e0       	ldi	r18, 0x00	; 0
    26c8:	81 30       	cpi	r24, 0x01	; 1
    26ca:	11 f0       	breq	.+4      	; 0x26d0 <main+0x1858>
    26cc:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    26d0:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    26d4:	86 95       	lsr	r24
    26d6:	81 70       	andi	r24, 0x01	; 1
    26d8:	81 95       	neg	r24
    26da:	f9 01       	movw	r30, r18
    26dc:	ec 5f       	subi	r30, 0xFC	; 252
    26de:	fe 4f       	sbci	r31, 0xFE	; 254
    26e0:	80 83       	st	Z, r24
    26e2:	2f 5f       	subi	r18, 0xFF	; 255
    26e4:	3f 4f       	sbci	r19, 0xFF	; 255
    26e6:	28 30       	cpi	r18, 0x08	; 8
    26e8:	31 05       	cpc	r19, r1
    26ea:	91 f7       	brne	.-28     	; 0x26d0 <main+0x1858>
    26ec:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    26f0:	84 ff       	sbrs	r24, 4
    26f2:	02 c0       	rjmp	.+4      	; 0x26f8 <main+0x1880>
    26f4:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    26f8:	40 e0       	ldi	r20, 0x00	; 0
    26fa:	60 e0       	ldi	r22, 0x00	; 0
    26fc:	8f ef       	ldi	r24, 0xFF	; 255
    26fe:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    2702:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    2706:	80 61       	ori	r24, 0x10	; 16
    2708:	80 93 a1 00 	sts	0x00A1, r24	; 0x8000a1 <test_init_flags>
    270c:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2710:	83 30       	cpi	r24, 0x03	; 3
    2712:	89 f1       	breq	.+98     	; 0x2776 <main+0x18fe>
    2714:	84 30       	cpi	r24, 0x04	; 4
    2716:	11 f0       	breq	.+4      	; 0x271c <main+0x18a4>
    2718:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    271c:	8f ef       	ldi	r24, 0xFF	; 255
    271e:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2722:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2726:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    272a:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    272e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2732:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    2736:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    273a:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    273e:	17 c0       	rjmp	.+46     	; 0x276e <main+0x18f6>
    2740:	8f ef       	ldi	r24, 0xFF	; 255
    2742:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2746:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    274a:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    274e:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2752:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2756:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    275a:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    275e:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2762:	87 ef       	ldi	r24, 0xF7	; 247
    2764:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2768:	8b ef       	ldi	r24, 0xFB	; 251
    276a:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    276e:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2772:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2776:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    277a:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    277e:	85 30       	cpi	r24, 0x05	; 5
    2780:	09 f4       	brne	.+2      	; 0x2784 <main+0x190c>
    2782:	4b c0       	rjmp	.+150    	; 0x281a <main+0x19a2>
    2784:	08 f0       	brcs	.+2      	; 0x2788 <main+0x1910>
    2786:	41 c0       	rjmp	.+130    	; 0x280a <main+0x1992>
    2788:	83 30       	cpi	r24, 0x03	; 3
    278a:	09 f4       	brne	.+2      	; 0x278e <main+0x1916>
    278c:	4b c0       	rjmp	.+150    	; 0x2824 <main+0x19ac>
    278e:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <adc_temp_val>
    2792:	8e 31       	cpi	r24, 0x1E	; 30
    2794:	08 f0       	brcs	.+2      	; 0x2798 <main+0x1920>
    2796:	58 c0       	rjmp	.+176    	; 0x2848 <main+0x19d0>
    2798:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg+0x2>
    279c:	98 60       	ori	r25, 0x08	; 8
    279e:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg+0x2>
    27a2:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    27a6:	9c 60       	ori	r25, 0x0C	; 12
    27a8:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    27ac:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    27b0:	98 60       	ori	r25, 0x08	; 8
    27b2:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    27b6:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    27ba:	98 60       	ori	r25, 0x08	; 8
    27bc:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    27c0:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    27c4:	80 ff       	sbrs	r24, 0
    27c6:	34 c0       	rjmp	.+104    	; 0x2830 <main+0x19b8>
    27c8:	98 60       	ori	r25, 0x08	; 8
    27ca:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    27ce:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    27d2:	81 ff       	sbrs	r24, 1
    27d4:	2f c0       	rjmp	.+94     	; 0x2834 <main+0x19bc>
    27d6:	98 60       	ori	r25, 0x08	; 8
    27d8:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    27dc:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    27e0:	82 ff       	sbrs	r24, 2
    27e2:	2a c0       	rjmp	.+84     	; 0x2838 <main+0x19c0>
    27e4:	94 60       	ori	r25, 0x04	; 4
    27e6:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    27ea:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    27ee:	83 ff       	sbrs	r24, 3
    27f0:	25 c0       	rjmp	.+74     	; 0x283c <main+0x19c4>
    27f2:	98 60       	ori	r25, 0x08	; 8
    27f4:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    27f8:	84 ff       	sbrs	r24, 4
    27fa:	22 c0       	rjmp	.+68     	; 0x2840 <main+0x19c8>
    27fc:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2800:	88 60       	ori	r24, 0x08	; 8
    2802:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2806:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    280a:	87 30       	cpi	r24, 0x07	; 7
    280c:	71 f0       	breq	.+28     	; 0x282a <main+0x19b2>
    280e:	89 30       	cpi	r24, 0x09	; 9
    2810:	09 f0       	breq	.+2      	; 0x2814 <main+0x199c>
    2812:	bd cf       	rjmp	.-134    	; 0x278e <main+0x1916>
    2814:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <test_sensor+0x2>
    2818:	02 c0       	rjmp	.+4      	; 0x281e <main+0x19a6>
    281a:	80 91 e6 00 	lds	r24, 0x00E6	; 0x8000e6 <test_sensor+0x1>
    281e:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <adc_temp_val>
    2822:	b5 cf       	rjmp	.-150    	; 0x278e <main+0x1916>
    2824:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <test_sensor>
    2828:	fa cf       	rjmp	.-12     	; 0x281e <main+0x19a6>
    282a:	80 91 e8 00 	lds	r24, 0x00E8	; 0x8000e8 <test_sensor+0x3>
    282e:	f7 cf       	rjmp	.-18     	; 0x281e <main+0x19a6>
    2830:	97 7f       	andi	r25, 0xF7	; 247
    2832:	cb cf       	rjmp	.-106    	; 0x27ca <main+0x1952>
    2834:	97 7f       	andi	r25, 0xF7	; 247
    2836:	d0 cf       	rjmp	.-96     	; 0x27d8 <main+0x1960>
    2838:	9b 7f       	andi	r25, 0xFB	; 251
    283a:	d5 cf       	rjmp	.-86     	; 0x27e6 <main+0x196e>
    283c:	97 7f       	andi	r25, 0xF7	; 247
    283e:	da cf       	rjmp	.-76     	; 0x27f4 <main+0x197c>
    2840:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2844:	87 7f       	andi	r24, 0xF7	; 247
    2846:	dd cf       	rjmp	.-70     	; 0x2802 <main+0x198a>
    2848:	8e 51       	subi	r24, 0x1E	; 30
    284a:	90 91 0a 01 	lds	r25, 0x010A	; 0x80010a <disp_seg+0x6>
    284e:	98 60       	ori	r25, 0x08	; 8
    2850:	90 93 0a 01 	sts	0x010A, r25	; 0x80010a <disp_seg+0x6>
    2854:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    2858:	98 60       	ori	r25, 0x08	; 8
    285a:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    285e:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2862:	94 60       	ori	r25, 0x04	; 4
    2864:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    2868:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    286c:	98 60       	ori	r25, 0x08	; 8
    286e:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    2872:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    2876:	98 60       	ori	r25, 0x08	; 8
    2878:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    287c:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    2880:	80 ff       	sbrs	r24, 0
    2882:	21 c0       	rjmp	.+66     	; 0x28c6 <main+0x1a4e>
    2884:	97 7f       	andi	r25, 0xF7	; 247
    2886:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    288a:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    288e:	81 ff       	sbrs	r24, 1
    2890:	1c c0       	rjmp	.+56     	; 0x28ca <main+0x1a52>
    2892:	97 7f       	andi	r25, 0xF7	; 247
    2894:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    2898:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    289c:	82 ff       	sbrs	r24, 2
    289e:	17 c0       	rjmp	.+46     	; 0x28ce <main+0x1a56>
    28a0:	9b 7f       	andi	r25, 0xFB	; 251
    28a2:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    28a6:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    28aa:	83 ff       	sbrs	r24, 3
    28ac:	12 c0       	rjmp	.+36     	; 0x28d2 <main+0x1a5a>
    28ae:	97 7f       	andi	r25, 0xF7	; 247
    28b0:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    28b4:	84 ff       	sbrs	r24, 4
    28b6:	0f c0       	rjmp	.+30     	; 0x28d6 <main+0x1a5e>
    28b8:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    28bc:	87 7f       	andi	r24, 0xF7	; 247
    28be:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    28c2:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    28c6:	98 60       	ori	r25, 0x08	; 8
    28c8:	de cf       	rjmp	.-68     	; 0x2886 <main+0x1a0e>
    28ca:	98 60       	ori	r25, 0x08	; 8
    28cc:	e3 cf       	rjmp	.-58     	; 0x2894 <main+0x1a1c>
    28ce:	94 60       	ori	r25, 0x04	; 4
    28d0:	e8 cf       	rjmp	.-48     	; 0x28a2 <main+0x1a2a>
    28d2:	98 60       	ori	r25, 0x08	; 8
    28d4:	ed cf       	rjmp	.-38     	; 0x28b0 <main+0x1a38>
    28d6:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    28da:	88 60       	ori	r24, 0x08	; 8
    28dc:	f0 cf       	rjmp	.-32     	; 0x28be <main+0x1a46>

000028de <__tablejump2__>:
    28de:	ee 0f       	add	r30, r30
    28e0:	ff 1f       	adc	r31, r31
    28e2:	05 90       	lpm	r0, Z+
    28e4:	f4 91       	lpm	r31, Z
    28e6:	e0 2d       	mov	r30, r0
    28e8:	09 94       	ijmp

000028ea <_exit>:
    28ea:	f8 94       	cli

000028ec <__stop_program>:
    28ec:	ff cf       	rjmp	.-2      	; 0x28ec <__stop_program>
