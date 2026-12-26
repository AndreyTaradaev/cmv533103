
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
     168:	ec e9       	ldi	r30, 0x9C	; 156
     16a:	fd e2       	ldi	r31, 0x2D	; 45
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
     182:	ae 34       	cpi	r26, 0x4E	; 78
     184:	b2 07       	cpc	r27, r18
     186:	e1 f7       	brne	.-8      	; 0x180 <.do_clear_bss_loop>
     188:	0e 94 3c 07 	call	0xe78	; 0xe78 <main>
     18c:	0c 94 cc 16 	jmp	0x2d98	; 0x2d98 <_exit>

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
     1f4:	ca 5c       	subi	r28, 0xCA	; 202
     1f6:	de 4f       	sbci	r29, 0xFE	; 254
     1f8:	00 23       	and	r16, r16
     1fa:	e9 f0       	breq	.+58     	; 0x236 <button_scan_poll+0x5c>
     1fc:	90 91 28 01 	lds	r25, 0x0128	; 0x800128 <state_flags>
     200:	91 fd       	sbrc	r25, 1
     202:	04 c0       	rjmp	.+8      	; 0x20c <button_scan_poll+0x32>
     204:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <sensor_status>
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
     264:	90 91 b4 00 	lds	r25, 0x00B4	; 0x8000b4 <btn_edge_flags>
     268:	98 2b       	or	r25, r24
     26a:	90 93 b4 00 	sts	0x00B4, r25	; 0x8000b4 <btn_edge_flags>
     26e:	90 91 b3 00 	lds	r25, 0x00B3	; 0x8000b3 <btn_latch_flags>
     272:	89 2b       	or	r24, r25
     274:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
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
     28e:	ce e2       	ldi	r28, 0x2E	; 46
     290:	d1 e0       	ldi	r29, 0x01	; 1
     292:	86 30       	cpi	r24, 0x06	; 6
     294:	09 f0       	breq	.+2      	; 0x298 <button_scan_poll+0xbe>
     296:	b0 cf       	rjmp	.-160    	; 0x1f8 <button_scan_poll+0x1e>
     298:	c2 e3       	ldi	r28, 0x32	; 50
     29a:	d1 e0       	ldi	r29, 0x01	; 1
     29c:	ad cf       	rjmp	.-166    	; 0x1f8 <button_scan_poll+0x1e>

0000029e <update_timers_1sec>:
     29e:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <sec_cnt>
     2a2:	8f 5f       	subi	r24, 0xFF	; 255
     2a4:	80 93 e4 00 	sts	0x00E4, r24	; 0x8000e4 <sec_cnt>
     2a8:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <reset_state_flag>
     2ac:	88 23       	and	r24, r24
     2ae:	29 f0       	breq	.+10     	; 0x2ba <update_timers_1sec+0x1c>
     2b0:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <reset_state_flag>
     2b4:	81 50       	subi	r24, 0x01	; 1
     2b6:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <reset_state_flag>
     2ba:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
     2be:	81 11       	cpse	r24, r1
     2c0:	ec c1       	rjmp	.+984    	; 0x69a <__stack+0x23b>
     2c2:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     2c6:	81 72       	andi	r24, 0x21	; 33
     2c8:	19 f0       	breq	.+6      	; 0x2d0 <update_timers_1sec+0x32>
     2ca:	82 e0       	ldi	r24, 0x02	; 2
     2cc:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <defrost_tmr4>
     2d0:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     2d4:	81 11       	cpse	r24, r1
     2d6:	e5 c1       	rjmp	.+970    	; 0x6a2 <__stack+0x243>
     2d8:	81 e0       	ldi	r24, 0x01	; 1
     2da:	80 93 9b 00 	sts	0x009B, r24	; 0x80009b <buzzer_timer>
     2de:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <timer_16_a>
     2e2:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <timer_16_a+0x1>
     2e6:	89 2b       	or	r24, r25
     2e8:	49 f0       	breq	.+18     	; 0x2fc <update_timers_1sec+0x5e>
     2ea:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <timer_16_a>
     2ee:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <timer_16_a+0x1>
     2f2:	01 97       	sbiw	r24, 0x01	; 1
     2f4:	90 93 d2 00 	sts	0x00D2, r25	; 0x8000d2 <timer_16_a+0x1>
     2f8:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <timer_16_a>
     2fc:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
     300:	80 ff       	sbrs	r24, 0
     302:	d3 c1       	rjmp	.+934    	; 0x6aa <__stack+0x24b>
     304:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     308:	8f 3f       	cpi	r24, 0xFF	; 255
     30a:	09 f4       	brne	.+2      	; 0x30e <update_timers_1sec+0x70>
     30c:	ce c1       	rjmp	.+924    	; 0x6aa <__stack+0x24b>
     30e:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     312:	8f 5f       	subi	r24, 0xFF	; 255
     314:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <btn1_hold_timer>
     318:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
     31c:	81 ff       	sbrs	r24, 1
     31e:	c8 c1       	rjmp	.+912    	; 0x6b0 <__stack+0x251>
     320:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     324:	8f 3f       	cpi	r24, 0xFF	; 255
     326:	09 f4       	brne	.+2      	; 0x32a <update_timers_1sec+0x8c>
     328:	c3 c1       	rjmp	.+902    	; 0x6b0 <__stack+0x251>
     32a:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     32e:	8f 5f       	subi	r24, 0xFF	; 255
     330:	80 93 a5 00 	sts	0x00A5, r24	; 0x8000a5 <btn2_hold_timer>
     334:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_lock_cnt>
     338:	88 23       	and	r24, r24
     33a:	29 f0       	breq	.+10     	; 0x346 <update_timers_1sec+0xa8>
     33c:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_lock_cnt>
     340:	81 50       	subi	r24, 0x01	; 1
     342:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <defrost_lock_cnt>
     346:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     34a:	8f 3f       	cpi	r24, 0xFF	; 255
     34c:	29 f0       	breq	.+10     	; 0x358 <update_timers_1sec+0xba>
     34e:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     352:	8f 5f       	subi	r24, 0xFF	; 255
     354:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <test_hold_cnt>
     358:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
     35c:	80 ff       	sbrs	r24, 0
     35e:	05 c0       	rjmp	.+10     	; 0x36a <update_timers_1sec+0xcc>
     360:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <test_elapsed>
     364:	8f 5f       	subi	r24, 0xFF	; 255
     366:	80 93 a3 00 	sts	0x00A3, r24	; 0x8000a3 <test_elapsed>
     36a:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     36e:	86 70       	andi	r24, 0x06	; 6
     370:	82 30       	cpi	r24, 0x02	; 2
     372:	39 f4       	brne	.+14     	; 0x382 <update_timers_1sec+0xe4>
     374:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     378:	84 60       	ori	r24, 0x04	; 4
     37a:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     37e:	10 92 b8 00 	sts	0x00B8, r1	; 0x8000b8 <heating_time_cnt>
     382:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     386:	82 fd       	sbrc	r24, 2
     388:	1d c0       	rjmp	.+58     	; 0x3c4 <update_timers_1sec+0x126>
     38a:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     38e:	80 ff       	sbrs	r24, 0
     390:	19 c0       	rjmp	.+50     	; 0x3c4 <update_timers_1sec+0x126>
     392:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     396:	82 fd       	sbrc	r24, 2
     398:	15 c0       	rjmp	.+42     	; 0x3c4 <update_timers_1sec+0x126>
     39a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     39e:	82 fd       	sbrc	r24, 2
     3a0:	11 c0       	rjmp	.+34     	; 0x3c4 <update_timers_1sec+0x126>
     3a2:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_d>
     3a6:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_d+0x1>
     3aa:	07 97       	sbiw	r24, 0x07	; 7
     3ac:	58 f0       	brcs	.+22     	; 0x3c4 <update_timers_1sec+0x126>
     3ae:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     3b2:	84 60       	ori	r24, 0x04	; 4
     3b4:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     3b8:	10 92 b8 00 	sts	0x00B8, r1	; 0x8000b8 <heating_time_cnt>
     3bc:	10 92 cc 00 	sts	0x00CC, r1	; 0x8000cc <timer_16_d+0x1>
     3c0:	10 92 cb 00 	sts	0x00CB, r1	; 0x8000cb <timer_16_d>
     3c4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     3c8:	82 fd       	sbrc	r24, 2
     3ca:	75 c1       	rjmp	.+746    	; 0x6b6 <__stack+0x257>
     3cc:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     3d0:	80 ff       	sbrs	r24, 0
     3d2:	71 c1       	rjmp	.+738    	; 0x6b6 <__stack+0x257>
     3d4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     3d8:	82 fd       	sbrc	r24, 2
     3da:	6d c1       	rjmp	.+730    	; 0x6b6 <__stack+0x257>
     3dc:	82 e3       	ldi	r24, 0x32	; 50
     3de:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <stage_timeout_val>
     3e2:	84 e0       	ldi	r24, 0x04	; 4
     3e4:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <timing_param_1>
     3e8:	88 e0       	ldi	r24, 0x08	; 8
     3ea:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <timing_param_2>
     3ee:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     3f2:	82 ff       	sbrs	r24, 2
     3f4:	10 c0       	rjmp	.+32     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3f6:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     3fa:	80 ff       	sbrs	r24, 0
     3fc:	0c c0       	rjmp	.+24     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3fe:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <defrost_counter>
     402:	89 31       	cpi	r24, 0x19	; 25
     404:	40 f0       	brcs	.+16     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     406:	82 e0       	ldi	r24, 0x02	; 2
     408:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <defrost_flag_2>
     40c:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     410:	88 60       	ori	r24, 0x08	; 8
     412:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
     416:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <timer_16_c>
     41a:	90 91 ce 00 	lds	r25, 0x00CE	; 0x8000ce <timer_16_c+0x1>
     41e:	89 2b       	or	r24, r25
     420:	69 f0       	breq	.+26     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     422:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     426:	80 ff       	sbrs	r24, 0
     428:	09 c0       	rjmp	.+18     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     42a:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <timer_16_c>
     42e:	90 91 ce 00 	lds	r25, 0x00CE	; 0x8000ce <timer_16_c+0x1>
     432:	01 97       	sbiw	r24, 0x01	; 1
     434:	90 93 ce 00 	sts	0x00CE, r25	; 0x8000ce <timer_16_c+0x1>
     438:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <timer_16_c>
     43c:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_d>
     440:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_d+0x1>
     444:	89 2b       	or	r24, r25
     446:	49 f0       	breq	.+18     	; 0x45a <__LOCK_REGION_LENGTH__+0x5a>
     448:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_d>
     44c:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_d+0x1>
     450:	01 97       	sbiw	r24, 0x01	; 1
     452:	90 93 cc 00 	sts	0x00CC, r25	; 0x8000cc <timer_16_d+0x1>
     456:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <timer_16_d>
     45a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     45e:	80 fd       	sbrc	r24, 0
     460:	32 c1       	rjmp	.+612    	; 0x6c6 <__stack+0x267>
     462:	8a e0       	ldi	r24, 0x0A	; 10
     464:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <door_close_cnt1>
     468:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt4>
     46c:	81 11       	cpse	r24, r1
     46e:	2f c1       	rjmp	.+606    	; 0x6ce <__stack+0x26f>
     470:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     474:	80 64       	ori	r24, 0x40	; 64
     476:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
     47a:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     47e:	81 fd       	sbrc	r24, 1
     480:	2a c1       	rjmp	.+596    	; 0x6d6 <__stack+0x277>
     482:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <uptime_hi>
     486:	84 35       	cpi	r24, 0x54	; 84
     488:	48 f0       	brcs	.+18     	; 0x49c <__stack+0x3d>
     48a:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <uptime_hi>
     48e:	90 91 c4 00 	lds	r25, 0x00C4	; 0x8000c4 <uptime_lo>
     492:	84 55       	subi	r24, 0x54	; 84
     494:	90 36       	cpi	r25, 0x60	; 96
     496:	a0 f4       	brcc	.+40     	; 0x4c0 <__stack+0x61>
     498:	81 30       	cpi	r24, 0x01	; 1
     49a:	90 f4       	brcc	.+36     	; 0x4c0 <__stack+0x61>
     49c:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     4a0:	82 fd       	sbrc	r24, 2
     4a2:	0e c0       	rjmp	.+28     	; 0x4c0 <__stack+0x61>
     4a4:	80 91 c4 00 	lds	r24, 0x00C4	; 0x8000c4 <uptime_lo>
     4a8:	8f 5f       	subi	r24, 0xFF	; 255
     4aa:	80 93 c4 00 	sts	0x00C4, r24	; 0x8000c4 <uptime_lo>
     4ae:	80 91 c4 00 	lds	r24, 0x00C4	; 0x8000c4 <uptime_lo>
     4b2:	81 11       	cpse	r24, r1
     4b4:	05 c0       	rjmp	.+10     	; 0x4c0 <__stack+0x61>
     4b6:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <uptime_hi>
     4ba:	8f 5f       	subi	r24, 0xFF	; 255
     4bc:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <uptime_hi>
     4c0:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <sec_cnt>
     4c4:	80 ff       	sbrs	r24, 0
     4c6:	05 c0       	rjmp	.+10     	; 0x4d2 <__stack+0x73>
     4c8:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
     4cc:	80 61       	ori	r24, 0x10	; 16
     4ce:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <event_flags>
     4d2:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
     4d6:	81 11       	cpse	r24, r1
     4d8:	0e c1       	rjmp	.+540    	; 0x6f6 <__stack+0x297>
     4da:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
     4de:	8f 7d       	andi	r24, 0xDF	; 223
     4e0:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <flags_0202>
     4e4:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <sec_cnt>
     4e8:	8e 31       	cpi	r24, 0x1E	; 30
     4ea:	48 f0       	brcs	.+18     	; 0x4fe <__stack+0x9f>
     4ec:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
     4f0:	80 fd       	sbrc	r24, 0
     4f2:	05 c0       	rjmp	.+10     	; 0x4fe <__stack+0x9f>
     4f4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
     4f8:	82 60       	ori	r24, 0x02	; 2
     4fa:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
     4fe:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <sec_cnt>
     502:	8c 33       	cpi	r24, 0x3C	; 60
     504:	08 f4       	brcc	.+2      	; 0x508 <__stack+0xa9>
     506:	a1 c1       	rjmp	.+834    	; 0x84a <__stack+0x3eb>
     508:	10 92 e4 00 	sts	0x00E4, r1	; 0x8000e4 <sec_cnt>
     50c:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <min_cnt>
     510:	8f 5f       	subi	r24, 0xFF	; 255
     512:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <min_cnt>
     516:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
     51a:	82 ff       	sbrs	r24, 2
     51c:	09 c0       	rjmp	.+18     	; 0x530 <__stack+0xd1>
     51e:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
     522:	8f 30       	cpi	r24, 0x0F	; 15
     524:	28 f4       	brcc	.+10     	; 0x530 <__stack+0xd1>
     526:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
     52a:	8f 5f       	subi	r24, 0xFF	; 255
     52c:	80 93 9d 00 	sts	0x009D, r24	; 0x80009d <start_delay_15>
     530:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     534:	83 fd       	sbrc	r24, 3
     536:	e3 c0       	rjmp	.+454    	; 0x6fe <__stack+0x29f>
     538:	10 92 b8 00 	sts	0x00B8, r1	; 0x8000b8 <heating_time_cnt>
     53c:	80 91 b9 00 	lds	r24, 0x00B9	; 0x8000b9 <defrost_accum_min>
     540:	8c 33       	cpi	r24, 0x3C	; 60
     542:	08 f0       	brcs	.+2      	; 0x546 <__stack+0xe7>
     544:	e2 c0       	rjmp	.+452    	; 0x70a <__stack+0x2ab>
     546:	80 91 b9 00 	lds	r24, 0x00B9	; 0x8000b9 <defrost_accum_min>
     54a:	8f 5f       	subi	r24, 0xFF	; 255
     54c:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <defrost_accum_min>
     550:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
     554:	88 23       	and	r24, r24
     556:	29 f0       	breq	.+10     	; 0x562 <__stack+0x103>
     558:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
     55c:	81 50       	subi	r24, 0x01	; 1
     55e:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <defrost_work_state>
     562:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt3>
     566:	88 23       	and	r24, r24
     568:	09 f4       	brne	.+2      	; 0x56c <__stack+0x10d>
     56a:	de c0       	rjmp	.+444    	; 0x728 <__stack+0x2c9>
     56c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     570:	80 fd       	sbrc	r24, 0
     572:	da c0       	rjmp	.+436    	; 0x728 <__stack+0x2c9>
     574:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt3>
     578:	81 50       	subi	r24, 0x01	; 1
     57a:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt3>
     57e:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_close_cnt1>
     582:	88 23       	and	r24, r24
     584:	49 f0       	breq	.+18     	; 0x598 <__stack+0x139>
     586:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     58a:	80 ff       	sbrs	r24, 0
     58c:	05 c0       	rjmp	.+10     	; 0x598 <__stack+0x139>
     58e:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_close_cnt1>
     592:	81 50       	subi	r24, 0x01	; 1
     594:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <door_close_cnt1>
     598:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     59c:	80 fd       	sbrc	r24, 0
     59e:	d7 c0       	rjmp	.+430    	; 0x74e <__stack+0x2ef>
     5a0:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt4>
     5a4:	88 23       	and	r24, r24
     5a6:	29 f0       	breq	.+10     	; 0x5b2 <__stack+0x153>
     5a8:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt4>
     5ac:	81 50       	subi	r24, 0x01	; 1
     5ae:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt4>
     5b2:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     5b6:	82 fd       	sbrc	r24, 2
     5b8:	16 c0       	rjmp	.+44     	; 0x5e6 <__stack+0x187>
     5ba:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     5be:	86 fd       	sbrc	r24, 6
     5c0:	12 c0       	rjmp	.+36     	; 0x5e6 <__stack+0x187>
     5c2:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <defrost_tmr1>
     5c6:	88 23       	and	r24, r24
     5c8:	29 f0       	breq	.+10     	; 0x5d4 <__stack+0x175>
     5ca:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <defrost_tmr1>
     5ce:	81 50       	subi	r24, 0x01	; 1
     5d0:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <defrost_tmr1>
     5d4:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr3>
     5d8:	88 23       	and	r24, r24
     5da:	29 f0       	breq	.+10     	; 0x5e6 <__stack+0x187>
     5dc:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr3>
     5e0:	81 50       	subi	r24, 0x01	; 1
     5e2:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <defrost_tmr3>
     5e6:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     5ea:	80 ff       	sbrs	r24, 0
     5ec:	bb c0       	rjmp	.+374    	; 0x764 <__stack+0x305>
     5ee:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
     5f2:	80 33       	cpi	r24, 0x30	; 48
     5f4:	08 f0       	brcs	.+2      	; 0x5f8 <__stack+0x199>
     5f6:	b6 c0       	rjmp	.+364    	; 0x764 <__stack+0x305>
     5f8:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     5fc:	82 fd       	sbrc	r24, 2
     5fe:	b2 c0       	rjmp	.+356    	; 0x764 <__stack+0x305>
     600:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <defrost_tmr2>
     604:	88 23       	and	r24, r24
     606:	29 f0       	breq	.+10     	; 0x612 <__stack+0x1b3>
     608:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <defrost_tmr2>
     60c:	81 50       	subi	r24, 0x01	; 1
     60e:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <defrost_tmr2>
     612:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     616:	85 ff       	sbrs	r24, 5
     618:	a7 c0       	rjmp	.+334    	; 0x768 <__stack+0x309>
     61a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <sensor3_raw>
     61e:	85 38       	cpi	r24, 0x85	; 133
     620:	08 f0       	brcs	.+2      	; 0x624 <__stack+0x1c5>
     622:	a2 c0       	rjmp	.+324    	; 0x768 <__stack+0x309>
     624:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     628:	82 fd       	sbrc	r24, 2
     62a:	9e c0       	rjmp	.+316    	; 0x768 <__stack+0x309>
     62c:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr5>
     630:	88 23       	and	r24, r24
     632:	29 f0       	breq	.+10     	; 0x63e <__stack+0x1df>
     634:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr5>
     638:	81 50       	subi	r24, 0x01	; 1
     63a:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <defrost_tmr5>
     63e:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <alarm_blink_toggle>
     642:	88 23       	and	r24, r24
     644:	49 f0       	breq	.+18     	; 0x658 <__stack+0x1f9>
     646:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     64a:	89 70       	andi	r24, 0x09	; 9
     64c:	29 f0       	breq	.+10     	; 0x658 <__stack+0x1f9>
     64e:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <alarm_blink_toggle>
     652:	81 50       	subi	r24, 0x01	; 1
     654:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <alarm_blink_toggle>
     658:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <alarm_blink_phase>
     65c:	88 23       	and	r24, r24
     65e:	49 f0       	breq	.+18     	; 0x672 <__stack+0x213>
     660:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     664:	89 70       	andi	r24, 0x09	; 9
     666:	29 f0       	breq	.+10     	; 0x672 <__stack+0x213>
     668:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <alarm_blink_phase>
     66c:	81 50       	subi	r24, 0x01	; 1
     66e:	80 93 fd 00 	sts	0x00FD, r24	; 0x8000fd <alarm_blink_phase>
     672:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <alarm_blink_toggle>
     676:	81 30       	cpi	r24, 0x01	; 1
     678:	09 f0       	breq	.+2      	; 0x67c <__stack+0x21d>
     67a:	78 c0       	rjmp	.+240    	; 0x76c <__stack+0x30d>
     67c:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <alarm_blink_toggle>
     680:	8a e1       	ldi	r24, 0x1A	; 26
     682:	80 93 fd 00 	sts	0x00FD, r24	; 0x8000fd <alarm_blink_phase>
     686:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     68a:	82 ff       	sbrs	r24, 2
     68c:	74 c0       	rjmp	.+232    	; 0x776 <__stack+0x317>
     68e:	10 92 fd 00 	sts	0x00FD, r1	; 0x8000fd <alarm_blink_phase>
     692:	84 e2       	ldi	r24, 0x24	; 36
     694:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <alarm_blink_toggle>
     698:	6e c0       	rjmp	.+220    	; 0x776 <__stack+0x317>
     69a:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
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
     6b8:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <stage_timeout_val>
     6bc:	83 e0       	ldi	r24, 0x03	; 3
     6be:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <timing_param_1>
     6c2:	84 e0       	ldi	r24, 0x04	; 4
     6c4:	92 ce       	rjmp	.-732    	; 0x3ea <update_timers_1sec+0x14c>
     6c6:	86 e0       	ldi	r24, 0x06	; 6
     6c8:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt3>
     6cc:	cd ce       	rjmp	.-614    	; 0x468 <__stack+0x9>
     6ce:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     6d2:	8f 7b       	andi	r24, 0xBF	; 191
     6d4:	d0 ce       	rjmp	.-608    	; 0x476 <__stack+0x17>
     6d6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_open_timer>
     6da:	8c 33       	cpi	r24, 0x3C	; 60
     6dc:	28 f4       	brcc	.+10     	; 0x6e8 <__stack+0x289>
     6de:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_open_timer>
     6e2:	8f 5f       	subi	r24, 0xFF	; 255
     6e4:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_open_timer>
     6e8:	10 92 c4 00 	sts	0x00C4, r1	; 0x8000c4 <uptime_lo>
     6ec:	10 92 c3 00 	sts	0x00C3, r1	; 0x8000c3 <uptime_hi>
     6f0:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
     6f4:	e5 ce       	rjmp	.-566    	; 0x4c0 <__stack+0x61>
     6f6:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
     6fa:	81 50       	subi	r24, 0x01	; 1
     6fc:	f1 ce       	rjmp	.-542    	; 0x4e0 <__stack+0x81>
     6fe:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <heating_time_cnt>
     702:	8f 5f       	subi	r24, 0xFF	; 255
     704:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <heating_time_cnt>
     708:	19 cf       	rjmp	.-462    	; 0x53c <__stack+0xdd>
     70a:	10 92 b9 00 	sts	0x00B9, r1	; 0x8000b9 <defrost_accum_min>
     70e:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <defrost_counter>
     712:	8f 3f       	cpi	r24, 0xFF	; 255
     714:	31 f0       	breq	.+12     	; 0x722 <__stack+0x2c3>
     716:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <defrost_counter>
     71a:	8f 5f       	subi	r24, 0xFF	; 255
     71c:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <defrost_counter>
     720:	17 cf       	rjmp	.-466    	; 0x550 <__stack+0xf1>
     722:	10 92 18 01 	sts	0x0118, r1	; 0x800118 <defrost_counter>
     726:	14 cf       	rjmp	.-472    	; 0x550 <__stack+0xf1>
     728:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt3>
     72c:	81 11       	cpse	r24, r1
     72e:	27 cf       	rjmp	.-434    	; 0x57e <__stack+0x11f>
     730:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     734:	87 ff       	sbrs	r24, 7
     736:	23 cf       	rjmp	.-442    	; 0x57e <__stack+0x11f>
     738:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
     73c:	8f 77       	andi	r24, 0x7F	; 127
     73e:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
     742:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
     746:	80 61       	ori	r24, 0x10	; 16
     748:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
     74c:	18 cf       	rjmp	.-464    	; 0x57e <__stack+0x11f>
     74e:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <door_close_cnt2>
     752:	88 23       	and	r24, r24
     754:	09 f4       	brne	.+2      	; 0x758 <__stack+0x2f9>
     756:	2d cf       	rjmp	.-422    	; 0x5b2 <__stack+0x153>
     758:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <door_close_cnt2>
     75c:	81 50       	subi	r24, 0x01	; 1
     75e:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <door_close_cnt2>
     762:	27 cf       	rjmp	.-434    	; 0x5b2 <__stack+0x153>
     764:	8c e3       	ldi	r24, 0x3C	; 60
     766:	53 cf       	rjmp	.-346    	; 0x60e <__stack+0x1af>
     768:	85 e0       	ldi	r24, 0x05	; 5
     76a:	67 cf       	rjmp	.-306    	; 0x63a <__stack+0x1db>
     76c:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <alarm_blink_phase>
     770:	81 30       	cpi	r24, 0x01	; 1
     772:	09 f4       	brne	.+2      	; 0x776 <__stack+0x317>
     774:	8c cf       	rjmp	.-232    	; 0x68e <__stack+0x22f>
     776:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <work_minutes>
     77a:	88 30       	cpi	r24, 0x08	; 8
     77c:	98 f1       	brcs	.+102    	; 0x7e4 <__stack+0x385>
     77e:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     782:	81 fd       	sbrc	r24, 1
     784:	98 c0       	rjmp	.+304    	; 0x8b6 <__stack+0x457>
     786:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
     78a:	80 fd       	sbrc	r24, 0
     78c:	94 c0       	rjmp	.+296    	; 0x8b6 <__stack+0x457>
     78e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     792:	81 fd       	sbrc	r24, 1
     794:	90 c0       	rjmp	.+288    	; 0x8b6 <__stack+0x457>
     796:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_b>
     79a:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_b+0x1>
     79e:	01 96       	adiw	r24, 0x01	; 1
     7a0:	90 93 d0 00 	sts	0x00D0, r25	; 0x8000d0 <timer_16_b+0x1>
     7a4:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <timer_16_b>
     7a8:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_timer_lo>
     7ac:	88 23       	and	r24, r24
     7ae:	49 f0       	breq	.+18     	; 0x7c2 <__stack+0x363>
     7b0:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     7b4:	81 ff       	sbrs	r24, 1
     7b6:	05 c0       	rjmp	.+10     	; 0x7c2 <__stack+0x363>
     7b8:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_timer_lo>
     7bc:	81 50       	subi	r24, 0x01	; 1
     7be:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_timer_lo>
     7c2:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
     7c6:	87 ff       	sbrs	r24, 7
     7c8:	0d c0       	rjmp	.+26     	; 0x7e4 <__stack+0x385>
     7ca:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     7ce:	81 fd       	sbrc	r24, 1
     7d0:	77 c0       	rjmp	.+238    	; 0x8c0 <__stack+0x461>
     7d2:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <timer_16_comp>
     7d6:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <timer_16_comp+0x1>
     7da:	01 96       	adiw	r24, 0x01	; 1
     7dc:	90 93 c6 00 	sts	0x00C6, r25	; 0x8000c6 <timer_16_comp+0x1>
     7e0:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <timer_16_comp>
     7e4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     7e8:	85 ff       	sbrs	r24, 5
     7ea:	09 c0       	rjmp	.+18     	; 0x7fe <__stack+0x39f>
     7ec:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <comp_off_timer>
     7f0:	8f 3f       	cpi	r24, 0xFF	; 255
     7f2:	29 f0       	breq	.+10     	; 0x7fe <__stack+0x39f>
     7f4:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <comp_off_timer>
     7f8:	8f 5f       	subi	r24, 0xFF	; 255
     7fa:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <comp_off_timer>
     7fe:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_delay_cnt>
     802:	88 23       	and	r24, r24
     804:	29 f0       	breq	.+10     	; 0x810 <__stack+0x3b1>
     806:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_delay_cnt>
     80a:	81 50       	subi	r24, 0x01	; 1
     80c:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <defrost_delay_cnt>
     810:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <high_temp_mute>
     814:	88 23       	and	r24, r24
     816:	29 f0       	breq	.+10     	; 0x822 <__stack+0x3c3>
     818:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <high_temp_mute>
     81c:	81 50       	subi	r24, 0x01	; 1
     81e:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <high_temp_mute>
     822:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
     826:	8f 36       	cpi	r24, 0x6F	; 111
     828:	08 f0       	brcs	.+2      	; 0x82c <__stack+0x3cd>
     82a:	4f c0       	rjmp	.+158    	; 0x8ca <__stack+0x46b>
     82c:	10 92 e0 00 	sts	0x00E0, r1	; 0x8000e0 <temp_alarm_delay>
     830:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
     834:	80 ff       	sbrs	r24, 0
     836:	09 c0       	rjmp	.+18     	; 0x84a <__stack+0x3eb>
     838:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <test_timer>
     83c:	81 11       	cpse	r24, r1
     83e:	50 c0       	rjmp	.+160    	; 0x8e0 <__stack+0x481>
     840:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
     844:	88 60       	ori	r24, 0x08	; 8
     846:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
     84a:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <min_cnt>
     84e:	8c 33       	cpi	r24, 0x3C	; 60
     850:	88 f1       	brcs	.+98     	; 0x8b4 <__stack+0x455>
     852:	10 92 e3 00 	sts	0x00E3, r1	; 0x8000e3 <min_cnt>
     856:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
     85a:	80 68       	ori	r24, 0x80	; 128
     85c:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
     860:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <comp_run_min>
     864:	8f 3f       	cpi	r24, 0xFF	; 255
     866:	41 f0       	breq	.+16     	; 0x878 <__stack+0x419>
     868:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     86c:	82 fd       	sbrc	r24, 2
     86e:	04 c0       	rjmp	.+8      	; 0x878 <__stack+0x419>
     870:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     874:	81 72       	andi	r24, 0x21	; 33
     876:	d1 f1       	breq	.+116    	; 0x8ec <__stack+0x48d>
     878:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     87c:	82 ff       	sbrs	r24, 2
     87e:	08 c0       	rjmp	.+16     	; 0x890 <__stack+0x431>
     880:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <timing_param_1>
     884:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <precool_time_val>
     888:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <timing_param_2>
     88c:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <comp_run_min>
     890:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <work_minutes>
     894:	8f 3f       	cpi	r24, 0xFF	; 255
     896:	29 f0       	breq	.+10     	; 0x8a2 <__stack+0x443>
     898:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <work_minutes>
     89c:	8f 5f       	subi	r24, 0xFF	; 255
     89e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <work_minutes>
     8a2:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <high_temp_cnt>
     8a6:	8f 3f       	cpi	r24, 0xFF	; 255
     8a8:	29 f0       	breq	.+10     	; 0x8b4 <__stack+0x455>
     8aa:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <high_temp_cnt>
     8ae:	8f 5f       	subi	r24, 0xFF	; 255
     8b0:	80 93 e2 00 	sts	0x00E2, r24	; 0x8000e2 <high_temp_cnt>
     8b4:	08 95       	ret
     8b6:	10 92 d0 00 	sts	0x00D0, r1	; 0x8000d0 <timer_16_b+0x1>
     8ba:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <timer_16_b>
     8be:	74 cf       	rjmp	.-280    	; 0x7a8 <__stack+0x349>
     8c0:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <timer_16_comp+0x1>
     8c4:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <timer_16_comp>
     8c8:	8d cf       	rjmp	.-230    	; 0x7e4 <__stack+0x385>
     8ca:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <temp_alarm_delay>
     8ce:	8f 3f       	cpi	r24, 0xFF	; 255
     8d0:	09 f4       	brne	.+2      	; 0x8d4 <__stack+0x475>
     8d2:	ae cf       	rjmp	.-164    	; 0x830 <__stack+0x3d1>
     8d4:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <temp_alarm_delay>
     8d8:	8f 5f       	subi	r24, 0xFF	; 255
     8da:	80 93 e0 00 	sts	0x00E0, r24	; 0x8000e0 <temp_alarm_delay>
     8de:	a8 cf       	rjmp	.-176    	; 0x830 <__stack+0x3d1>
     8e0:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <test_timer>
     8e4:	81 50       	subi	r24, 0x01	; 1
     8e6:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <test_timer>
     8ea:	af cf       	rjmp	.-162    	; 0x84a <__stack+0x3eb>
     8ec:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <comp_run_min>
     8f0:	8f 5f       	subi	r24, 0xFF	; 255
     8f2:	cc cf       	rjmp	.-104    	; 0x88c <__stack+0x42d>

000008f4 <check_door_switches>:
     8f4:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <door1_debounce>
     8f8:	82 33       	cpi	r24, 0x32	; 50
     8fa:	30 f5       	brcc	.+76     	; 0x948 <check_door_switches+0x54>
     8fc:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     900:	88 60       	ori	r24, 0x08	; 8
     902:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     906:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <door2_debounce>
     90a:	82 33       	cpi	r24, 0x32	; 50
     90c:	08 f5       	brcc	.+66     	; 0x950 <check_door_switches+0x5c>
     90e:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     912:	80 61       	ori	r24, 0x10	; 16
     914:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     918:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     91c:	88 71       	andi	r24, 0x18	; 24
     91e:	e1 f4       	brne	.+56     	; 0x958 <check_door_switches+0x64>
     920:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     924:	8d 7f       	andi	r24, 0xFD	; 253
     926:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     92a:	10 92 da 00 	sts	0x00DA, r1	; 0x8000da <door_open_timer>
     92e:	10 92 d9 00 	sts	0x00D9, r1	; 0x8000d9 <door_closed_flag>
     932:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
     936:	8f 7b       	andi	r24, 0xBF	; 191
     938:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
     93c:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
     940:	8f 7b       	andi	r24, 0xBF	; 191
     942:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
     946:	08 95       	ret
     948:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     94c:	87 7f       	andi	r24, 0xF7	; 247
     94e:	d9 cf       	rjmp	.-78     	; 0x902 <check_door_switches+0xe>
     950:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     954:	8f 7e       	andi	r24, 0xEF	; 239
     956:	de cf       	rjmp	.-68     	; 0x914 <check_door_switches+0x20>
     958:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
     95c:	82 60       	ori	r24, 0x02	; 2
     95e:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
     962:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <work_minutes>
     966:	88 30       	cpi	r24, 0x08	; 8
     968:	28 f0       	brcs	.+10     	; 0x974 <check_door_switches+0x80>
     96a:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
     96e:	81 60       	ori	r24, 0x01	; 1
     970:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
     974:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_open_timer>
     978:	8c 33       	cpi	r24, 0x3C	; 60
     97a:	80 f0       	brcs	.+32     	; 0x99c <check_door_switches+0xa8>
     97c:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
     980:	86 fd       	sbrc	r24, 6
     982:	0c c0       	rjmp	.+24     	; 0x99c <check_door_switches+0xa8>
     984:	4c e3       	ldi	r20, 0x3C	; 60
     986:	62 e3       	ldi	r22, 0x32	; 50
     988:	82 e3       	ldi	r24, 0x32	; 50
     98a:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     98e:	10 92 da 00 	sts	0x00DA, r1	; 0x8000da <door_open_timer>
     992:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
     996:	80 64       	ori	r24, 0x40	; 64
     998:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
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
     9c6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <wdt_clear_flag>
     9ca:	8f 5f       	subi	r24, 0xFF	; 255
     9cc:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <wdt_clear_flag>
     9d0:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <wdt_timeout_cnt>
     9d4:	88 23       	and	r24, r24
     9d6:	19 f0       	breq	.+6      	; 0x9de <__vector_4+0x40>
     9d8:	a8 95       	wdr
     9da:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <wdt_timeout_cnt>
     9de:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <delay_cnt16>
     9e2:	90 91 d4 00 	lds	r25, 0x00D4	; 0x8000d4 <delay_cnt16+0x1>
     9e6:	89 2b       	or	r24, r25
     9e8:	49 f0       	breq	.+18     	; 0x9fc <__vector_4+0x5e>
     9ea:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <delay_cnt16>
     9ee:	90 91 d4 00 	lds	r25, 0x00D4	; 0x8000d4 <delay_cnt16+0x1>
     9f2:	01 97       	sbiw	r24, 0x01	; 1
     9f4:	90 93 d4 00 	sts	0x00D4, r25	; 0x8000d4 <delay_cnt16+0x1>
     9f8:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <delay_cnt16>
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
     ad8:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     adc:	80 ff       	sbrs	r24, 0
     ade:	ea c0       	rjmp	.+468    	; 0xcb4 <__vector_4+0x316>
     ae0:	95 98       	cbi	0x12, 5	; 18
     ae2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     ae6:	83 ff       	sbrs	r24, 3
     ae8:	e7 c0       	rjmp	.+462    	; 0xcb8 <__vector_4+0x31a>
     aea:	96 98       	cbi	0x12, 6	; 18
     aec:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     af0:	84 ff       	sbrs	r24, 4
     af2:	e4 c0       	rjmp	.+456    	; 0xcbc <__vector_4+0x31e>
     af4:	c2 98       	cbi	0x18, 2	; 24
     af6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     afa:	81 ff       	sbrs	r24, 1
     afc:	e1 c0       	rjmp	.+450    	; 0xcc0 <__vector_4+0x322>
     afe:	c4 98       	cbi	0x18, 4	; 24
     b00:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     b04:	82 ff       	sbrs	r24, 2
     b06:	de c0       	rjmp	.+444    	; 0xcc4 <__vector_4+0x326>
     b08:	c1 98       	cbi	0x18, 1	; 24
     b0a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
     b0e:	85 ff       	sbrs	r24, 5
     b10:	db c0       	rjmp	.+438    	; 0xcc8 <__vector_4+0x32a>
     b12:	c0 98       	cbi	0x18, 0	; 24
     b14:	36 99       	sbic	0x06, 6	; 6
     b16:	39 c0       	rjmp	.+114    	; 0xb8a <__vector_4+0x1ec>
     b18:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <adc_ch_idx>
     b1c:	84 30       	cpi	r24, 0x04	; 4
     b1e:	08 f0       	brcs	.+2      	; 0xb22 <__vector_4+0x184>
     b20:	d5 c0       	rjmp	.+426    	; 0xccc <__vector_4+0x32e>
     b22:	85 b1       	in	r24, 0x05	; 5
     b24:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <adc_ch_prev>
     b28:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
     b2c:	86 fd       	sbrc	r24, 6
     b2e:	2d c0       	rjmp	.+90     	; 0xb8a <__vector_4+0x1ec>
     b30:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <adc_ch_prev>
     b34:	e0 91 fb 00 	lds	r30, 0x00FB	; 0x8000fb <adc_ch_idx>
     b38:	f0 e0       	ldi	r31, 0x00	; 0
     b3a:	ee 0f       	add	r30, r30
     b3c:	ff 1f       	adc	r31, r31
     b3e:	e1 51       	subi	r30, 0x11	; 17
     b40:	ff 4f       	sbci	r31, 0xFF	; 255
     b42:	20 81       	ld	r18, Z
     b44:	31 81       	ldd	r19, Z+1	; 0x01
     b46:	82 0f       	add	r24, r18
     b48:	93 2f       	mov	r25, r19
     b4a:	91 1d       	adc	r25, r1
     b4c:	91 83       	std	Z+1, r25	; 0x01
     b4e:	80 83       	st	Z, r24
     b50:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <adc_ch_idx>
     b54:	8f 5f       	subi	r24, 0xFF	; 255
     b56:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <adc_ch_idx>
     b5a:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <adc_ch_idx>
     b5e:	84 30       	cpi	r24, 0x04	; 4
     b60:	60 f0       	brcs	.+24     	; 0xb7a <__vector_4+0x1dc>
     b62:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <adc_ch_idx>
     b66:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_scan_state>
     b6a:	8f 5f       	subi	r24, 0xFF	; 255
     b6c:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <adc_scan_state>
     b70:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
     b74:	80 64       	ori	r24, 0x40	; 64
     b76:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
     b7a:	e0 91 fb 00 	lds	r30, 0x00FB	; 0x8000fb <adc_ch_idx>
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
     bb4:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <door1_debounce>
     bb8:	8f 3f       	cpi	r24, 0xFF	; 255
     bba:	29 f0       	breq	.+10     	; 0xbc6 <__vector_4+0x228>
     bbc:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <door1_debounce>
     bc0:	8f 5f       	subi	r24, 0xFF	; 255
     bc2:	80 93 de 00 	sts	0x00DE, r24	; 0x8000de <door1_debounce>
     bc6:	83 99       	sbic	0x10, 3	; 16
     bc8:	8f c0       	rjmp	.+286    	; 0xce8 <__vector_4+0x34a>
     bca:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <door2_debounce>
     bce:	8f 3f       	cpi	r24, 0xFF	; 255
     bd0:	29 f0       	breq	.+10     	; 0xbdc <__vector_4+0x23e>
     bd2:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <door2_debounce>
     bd6:	8f 5f       	subi	r24, 0xFF	; 255
     bd8:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <door2_debounce>
     bdc:	80 91 e6 00 	lds	r24, 0x00E6	; 0x8000e6 <tick_10>
     be0:	8f 5f       	subi	r24, 0xFF	; 255
     be2:	80 93 e6 00 	sts	0x00E6, r24	; 0x8000e6 <tick_10>
     be6:	8a 30       	cpi	r24, 0x0A	; 10
     be8:	18 f1       	brcs	.+70     	; 0xc30 <__vector_4+0x292>
     bea:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <tick_10>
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
     c12:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <tick_100>
     c16:	8f 5f       	subi	r24, 0xFF	; 255
     c18:	80 93 e5 00 	sts	0x00E5, r24	; 0x8000e5 <tick_100>
     c1c:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <tick_100>
     c20:	82 33       	cpi	r24, 0x32	; 50
     c22:	09 f0       	breq	.+2      	; 0xc26 <__vector_4+0x288>
     c24:	64 c0       	rjmp	.+200    	; 0xcee <__vector_4+0x350>
     c26:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
     c2a:	82 60       	ori	r24, 0x02	; 2
     c2c:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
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
     cde:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <door1_debounce>
     ce2:	71 cf       	rjmp	.-286    	; 0xbc6 <__vector_4+0x228>
     ce4:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <door1_debounce>
     ce8:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <door2_debounce>
     cec:	77 cf       	rjmp	.-274    	; 0xbdc <__vector_4+0x23e>
     cee:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <tick_100>
     cf2:	84 36       	cpi	r24, 0x64	; 100
     cf4:	08 f4       	brcc	.+2      	; 0xcf8 <__vector_4+0x35a>
     cf6:	9c cf       	rjmp	.-200    	; 0xc30 <__vector_4+0x292>
     cf8:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <tick_100>
     cfc:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
     d00:	81 60       	ori	r24, 0x01	; 1
     d02:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <event_flags>
     d06:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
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
     ed4:	10 92 17 01 	sts	0x0117, r1	; 0x800117 <reset_state_flag>
     ed8:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <alarm_flags>
     edc:	10 92 27 01 	sts	0x0127, r1	; 0x800127 <defrost_flags>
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
     f34:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
     f38:	86 60       	ori	r24, 0x06	; 6
     f3a:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <sensor_status>
     f3e:	89 e1       	ldi	r24, 0x19	; 25
     f40:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f44:	81 30       	cpi	r24, 0x01	; 1
     f46:	09 f0       	breq	.+2      	; 0xf4a <main+0xd2>
     f48:	cf c0       	rjmp	.+414    	; 0x10e8 <main+0x270>
     f4a:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
     f4e:	81 60       	ori	r24, 0x01	; 1
     f50:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
     f54:	85 e0       	ldi	r24, 0x05	; 5
     f56:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f5a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <ff_temp_val>
     f5e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
     f62:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <ff_temp_set>
     f66:	81 e4       	ldi	r24, 0x41	; 65
     f68:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f6c:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <frz_temp_val>
     f70:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
     f74:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <frz_temp_set>
     f78:	8f e0       	ldi	r24, 0x0F	; 15
     f7a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f7e:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <defrost_counter>
     f82:	8d e2       	ldi	r24, 0x2D	; 45
     f84:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f88:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <defrost_retry_cnt>
     f8c:	87 e3       	ldi	r24, 0x37	; 55
     f8e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f92:	80 ff       	sbrs	r24, 0
     f94:	ad c0       	rjmp	.+346    	; 0x10f0 <main+0x278>
     f96:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
     f9a:	82 60       	ori	r24, 0x02	; 2
     f9c:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
     fa0:	10 92 1c 01 	sts	0x011C, r1	; 0x80011c <work_minutes>
     fa4:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     fa8:	80 ff       	sbrs	r24, 0
     faa:	a6 c0       	rjmp	.+332    	; 0x10f8 <main+0x280>
     fac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
     fb0:	82 fd       	sbrc	r24, 2
     fb2:	a2 c0       	rjmp	.+324    	; 0x10f8 <main+0x280>
     fb4:	85 e0       	ldi	r24, 0x05	; 5
     fb6:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <timing_param_1>
     fba:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <timing_param_2>
     fbe:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <timing_param_1>
     fc2:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <precool_time_val>
     fc6:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <timing_param_2>
     fca:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <comp_run_min>
     fce:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
     fd2:	87 7f       	andi	r24, 0xF7	; 247
     fd4:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
     fd8:	90 e0       	ldi	r25, 0x00	; 0
     fda:	80 e0       	ldi	r24, 0x00	; 0
     fdc:	fc 01       	movw	r30, r24
     fde:	e5 57       	subi	r30, 0x75	; 117
     fe0:	ff 4f       	sbci	r31, 0xFF	; 255
     fe2:	e4 91       	lpm	r30, Z
     fe4:	dc 01       	movw	r26, r24
     fe6:	aa 5f       	subi	r26, 0xFA	; 250
     fe8:	be 4f       	sbci	r27, 0xFE	; 254
     fea:	ec 93       	st	X, r30
     fec:	01 96       	adiw	r24, 0x01	; 1
     fee:	88 30       	cpi	r24, 0x08	; 8
     ff0:	91 05       	cpc	r25, r1
     ff2:	a1 f7       	brne	.-24     	; 0xfdc <main+0x164>
     ff4:	e3 e9       	ldi	r30, 0x93	; 147
     ff6:	f0 e0       	ldi	r31, 0x00	; 0
     ff8:	e4 91       	lpm	r30, Z
     ffa:	e0 93 fd 00 	sts	0x00FD, r30	; 0x8000fd <alarm_blink_phase>
     ffe:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <alarm_blink_toggle>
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
    102c:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <reset_state_flag>
    1030:	88 23       	and	r24, r24
    1032:	31 f1       	breq	.+76     	; 0x1080 <main+0x208>
    1034:	90 e0       	ldi	r25, 0x00	; 0
    1036:	80 e0       	ldi	r24, 0x00	; 0
    1038:	fc 01       	movw	r30, r24
    103a:	ee 0f       	add	r30, r30
    103c:	ff 1f       	adc	r31, r31
    103e:	ee 0f       	add	r30, r30
    1040:	ff 1f       	adc	r31, r31
    1042:	ea 5c       	subi	r30, 0xCA	; 202
    1044:	fe 4f       	sbci	r31, 0xFE	; 254
    1046:	10 82       	st	Z, r1
    1048:	11 82       	std	Z+1, r1	; 0x01
    104a:	12 82       	std	Z+2, r1	; 0x02
    104c:	13 82       	std	Z+3, r1	; 0x03
    104e:	01 96       	adiw	r24, 0x01	; 1
    1050:	86 30       	cpi	r24, 0x06	; 6
    1052:	91 05       	cpc	r25, r1
    1054:	89 f7       	brne	.-30     	; 0x1038 <main+0x1c0>
    1056:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <btn_aux_cnt>
    105a:	10 92 33 01 	sts	0x0133, r1	; 0x800133 <btn_aux_cnt+0x1>
    105e:	10 92 34 01 	sts	0x0134, r1	; 0x800134 <btn_aux_cnt+0x2>
    1062:	10 92 35 01 	sts	0x0135, r1	; 0x800135 <btn_aux_cnt+0x3>
    1066:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <btn_aux2_cnt>
    106a:	10 92 2f 01 	sts	0x012F, r1	; 0x80012f <btn_aux2_cnt+0x1>
    106e:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <btn_aux2_cnt+0x2>
    1072:	10 92 31 01 	sts	0x0131, r1	; 0x800131 <btn_aux2_cnt+0x3>
    1076:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <reset_state_flag>
    107a:	81 50       	subi	r24, 0x01	; 1
    107c:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <reset_state_flag>
    1080:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    1084:	80 fd       	sbrc	r24, 0
    1086:	8f c1       	rjmp	.+798    	; 0x13a6 <main+0x52e>
    1088:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    108c:	86 fd       	sbrc	r24, 6
    108e:	87 c0       	rjmp	.+270    	; 0x119e <main+0x326>
    1090:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    1094:	84 fd       	sbrc	r24, 4
    1096:	c5 c4       	rjmp	.+2442   	; 0x1a22 <main+0xbaa>
    1098:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    109c:	81 11       	cpse	r24, r1
    109e:	a5 c4       	rjmp	.+2378   	; 0x19ea <main+0xb72>
    10a0:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    10a4:	87 fd       	sbrc	r24, 7
    10a6:	a1 c4       	rjmp	.+2370   	; 0x19ea <main+0xb72>
    10a8:	e0 91 e4 00 	lds	r30, 0x00E4	; 0x8000e4 <sec_cnt>
    10ac:	e0 31       	cpi	r30, 0x10	; 16
    10ae:	08 f0       	brcs	.+2      	; 0x10b2 <main+0x23a>
    10b0:	5a c0       	rjmp	.+180    	; 0x1166 <main+0x2ee>
    10b2:	f0 e0       	ldi	r31, 0x00	; 0
    10b4:	e2 5a       	subi	r30, 0xA2	; 162
    10b6:	f7 4f       	sbci	r31, 0xF7	; 247
    10b8:	0c 94 c6 16 	jmp	0x2d8c	; 0x2d8c <__tablejump2__>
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
    10da:	f1 0c       	add	r15, r1
    10dc:	a8 95       	wdr
    10de:	d2 ce       	rjmp	.-604    	; 0xe84 <main+0xc>
    10e0:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    10e4:	89 7f       	andi	r24, 0xF9	; 249
    10e6:	29 cf       	rjmp	.-430    	; 0xf3a <main+0xc2>
    10e8:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    10ec:	8e 7f       	andi	r24, 0xFE	; 254
    10ee:	30 cf       	rjmp	.-416    	; 0xf50 <main+0xd8>
    10f0:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    10f4:	8d 7f       	andi	r24, 0xFD	; 253
    10f6:	52 cf       	rjmp	.-348    	; 0xf9c <main+0x124>
    10f8:	83 e0       	ldi	r24, 0x03	; 3
    10fa:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <timing_param_1>
    10fe:	82 e0       	ldi	r24, 0x02	; 2
    1100:	5c cf       	rjmp	.-328    	; 0xfba <main+0x142>
    1102:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1106:	80 62       	ori	r24, 0x20	; 32
    1108:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    110c:	23 c0       	rjmp	.+70     	; 0x1154 <main+0x2dc>
    110e:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1112:	83 fd       	sbrc	r24, 3
    1114:	09 c0       	rjmp	.+18     	; 0x1128 <main+0x2b0>
    1116:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    111a:	80 61       	ori	r24, 0x10	; 16
    111c:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1120:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1124:	82 60       	ori	r24, 0x02	; 2
    1126:	f0 cf       	rjmp	.-32     	; 0x1108 <main+0x290>
    1128:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    112c:	8f 7e       	andi	r24, 0xEF	; 239
    112e:	f6 cf       	rjmp	.-20     	; 0x111c <main+0x2a4>
    1130:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1134:	88 60       	ori	r24, 0x08	; 8
    1136:	e8 cf       	rjmp	.-48     	; 0x1108 <main+0x290>
    1138:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    113c:	84 fd       	sbrc	r24, 4
    113e:	04 c0       	rjmp	.+8      	; 0x1148 <main+0x2d0>
    1140:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1144:	84 60       	ori	r24, 0x04	; 4
    1146:	e0 cf       	rjmp	.-64     	; 0x1108 <main+0x290>
    1148:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    114c:	8b 7f       	andi	r24, 0xFB	; 251
    114e:	dc cf       	rjmp	.-72     	; 0x1108 <main+0x290>
    1150:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <output_state>
    1154:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <sec_cnt>
    1158:	8f 30       	cpi	r24, 0x0F	; 15
    115a:	28 f0       	brcs	.+10     	; 0x1166 <main+0x2ee>
    115c:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    1160:	80 61       	ori	r24, 0x10	; 16
    1162:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
    1166:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    116a:	87 ff       	sbrs	r24, 7
    116c:	18 c0       	rjmp	.+48     	; 0x119e <main+0x326>
    116e:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    1172:	8f 77       	andi	r24, 0x7F	; 127
    1174:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
    1178:	60 91 18 01 	lds	r22, 0x0118	; 0x800118 <defrost_counter>
    117c:	8f e0       	ldi	r24, 0x0F	; 15
    117e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1182:	60 91 1a 01 	lds	r22, 0x011A	; 0x80011a <defrost_retry_cnt>
    1186:	8d e2       	ldi	r24, 0x2D	; 45
    1188:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    118c:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <save_cycle_cnt>
    1190:	88 31       	cpi	r24, 0x18	; 24
    1192:	28 f4       	brcc	.+10     	; 0x119e <main+0x326>
    1194:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <save_cycle_cnt>
    1198:	8f 5f       	subi	r24, 0xFF	; 255
    119a:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <save_cycle_cnt>
    119e:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    11a2:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    11a6:	83 ff       	sbrs	r24, 3
    11a8:	44 c0       	rjmp	.+136    	; 0x1232 <main+0x3ba>
    11aa:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
    11ae:	8b 3f       	cpi	r24, 0xFB	; 251
    11b0:	10 f0       	brcs	.+4      	; 0x11b6 <main+0x33e>
    11b2:	0c 94 29 11 	jmp	0x2252	; 0x2252 <main+0x13da>
    11b6:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
    11ba:	85 30       	cpi	r24, 0x05	; 5
    11bc:	10 f4       	brcc	.+4      	; 0x11c2 <main+0x34a>
    11be:	0c 94 29 11 	jmp	0x2252	; 0x2252 <main+0x13da>
    11c2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    11c6:	8e 7f       	andi	r24, 0xFE	; 254
    11c8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    11cc:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <sensor2_raw>
    11d0:	8b 3f       	cpi	r24, 0xFB	; 251
    11d2:	10 f0       	brcs	.+4      	; 0x11d8 <main+0x360>
    11d4:	0c 94 2e 11 	jmp	0x225c	; 0x225c <main+0x13e4>
    11d8:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <sensor2_raw>
    11dc:	85 30       	cpi	r24, 0x05	; 5
    11de:	10 f4       	brcc	.+4      	; 0x11e4 <main+0x36c>
    11e0:	0c 94 2e 11 	jmp	0x225c	; 0x225c <main+0x13e4>
    11e4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    11e8:	8b 7f       	andi	r24, 0xFB	; 251
    11ea:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    11ee:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <sensor3_raw>
    11f2:	8b 3f       	cpi	r24, 0xFB	; 251
    11f4:	10 f0       	brcs	.+4      	; 0x11fa <main+0x382>
    11f6:	0c 94 33 11 	jmp	0x2266	; 0x2266 <main+0x13ee>
    11fa:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <sensor3_raw>
    11fe:	85 30       	cpi	r24, 0x05	; 5
    1200:	10 f4       	brcc	.+4      	; 0x1206 <main+0x38e>
    1202:	0c 94 33 11 	jmp	0x2266	; 0x2266 <main+0x13ee>
    1206:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    120a:	87 7f       	andi	r24, 0xF7	; 247
    120c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    1210:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    1214:	8b 3f       	cpi	r24, 0xFB	; 251
    1216:	10 f0       	brcs	.+4      	; 0x121c <main+0x3a4>
    1218:	0c 94 38 11 	jmp	0x2270	; 0x2270 <main+0x13f8>
    121c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    1220:	85 30       	cpi	r24, 0x05	; 5
    1222:	10 f4       	brcc	.+4      	; 0x1228 <main+0x3b0>
    1224:	0c 94 38 11 	jmp	0x2270	; 0x2270 <main+0x13f8>
    1228:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    122c:	8f 7e       	andi	r24, 0xEF	; 239
    122e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    1232:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
    1236:	8f 36       	cpi	r24, 0x6F	; 111
    1238:	10 f4       	brcc	.+4      	; 0x123e <main+0x3c6>
    123a:	0c 94 3d 11 	jmp	0x227a	; 0x227a <main+0x1402>
    123e:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <high_temp_cnt>
    1242:	88 31       	cpi	r24, 0x18	; 24
    1244:	68 f0       	brcs	.+26     	; 0x1260 <main+0x3e8>
    1246:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <high_temp_mute>
    124a:	81 11       	cpse	r24, r1
    124c:	09 c0       	rjmp	.+18     	; 0x1260 <main+0x3e8>
    124e:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <temp_alarm_delay>
    1252:	8c 33       	cpi	r24, 0x3C	; 60
    1254:	28 f0       	brcs	.+10     	; 0x1260 <main+0x3e8>
    1256:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    125a:	80 64       	ori	r24, 0x40	; 64
    125c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    1260:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1264:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <alarm_mask_copy>
    1268:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <alarm_mask_copy>
    126c:	88 23       	and	r24, r24
    126e:	49 f1       	breq	.+82     	; 0x12c2 <main+0x44a>
    1270:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
    1274:	84 ff       	sbrs	r24, 4
    1276:	25 c0       	rjmp	.+74     	; 0x12c2 <main+0x44a>
    1278:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    127c:	82 ff       	sbrs	r24, 2
    127e:	02 c0       	rjmp	.+4      	; 0x1284 <main+0x40c>
    1280:	0c 94 4c 11 	jmp	0x2298	; 0x2298 <main+0x1420>
    1284:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <alarm_blink_idx>
    1288:	8f 5f       	subi	r24, 0xFF	; 255
    128a:	80 93 df 00 	sts	0x00DF, r24	; 0x8000df <alarm_blink_idx>
    128e:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <alarm_blink_idx>
    1292:	88 30       	cpi	r24, 0x08	; 8
    1294:	10 f0       	brcs	.+4      	; 0x129a <main+0x422>
    1296:	10 92 df 00 	sts	0x00DF, r1	; 0x8000df <alarm_blink_idx>
    129a:	e0 91 df 00 	lds	r30, 0x00DF	; 0x8000df <alarm_blink_idx>
    129e:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <alarm_mask_copy>
    12a2:	f0 e0       	ldi	r31, 0x00	; 0
    12a4:	ec 59       	subi	r30, 0x9C	; 156
    12a6:	ff 4f       	sbci	r31, 0xFF	; 255
    12a8:	90 81       	ld	r25, Z
    12aa:	89 23       	and	r24, r25
    12ac:	29 f0       	breq	.+10     	; 0x12b8 <main+0x440>
    12ae:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    12b2:	84 60       	ori	r24, 0x04	; 4
    12b4:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    12b8:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
    12bc:	8f 7e       	andi	r24, 0xEF	; 239
    12be:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <event_flags>
    12c2:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <defrost_retry_cnt>
    12c6:	84 30       	cpi	r24, 0x04	; 4
    12c8:	08 f0       	brcs	.+2      	; 0x12cc <main+0x454>
    12ca:	ec c7       	rjmp	.+4056   	; 0x22a4 <main+0x142c>
    12cc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    12d0:	8f 77       	andi	r24, 0x7F	; 127
    12d2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    12d6:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    12da:	83 ff       	sbrs	r24, 3
    12dc:	64 c0       	rjmp	.+200    	; 0x13a6 <main+0x52e>
    12de:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <mode_flags>
    12e2:	81 fd       	sbrc	r24, 1
    12e4:	60 c0       	rjmp	.+192    	; 0x13a6 <main+0x52e>
    12e6:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <mode_flags>
    12ea:	82 60       	ori	r24, 0x02	; 2
    12ec:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <mode_flags>
    12f0:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    12f4:	8f 39       	cpi	r24, 0x9F	; 159
    12f6:	c0 f0       	brcs	.+48     	; 0x1328 <main+0x4b0>
    12f8:	60 e0       	ldi	r22, 0x00	; 0
    12fa:	89 e1       	ldi	r24, 0x19	; 25
    12fc:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1300:	60 e0       	ldi	r22, 0x00	; 0
    1302:	8b e4       	ldi	r24, 0x4B	; 75
    1304:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1308:	60 e0       	ldi	r22, 0x00	; 0
    130a:	85 e0       	ldi	r24, 0x05	; 5
    130c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1310:	62 e0       	ldi	r22, 0x02	; 2
    1312:	81 e4       	ldi	r24, 0x41	; 65
    1314:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1318:	6d e0       	ldi	r22, 0x0D	; 13
    131a:	8f e0       	ldi	r24, 0x0F	; 15
    131c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1320:	60 e0       	ldi	r22, 0x00	; 0
    1322:	87 e3       	ldi	r24, 0x37	; 55
    1324:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1328:	8b e4       	ldi	r24, 0x4B	; 75
    132a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    132e:	80 ff       	sbrs	r24, 0
    1330:	c1 c7       	rjmp	.+3970   	; 0x22b4 <main+0x143c>
    1332:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    1336:	86 60       	ori	r24, 0x06	; 6
    1338:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <sensor_status>
    133c:	89 e1       	ldi	r24, 0x19	; 25
    133e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1342:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <cfg_val_19>
    1346:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <cfg_val_19>
    134a:	81 30       	cpi	r24, 0x01	; 1
    134c:	09 f0       	breq	.+2      	; 0x1350 <main+0x4d8>
    134e:	b6 c7       	rjmp	.+3948   	; 0x22bc <main+0x1444>
    1350:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    1354:	81 60       	ori	r24, 0x01	; 1
    1356:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
    135a:	85 e0       	ldi	r24, 0x05	; 5
    135c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1360:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <ff_temp_val>
    1364:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    1368:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <ff_temp_set>
    136c:	81 e4       	ldi	r24, 0x41	; 65
    136e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1372:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <frz_temp_val>
    1376:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    137a:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <frz_temp_set>
    137e:	8f e0       	ldi	r24, 0x0F	; 15
    1380:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1384:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <defrost_counter>
    1388:	8d e2       	ldi	r24, 0x2D	; 45
    138a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    138e:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <defrost_retry_cnt>
    1392:	87 e3       	ldi	r24, 0x37	; 55
    1394:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1398:	80 ff       	sbrs	r24, 0
    139a:	94 c7       	rjmp	.+3880   	; 0x22c4 <main+0x144c>
    139c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    13a0:	82 60       	ori	r24, 0x02	; 2
    13a2:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
    13a6:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    13aa:	80 fd       	sbrc	r24, 0
    13ac:	4c c0       	rjmp	.+152    	; 0x1446 <main+0x5ce>
    13ae:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    13b2:	83 ff       	sbrs	r24, 3
    13b4:	93 c7       	rjmp	.+3878   	; 0x22dc <main+0x1464>
    13b6:	8e ef       	ldi	r24, 0xFE	; 254
    13b8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    13bc:	8f ef       	ldi	r24, 0xFF	; 255
    13be:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    13c2:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    13c6:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    13ca:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    13ce:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    13d2:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    13d6:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    13da:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    13de:	81 30       	cpi	r24, 0x01	; 1
    13e0:	91 f5       	brne	.+100    	; 0x1446 <main+0x5ce>
    13e2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    13e6:	83 ff       	sbrs	r24, 3
    13e8:	03 c0       	rjmp	.+6      	; 0x13f0 <main+0x578>
    13ea:	8e e1       	ldi	r24, 0x1E	; 30
    13ec:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    13f0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    13f4:	82 fd       	sbrc	r24, 2
    13f6:	c0 93 07 01 	sts	0x0107, r28	; 0x800107 <disp_seg+0x1>
    13fa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    13fe:	80 fd       	sbrc	r24, 0
    1400:	c0 93 0d 01 	sts	0x010D, r28	; 0x80010d <disp_seg+0x7>
    1404:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1408:	84 fd       	sbrc	r24, 4
    140a:	c0 93 0c 01 	sts	0x010C, r28	; 0x80010c <disp_seg+0x6>
    140e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1412:	87 fd       	sbrc	r24, 7
    1414:	c0 93 0b 01 	sts	0x010B, r28	; 0x80010b <disp_seg+0x5>
    1418:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    141c:	86 fd       	sbrc	r24, 6
    141e:	04 c0       	rjmp	.+8      	; 0x1428 <main+0x5b0>
    1420:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    1424:	86 ff       	sbrs	r24, 6
    1426:	52 c7       	rjmp	.+3748   	; 0x22cc <main+0x1454>
    1428:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    142c:	8d 7f       	andi	r24, 0xFD	; 253
    142e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    1432:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1436:	88 23       	and	r24, r24
    1438:	09 f4       	brne	.+2      	; 0x143c <main+0x5c4>
    143a:	4c c7       	rjmp	.+3736   	; 0x22d4 <main+0x145c>
    143c:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    1440:	8d 7f       	andi	r24, 0xFD	; 253
    1442:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    1446:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    144a:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <btn_scan_lo>
    144e:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    1452:	80 93 ad 00 	sts	0x00AD, r24	; 0x8000ad <btn_scan_hi>
    1456:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    145a:	80 93 a7 00 	sts	0x00A7, r24	; 0x8000a7 <btn_state>
    145e:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    1462:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <btn_state+0x1>
    1466:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x4>
    146a:	80 93 a9 00 	sts	0x00A9, r24	; 0x8000a9 <btn_state+0x2>
    146e:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    1472:	80 93 aa 00 	sts	0x00AA, r24	; 0x8000aa <btn_state+0x3>
    1476:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    147a:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <btn_state+0x4>
    147e:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    1482:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <btn_state+0x5>
    1486:	88 e0       	ldi	r24, 0x08	; 8
    1488:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <mode_code>
    148c:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <btn_hold_cnt+0x4>
    1490:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <btn_hold_cnt+0x5>
    1494:	a0 91 3c 01 	lds	r26, 0x013C	; 0x80013c <btn_hold_cnt+0x6>
    1498:	b0 91 3d 01 	lds	r27, 0x013D	; 0x80013d <btn_hold_cnt+0x7>
    149c:	89 2b       	or	r24, r25
    149e:	8a 2b       	or	r24, r26
    14a0:	8b 2b       	or	r24, r27
    14a2:	c9 f4       	brne	.+50     	; 0x14d6 <main+0x65e>
    14a4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <btn_hold_cnt+0x8>
    14a8:	90 91 3f 01 	lds	r25, 0x013F	; 0x80013f <btn_hold_cnt+0x9>
    14ac:	a0 91 40 01 	lds	r26, 0x0140	; 0x800140 <btn_hold_cnt+0xa>
    14b0:	b0 91 41 01 	lds	r27, 0x0141	; 0x800141 <btn_hold_cnt+0xb>
    14b4:	89 2b       	or	r24, r25
    14b6:	8a 2b       	or	r24, r26
    14b8:	8b 2b       	or	r24, r27
    14ba:	69 f4       	brne	.+26     	; 0x14d6 <main+0x65e>
    14bc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    14c0:	80 fd       	sbrc	r24, 0
    14c2:	09 c0       	rjmp	.+18     	; 0x14d6 <main+0x65e>
    14c4:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    14c8:	82 ff       	sbrs	r24, 2
    14ca:	05 c0       	rjmp	.+10     	; 0x14d6 <main+0x65e>
    14cc:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    14d0:	8b 7f       	andi	r24, 0xFB	; 251
    14d2:	80 93 9a 00 	sts	0x009A, r24	; 0x80009a <periodic_flags>
    14d6:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <btn_hold_cnt>
    14da:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <btn_hold_cnt+0x1>
    14de:	a0 91 38 01 	lds	r26, 0x0138	; 0x800138 <btn_hold_cnt+0x2>
    14e2:	b0 91 39 01 	lds	r27, 0x0139	; 0x800139 <btn_hold_cnt+0x3>
    14e6:	8b 3f       	cpi	r24, 0xFB	; 251
    14e8:	91 05       	cpc	r25, r1
    14ea:	a1 05       	cpc	r26, r1
    14ec:	b1 05       	cpc	r27, r1
    14ee:	10 f4       	brcc	.+4      	; 0x14f4 <main+0x67c>
    14f0:	0c 94 9e 13 	jmp	0x273c	; 0x273c <main+0x18c4>
    14f4:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <btn_hold_cnt+0x4>
    14f8:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <btn_hold_cnt+0x5>
    14fc:	a0 91 3c 01 	lds	r26, 0x013C	; 0x80013c <btn_hold_cnt+0x6>
    1500:	b0 91 3d 01 	lds	r27, 0x013D	; 0x80013d <btn_hold_cnt+0x7>
    1504:	89 2b       	or	r24, r25
    1506:	8a 2b       	or	r24, r26
    1508:	8b 2b       	or	r24, r27
    150a:	11 f0       	breq	.+4      	; 0x1510 <main+0x698>
    150c:	0c 94 9e 13 	jmp	0x273c	; 0x273c <main+0x18c4>
    1510:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <btn_hold_cnt+0x8>
    1514:	90 91 3f 01 	lds	r25, 0x013F	; 0x80013f <btn_hold_cnt+0x9>
    1518:	a0 91 40 01 	lds	r26, 0x0140	; 0x800140 <btn_hold_cnt+0xa>
    151c:	b0 91 41 01 	lds	r27, 0x0141	; 0x800141 <btn_hold_cnt+0xb>
    1520:	89 2b       	or	r24, r25
    1522:	8a 2b       	or	r24, r26
    1524:	8b 2b       	or	r24, r27
    1526:	11 f0       	breq	.+4      	; 0x152c <main+0x6b4>
    1528:	0c 94 9e 13 	jmp	0x273c	; 0x273c <main+0x18c4>
    152c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <btn_hold_cnt+0xc>
    1530:	90 91 43 01 	lds	r25, 0x0143	; 0x800143 <btn_hold_cnt+0xd>
    1534:	a0 91 44 01 	lds	r26, 0x0144	; 0x800144 <btn_hold_cnt+0xe>
    1538:	b0 91 45 01 	lds	r27, 0x0145	; 0x800145 <btn_hold_cnt+0xf>
    153c:	89 2b       	or	r24, r25
    153e:	8a 2b       	or	r24, r26
    1540:	8b 2b       	or	r24, r27
    1542:	11 f0       	breq	.+4      	; 0x1548 <main+0x6d0>
    1544:	0c 94 9e 13 	jmp	0x273c	; 0x273c <main+0x18c4>
    1548:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    154c:	90 91 26 01 	lds	r25, 0x0126	; 0x800126 <service_flags>
    1550:	89 2b       	or	r24, r25
    1552:	80 fd       	sbrc	r24, 0
    1554:	03 c0       	rjmp	.+6      	; 0x155c <main+0x6e4>
    1556:	89 e0       	ldi	r24, 0x09	; 9
    1558:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <mode_code>
    155c:	80 91 46 01 	lds	r24, 0x0146	; 0x800146 <btn_hold_cnt+0x10>
    1560:	90 91 47 01 	lds	r25, 0x0147	; 0x800147 <btn_hold_cnt+0x11>
    1564:	a0 91 48 01 	lds	r26, 0x0148	; 0x800148 <btn_hold_cnt+0x12>
    1568:	b0 91 49 01 	lds	r27, 0x0149	; 0x800149 <btn_hold_cnt+0x13>
    156c:	8b 3f       	cpi	r24, 0xFB	; 251
    156e:	91 05       	cpc	r25, r1
    1570:	a1 05       	cpc	r26, r1
    1572:	b1 05       	cpc	r27, r1
    1574:	80 f1       	brcs	.+96     	; 0x15d6 <main+0x75e>
    1576:	80 91 4a 01 	lds	r24, 0x014A	; 0x80014a <btn_hold_cnt+0x14>
    157a:	90 91 4b 01 	lds	r25, 0x014B	; 0x80014b <btn_hold_cnt+0x15>
    157e:	a0 91 4c 01 	lds	r26, 0x014C	; 0x80014c <btn_hold_cnt+0x16>
    1582:	b0 91 4d 01 	lds	r27, 0x014D	; 0x80014d <btn_hold_cnt+0x17>
    1586:	8b 3f       	cpi	r24, 0xFB	; 251
    1588:	91 05       	cpc	r25, r1
    158a:	a1 05       	cpc	r26, r1
    158c:	b1 05       	cpc	r27, r1
    158e:	18 f1       	brcs	.+70     	; 0x15d6 <main+0x75e>
    1590:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <btn_aux_cnt>
    1594:	90 91 33 01 	lds	r25, 0x0133	; 0x800133 <btn_aux_cnt+0x1>
    1598:	a0 91 34 01 	lds	r26, 0x0134	; 0x800134 <btn_aux_cnt+0x2>
    159c:	b0 91 35 01 	lds	r27, 0x0135	; 0x800135 <btn_aux_cnt+0x3>
    15a0:	89 2b       	or	r24, r25
    15a2:	8a 2b       	or	r24, r26
    15a4:	8b 2b       	or	r24, r27
    15a6:	b9 f4       	brne	.+46     	; 0x15d6 <main+0x75e>
    15a8:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <btn_aux2_cnt>
    15ac:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <btn_aux2_cnt+0x1>
    15b0:	a0 91 30 01 	lds	r26, 0x0130	; 0x800130 <btn_aux2_cnt+0x2>
    15b4:	b0 91 31 01 	lds	r27, 0x0131	; 0x800131 <btn_aux2_cnt+0x3>
    15b8:	89 2b       	or	r24, r25
    15ba:	8a 2b       	or	r24, r26
    15bc:	8b 2b       	or	r24, r27
    15be:	59 f4       	brne	.+22     	; 0x15d6 <main+0x75e>
    15c0:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    15c4:	80 fd       	sbrc	r24, 0
    15c6:	07 c0       	rjmp	.+14     	; 0x15d6 <main+0x75e>
    15c8:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    15cc:	82 fd       	sbrc	r24, 2
    15ce:	03 c0       	rjmp	.+6      	; 0x15d6 <main+0x75e>
    15d0:	81 e0       	ldi	r24, 0x01	; 1
    15d2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <mode_code>
    15d6:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <btn_hold_cnt>
    15da:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <btn_hold_cnt+0x1>
    15de:	a0 91 38 01 	lds	r26, 0x0138	; 0x800138 <btn_hold_cnt+0x2>
    15e2:	b0 91 39 01 	lds	r27, 0x0139	; 0x800139 <btn_hold_cnt+0x3>
    15e6:	8d 32       	cpi	r24, 0x2D	; 45
    15e8:	91 40       	sbci	r25, 0x01	; 1
    15ea:	a1 05       	cpc	r26, r1
    15ec:	b1 05       	cpc	r27, r1
    15ee:	60 f1       	brcs	.+88     	; 0x1648 <main+0x7d0>
    15f0:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <btn_hold_cnt+0x4>
    15f4:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <btn_hold_cnt+0x5>
    15f8:	a0 91 3c 01 	lds	r26, 0x013C	; 0x80013c <btn_hold_cnt+0x6>
    15fc:	b0 91 3d 01 	lds	r27, 0x013D	; 0x80013d <btn_hold_cnt+0x7>
    1600:	8d 32       	cpi	r24, 0x2D	; 45
    1602:	91 40       	sbci	r25, 0x01	; 1
    1604:	a1 05       	cpc	r26, r1
    1606:	b1 05       	cpc	r27, r1
    1608:	f8 f0       	brcs	.+62     	; 0x1648 <main+0x7d0>
    160a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <btn_hold_cnt+0x8>
    160e:	90 91 3f 01 	lds	r25, 0x013F	; 0x80013f <btn_hold_cnt+0x9>
    1612:	a0 91 40 01 	lds	r26, 0x0140	; 0x800140 <btn_hold_cnt+0xa>
    1616:	b0 91 41 01 	lds	r27, 0x0141	; 0x800141 <btn_hold_cnt+0xb>
    161a:	89 2b       	or	r24, r25
    161c:	8a 2b       	or	r24, r26
    161e:	8b 2b       	or	r24, r27
    1620:	99 f4       	brne	.+38     	; 0x1648 <main+0x7d0>
    1622:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <btn_hold_cnt+0xc>
    1626:	90 91 43 01 	lds	r25, 0x0143	; 0x800143 <btn_hold_cnt+0xd>
    162a:	a0 91 44 01 	lds	r26, 0x0144	; 0x800144 <btn_hold_cnt+0xe>
    162e:	b0 91 45 01 	lds	r27, 0x0145	; 0x800145 <btn_hold_cnt+0xf>
    1632:	89 2b       	or	r24, r25
    1634:	8a 2b       	or	r24, r26
    1636:	8b 2b       	or	r24, r27
    1638:	39 f4       	brne	.+14     	; 0x1648 <main+0x7d0>
    163a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    163e:	83 70       	andi	r24, 0x03	; 3
    1640:	19 f4       	brne	.+6      	; 0x1648 <main+0x7d0>
    1642:	85 e0       	ldi	r24, 0x05	; 5
    1644:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <mode_code>
    1648:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
    164c:	80 ff       	sbrs	r24, 0
    164e:	07 c0       	rjmp	.+14     	; 0x165e <main+0x7e6>
    1650:	0e 94 4f 01 	call	0x29e	; 0x29e <update_timers_1sec>
    1654:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <event_flags>
    1658:	8e 7f       	andi	r24, 0xFE	; 254
    165a:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <event_flags>
    165e:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    1662:	86 ff       	sbrs	r24, 6
    1664:	46 c0       	rjmp	.+140    	; 0x16f2 <main+0x87a>
    1666:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_scan_state>
    166a:	8f 3f       	cpi	r24, 0xFF	; 255
    166c:	c1 f5       	brne	.+112    	; 0x16de <main+0x866>
    166e:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <adc_scan_state>
    1672:	10 92 f7 00 	sts	0x00F7, r1	; 0x8000f7 <alarm_mask_copy>
    1676:	90 e0       	ldi	r25, 0x00	; 0
    1678:	80 e0       	ldi	r24, 0x00	; 0
    167a:	fc 01       	movw	r30, r24
    167c:	ee 0f       	add	r30, r30
    167e:	ff 1f       	adc	r31, r31
    1680:	e1 51       	subi	r30, 0x11	; 17
    1682:	ff 4f       	sbci	r31, 0xFF	; 255
    1684:	20 81       	ld	r18, Z
    1686:	31 81       	ldd	r19, Z+1	; 0x01
    1688:	36 95       	lsr	r19
    168a:	27 95       	ror	r18
    168c:	20 93 f8 00 	sts	0x00F8, r18	; 0x8000f8 <adc_temp_val>
    1690:	11 82       	std	Z+1, r1	; 0x01
    1692:	10 82       	st	Z, r1
    1694:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <task_flags>
    1698:	23 ff       	sbrs	r18, 3
    169a:	02 c0       	rjmp	.+4      	; 0x16a0 <main+0x828>
    169c:	0c 94 27 14 	jmp	0x284e	; 0x284e <main+0x19d6>
    16a0:	20 91 f8 00 	lds	r18, 0x00F8	; 0x8000f8 <adc_temp_val>
    16a4:	fc 01       	movw	r30, r24
    16a6:	e5 51       	subi	r30, 0x15	; 21
    16a8:	ff 4f       	sbci	r31, 0xFF	; 255
    16aa:	20 83       	st	Z, r18
    16ac:	01 96       	adiw	r24, 0x01	; 1
    16ae:	84 30       	cpi	r24, 0x04	; 4
    16b0:	91 05       	cpc	r25, r1
    16b2:	19 f7       	brne	.-58     	; 0x167a <main+0x802>
    16b4:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    16b8:	88 60       	ori	r24, 0x08	; 8
    16ba:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
    16be:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <sensor_filtered>
    16c2:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <sensor1_raw>
    16c6:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <sensor_filtered+0x1>
    16ca:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <sensor2_raw>
    16ce:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <sensor_filtered+0x2>
    16d2:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <sensor3_raw>
    16d6:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <sensor_filtered+0x3>
    16da:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <sensor4_raw>
    16de:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    16e2:	80 62       	ori	r24, 0x20	; 32
    16e4:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
    16e8:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    16ec:	8f 7b       	andi	r24, 0xBF	; 191
    16ee:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
    16f2:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    16f6:	85 ff       	sbrs	r24, 5
    16f8:	1f c1       	rjmp	.+574    	; 0x1938 <main+0xac0>
    16fa:	90 91 b1 00 	lds	r25, 0x00B1	; 0x8000b1 <mode_code_prev>
    16fe:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    1702:	98 13       	cpse	r25, r24
    1704:	0c 94 52 14 	jmp	0x28a4	; 0x28a4 <main+0x1a2c>
    1708:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <btn_hold_tick>
    170c:	8f 3f       	cpi	r24, 0xFF	; 255
    170e:	29 f0       	breq	.+10     	; 0x171a <main+0x8a2>
    1710:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <btn_hold_tick>
    1714:	8f 5f       	subi	r24, 0xFF	; 255
    1716:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <btn_hold_tick>
    171a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    171e:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <mode_code_prev>
    1722:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    1726:	82 30       	cpi	r24, 0x02	; 2
    1728:	21 f1       	breq	.+72     	; 0x1772 <main+0x8fa>
    172a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    172e:	84 30       	cpi	r24, 0x04	; 4
    1730:	01 f1       	breq	.+64     	; 0x1772 <main+0x8fa>
    1732:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    1736:	86 30       	cpi	r24, 0x06	; 6
    1738:	e1 f0       	breq	.+56     	; 0x1772 <main+0x8fa>
    173a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    173e:	88 30       	cpi	r24, 0x08	; 8
    1740:	c1 f0       	breq	.+48     	; 0x1772 <main+0x8fa>
    1742:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <btn_hold_tick>
    1746:	81 32       	cpi	r24, 0x21	; 33
    1748:	a0 f0       	brcs	.+40     	; 0x1772 <main+0x8fa>
    174a:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <btn_hold_tick>
    174e:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    1752:	87 fd       	sbrc	r24, 7
    1754:	0e c0       	rjmp	.+28     	; 0x1772 <main+0x8fa>
    1756:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    175a:	80 68       	ori	r24, 0x80	; 128
    175c:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
    1760:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    1764:	80 fd       	sbrc	r24, 0
    1766:	05 c0       	rjmp	.+10     	; 0x1772 <main+0x8fa>
    1768:	40 e0       	ldi	r20, 0x00	; 0
    176a:	60 e0       	ldi	r22, 0x00	; 0
    176c:	8f e0       	ldi	r24, 0x0F	; 15
    176e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1772:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <mode_code>
    1776:	83 30       	cpi	r24, 0x03	; 3
    1778:	11 f4       	brne	.+4      	; 0x177e <main+0x906>
    177a:	0c 94 aa 14 	jmp	0x2954	; 0x2954 <main+0x1adc>
    177e:	10 f0       	brcs	.+4      	; 0x1784 <main+0x90c>
    1780:	0c 94 6a 14 	jmp	0x28d4	; 0x28d4 <main+0x1a5c>
    1784:	88 23       	and	r24, r24
    1786:	11 f4       	brne	.+4      	; 0x178c <main+0x914>
    1788:	0c 94 83 14 	jmp	0x2906	; 0x2906 <main+0x1a8e>
    178c:	81 30       	cpi	r24, 0x01	; 1
    178e:	11 f4       	brne	.+4      	; 0x1794 <main+0x91c>
    1790:	0c 94 90 14 	jmp	0x2920	; 0x2920 <main+0x1aa8>
    1794:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    1798:	80 ff       	sbrs	r24, 0
    179a:	2d c0       	rjmp	.+90     	; 0x17f6 <main+0x97e>
    179c:	82 e0       	ldi	r24, 0x02	; 2
    179e:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <reset_state_flag>
    17a2:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    17a6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    17aa:	8e 7f       	andi	r24, 0xFE	; 254
    17ac:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    17b0:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    17b4:	84 60       	ori	r24, 0x04	; 4
    17b6:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    17ba:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    17be:	80 fd       	sbrc	r24, 0
    17c0:	13 c0       	rjmp	.+38     	; 0x17e8 <main+0x970>
    17c2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    17c6:	80 ff       	sbrs	r24, 0
    17c8:	02 c0       	rjmp	.+4      	; 0x17ce <main+0x956>
    17ca:	0c 94 ea 14 	jmp	0x29d4	; 0x29d4 <main+0x1b5c>
    17ce:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    17d2:	82 60       	ori	r24, 0x02	; 2
    17d4:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
    17d8:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <btn_hold_cnt+0x4>
    17dc:	10 92 3b 01 	sts	0x013B, r1	; 0x80013b <btn_hold_cnt+0x5>
    17e0:	10 92 3c 01 	sts	0x013C, r1	; 0x80013c <btn_hold_cnt+0x6>
    17e4:	10 92 3d 01 	sts	0x013D, r1	; 0x80013d <btn_hold_cnt+0x7>
    17e8:	60 91 28 01 	lds	r22, 0x0128	; 0x800128 <state_flags>
    17ec:	66 95       	lsr	r22
    17ee:	61 70       	andi	r22, 0x01	; 1
    17f0:	87 e3       	ldi	r24, 0x37	; 55
    17f2:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17f6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    17fa:	81 ff       	sbrs	r24, 1
    17fc:	2b c0       	rjmp	.+86     	; 0x1854 <main+0x9dc>
    17fe:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1802:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    1806:	8d 7f       	andi	r24, 0xFD	; 253
    1808:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    180c:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    1810:	84 60       	ori	r24, 0x04	; 4
    1812:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    1816:	40 e0       	ldi	r20, 0x00	; 0
    1818:	60 e0       	ldi	r22, 0x00	; 0
    181a:	8f e0       	ldi	r24, 0x0F	; 15
    181c:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1820:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    1824:	80 ff       	sbrs	r24, 0
    1826:	02 c0       	rjmp	.+4      	; 0x182c <main+0x9b4>
    1828:	0c 94 f5 14 	jmp	0x29ea	; 0x29ea <main+0x1b72>
    182c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    1830:	83 30       	cpi	r24, 0x03	; 3
    1832:	10 f0       	brcs	.+4      	; 0x1838 <main+0x9c0>
    1834:	0c 94 f1 14 	jmp	0x29e2	; 0x29e2 <main+0x1b6a>
    1838:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <ff_temp_set>
    183c:	8f 5f       	subi	r24, 0xFF	; 255
    183e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <ff_temp_set>
    1842:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <ff_temp_set>
    1846:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <ff_temp_val>
    184a:	60 91 23 01 	lds	r22, 0x0123	; 0x800123 <ff_temp_val>
    184e:	85 e0       	ldi	r24, 0x05	; 5
    1850:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1854:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    1858:	82 ff       	sbrs	r24, 2
    185a:	2b c0       	rjmp	.+86     	; 0x18b2 <main+0xa3a>
    185c:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1860:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    1864:	8b 7f       	andi	r24, 0xFB	; 251
    1866:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    186a:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    186e:	84 60       	ori	r24, 0x04	; 4
    1870:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    1874:	40 e0       	ldi	r20, 0x00	; 0
    1876:	60 e0       	ldi	r22, 0x00	; 0
    1878:	8f e0       	ldi	r24, 0x0F	; 15
    187a:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    187e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    1882:	80 ff       	sbrs	r24, 0
    1884:	02 c0       	rjmp	.+4      	; 0x188a <main+0xa12>
    1886:	0c 94 0c 15 	jmp	0x2a18	; 0x2a18 <main+0x1ba0>
    188a:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    188e:	83 30       	cpi	r24, 0x03	; 3
    1890:	10 f0       	brcs	.+4      	; 0x1896 <main+0xa1e>
    1892:	0c 94 08 15 	jmp	0x2a10	; 0x2a10 <main+0x1b98>
    1896:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    189a:	8f 5f       	subi	r24, 0xFF	; 255
    189c:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <frz_temp_set>
    18a0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    18a4:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <frz_temp_val>
    18a8:	60 91 21 01 	lds	r22, 0x0121	; 0x800121 <frz_temp_val>
    18ac:	81 e4       	ldi	r24, 0x41	; 65
    18ae:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    18b2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    18b6:	83 ff       	sbrs	r24, 3
    18b8:	1c c0       	rjmp	.+56     	; 0x18f2 <main+0xa7a>
    18ba:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    18be:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    18c2:	80 fd       	sbrc	r24, 0
    18c4:	16 c0       	rjmp	.+44     	; 0x18f2 <main+0xa7a>
    18c6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    18ca:	87 7f       	andi	r24, 0xF7	; 247
    18cc:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    18d0:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    18d4:	80 61       	ori	r24, 0x10	; 16
    18d6:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    18da:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    18de:	82 60       	ori	r24, 0x02	; 2
    18e0:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    18e4:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <test_timer>
    18e8:	8e 31       	cpi	r24, 0x1E	; 30
    18ea:	19 f4       	brne	.+6      	; 0x18f2 <main+0xa7a>
    18ec:	81 e0       	ldi	r24, 0x01	; 1
    18ee:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <test_step>
    18f2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    18f6:	87 ff       	sbrs	r24, 7
    18f8:	1a c0       	rjmp	.+52     	; 0x192e <main+0xab6>
    18fa:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    18fe:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    1902:	80 fd       	sbrc	r24, 0
    1904:	14 c0       	rjmp	.+40     	; 0x192e <main+0xab6>
    1906:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    190a:	83 30       	cpi	r24, 0x03	; 3
    190c:	10 f0       	brcs	.+4      	; 0x1912 <main+0xa9a>
    190e:	0c 94 1f 15 	jmp	0x2a3e	; 0x2a3e <main+0x1bc6>
    1912:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <ff_temp_set>
    1916:	8f 5f       	subi	r24, 0xFF	; 255
    1918:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <ff_temp_set>
    191c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <ff_temp_set>
    1920:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <ff_temp_val>
    1924:	60 91 23 01 	lds	r22, 0x0123	; 0x800123 <ff_temp_val>
    1928:	85 e0       	ldi	r24, 0x05	; 5
    192a:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    192e:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <task_flags>
    1932:	8f 7d       	andi	r24, 0xDF	; 223
    1934:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <task_flags>
    1938:	83 b7       	in	r24, 0x33	; 51
    193a:	8a 36       	cpi	r24, 0x6A	; 106
    193c:	79 f4       	brne	.+30     	; 0x195c <main+0xae4>
    193e:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
    1942:	81 11       	cpse	r24, r1
    1944:	0b c0       	rjmp	.+22     	; 0x195c <main+0xae4>
    1946:	88 e6       	ldi	r24, 0x68	; 104
    1948:	83 bf       	out	0x33, r24	; 51
    194a:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    194e:	88 23       	and	r24, r24
    1950:	29 f0       	breq	.+10     	; 0x195c <main+0xae4>
    1952:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    1956:	81 50       	subi	r24, 0x01	; 1
    1958:	80 93 92 00 	sts	0x0092, r24	; 0x800092 <beep_repeats>
    195c:	83 b7       	in	r24, 0x33	; 51
    195e:	88 36       	cpi	r24, 0x68	; 104
    1960:	81 f4       	brne	.+32     	; 0x1982 <main+0xb0a>
    1962:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
    1966:	81 11       	cpse	r24, r1
    1968:	0c c0       	rjmp	.+24     	; 0x1982 <main+0xb0a>
    196a:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    196e:	88 23       	and	r24, r24
    1970:	41 f0       	breq	.+16     	; 0x1982 <main+0xb0a>
    1972:	40 91 92 00 	lds	r20, 0x0092	; 0x800092 <beep_repeats>
    1976:	60 91 93 00 	lds	r22, 0x0093	; 0x800093 <beep_off_saved>
    197a:	80 91 94 00 	lds	r24, 0x0094	; 0x800094 <beep_on_saved>
    197e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1982:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <wdt_timeout_cnt>
    1986:	8f 5f       	subi	r24, 0xFF	; 255
    1988:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <wdt_timeout_cnt>
    198c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <wdt_clear_flag>
    1990:	88 23       	and	r24, r24
    1992:	19 f0       	breq	.+6      	; 0x199a <main+0xb22>
    1994:	a8 95       	wdr
    1996:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <wdt_clear_flag>
    199a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    199e:	80 ff       	sbrs	r24, 0
    19a0:	02 c0       	rjmp	.+4      	; 0x19a6 <main+0xb2e>
    19a2:	0c 94 23 15 	jmp	0x2a46	; 0x2a46 <main+0x1bce>
    19a6:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    19aa:	8e 7f       	andi	r24, 0xFE	; 254
    19ac:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    19b0:	8f e3       	ldi	r24, 0x3F	; 63
    19b2:	87 bb       	out	0x17, r24	; 23
    19b4:	82 e6       	ldi	r24, 0x62	; 98
    19b6:	81 bb       	out	0x11, r24	; 17
    19b8:	8f e0       	ldi	r24, 0x0F	; 15
    19ba:	81 bd       	out	0x21, r24	; 33
    19bc:	d5 bc       	out	0x25, r13	; 37
    19be:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    19c2:	83 fd       	sbrc	r24, 3
    19c4:	02 c0       	rjmp	.+4      	; 0x19ca <main+0xb52>
    19c6:	0c 94 a8 15 	jmp	0x2b50	; 0x2b50 <main+0x1cd8>
    19ca:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    19ce:	87 7f       	andi	r24, 0xF7	; 247
    19d0:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    19d4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    19d8:	80 fd       	sbrc	r24, 0
    19da:	02 c0       	rjmp	.+4      	; 0x19e0 <main+0xb68>
    19dc:	0c 94 9b 15 	jmp	0x2b36	; 0x2b36 <main+0x1cbe>
    19e0:	ff cf       	rjmp	.-2      	; 0x19e0 <main+0xb68>
    19e2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    19e6:	81 60       	ori	r24, 0x01	; 1
    19e8:	8f cb       	rjmp	.-2274   	; 0x1108 <main+0x290>
    19ea:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    19ee:	87 fd       	sbrc	r24, 7
    19f0:	ba cb       	rjmp	.-2188   	; 0x1166 <main+0x2ee>
    19f2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    19f6:	8e 7f       	andi	r24, 0xFE	; 254
    19f8:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    19fc:	8f e0       	ldi	r24, 0x0F	; 15
    19fe:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt3>
    1a02:	80 92 d8 00 	sts	0x00D8, r8	; 0x8000d8 <door_close_cnt1>
    1a06:	85 e0       	ldi	r24, 0x05	; 5
    1a08:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <door_close_cnt2>
    1a0c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1a10:	8f 7e       	andi	r24, 0xEF	; 239
    1a12:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1a16:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1a1a:	80 68       	ori	r24, 0x80	; 128
    1a1c:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1a20:	a2 cb       	rjmp	.-2236   	; 0x1166 <main+0x2ee>
    1a22:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1a26:	82 fd       	sbrc	r24, 2
    1a28:	af c1       	rjmp	.+862    	; 0x1d88 <main+0xf10>
    1a2a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1a2e:	89 70       	andi	r24, 0x09	; 9
    1a30:	09 f0       	breq	.+2      	; 0x1a34 <main+0xbbc>
    1a32:	1d c3       	rjmp	.+1594   	; 0x206e <main+0x11f6>
    1a34:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1a38:	80 fd       	sbrc	r24, 0
    1a3a:	fe c0       	rjmp	.+508    	; 0x1c38 <main+0xdc0>
    1a3c:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <frz_temp_val>
    1a40:	96 51       	subi	r25, 0x16	; 22
    1a42:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    1a46:	81 51       	subi	r24, 0x11	; 17
    1a48:	20 91 1e 01 	lds	r18, 0x011E	; 0x80011e <sensor3_raw>
    1a4c:	29 17       	cp	r18, r25
    1a4e:	50 f4       	brcc	.+20     	; 0x1a64 <main+0xbec>
    1a50:	90 91 28 01 	lds	r25, 0x0128	; 0x800128 <state_flags>
    1a54:	98 60       	ori	r25, 0x08	; 8
    1a56:	90 93 28 01 	sts	0x0128, r25	; 0x800128 <state_flags>
    1a5a:	90 91 13 01 	lds	r25, 0x0113	; 0x800113 <output_state>
    1a5e:	90 62       	ori	r25, 0x20	; 32
    1a60:	90 93 13 01 	sts	0x0113, r25	; 0x800113 <output_state>
    1a64:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1a68:	89 17       	cp	r24, r25
    1a6a:	70 f4       	brcc	.+28     	; 0x1a88 <main+0xc10>
    1a6c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    1a70:	83 ff       	sbrs	r24, 3
    1a72:	0a c0       	rjmp	.+20     	; 0x1a88 <main+0xc10>
    1a74:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    1a78:	87 7f       	andi	r24, 0xF7	; 247
    1a7a:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
    1a7e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1a82:	8f 7d       	andi	r24, 0xDF	; 223
    1a84:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1a88:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1a8c:	80 fd       	sbrc	r24, 0
    1a8e:	d7 c0       	rjmp	.+430    	; 0x1c3e <main+0xdc6>
    1a90:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <frz_temp_val>
    1a94:	9c 50       	subi	r25, 0x0C	; 12
    1a96:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    1a9a:	87 50       	subi	r24, 0x07	; 7
    1a9c:	20 91 dc 00 	lds	r18, 0x00DC	; 0x8000dc <mode_state>
    1aa0:	22 fd       	sbrc	r18, 2
    1aa2:	19 c0       	rjmp	.+50     	; 0x1ad6 <main+0xc5e>
    1aa4:	20 91 9c 00 	lds	r18, 0x009C	; 0x80009c <sensor_valid_flags>
    1aa8:	20 ff       	sbrs	r18, 0
    1aaa:	15 c0       	rjmp	.+42     	; 0x1ad6 <main+0xc5e>
    1aac:	20 91 27 01 	lds	r18, 0x0127	; 0x800127 <defrost_flags>
    1ab0:	25 fd       	sbrc	r18, 5
    1ab2:	11 c0       	rjmp	.+34     	; 0x1ad6 <main+0xc5e>
    1ab4:	20 91 13 01 	lds	r18, 0x0113	; 0x800113 <output_state>
    1ab8:	20 ff       	sbrs	r18, 0
    1aba:	0d c0       	rjmp	.+26     	; 0x1ad6 <main+0xc5e>
    1abc:	20 91 1e 01 	lds	r18, 0x011E	; 0x80011e <sensor3_raw>
    1ac0:	29 17       	cp	r18, r25
    1ac2:	48 f0       	brcs	.+18     	; 0x1ad6 <main+0xc5e>
    1ac4:	90 91 29 01 	lds	r25, 0x0129	; 0x800129 <alarm_flags>
    1ac8:	91 11       	cpse	r25, r1
    1aca:	05 c0       	rjmp	.+10     	; 0x1ad6 <main+0xc5e>
    1acc:	90 91 27 01 	lds	r25, 0x0127	; 0x800127 <defrost_flags>
    1ad0:	92 60       	ori	r25, 0x02	; 2
    1ad2:	90 93 27 01 	sts	0x0127, r25	; 0x800127 <defrost_flags>
    1ad6:	90 91 13 01 	lds	r25, 0x0113	; 0x800113 <output_state>
    1ada:	90 ff       	sbrs	r25, 0
    1adc:	b3 c0       	rjmp	.+358    	; 0x1c44 <main+0xdcc>
    1ade:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1ae2:	89 17       	cp	r24, r25
    1ae4:	08 f0       	brcs	.+2      	; 0x1ae8 <main+0xc70>
    1ae6:	ae c0       	rjmp	.+348    	; 0x1c44 <main+0xdcc>
    1ae8:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1aec:	8d 7f       	andi	r24, 0xFD	; 253
    1aee:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1af2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1af6:	8f 7e       	andi	r24, 0xEF	; 239
    1af8:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1afc:	10 93 c8 00 	sts	0x00C8, r17	; 0x8000c8 <comp_timer_16+0x1>
    1b00:	00 93 c7 00 	sts	0x00C7, r16	; 0x8000c7 <comp_timer_16>
    1b04:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    1b08:	80 ff       	sbrs	r24, 0
    1b0a:	37 c0       	rjmp	.+110    	; 0x1b7a <main+0xd02>
    1b0c:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1b10:	81 fd       	sbrc	r24, 1
    1b12:	33 c0       	rjmp	.+102    	; 0x1b7a <main+0xd02>
    1b14:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1b18:	83 71       	andi	r24, 0x13	; 19
    1b1a:	80 31       	cpi	r24, 0x10	; 16
    1b1c:	a9 f4       	brne	.+42     	; 0x1b48 <main+0xcd0>
    1b1e:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1b22:	87 fd       	sbrc	r24, 7
    1b24:	bb c0       	rjmp	.+374    	; 0x1c9c <main+0xe24>
    1b26:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1b2a:	80 68       	ori	r24, 0x80	; 128
    1b2c:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <comp_flags>
    1b30:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1b34:	82 60       	ori	r24, 0x02	; 2
    1b36:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1b3a:	8f e0       	ldi	r24, 0x0F	; 15
    1b3c:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_timer_lo>
    1b40:	10 92 c8 00 	sts	0x00C8, r1	; 0x8000c8 <comp_timer_16+0x1>
    1b44:	10 92 c7 00 	sts	0x00C7, r1	; 0x8000c7 <comp_timer_16>
    1b48:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1b4c:	87 fd       	sbrc	r24, 7
    1b4e:	15 c0       	rjmp	.+42     	; 0x1b7a <main+0xd02>
    1b50:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1b54:	81 fd       	sbrc	r24, 1
    1b56:	11 c0       	rjmp	.+34     	; 0x1b7a <main+0xd02>
    1b58:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    1b5c:	80 fd       	sbrc	r24, 0
    1b5e:	0d c0       	rjmp	.+26     	; 0x1b7a <main+0xd02>
    1b60:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1b64:	81 fd       	sbrc	r24, 1
    1b66:	09 c0       	rjmp	.+18     	; 0x1b7a <main+0xd02>
    1b68:	80 91 c7 00 	lds	r24, 0x00C7	; 0x8000c7 <comp_timer_16>
    1b6c:	90 91 c8 00 	lds	r25, 0x00C8	; 0x8000c8 <comp_timer_16+0x1>
    1b70:	01 96       	adiw	r24, 0x01	; 1
    1b72:	90 93 c8 00 	sts	0x00C8, r25	; 0x8000c8 <comp_timer_16+0x1>
    1b76:	80 93 c7 00 	sts	0x00C7, r24	; 0x8000c7 <comp_timer_16>
    1b7a:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_timer_lo>
    1b7e:	88 23       	and	r24, r24
    1b80:	b9 f0       	breq	.+46     	; 0x1bb0 <main+0xd38>
    1b82:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1b86:	82 71       	andi	r24, 0x12	; 18
    1b88:	80 31       	cpi	r24, 0x10	; 16
    1b8a:	91 f4       	brne	.+36     	; 0x1bb0 <main+0xd38>
    1b8c:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1b90:	81 fd       	sbrc	r24, 1
    1b92:	0e c0       	rjmp	.+28     	; 0x1bb0 <main+0xd38>
    1b94:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1b98:	80 fd       	sbrc	r24, 0
    1b9a:	0a c0       	rjmp	.+20     	; 0x1bb0 <main+0xd38>
    1b9c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1ba0:	82 60       	ori	r24, 0x02	; 2
    1ba2:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1ba6:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_timer_lo>
    1baa:	81 50       	subi	r24, 0x01	; 1
    1bac:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_timer_lo>
    1bb0:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <mode_flags>
    1bb4:	80 fd       	sbrc	r24, 0
    1bb6:	33 c2       	rjmp	.+1126   	; 0x201e <main+0x11a6>
    1bb8:	80 91 c7 00 	lds	r24, 0x00C7	; 0x8000c7 <comp_timer_16>
    1bbc:	90 91 c8 00 	lds	r25, 0x00C8	; 0x8000c8 <comp_timer_16+0x1>
    1bc0:	80 3e       	cpi	r24, 0xE0	; 224
    1bc2:	91 05       	cpc	r25, r1
    1bc4:	c8 f0       	brcs	.+50     	; 0x1bf8 <main+0xd80>
    1bc6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1bca:	82 71       	andi	r24, 0x12	; 18
    1bcc:	80 31       	cpi	r24, 0x10	; 16
    1bce:	a1 f4       	brne	.+40     	; 0x1bf8 <main+0xd80>
    1bd0:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1bd4:	81 fd       	sbrc	r24, 1
    1bd6:	10 c0       	rjmp	.+32     	; 0x1bf8 <main+0xd80>
    1bd8:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1bdc:	80 fd       	sbrc	r24, 0
    1bde:	0c c0       	rjmp	.+24     	; 0x1bf8 <main+0xd80>
    1be0:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1be4:	82 60       	ori	r24, 0x02	; 2
    1be6:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1bea:	8f e0       	ldi	r24, 0x0F	; 15
    1bec:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_timer_lo>
    1bf0:	10 92 c8 00 	sts	0x00C8, r1	; 0x8000c8 <comp_timer_16+0x1>
    1bf4:	10 92 c7 00 	sts	0x00C7, r1	; 0x8000c7 <comp_timer_16>
    1bf8:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1bfc:	84 ff       	sbrs	r24, 4
    1bfe:	12 c0       	rjmp	.+36     	; 0x1c24 <main+0xdac>
    1c00:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_timer_lo>
    1c04:	88 23       	and	r24, r24
    1c06:	71 f0       	breq	.+28     	; 0x1c24 <main+0xdac>
    1c08:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1c0c:	81 fd       	sbrc	r24, 1
    1c0e:	0a c0       	rjmp	.+20     	; 0x1c24 <main+0xdac>
    1c10:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c14:	83 70       	andi	r24, 0x03	; 3
    1c16:	83 30       	cpi	r24, 0x03	; 3
    1c18:	29 f4       	brne	.+10     	; 0x1c24 <main+0xdac>
    1c1a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c1e:	8d 7f       	andi	r24, 0xFD	; 253
    1c20:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1c24:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c28:	81 ff       	sbrs	r24, 1
    1c2a:	40 c0       	rjmp	.+128    	; 0x1cac <main+0xe34>
    1c2c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c30:	8e 7f       	andi	r24, 0xFE	; 254
    1c32:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1c36:	3a c0       	rjmp	.+116    	; 0x1cac <main+0xe34>
    1c38:	83 ef       	ldi	r24, 0xF3	; 243
    1c3a:	9e ee       	ldi	r25, 0xEE	; 238
    1c3c:	05 cf       	rjmp	.-502    	; 0x1a48 <main+0xbd0>
    1c3e:	8d ef       	ldi	r24, 0xFD	; 253
    1c40:	98 ef       	ldi	r25, 0xF8	; 248
    1c42:	2c cf       	rjmp	.-424    	; 0x1a9c <main+0xc24>
    1c44:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c48:	84 fd       	sbrc	r24, 4
    1c4a:	18 c0       	rjmp	.+48     	; 0x1c7c <main+0xe04>
    1c4c:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1c50:	82 60       	ori	r24, 0x02	; 2
    1c52:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1c56:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1c5a:	8f 7e       	andi	r24, 0xEF	; 239
    1c5c:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1c60:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1c64:	81 ff       	sbrs	r24, 1
    1c66:	4e cf       	rjmp	.-356    	; 0x1b04 <main+0xc8c>
    1c68:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1c6c:	83 fd       	sbrc	r24, 3
    1c6e:	12 c0       	rjmp	.+36     	; 0x1c94 <main+0xe1c>
    1c70:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c74:	80 61       	ori	r24, 0x10	; 16
    1c76:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1c7a:	44 cf       	rjmp	.-376    	; 0x1b04 <main+0xc8c>
    1c7c:	80 91 c7 00 	lds	r24, 0x00C7	; 0x8000c7 <comp_timer_16>
    1c80:	90 91 c8 00 	lds	r25, 0x00C8	; 0x8000c8 <comp_timer_16+0x1>
    1c84:	89 2b       	or	r24, r25
    1c86:	11 f3       	breq	.-60     	; 0x1c4c <main+0xdd4>
    1c88:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1c8c:	8d 7f       	andi	r24, 0xFD	; 253
    1c8e:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1c92:	e6 cf       	rjmp	.-52     	; 0x1c60 <main+0xde8>
    1c94:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1c98:	8f 7e       	andi	r24, 0xEF	; 239
    1c9a:	ed cf       	rjmp	.-38     	; 0x1c76 <main+0xdfe>
    1c9c:	80 91 c7 00 	lds	r24, 0x00C7	; 0x8000c7 <comp_timer_16>
    1ca0:	90 91 c8 00 	lds	r25, 0x00C8	; 0x8000c8 <comp_timer_16+0x1>
    1ca4:	88 37       	cpi	r24, 0x78	; 120
    1ca6:	91 05       	cpc	r25, r1
    1ca8:	08 f0       	brcs	.+2      	; 0x1cac <main+0xe34>
    1caa:	4e cf       	rjmp	.-356    	; 0x1b48 <main+0xcd0>
    1cac:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1cb0:	80 ff       	sbrs	r24, 0
    1cb2:	1d c0       	rjmp	.+58     	; 0x1cee <main+0xe76>
    1cb4:	10 92 d2 00 	sts	0x00D2, r1	; 0x8000d2 <timer_16_a+0x1>
    1cb8:	10 92 d1 00 	sts	0x00D1, r1	; 0x8000d1 <timer_16_a>
    1cbc:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <defrost_tmr1>
    1cc0:	88 23       	and	r24, r24
    1cc2:	61 f0       	breq	.+24     	; 0x1cdc <main+0xe64>
    1cc4:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
    1cc8:	80 33       	cpi	r24, 0x30	; 48
    1cca:	88 f4       	brcc	.+34     	; 0x1cee <main+0xe76>
    1ccc:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <defrost_tmr2>
    1cd0:	81 11       	cpse	r24, r1
    1cd2:	0d c0       	rjmp	.+26     	; 0x1cee <main+0xe76>
    1cd4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1cd8:	89 70       	andi	r24, 0x09	; 9
    1cda:	49 f4       	brne	.+18     	; 0x1cee <main+0xe76>
    1cdc:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1ce0:	8e 7f       	andi	r24, 0xFE	; 254
    1ce2:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
    1ce6:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    1cea:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <ff_temp_set>
    1cee:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1cf2:	85 ff       	sbrs	r24, 5
    1cf4:	1d c0       	rjmp	.+58     	; 0x1d30 <main+0xeb8>
    1cf6:	10 92 d0 00 	sts	0x00D0, r1	; 0x8000d0 <timer_16_b+0x1>
    1cfa:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <timer_16_b>
    1cfe:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr3>
    1d02:	88 23       	and	r24, r24
    1d04:	61 f0       	breq	.+24     	; 0x1d1e <main+0xea6>
    1d06:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <sensor2_raw>
    1d0a:	80 33       	cpi	r24, 0x30	; 48
    1d0c:	88 f4       	brcc	.+34     	; 0x1d30 <main+0xeb8>
    1d0e:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <defrost_tmr2>
    1d12:	81 11       	cpse	r24, r1
    1d14:	0d c0       	rjmp	.+26     	; 0x1d30 <main+0xeb8>
    1d16:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1d1a:	89 70       	andi	r24, 0x09	; 9
    1d1c:	49 f4       	brne	.+18     	; 0x1d30 <main+0xeb8>
    1d1e:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1d22:	8f 7d       	andi	r24, 0xDF	; 223
    1d24:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
    1d28:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    1d2c:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <frz_temp_set>
    1d30:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1d34:	8c 70       	andi	r24, 0x0C	; 12
    1d36:	41 f5       	brne	.+80     	; 0x1d88 <main+0xf10>
    1d38:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1d3c:	85 fd       	sbrc	r24, 5
    1d3e:	24 c0       	rjmp	.+72     	; 0x1d88 <main+0xf10>
    1d40:	90 91 18 01 	lds	r25, 0x0118	; 0x800118 <defrost_counter>
    1d44:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <stage_timeout_val>
    1d48:	98 17       	cp	r25, r24
    1d4a:	f0 f0       	brcs	.+60     	; 0x1d88 <main+0xf10>
    1d4c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1d50:	80 ff       	sbrs	r24, 0
    1d52:	1a c0       	rjmp	.+52     	; 0x1d88 <main+0xf10>
    1d54:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1d58:	81 72       	andi	r24, 0x21	; 33
    1d5a:	b1 f4       	brne	.+44     	; 0x1d88 <main+0xf10>
    1d5c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1d60:	86 fd       	sbrc	r24, 6
    1d62:	12 c0       	rjmp	.+36     	; 0x1d88 <main+0xf10>
    1d64:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1d68:	84 60       	ori	r24, 0x04	; 4
    1d6a:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1d6e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1d72:	81 7f       	andi	r24, 0xF1	; 241
    1d74:	82 60       	ori	r24, 0x02	; 2
    1d76:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1d7a:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1d7e:	82 ff       	sbrs	r24, 2
    1d80:	e0 c1       	rjmp	.+960    	; 0x2142 <main+0x12ca>
    1d82:	85 e0       	ldi	r24, 0x05	; 5
    1d84:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <defrost_work_state>
    1d88:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1d8c:	82 ff       	sbrs	r24, 2
    1d8e:	0e c1       	rjmp	.+540    	; 0x1fac <main+0x1134>
    1d90:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1d94:	8c 7f       	andi	r24, 0xFC	; 252
    1d96:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1d9a:	e0 91 23 01 	lds	r30, 0x0123	; 0x800123 <ff_temp_val>
    1d9e:	e3 70       	andi	r30, 0x03	; 3
    1da0:	f0 e0       	ldi	r31, 0x00	; 0
    1da2:	e4 59       	subi	r30, 0x94	; 148
    1da4:	ff 4f       	sbci	r31, 0xFF	; 255
    1da6:	80 81       	ld	r24, Z
    1da8:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <ff_thr_lo>
    1dac:	e0 91 23 01 	lds	r30, 0x0123	; 0x800123 <ff_temp_val>
    1db0:	e3 70       	andi	r30, 0x03	; 3
    1db2:	f0 e0       	ldi	r31, 0x00	; 0
    1db4:	e4 59       	subi	r30, 0x94	; 148
    1db6:	ff 4f       	sbci	r31, 0xFF	; 255
    1db8:	80 81       	ld	r24, Z
    1dba:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <ff_thr_hi>
    1dbe:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    1dc2:	8c 50       	subi	r24, 0x0C	; 12
    1dc4:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_fan_lo>
    1dc8:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    1dcc:	87 50       	subi	r24, 0x07	; 7
    1dce:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_fan_hi>
    1dd2:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    1dd6:	86 51       	subi	r24, 0x16	; 22
    1dd8:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <frz_damper_lo>
    1ddc:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    1de0:	81 51       	subi	r24, 0x11	; 17
    1de2:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <frz_damper_hi>
    1de6:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <sensor1_raw>
    1dea:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <ff_thr_lo>
    1dee:	89 17       	cp	r24, r25
    1df0:	08 f0       	brcs	.+2      	; 0x1df4 <main+0xf7c>
    1df2:	aa c1       	rjmp	.+852    	; 0x2148 <main+0x12d0>
    1df4:	10 92 fe 00 	sts	0x00FE, r1	; 0x8000fe <defrost_work_state>
    1df8:	10 92 cc 00 	sts	0x00CC, r1	; 0x8000cc <timer_16_d+0x1>
    1dfc:	10 92 cb 00 	sts	0x00CB, r1	; 0x8000cb <timer_16_d>
    1e00:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1e04:	81 7f       	andi	r24, 0xF1	; 241
    1e06:	82 60       	ori	r24, 0x02	; 2
    1e08:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1e0c:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1e10:	86 70       	andi	r24, 0x06	; 6
    1e12:	82 30       	cpi	r24, 0x02	; 2
    1e14:	21 f5       	brne	.+72     	; 0x1e5e <main+0xfe6>
    1e16:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1e1a:	83 fd       	sbrc	r24, 3
    1e1c:	a7 c1       	rjmp	.+846    	; 0x216c <main+0x12f4>
    1e1e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1e22:	85 60       	ori	r24, 0x05	; 5
    1e24:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1e28:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1e2c:	8f 7e       	andi	r24, 0xEF	; 239
    1e2e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1e32:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1e36:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <frz_damper_lo>
    1e3a:	98 17       	cp	r25, r24
    1e3c:	28 f4       	brcc	.+10     	; 0x1e48 <main+0xfd0>
    1e3e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1e42:	80 62       	ori	r24, 0x20	; 32
    1e44:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1e48:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1e4c:	80 91 02 01 	lds	r24, 0x0102	; 0x800102 <frz_damper_hi>
    1e50:	89 17       	cp	r24, r25
    1e52:	28 f4       	brcc	.+10     	; 0x1e5e <main+0xfe6>
    1e54:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1e58:	8f 7d       	andi	r24, 0xDF	; 223
    1e5a:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1e5e:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1e62:	8c 7f       	andi	r24, 0xFC	; 252
    1e64:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1e68:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    1e6c:	8f 39       	cpi	r24, 0x9F	; 159
    1e6e:	20 f0       	brcs	.+8      	; 0x1e78 <main+0x1000>
    1e70:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1e74:	84 ff       	sbrs	r24, 4
    1e76:	18 c0       	rjmp	.+48     	; 0x1ea8 <main+0x1030>
    1e78:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
    1e7c:	88 23       	and	r24, r24
    1e7e:	a1 f0       	breq	.+40     	; 0x1ea8 <main+0x1030>
    1e80:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1e84:	82 ff       	sbrs	r24, 2
    1e86:	10 c0       	rjmp	.+32     	; 0x1ea8 <main+0x1030>
    1e88:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1e8c:	81 7f       	andi	r24, 0xF1	; 241
    1e8e:	84 60       	ori	r24, 0x04	; 4
    1e90:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1e94:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1e98:	8a 7f       	andi	r24, 0xFA	; 250
    1e9a:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1e9e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1ea2:	88 60       	ori	r24, 0x08	; 8
    1ea4:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1ea8:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1eac:	82 ff       	sbrs	r24, 2
    1eae:	1e c0       	rjmp	.+60     	; 0x1eec <main+0x1074>
    1eb0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1eb4:	84 fd       	sbrc	r24, 4
    1eb6:	1a c0       	rjmp	.+52     	; 0x1eec <main+0x1074>
    1eb8:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1ebc:	82 fd       	sbrc	r24, 2
    1ebe:	04 c0       	rjmp	.+8      	; 0x1ec8 <main+0x1050>
    1ec0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ec4:	80 fd       	sbrc	r24, 0
    1ec6:	12 c0       	rjmp	.+36     	; 0x1eec <main+0x1074>
    1ec8:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <defrost_retry_cnt>
    1ecc:	84 30       	cpi	r24, 0x04	; 4
    1ece:	08 f0       	brcs	.+2      	; 0x1ed2 <main+0x105a>
    1ed0:	56 c1       	rjmp	.+684    	; 0x217e <main+0x1306>
    1ed2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    1ed6:	8f 39       	cpi	r24, 0x9F	; 159
    1ed8:	48 f4       	brcc	.+18     	; 0x1eec <main+0x1074>
    1eda:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
    1ede:	81 11       	cpse	r24, r1
    1ee0:	05 c0       	rjmp	.+10     	; 0x1eec <main+0x1074>
    1ee2:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <defrost_retry_cnt>
    1ee6:	8f 5f       	subi	r24, 0xFF	; 255
    1ee8:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <defrost_retry_cnt>
    1eec:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ef0:	81 7f       	andi	r24, 0xF1	; 241
    1ef2:	88 60       	ori	r24, 0x08	; 8
    1ef4:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1ef8:	b0 92 fe 00 	sts	0x00FE, r11	; 0x8000fe <defrost_work_state>
    1efc:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1f00:	82 7c       	andi	r24, 0xC2	; 194
    1f02:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1f06:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1f0a:	82 fd       	sbrc	r24, 2
    1f0c:	45 c1       	rjmp	.+650    	; 0x2198 <main+0x1320>
    1f0e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f12:	81 60       	ori	r24, 0x01	; 1
    1f14:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1f18:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1f1c:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <frz_fan_hi>
    1f20:	98 17       	cp	r25, r24
    1f22:	c0 f4       	brcc	.+48     	; 0x1f54 <main+0x10dc>
    1f24:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_d>
    1f28:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_d+0x1>
    1f2c:	89 2b       	or	r24, r25
    1f2e:	91 f4       	brne	.+36     	; 0x1f54 <main+0x10dc>
    1f30:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f34:	8c 70       	andi	r24, 0x0C	; 12
    1f36:	71 f0       	breq	.+28     	; 0x1f54 <main+0x10dc>
    1f38:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1f3c:	83 fd       	sbrc	r24, 3
    1f3e:	30 c1       	rjmp	.+608    	; 0x21a0 <main+0x1328>
    1f40:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1f44:	80 61       	ori	r24, 0x10	; 16
    1f46:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1f4a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1f4e:	80 62       	ori	r24, 0x20	; 32
    1f50:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1f54:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    1f58:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <frz_fan_lo>
    1f5c:	98 17       	cp	r25, r24
    1f5e:	68 f0       	brcs	.+26     	; 0x1f7a <main+0x1102>
    1f60:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f64:	8c 70       	andi	r24, 0x0C	; 12
    1f66:	49 f0       	breq	.+18     	; 0x1f7a <main+0x1102>
    1f68:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1f6c:	8f 7c       	andi	r24, 0xCF	; 207
    1f6e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1f72:	10 93 cc 00 	sts	0x00CC, r17	; 0x8000cc <timer_16_d+0x1>
    1f76:	00 93 cb 00 	sts	0x00CB, r16	; 0x8000cb <timer_16_d>
    1f7a:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1f7e:	8c 7f       	andi	r24, 0xFC	; 252
    1f80:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1f84:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
    1f88:	88 23       	and	r24, r24
    1f8a:	09 f4       	brne	.+2      	; 0x1f8e <main+0x1116>
    1f8c:	0d c1       	rjmp	.+538    	; 0x21a8 <main+0x1330>
    1f8e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f92:	83 ff       	sbrs	r24, 3
    1f94:	0b c0       	rjmp	.+22     	; 0x1fac <main+0x1134>
    1f96:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1f9a:	81 7f       	andi	r24, 0xF1	; 241
    1f9c:	88 60       	ori	r24, 0x08	; 8
    1f9e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1fa2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1fa6:	82 7f       	andi	r24, 0xF2	; 242
    1fa8:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    1fac:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    1fb0:	83 30       	cpi	r24, 0x03	; 3
    1fb2:	09 f0       	breq	.+2      	; 0x1fb6 <main+0x113e>
    1fb4:	42 c1       	rjmp	.+644    	; 0x223a <main+0x13c2>
    1fb6:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <frz_temp_val>
    1fba:	83 30       	cpi	r24, 0x03	; 3
    1fbc:	09 f0       	breq	.+2      	; 0x1fc0 <main+0x1148>
    1fbe:	3d c1       	rjmp	.+634    	; 0x223a <main+0x13c2>
    1fc0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    1fc4:	89 70       	andi	r24, 0x09	; 9
    1fc6:	09 f0       	breq	.+2      	; 0x1fca <main+0x1152>
    1fc8:	38 c1       	rjmp	.+624    	; 0x223a <main+0x13c2>
    1fca:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1fce:	80 62       	ori	r24, 0x20	; 32
    1fd0:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1fd4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1fd8:	81 ff       	sbrs	r24, 1
    1fda:	33 c1       	rjmp	.+614    	; 0x2242 <main+0x13ca>
    1fdc:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    1fe0:	80 64       	ori	r24, 0x40	; 64
    1fe2:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    1fe6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <work_minutes>
    1fea:	88 30       	cpi	r24, 0x08	; 8
    1fec:	08 f4       	brcc	.+2      	; 0x1ff0 <main+0x1178>
    1fee:	bb c8       	rjmp	.-3722   	; 0x1166 <main+0x2ee>
    1ff0:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    1ff4:	80 ff       	sbrs	r24, 0
    1ff6:	29 c1       	rjmp	.+594    	; 0x224a <main+0x13d2>
    1ff8:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    1ffc:	81 fd       	sbrc	r24, 1
    1ffe:	25 c1       	rjmp	.+586    	; 0x224a <main+0x13d2>
    2000:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    2004:	8b 34       	cpi	r24, 0x4B	; 75
    2006:	08 f4       	brcc	.+2      	; 0x200a <main+0x1192>
    2008:	20 c1       	rjmp	.+576    	; 0x224a <main+0x13d2>
    200a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    200e:	84 fd       	sbrc	r24, 4
    2010:	1c c1       	rjmp	.+568    	; 0x224a <main+0x13d2>
    2012:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2016:	84 60       	ori	r24, 0x04	; 4
    2018:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    201c:	a4 c8       	rjmp	.-3768   	; 0x1166 <main+0x2ee>
    201e:	80 91 c7 00 	lds	r24, 0x00C7	; 0x8000c7 <comp_timer_16>
    2022:	90 91 c8 00 	lds	r25, 0x00C8	; 0x8000c8 <comp_timer_16+0x1>
    2026:	88 37       	cpi	r24, 0x78	; 120
    2028:	91 05       	cpc	r25, r1
    202a:	08 f4       	brcc	.+2      	; 0x202e <main+0x11b6>
    202c:	e5 cd       	rjmp	.-1078   	; 0x1bf8 <main+0xd80>
    202e:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2032:	82 71       	andi	r24, 0x12	; 18
    2034:	80 31       	cpi	r24, 0x10	; 16
    2036:	09 f0       	breq	.+2      	; 0x203a <main+0x11c2>
    2038:	df cd       	rjmp	.-1090   	; 0x1bf8 <main+0xd80>
    203a:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    203e:	81 fd       	sbrc	r24, 1
    2040:	db cd       	rjmp	.-1098   	; 0x1bf8 <main+0xd80>
    2042:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2046:	80 fd       	sbrc	r24, 0
    2048:	d7 cd       	rjmp	.-1106   	; 0x1bf8 <main+0xd80>
    204a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    204e:	82 60       	ori	r24, 0x02	; 2
    2050:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    2054:	8f e0       	ldi	r24, 0x0F	; 15
    2056:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_timer_lo>
    205a:	10 92 c8 00 	sts	0x00C8, r1	; 0x8000c8 <comp_timer_16+0x1>
    205e:	10 92 c7 00 	sts	0x00C7, r1	; 0x8000c7 <comp_timer_16>
    2062:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <mode_flags>
    2066:	8e 7f       	andi	r24, 0xFE	; 254
    2068:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <mode_flags>
    206c:	c5 cd       	rjmp	.-1142   	; 0x1bf8 <main+0xd80>
    206e:	e0 91 23 01 	lds	r30, 0x0123	; 0x800123 <ff_temp_val>
    2072:	e3 70       	andi	r30, 0x03	; 3
    2074:	f0 e0       	ldi	r31, 0x00	; 0
    2076:	e4 59       	subi	r30, 0x94	; 148
    2078:	ff 4f       	sbci	r31, 0xFF	; 255
    207a:	80 81       	ld	r24, Z
    207c:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <ff_thr_lo>
    2080:	e0 91 23 01 	lds	r30, 0x0123	; 0x800123 <ff_temp_val>
    2084:	e3 70       	andi	r30, 0x03	; 3
    2086:	f0 e0       	ldi	r31, 0x00	; 0
    2088:	e4 59       	subi	r30, 0x94	; 148
    208a:	ff 4f       	sbci	r31, 0xFF	; 255
    208c:	80 81       	ld	r24, Z
    208e:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <ff_thr_hi>
    2092:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    2096:	8c 50       	subi	r24, 0x0C	; 12
    2098:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_fan_lo>
    209c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    20a0:	87 50       	subi	r24, 0x07	; 7
    20a2:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_fan_hi>
    20a6:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    20aa:	86 51       	subi	r24, 0x16	; 22
    20ac:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <frz_damper_lo>
    20b0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    20b4:	81 51       	subi	r24, 0x11	; 17
    20b6:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <frz_damper_hi>
    20ba:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <alarm_blink_phase>
    20be:	88 23       	and	r24, r24
    20c0:	51 f0       	breq	.+20     	; 0x20d6 <main+0x125e>
    20c2:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt3>
    20c6:	81 11       	cpse	r24, r1
    20c8:	06 c0       	rjmp	.+12     	; 0x20d6 <main+0x125e>
    20ca:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    20ce:	86 7d       	andi	r24, 0xD6	; 214
    20d0:	81 60       	ori	r24, 0x01	; 1
    20d2:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    20d6:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <alarm_blink_toggle>
    20da:	88 23       	and	r24, r24
    20dc:	69 f0       	breq	.+26     	; 0x20f8 <main+0x1280>
    20de:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_close_cnt1>
    20e2:	81 11       	cpse	r24, r1
    20e4:	09 c0       	rjmp	.+18     	; 0x20f8 <main+0x1280>
    20e6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    20ea:	8a 7e       	andi	r24, 0xEA	; 234
    20ec:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    20f0:	90 92 d6 00 	sts	0x00D6, r9	; 0x8000d6 <door_close_cnt3>
    20f4:	d0 93 d8 00 	sts	0x00D8, r29	; 0x8000d8 <door_close_cnt1>
    20f8:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    20fc:	80 ff       	sbrs	r24, 0
    20fe:	19 c0       	rjmp	.+50     	; 0x2132 <main+0x12ba>
    2100:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <alarm_blink_toggle>
    2104:	88 23       	and	r24, r24
    2106:	21 f0       	breq	.+8      	; 0x2110 <main+0x1298>
    2108:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    210c:	8b 34       	cpi	r24, 0x4B	; 75
    210e:	88 f4       	brcc	.+34     	; 0x2132 <main+0x12ba>
    2110:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2114:	84 60       	ori	r24, 0x04	; 4
    2116:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    211a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    211e:	80 ff       	sbrs	r24, 0
    2120:	0c c0       	rjmp	.+24     	; 0x213a <main+0x12c2>
    2122:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_close_cnt1>
    2126:	81 11       	cpse	r24, r1
    2128:	08 c0       	rjmp	.+16     	; 0x213a <main+0x12c2>
    212a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    212e:	80 61       	ori	r24, 0x10	; 16
    2130:	80 cd       	rjmp	.-1280   	; 0x1c32 <main+0xdba>
    2132:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2136:	8b 7f       	andi	r24, 0xFB	; 251
    2138:	ee cf       	rjmp	.-36     	; 0x2116 <main+0x129e>
    213a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    213e:	8f 7e       	andi	r24, 0xEF	; 239
    2140:	78 cd       	rjmp	.-1296   	; 0x1c32 <main+0xdba>
    2142:	10 92 fe 00 	sts	0x00FE, r1	; 0x8000fe <defrost_work_state>
    2146:	20 ce       	rjmp	.-960    	; 0x1d88 <main+0xf10>
    2148:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    214c:	81 7f       	andi	r24, 0xF1	; 241
    214e:	84 60       	ori	r24, 0x04	; 4
    2150:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    2154:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2158:	8a 7c       	andi	r24, 0xCA	; 202
    215a:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    215e:	f0 92 ce 00 	sts	0x00CE, r15	; 0x8000ce <timer_16_c+0x1>
    2162:	e0 92 cd 00 	sts	0x00CD, r14	; 0x8000cd <timer_16_c>
    2166:	a0 92 fe 00 	sts	0x00FE, r10	; 0x8000fe <defrost_work_state>
    216a:	50 ce       	rjmp	.-864    	; 0x1e0c <main+0xf94>
    216c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    2170:	81 60       	ori	r24, 0x01	; 1
    2172:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    2176:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    217a:	8b 7e       	andi	r24, 0xEB	; 235
    217c:	58 ce       	rjmp	.-848    	; 0x1e2e <main+0xfb6>
    217e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor4_raw>
    2182:	8f 39       	cpi	r24, 0x9F	; 159
    2184:	08 f4       	brcc	.+2      	; 0x2188 <main+0x1310>
    2186:	b2 ce       	rjmp	.-668    	; 0x1eec <main+0x1074>
    2188:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <defrost_work_state>
    218c:	88 23       	and	r24, r24
    218e:	09 f4       	brne	.+2      	; 0x2192 <main+0x131a>
    2190:	ad ce       	rjmp	.-678    	; 0x1eec <main+0x1074>
    2192:	10 92 1a 01 	sts	0x011A, r1	; 0x80011a <defrost_retry_cnt>
    2196:	aa ce       	rjmp	.-684    	; 0x1eec <main+0x1074>
    2198:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    219c:	8e 7f       	andi	r24, 0xFE	; 254
    219e:	ba ce       	rjmp	.-652    	; 0x1f14 <main+0x109c>
    21a0:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    21a4:	8f 7e       	andi	r24, 0xEF	; 239
    21a6:	cf ce       	rjmp	.-610    	; 0x1f46 <main+0x10ce>
    21a8:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    21ac:	83 ff       	sbrs	r24, 3
    21ae:	fe ce       	rjmp	.-516    	; 0x1fac <main+0x1134>
    21b0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    21b4:	87 7f       	andi	r24, 0xF7	; 247
    21b6:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    21ba:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    21be:	83 7f       	andi	r24, 0xF3	; 243
    21c0:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <defrost_flags>
    21c4:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    21c8:	8f 7d       	andi	r24, 0xDF	; 223
    21ca:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    21ce:	10 92 18 01 	sts	0x0118, r1	; 0x800118 <defrost_counter>
    21d2:	10 92 b9 00 	sts	0x00B9, r1	; 0x8000b9 <defrost_accum_min>
    21d6:	10 92 b8 00 	sts	0x00B8, r1	; 0x8000b8 <heating_time_cnt>
    21da:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <sensor3_raw>
    21de:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <frz_exit_thr>
    21e2:	98 17       	cp	r25, r24
    21e4:	e0 f0       	brcs	.+56     	; 0x221e <main+0x13a6>
    21e6:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <sensor2_raw>
    21ea:	8a 38       	cpi	r24, 0x8A	; 138
    21ec:	c0 f0       	brcs	.+48     	; 0x221e <main+0x13a6>
    21ee:	10 92 bb 00 	sts	0x00BB, r1	; 0x8000bb <precool_time_val>
    21f2:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <comp_run_min>
    21f6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    21fa:	8f 7c       	andi	r24, 0xCF	; 207
    21fc:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <output_state>
    2200:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    2204:	82 fd       	sbrc	r24, 2
    2206:	15 c0       	rjmp	.+42     	; 0x2232 <main+0x13ba>
    2208:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    220c:	81 60       	ori	r24, 0x01	; 1
    220e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    2212:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    2216:	8b 7f       	andi	r24, 0xFB	; 251
    2218:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <mode_state>
    221c:	c7 ce       	rjmp	.-626    	; 0x1fac <main+0x1134>
    221e:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <timing_param_2>
    2222:	82 50       	subi	r24, 0x02	; 2
    2224:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <comp_run_min>
    2228:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <timing_param_1>
    222c:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <precool_time_val>
    2230:	e2 cf       	rjmp	.-60     	; 0x21f6 <main+0x137e>
    2232:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    2236:	8e 7f       	andi	r24, 0xFE	; 254
    2238:	ea cf       	rjmp	.-44     	; 0x220e <main+0x1396>
    223a:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    223e:	8f 7d       	andi	r24, 0xDF	; 223
    2240:	c7 ce       	rjmp	.-626    	; 0x1fd0 <main+0x1158>
    2242:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <defrost_flags>
    2246:	8f 7b       	andi	r24, 0xBF	; 191
    2248:	cc ce       	rjmp	.-616    	; 0x1fe2 <main+0x116a>
    224a:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <output_state>
    224e:	8b 7f       	andi	r24, 0xFB	; 251
    2250:	e3 ce       	rjmp	.-570    	; 0x2018 <main+0x11a0>
    2252:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    2256:	81 60       	ori	r24, 0x01	; 1
    2258:	0c 94 e4 08 	jmp	0x11c8	; 0x11c8 <main+0x350>
    225c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    2260:	84 60       	ori	r24, 0x04	; 4
    2262:	0c 94 f5 08 	jmp	0x11ea	; 0x11ea <main+0x372>
    2266:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    226a:	88 60       	ori	r24, 0x08	; 8
    226c:	0c 94 06 09 	jmp	0x120c	; 0x120c <main+0x394>
    2270:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    2274:	80 61       	ori	r24, 0x10	; 16
    2276:	0c 94 17 09 	jmp	0x122e	; 0x122e <main+0x3b6>
    227a:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <sensor1_raw>
    227e:	83 36       	cpi	r24, 0x63	; 99
    2280:	10 f0       	brcs	.+4      	; 0x2286 <main+0x140e>
    2282:	0c 94 30 09 	jmp	0x1260	; 0x1260 <main+0x3e8>
    2286:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    228a:	8f 7b       	andi	r24, 0xBF	; 191
    228c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    2290:	d0 93 e1 00 	sts	0x00E1, r29	; 0x8000e1 <high_temp_mute>
    2294:	0c 94 30 09 	jmp	0x1260	; 0x1260 <main+0x3e8>
    2298:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    229c:	8b 7f       	andi	r24, 0xFB	; 251
    229e:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    22a2:	0f c8       	rjmp	.-4066   	; 0x12c2 <main+0x44a>
    22a4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    22a8:	80 68       	ori	r24, 0x80	; 128
    22aa:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <alarm_flags>
    22ae:	c0 92 1a 01 	sts	0x011A, r12	; 0x80011a <defrost_retry_cnt>
    22b2:	11 c8       	rjmp	.-4062   	; 0x12d6 <main+0x45e>
    22b4:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    22b8:	89 7f       	andi	r24, 0xF9	; 249
    22ba:	3e c8       	rjmp	.-3972   	; 0x1338 <main+0x4c0>
    22bc:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    22c0:	8e 7f       	andi	r24, 0xFE	; 254
    22c2:	49 c8       	rjmp	.-3950   	; 0x1356 <main+0x4de>
    22c4:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    22c8:	8d 7f       	andi	r24, 0xFD	; 253
    22ca:	6b c8       	rjmp	.-3882   	; 0x13a2 <main+0x52a>
    22cc:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    22d0:	82 60       	ori	r24, 0x02	; 2
    22d2:	ad c8       	rjmp	.-3750   	; 0x142e <main+0x5b6>
    22d4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    22d8:	82 60       	ori	r24, 0x02	; 2
    22da:	b3 c8       	rjmp	.-3738   	; 0x1442 <main+0x5ca>
    22dc:	c0 93 06 01 	sts	0x0106, r28	; 0x800106 <disp_seg>
    22e0:	c0 93 07 01 	sts	0x0107, r28	; 0x800107 <disp_seg+0x1>
    22e4:	c0 93 08 01 	sts	0x0108, r28	; 0x800108 <disp_seg+0x2>
    22e8:	c0 93 09 01 	sts	0x0109, r28	; 0x800109 <disp_seg+0x3>
    22ec:	c0 93 0a 01 	sts	0x010A, r28	; 0x80010a <disp_seg+0x4>
    22f0:	c0 93 0b 01 	sts	0x010B, r28	; 0x80010b <disp_seg+0x5>
    22f4:	c0 93 0c 01 	sts	0x010C, r28	; 0x80010c <disp_seg+0x6>
    22f8:	c0 93 0d 01 	sts	0x010D, r28	; 0x80010d <disp_seg+0x7>
    22fc:	8e e1       	ldi	r24, 0x1E	; 30
    22fe:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2302:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    2306:	82 30       	cpi	r24, 0x02	; 2
    2308:	81 f1       	breq	.+96     	; 0x236a <main+0x14f2>
    230a:	83 30       	cpi	r24, 0x03	; 3
    230c:	91 f1       	breq	.+100    	; 0x2372 <main+0x14fa>
    230e:	81 30       	cpi	r24, 0x01	; 1
    2310:	a1 f5       	brne	.+104    	; 0x237a <main+0x1502>
    2312:	8f e0       	ldi	r24, 0x0F	; 15
    2314:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    2318:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    231c:	81 ff       	sbrs	r24, 1
    231e:	03 c0       	rjmp	.+6      	; 0x2326 <main+0x14ae>
    2320:	8d e1       	ldi	r24, 0x1D	; 29
    2322:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2326:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    232a:	82 ff       	sbrs	r24, 2
    232c:	03 c0       	rjmp	.+6      	; 0x2334 <main+0x14bc>
    232e:	8e e1       	ldi	r24, 0x1E	; 30
    2330:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2334:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    2338:	80 ff       	sbrs	r24, 0
    233a:	03 c0       	rjmp	.+6      	; 0x2342 <main+0x14ca>
    233c:	8c e1       	ldi	r24, 0x1C	; 28
    233e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2342:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <frz_temp_set>
    2346:	81 30       	cpi	r24, 0x01	; 1
    2348:	e1 f0       	breq	.+56     	; 0x2382 <main+0x150a>
    234a:	82 30       	cpi	r24, 0x02	; 2
    234c:	09 f4       	brne	.+2      	; 0x2350 <main+0x14d8>
    234e:	e8 c0       	rjmp	.+464    	; 0x2520 <main+0x16a8>
    2350:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2354:	81 11       	cpse	r24, r1
    2356:	f7 c0       	rjmp	.+494    	; 0x2546 <main+0x16ce>
    2358:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    235c:	8f 7e       	andi	r24, 0xEF	; 239
    235e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2362:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2366:	80 61       	ori	r24, 0x10	; 16
    2368:	14 c0       	rjmp	.+40     	; 0x2392 <main+0x151a>
    236a:	8f e0       	ldi	r24, 0x0F	; 15
    236c:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2370:	d3 cf       	rjmp	.-90     	; 0x2318 <main+0x14a0>
    2372:	8f e0       	ldi	r24, 0x0F	; 15
    2374:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    2378:	cf cf       	rjmp	.-98     	; 0x2318 <main+0x14a0>
    237a:	8f e0       	ldi	r24, 0x0F	; 15
    237c:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    2380:	cb cf       	rjmp	.-106    	; 0x2318 <main+0x14a0>
    2382:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2386:	80 61       	ori	r24, 0x10	; 16
    2388:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    238c:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2390:	8f 7e       	andi	r24, 0xEF	; 239
    2392:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2396:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    239a:	80 61       	ori	r24, 0x10	; 16
    239c:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    23a0:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    23a4:	81 30       	cpi	r24, 0x01	; 1
    23a6:	09 f0       	breq	.+2      	; 0x23aa <main+0x1532>
    23a8:	df c0       	rjmp	.+446    	; 0x2568 <main+0x16f0>
    23aa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    23ae:	83 ff       	sbrs	r24, 3
    23b0:	05 c0       	rjmp	.+10     	; 0x23bc <main+0x1544>
    23b2:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    23b6:	80 6e       	ori	r24, 0xE0	; 224
    23b8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    23bc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    23c0:	82 ff       	sbrs	r24, 2
    23c2:	05 c0       	rjmp	.+10     	; 0x23ce <main+0x1556>
    23c4:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    23c8:	80 6e       	ori	r24, 0xE0	; 224
    23ca:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    23ce:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    23d2:	80 ff       	sbrs	r24, 0
    23d4:	05 c0       	rjmp	.+10     	; 0x23e0 <main+0x1568>
    23d6:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    23da:	80 6e       	ori	r24, 0xE0	; 224
    23dc:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    23e0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    23e4:	84 ff       	sbrs	r24, 4
    23e6:	05 c0       	rjmp	.+10     	; 0x23f2 <main+0x157a>
    23e8:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    23ec:	80 6e       	ori	r24, 0xE0	; 224
    23ee:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    23f2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    23f6:	87 ff       	sbrs	r24, 7
    23f8:	05 c0       	rjmp	.+10     	; 0x2404 <main+0x158c>
    23fa:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    23fe:	80 6e       	ori	r24, 0xE0	; 224
    2400:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2404:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    2408:	86 fd       	sbrc	r24, 6
    240a:	04 c0       	rjmp	.+8      	; 0x2414 <main+0x159c>
    240c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    2410:	86 ff       	sbrs	r24, 6
    2412:	d0 c0       	rjmp	.+416    	; 0x25b4 <main+0x173c>
    2414:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2418:	8d 7f       	andi	r24, 0xFD	; 253
    241a:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    241e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <ff_temp_val>
    2422:	88 23       	and	r24, r24
    2424:	21 f0       	breq	.+8      	; 0x242e <main+0x15b6>
    2426:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    242a:	82 ff       	sbrs	r24, 2
    242c:	05 c0       	rjmp	.+10     	; 0x2438 <main+0x15c0>
    242e:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    2432:	81 72       	andi	r24, 0x21	; 33
    2434:	09 f4       	brne	.+2      	; 0x2438 <main+0x15c0>
    2436:	c2 c0       	rjmp	.+388    	; 0x25bc <main+0x1744>
    2438:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    243c:	82 60       	ori	r24, 0x02	; 2
    243e:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2442:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    2446:	85 ff       	sbrs	r24, 5
    2448:	bd c0       	rjmp	.+378    	; 0x25c4 <main+0x174c>
    244a:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    244e:	8b 7f       	andi	r24, 0xFB	; 251
    2450:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2454:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2458:	88 60       	ori	r24, 0x08	; 8
    245a:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    245e:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2462:	88 60       	ori	r24, 0x08	; 8
    2464:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2468:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    246c:	88 60       	ori	r24, 0x08	; 8
    246e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2472:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    2476:	88 60       	ori	r24, 0x08	; 8
    2478:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    247c:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    2480:	80 ff       	sbrs	r24, 0
    2482:	a4 c0       	rjmp	.+328    	; 0x25cc <main+0x1754>
    2484:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2488:	8b 7f       	andi	r24, 0xFB	; 251
    248a:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    248e:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x4>
    2492:	88 60       	ori	r24, 0x08	; 8
    2494:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    2498:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    249c:	88 60       	ori	r24, 0x08	; 8
    249e:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    24a2:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    24a6:	88 60       	ori	r24, 0x08	; 8
    24a8:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    24ac:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    24b0:	88 60       	ori	r24, 0x08	; 8
    24b2:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    24b6:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    24ba:	81 72       	andi	r24, 0x21	; 33
    24bc:	81 32       	cpi	r24, 0x21	; 33
    24be:	09 f0       	breq	.+2      	; 0x24c2 <main+0x164a>
    24c0:	89 c0       	rjmp	.+274    	; 0x25d4 <main+0x175c>
    24c2:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    24c6:	82 30       	cpi	r24, 0x02	; 2
    24c8:	09 f0       	breq	.+2      	; 0x24cc <main+0x1654>
    24ca:	84 c0       	rjmp	.+264    	; 0x25d4 <main+0x175c>
    24cc:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    24d0:	83 7f       	andi	r24, 0xF3	; 243
    24d2:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    24d6:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    24da:	88 60       	ori	r24, 0x08	; 8
    24dc:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    24e0:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    24e4:	88 60       	ori	r24, 0x08	; 8
    24e6:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    24ea:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    24ee:	83 7f       	andi	r24, 0xF3	; 243
    24f0:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    24f4:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x4>
    24f8:	87 7f       	andi	r24, 0xF7	; 247
    24fa:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    24fe:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    2502:	87 7f       	andi	r24, 0xF7	; 247
    2504:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2508:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    250c:	88 60       	ori	r24, 0x08	; 8
    250e:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    2512:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    2516:	88 60       	ori	r24, 0x08	; 8
    2518:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    251c:	0c 94 23 0a 	jmp	0x1446	; 0x1446 <main+0x5ce>
    2520:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2524:	80 61       	ori	r24, 0x10	; 16
    2526:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    252a:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    252e:	80 61       	ori	r24, 0x10	; 16
    2530:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2534:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    2538:	80 61       	ori	r24, 0x10	; 16
    253a:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    253e:	8f e0       	ldi	r24, 0x0F	; 15
    2540:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2544:	2d cf       	rjmp	.-422    	; 0x23a0 <main+0x1528>
    2546:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    254a:	80 61       	ori	r24, 0x10	; 16
    254c:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2550:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2554:	80 61       	ori	r24, 0x10	; 16
    2556:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    255a:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    255e:	8f 7e       	andi	r24, 0xEF	; 239
    2560:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2564:	8d e1       	ldi	r24, 0x1D	; 29
    2566:	ec cf       	rjmp	.-40     	; 0x2540 <main+0x16c8>
    2568:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    256c:	81 11       	cpse	r24, r1
    256e:	57 cf       	rjmp	.-338    	; 0x241e <main+0x15a6>
    2570:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2574:	8f 71       	andi	r24, 0x1F	; 31
    2576:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    257a:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    257e:	8f 71       	andi	r24, 0x1F	; 31
    2580:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2584:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2588:	8f 71       	andi	r24, 0x1F	; 31
    258a:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    258e:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    2592:	8f 71       	andi	r24, 0x1F	; 31
    2594:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2598:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    259c:	8f 71       	andi	r24, 0x1F	; 31
    259e:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    25a2:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    25a6:	8f 71       	andi	r24, 0x1F	; 31
    25a8:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    25ac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <alarm_flags>
    25b0:	81 11       	cpse	r24, r1
    25b2:	30 cf       	rjmp	.-416    	; 0x2414 <main+0x159c>
    25b4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    25b8:	82 60       	ori	r24, 0x02	; 2
    25ba:	2f cf       	rjmp	.-418    	; 0x241a <main+0x15a2>
    25bc:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    25c0:	8d 7f       	andi	r24, 0xFD	; 253
    25c2:	3d cf       	rjmp	.-390    	; 0x243e <main+0x15c6>
    25c4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    25c8:	8c 60       	ori	r24, 0x0C	; 12
    25ca:	47 cf       	rjmp	.-370    	; 0x245a <main+0x15e2>
    25cc:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    25d0:	84 60       	ori	r24, 0x04	; 4
    25d2:	5b cf       	rjmp	.-330    	; 0x248a <main+0x1612>
    25d4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    25d8:	85 ff       	sbrs	r24, 5
    25da:	26 c0       	rjmp	.+76     	; 0x2628 <main+0x17b0>
    25dc:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    25e0:	82 30       	cpi	r24, 0x02	; 2
    25e2:	11 f5       	brne	.+68     	; 0x2628 <main+0x17b0>
    25e4:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    25e8:	83 7f       	andi	r24, 0xF3	; 243
    25ea:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    25ee:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    25f2:	88 60       	ori	r24, 0x08	; 8
    25f4:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    25f8:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    25fc:	88 60       	ori	r24, 0x08	; 8
    25fe:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2602:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2606:	87 7f       	andi	r24, 0xF7	; 247
    2608:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    260c:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2610:	84 60       	ori	r24, 0x04	; 4
    2612:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2616:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x4>
    261a:	88 60       	ori	r24, 0x08	; 8
    261c:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    2620:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    2624:	88 60       	ori	r24, 0x08	; 8
    2626:	6e cf       	rjmp	.-292    	; 0x2504 <main+0x168c>
    2628:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    262c:	80 ff       	sbrs	r24, 0
    262e:	1c c0       	rjmp	.+56     	; 0x2668 <main+0x17f0>
    2630:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    2634:	82 30       	cpi	r24, 0x02	; 2
    2636:	c1 f4       	brne	.+48     	; 0x2668 <main+0x17f0>
    2638:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    263c:	8c 60       	ori	r24, 0x0C	; 12
    263e:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2642:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2646:	88 60       	ori	r24, 0x08	; 8
    2648:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    264c:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    2650:	88 60       	ori	r24, 0x08	; 8
    2652:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2656:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    265a:	8b 7f       	andi	r24, 0xFB	; 251
    265c:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2660:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2664:	88 60       	ori	r24, 0x08	; 8
    2666:	44 cf       	rjmp	.-376    	; 0x24f0 <main+0x1678>
    2668:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    266c:	81 72       	andi	r24, 0x21	; 33
    266e:	81 32       	cpi	r24, 0x21	; 33
    2670:	59 f5       	brne	.+86     	; 0x26c8 <main+0x1850>
    2672:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    2676:	81 30       	cpi	r24, 0x01	; 1
    2678:	39 f5       	brne	.+78     	; 0x26c8 <main+0x1850>
    267a:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    267e:	83 7f       	andi	r24, 0xF3	; 243
    2680:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2684:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2688:	87 7f       	andi	r24, 0xF7	; 247
    268a:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    268e:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    2692:	87 7f       	andi	r24, 0xF7	; 247
    2694:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2698:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    269c:	83 7f       	andi	r24, 0xF3	; 243
    269e:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    26a2:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x4>
    26a6:	87 7f       	andi	r24, 0xF7	; 247
    26a8:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    26ac:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x5>
    26b0:	87 7f       	andi	r24, 0xF7	; 247
    26b2:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    26b6:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    26ba:	87 7f       	andi	r24, 0xF7	; 247
    26bc:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    26c0:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <disp_seg+0x7>
    26c4:	87 7f       	andi	r24, 0xF7	; 247
    26c6:	28 cf       	rjmp	.-432    	; 0x2518 <main+0x16a0>
    26c8:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    26cc:	85 ff       	sbrs	r24, 5
    26ce:	12 c0       	rjmp	.+36     	; 0x26f4 <main+0x187c>
    26d0:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    26d4:	81 30       	cpi	r24, 0x01	; 1
    26d6:	71 f4       	brne	.+28     	; 0x26f4 <main+0x187c>
    26d8:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    26dc:	83 7f       	andi	r24, 0xF3	; 243
    26de:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    26e2:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    26e6:	87 7f       	andi	r24, 0xF7	; 247
    26e8:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    26ec:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    26f0:	87 7f       	andi	r24, 0xF7	; 247
    26f2:	85 cf       	rjmp	.-246    	; 0x25fe <main+0x1786>
    26f4:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <mode_state>
    26f8:	80 fd       	sbrc	r24, 0
    26fa:	02 c0       	rjmp	.+4      	; 0x2700 <main+0x1888>
    26fc:	0c 94 23 0a 	jmp	0x1446	; 0x1446 <main+0x5ce>
    2700:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr4>
    2704:	81 30       	cpi	r24, 0x01	; 1
    2706:	11 f0       	breq	.+4      	; 0x270c <main+0x1894>
    2708:	0c 94 23 0a 	jmp	0x1446	; 0x1446 <main+0x5ce>
    270c:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg>
    2710:	8c 60       	ori	r24, 0x0C	; 12
    2712:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2716:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    271a:	88 60       	ori	r24, 0x08	; 8
    271c:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2720:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x3>
    2724:	88 60       	ori	r24, 0x08	; 8
    2726:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    272a:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    272e:	8b 7f       	andi	r24, 0xFB	; 251
    2730:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2734:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x1>
    2738:	88 60       	ori	r24, 0x08	; 8
    273a:	b1 cf       	rjmp	.-158    	; 0x269e <main+0x1826>
    273c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <btn_hold_cnt+0xc>
    2740:	90 91 43 01 	lds	r25, 0x0143	; 0x800143 <btn_hold_cnt+0xd>
    2744:	a0 91 44 01 	lds	r26, 0x0144	; 0x800144 <btn_hold_cnt+0xe>
    2748:	b0 91 45 01 	lds	r27, 0x0145	; 0x800145 <btn_hold_cnt+0xf>
    274c:	8b 3f       	cpi	r24, 0xFB	; 251
    274e:	91 05       	cpc	r25, r1
    2750:	a1 05       	cpc	r26, r1
    2752:	b1 05       	cpc	r27, r1
    2754:	98 f1       	brcs	.+102    	; 0x27bc <main+0x1944>
    2756:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <btn_hold_cnt>
    275a:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <btn_hold_cnt+0x1>
    275e:	a0 91 38 01 	lds	r26, 0x0138	; 0x800138 <btn_hold_cnt+0x2>
    2762:	b0 91 39 01 	lds	r27, 0x0139	; 0x800139 <btn_hold_cnt+0x3>
    2766:	89 2b       	or	r24, r25
    2768:	8a 2b       	or	r24, r26
    276a:	8b 2b       	or	r24, r27
    276c:	39 f5       	brne	.+78     	; 0x27bc <main+0x1944>
    276e:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <btn_hold_cnt+0x4>
    2772:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <btn_hold_cnt+0x5>
    2776:	a0 91 3c 01 	lds	r26, 0x013C	; 0x80013c <btn_hold_cnt+0x6>
    277a:	b0 91 3d 01 	lds	r27, 0x013D	; 0x80013d <btn_hold_cnt+0x7>
    277e:	89 2b       	or	r24, r25
    2780:	8a 2b       	or	r24, r26
    2782:	8b 2b       	or	r24, r27
    2784:	d9 f4       	brne	.+54     	; 0x27bc <main+0x1944>
    2786:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <btn_hold_cnt+0x8>
    278a:	90 91 3f 01 	lds	r25, 0x013F	; 0x80013f <btn_hold_cnt+0x9>
    278e:	a0 91 40 01 	lds	r26, 0x0140	; 0x800140 <btn_hold_cnt+0xa>
    2792:	b0 91 41 01 	lds	r27, 0x0141	; 0x800141 <btn_hold_cnt+0xb>
    2796:	89 2b       	or	r24, r25
    2798:	8a 2b       	or	r24, r26
    279a:	8b 2b       	or	r24, r27
    279c:	79 f4       	brne	.+30     	; 0x27bc <main+0x1944>
    279e:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    27a2:	85 ff       	sbrs	r24, 5
    27a4:	02 c0       	rjmp	.+4      	; 0x27aa <main+0x1932>
    27a6:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    27aa:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    27ae:	80 ff       	sbrs	r24, 0
    27b0:	02 c0       	rjmp	.+4      	; 0x27b6 <main+0x193e>
    27b2:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    27b6:	83 e0       	ldi	r24, 0x03	; 3
    27b8:	0c 94 ac 0a 	jmp	0x1558	; 0x1558 <main+0x6e0>
    27bc:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <btn_hold_cnt+0x8>
    27c0:	90 91 3f 01 	lds	r25, 0x013F	; 0x80013f <btn_hold_cnt+0x9>
    27c4:	a0 91 40 01 	lds	r26, 0x0140	; 0x800140 <btn_hold_cnt+0xa>
    27c8:	b0 91 41 01 	lds	r27, 0x0141	; 0x800141 <btn_hold_cnt+0xb>
    27cc:	8b 3f       	cpi	r24, 0xFB	; 251
    27ce:	91 05       	cpc	r25, r1
    27d0:	a1 05       	cpc	r26, r1
    27d2:	b1 05       	cpc	r27, r1
    27d4:	10 f4       	brcc	.+4      	; 0x27da <main+0x1962>
    27d6:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    27da:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <btn_hold_cnt+0xc>
    27de:	90 91 43 01 	lds	r25, 0x0143	; 0x800143 <btn_hold_cnt+0xd>
    27e2:	a0 91 44 01 	lds	r26, 0x0144	; 0x800144 <btn_hold_cnt+0xe>
    27e6:	b0 91 45 01 	lds	r27, 0x0145	; 0x800145 <btn_hold_cnt+0xf>
    27ea:	8b 3f       	cpi	r24, 0xFB	; 251
    27ec:	91 05       	cpc	r25, r1
    27ee:	a1 05       	cpc	r26, r1
    27f0:	b1 05       	cpc	r27, r1
    27f2:	10 f4       	brcc	.+4      	; 0x27f8 <main+0x1980>
    27f4:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    27f8:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <btn_hold_cnt>
    27fc:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <btn_hold_cnt+0x1>
    2800:	a0 91 38 01 	lds	r26, 0x0138	; 0x800138 <btn_hold_cnt+0x2>
    2804:	b0 91 39 01 	lds	r27, 0x0139	; 0x800139 <btn_hold_cnt+0x3>
    2808:	89 2b       	or	r24, r25
    280a:	8a 2b       	or	r24, r26
    280c:	8b 2b       	or	r24, r27
    280e:	11 f0       	breq	.+4      	; 0x2814 <main+0x199c>
    2810:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    2814:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <btn_hold_cnt+0x4>
    2818:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <btn_hold_cnt+0x5>
    281c:	a0 91 3c 01 	lds	r26, 0x013C	; 0x80013c <btn_hold_cnt+0x6>
    2820:	b0 91 3d 01 	lds	r27, 0x013D	; 0x80013d <btn_hold_cnt+0x7>
    2824:	89 2b       	or	r24, r25
    2826:	8a 2b       	or	r24, r26
    2828:	8b 2b       	or	r24, r27
    282a:	11 f0       	breq	.+4      	; 0x2830 <main+0x19b8>
    282c:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    2830:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    2834:	80 ff       	sbrs	r24, 0
    2836:	02 c0       	rjmp	.+4      	; 0x283c <main+0x19c4>
    2838:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    283c:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    2840:	82 ff       	sbrs	r24, 2
    2842:	02 c0       	rjmp	.+4      	; 0x2848 <main+0x19d0>
    2844:	0c 94 ae 0a 	jmp	0x155c	; 0x155c <main+0x6e4>
    2848:	81 e0       	ldi	r24, 0x01	; 1
    284a:	0c 94 ac 0a 	jmp	0x1558	; 0x1558 <main+0x6e0>
    284e:	20 91 f8 00 	lds	r18, 0x00F8	; 0x8000f8 <adc_temp_val>
    2852:	2f 3f       	cpi	r18, 0xFF	; 255
    2854:	81 f0       	breq	.+32     	; 0x2876 <main+0x19fe>
    2856:	20 91 f8 00 	lds	r18, 0x00F8	; 0x8000f8 <adc_temp_val>
    285a:	fc 01       	movw	r30, r24
    285c:	e5 51       	subi	r30, 0x15	; 21
    285e:	ff 4f       	sbci	r31, 0xFF	; 255
    2860:	40 81       	ld	r20, Z
    2862:	30 e0       	ldi	r19, 0x00	; 0
    2864:	2f 5f       	subi	r18, 0xFF	; 255
    2866:	3f 4f       	sbci	r19, 0xFF	; 255
    2868:	42 17       	cp	r20, r18
    286a:	13 06       	cpc	r1, r19
    286c:	21 f0       	breq	.+8      	; 0x2876 <main+0x19fe>
    286e:	18 f0       	brcs	.+6      	; 0x2876 <main+0x19fe>
    2870:	20 81       	ld	r18, Z
    2872:	21 50       	subi	r18, 0x01	; 1
    2874:	20 83       	st	Z, r18
    2876:	20 91 f8 00 	lds	r18, 0x00F8	; 0x8000f8 <adc_temp_val>
    287a:	22 23       	and	r18, r18
    287c:	11 f4       	brne	.+4      	; 0x2882 <main+0x1a0a>
    287e:	0c 94 56 0b 	jmp	0x16ac	; 0x16ac <main+0x834>
    2882:	fc 01       	movw	r30, r24
    2884:	e5 51       	subi	r30, 0x15	; 21
    2886:	ff 4f       	sbci	r31, 0xFF	; 255
    2888:	40 81       	ld	r20, Z
    288a:	20 91 f8 00 	lds	r18, 0x00F8	; 0x8000f8 <adc_temp_val>
    288e:	21 50       	subi	r18, 0x01	; 1
    2890:	33 0b       	sbc	r19, r19
    2892:	42 17       	cp	r20, r18
    2894:	13 06       	cpc	r1, r19
    2896:	10 f0       	brcs	.+4      	; 0x289c <main+0x1a24>
    2898:	0c 94 56 0b 	jmp	0x16ac	; 0x16ac <main+0x834>
    289c:	20 81       	ld	r18, Z
    289e:	2f 5f       	subi	r18, 0xFF	; 255
    28a0:	0c 94 55 0b 	jmp	0x16aa	; 0x16aa <main+0x832>
    28a4:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    28a8:	8f 7d       	andi	r24, 0xDF	; 223
    28aa:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <status_flags_2>
    28ae:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <btn_hold_tick>
    28b2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    28b6:	8f 71       	andi	r24, 0x1F	; 31
    28b8:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    28bc:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    28c0:	8c 77       	andi	r24, 0x7C	; 124
    28c2:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
    28c6:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    28ca:	8f 7b       	andi	r24, 0xBF	; 191
    28cc:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    28d0:	0c 94 8d 0b 	jmp	0x171a	; 0x171a <main+0x8a2>
    28d4:	87 30       	cpi	r24, 0x07	; 7
    28d6:	09 f4       	brne	.+2      	; 0x28da <main+0x1a62>
    28d8:	52 c0       	rjmp	.+164    	; 0x297e <main+0x1b06>
    28da:	89 30       	cpi	r24, 0x09	; 9
    28dc:	09 f4       	brne	.+2      	; 0x28e0 <main+0x1a68>
    28de:	63 c0       	rjmp	.+198    	; 0x29a6 <main+0x1b2e>
    28e0:	85 30       	cpi	r24, 0x05	; 5
    28e2:	11 f0       	breq	.+4      	; 0x28e8 <main+0x1a70>
    28e4:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    28e8:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    28ec:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    28f0:	86 ff       	sbrs	r24, 6
    28f2:	02 c0       	rjmp	.+4      	; 0x28f8 <main+0x1a80>
    28f4:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    28f8:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    28fc:	80 66       	ori	r24, 0x60	; 96
    28fe:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    2902:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    2906:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    290a:	87 ff       	sbrs	r24, 7
    290c:	02 c0       	rjmp	.+4      	; 0x2912 <main+0x1a9a>
    290e:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    2912:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    2916:	84 68       	ori	r24, 0x84	; 132
    2918:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    291c:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    2920:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2924:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    2928:	86 ff       	sbrs	r24, 6
    292a:	0a c0       	rjmp	.+20     	; 0x2940 <main+0x1ac8>
    292c:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    2930:	80 64       	ori	r24, 0x40	; 64
    2932:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
    2936:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <cmd_flags>
    293a:	8f 7b       	andi	r24, 0xBF	; 191
    293c:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <cmd_flags>
    2940:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    2944:	85 ff       	sbrs	r24, 5
    2946:	02 c0       	rjmp	.+4      	; 0x294c <main+0x1ad4>
    2948:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    294c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    2950:	81 62       	ori	r24, 0x21	; 33
    2952:	e2 cf       	rjmp	.-60     	; 0x2918 <main+0x1aa0>
    2954:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2958:	90 91 19 01 	lds	r25, 0x0119	; 0x800119 <cfg_val_19>
    295c:	81 e0       	ldi	r24, 0x01	; 1
    295e:	91 11       	cpse	r25, r1
    2960:	80 e0       	ldi	r24, 0x00	; 0
    2962:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <cfg_val_19>
    2966:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
    296a:	80 62       	ori	r24, 0x20	; 32
    296c:	80 93 9a 00 	sts	0x009A, r24	; 0x80009a <periodic_flags>
    2970:	60 91 19 01 	lds	r22, 0x0119	; 0x800119 <cfg_val_19>
    2974:	89 e1       	ldi	r24, 0x19	; 25
    2976:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    297a:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    297e:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2982:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    2986:	80 ff       	sbrs	r24, 0
    2988:	02 c0       	rjmp	.+4      	; 0x298e <main+0x1b16>
    298a:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    298e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <btn_edge_flags>
    2992:	88 60       	ori	r24, 0x08	; 8
    2994:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <btn_edge_flags>
    2998:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <btn_latch_flags>
    299c:	81 60       	ori	r24, 0x01	; 1
    299e:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <btn_latch_flags>
    29a2:	0c 94 ca 0b 	jmp	0x1794	; 0x1794 <main+0x91c>
    29a6:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    29aa:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    29ae:	61 e0       	ldi	r22, 0x01	; 1
    29b0:	98 2f       	mov	r25, r24
    29b2:	92 70       	andi	r25, 0x02	; 2
    29b4:	81 fd       	sbrc	r24, 1
    29b6:	60 e0       	ldi	r22, 0x00	; 0
    29b8:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <sensor_status>
    29bc:	8d 7f       	andi	r24, 0xFD	; 253
    29be:	91 11       	cpse	r25, r1
    29c0:	07 c0       	rjmp	.+14     	; 0x29d0 <main+0x1b58>
    29c2:	92 e0       	ldi	r25, 0x02	; 2
    29c4:	89 2b       	or	r24, r25
    29c6:	81 60       	ori	r24, 0x01	; 1
    29c8:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <sensor_status>
    29cc:	8b e4       	ldi	r24, 0x4B	; 75
    29ce:	d3 cf       	rjmp	.-90     	; 0x2976 <main+0x1afe>
    29d0:	90 e0       	ldi	r25, 0x00	; 0
    29d2:	f8 cf       	rjmp	.-16     	; 0x29c4 <main+0x1b4c>
    29d4:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <state_flags>
    29d8:	8d 7f       	andi	r24, 0xFD	; 253
    29da:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <state_flags>
    29de:	0c 94 f4 0b 	jmp	0x17e8	; 0x17e8 <main+0x970>
    29e2:	10 92 24 01 	sts	0x0124, r1	; 0x800124 <ff_temp_set>
    29e6:	0c 94 21 0c 	jmp	0x1842	; 0x1842 <main+0x9ca>
    29ea:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    29ee:	84 ff       	sbrs	r24, 4
    29f0:	02 c0       	rjmp	.+4      	; 0x29f6 <main+0x1b7e>
    29f2:	0c 94 2a 0c 	jmp	0x1854	; 0x1854 <main+0x9dc>
    29f6:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <test_step>
    29fa:	81 30       	cpi	r24, 0x01	; 1
    29fc:	11 f4       	brne	.+4      	; 0x2a02 <main+0x1b8a>
    29fe:	0c 94 2a 0c 	jmp	0x1854	; 0x1854 <main+0x9dc>
    2a02:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <test_step>
    2a06:	8f 5f       	subi	r24, 0xFF	; 255
    2a08:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <test_step>
    2a0c:	0c 94 2a 0c 	jmp	0x1854	; 0x1854 <main+0x9dc>
    2a10:	10 92 22 01 	sts	0x0122, r1	; 0x800122 <frz_temp_set>
    2a14:	0c 94 50 0c 	jmp	0x18a0	; 0x18a0 <main+0xa28>
    2a18:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    2a1c:	84 ff       	sbrs	r24, 4
    2a1e:	02 c0       	rjmp	.+4      	; 0x2a24 <main+0x1bac>
    2a20:	0c 94 59 0c 	jmp	0x18b2	; 0x18b2 <main+0xa3a>
    2a24:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <test_step>
    2a28:	81 30       	cpi	r24, 0x01	; 1
    2a2a:	11 f4       	brne	.+4      	; 0x2a30 <main+0x1bb8>
    2a2c:	0c 94 59 0c 	jmp	0x18b2	; 0x18b2 <main+0xa3a>
    2a30:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <test_step>
    2a34:	8f 5f       	subi	r24, 0xFF	; 255
    2a36:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <test_step>
    2a3a:	0c 94 59 0c 	jmp	0x18b2	; 0x18b2 <main+0xa3a>
    2a3e:	10 92 24 01 	sts	0x0124, r1	; 0x800124 <ff_temp_set>
    2a42:	0c 94 8e 0c 	jmp	0x191c	; 0x191c <main+0xaa4>
    2a46:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
    2a4a:	83 30       	cpi	r24, 0x03	; 3
    2a4c:	09 f4       	brne	.+2      	; 0x2a50 <main+0x1bd8>
    2a4e:	44 c0       	rjmp	.+136    	; 0x2ad8 <main+0x1c60>
    2a50:	40 f4       	brcc	.+16     	; 0x2a62 <main+0x1bea>
    2a52:	81 30       	cpi	r24, 0x01	; 1
    2a54:	29 f1       	breq	.+74     	; 0x2aa0 <main+0x1c28>
    2a56:	82 30       	cpi	r24, 0x02	; 2
    2a58:	e9 f1       	breq	.+122    	; 0x2ad4 <main+0x1c5c>
    2a5a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2a5e:	8e 7f       	andi	r24, 0xFE	; 254
    2a60:	34 c0       	rjmp	.+104    	; 0x2aca <main+0x1c52>
    2a62:	84 30       	cpi	r24, 0x04	; 4
    2a64:	09 f4       	brne	.+2      	; 0x2a68 <main+0x1bf0>
    2a66:	48 c0       	rjmp	.+144    	; 0x2af8 <main+0x1c80>
    2a68:	85 30       	cpi	r24, 0x05	; 5
    2a6a:	b9 f7       	brne	.-18     	; 0x2a5a <main+0x1be2>
    2a6c:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2a70:	8a 32       	cpi	r24, 0x2A	; 42
    2a72:	68 f4       	brcc	.+26     	; 0x2a8e <main+0x1c16>
    2a74:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2a78:	88 30       	cpi	r24, 0x08	; 8
    2a7a:	08 f0       	brcs	.+2      	; 0x2a7e <main+0x1c06>
    2a7c:	49 c0       	rjmp	.+146    	; 0x2b10 <main+0x1c98>
    2a7e:	e0 91 8d 00 	lds	r30, 0x008D	; 0x80008d <proto_cnt_b>
    2a82:	f0 e0       	ldi	r31, 0x00	; 0
    2a84:	e0 59       	subi	r30, 0x90	; 144
    2a86:	ff 4f       	sbci	r31, 0xFF	; 255
    2a88:	80 81       	ld	r24, Z
    2a8a:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2a8e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2a92:	80 fd       	sbrc	r24, 0
    2a94:	3f c0       	rjmp	.+126    	; 0x2b14 <main+0x1c9c>
    2a96:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2a9a:	8b 78       	andi	r24, 0x8B	; 139
    2a9c:	0c 94 d6 0c 	jmp	0x19ac	; 0x19ac <main+0xb34>
    2aa0:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2aa4:	86 30       	cpi	r24, 0x06	; 6
    2aa6:	10 f0       	brcs	.+4      	; 0x2aac <main+0x1c34>
    2aa8:	0c 94 d3 0c 	jmp	0x19a6	; 0x19a6 <main+0xb2e>
    2aac:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
    2ab0:	80 31       	cpi	r24, 0x10	; 16
    2ab2:	70 f4       	brcc	.+28     	; 0x2ad0 <main+0x1c58>
    2ab4:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
    2ab8:	f0 e0       	ldi	r31, 0x00	; 0
    2aba:	e8 58       	subi	r30, 0x88	; 136
    2abc:	ff 4f       	sbci	r31, 0xFF	; 255
    2abe:	80 81       	ld	r24, Z
    2ac0:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2ac4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2ac8:	80 64       	ori	r24, 0x40	; 64
    2aca:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2ace:	df cf       	rjmp	.-66     	; 0x2a8e <main+0x1c16>
    2ad0:	80 e0       	ldi	r24, 0x00	; 0
    2ad2:	f6 cf       	rjmp	.-20     	; 0x2ac0 <main+0x1c48>
    2ad4:	8a ea       	ldi	r24, 0xAA	; 170
    2ad6:	f4 cf       	rjmp	.-24     	; 0x2ac0 <main+0x1c48>
    2ad8:	80 91 78 00 	lds	r24, 0x0078	; 0x800078 <proto_buf>
    2adc:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2ae0:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2ae4:	80 95       	com	r24
    2ae6:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    2aea:	81 e0       	ldi	r24, 0x01	; 1
    2aec:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
    2af0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2af4:	80 65       	ori	r24, 0x50	; 80
    2af6:	e9 cf       	rjmp	.-46     	; 0x2aca <main+0x1c52>
    2af8:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <tick_100>
    2afc:	8f 77       	andi	r24, 0x7F	; 127
    2afe:	80 93 88 00 	sts	0x0088, r24	; 0x800088 <proto_tick_snap>
    2b02:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    2b06:	88 23       	and	r24, r24
    2b08:	b9 f3       	breq	.-18     	; 0x2af8 <main+0x1c80>
    2b0a:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    2b0e:	d8 cf       	rjmp	.-80     	; 0x2ac0 <main+0x1c48>
    2b10:	80 e0       	ldi	r24, 0x00	; 0
    2b12:	bb cf       	rjmp	.-138    	; 0x2a8a <main+0x1c12>
    2b14:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2b18:	80 73       	andi	r24, 0x30	; 48
    2b1a:	51 f4       	brne	.+20     	; 0x2b30 <main+0x1cb8>
    2b1c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2b20:	84 60       	ori	r24, 0x04	; 4
    2b22:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2b26:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2b2a:	80 95       	com	r24
    2b2c:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    2b30:	55 9a       	sbi	0x0a, 5	; 10
    2b32:	0c 94 d8 0c 	jmp	0x19b0	; 0x19b0 <main+0xb38>
    2b36:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    2b3a:	81 60       	ori	r24, 0x01	; 1
    2b3c:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    2b40:	8e e1       	ldi	r24, 0x1E	; 30
    2b42:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <test_timer>
    2b46:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <output_state>
    2b4a:	81 e0       	ldi	r24, 0x01	; 1
    2b4c:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <test_step>
    2b50:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    2b54:	80 fd       	sbrc	r24, 0
    2b56:	02 c0       	rjmp	.+4      	; 0x2b5c <main+0x1ce4>
    2b58:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b4>
    2b5c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <service_flags>
    2b60:	8f 7b       	andi	r24, 0xBF	; 191
    2b62:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <service_flags>
    2b66:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <test_step>
    2b6a:	82 30       	cpi	r24, 0x02	; 2
    2b6c:	09 f4       	brne	.+2      	; 0x2b70 <main+0x1cf8>
    2b6e:	3f c0       	rjmp	.+126    	; 0x2bee <main+0x1d76>
    2b70:	30 f5       	brcc	.+76     	; 0x2bbe <main+0x1d46>
    2b72:	30 e0       	ldi	r19, 0x00	; 0
    2b74:	20 e0       	ldi	r18, 0x00	; 0
    2b76:	81 30       	cpi	r24, 0x01	; 1
    2b78:	11 f0       	breq	.+4      	; 0x2b7e <main+0x1d06>
    2b7a:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2b7e:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <status_flags_2>
    2b82:	86 95       	lsr	r24
    2b84:	81 70       	andi	r24, 0x01	; 1
    2b86:	81 95       	neg	r24
    2b88:	f9 01       	movw	r30, r18
    2b8a:	ea 5f       	subi	r30, 0xFA	; 250
    2b8c:	fe 4f       	sbci	r31, 0xFE	; 254
    2b8e:	80 83       	st	Z, r24
    2b90:	2f 5f       	subi	r18, 0xFF	; 255
    2b92:	3f 4f       	sbci	r19, 0xFF	; 255
    2b94:	28 30       	cpi	r18, 0x08	; 8
    2b96:	31 05       	cpc	r19, r1
    2b98:	91 f7       	brne	.-28     	; 0x2b7e <main+0x1d06>
    2b9a:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    2b9e:	84 ff       	sbrs	r24, 4
    2ba0:	02 c0       	rjmp	.+4      	; 0x2ba6 <main+0x1d2e>
    2ba2:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2ba6:	40 e0       	ldi	r20, 0x00	; 0
    2ba8:	60 e0       	ldi	r22, 0x00	; 0
    2baa:	8f ef       	ldi	r24, 0xFF	; 255
    2bac:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    2bb0:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    2bb4:	80 61       	ori	r24, 0x10	; 16
    2bb6:	80 93 a1 00 	sts	0x00A1, r24	; 0x8000a1 <test_init_flags>
    2bba:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2bbe:	83 30       	cpi	r24, 0x03	; 3
    2bc0:	89 f1       	breq	.+98     	; 0x2c24 <main+0x1dac>
    2bc2:	84 30       	cpi	r24, 0x04	; 4
    2bc4:	11 f0       	breq	.+4      	; 0x2bca <main+0x1d52>
    2bc6:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2bca:	8f ef       	ldi	r24, 0xFF	; 255
    2bcc:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2bd0:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2bd4:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2bd8:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2bdc:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    2be0:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2be4:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    2be8:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    2bec:	17 c0       	rjmp	.+46     	; 0x2c1c <main+0x1da4>
    2bee:	8f ef       	ldi	r24, 0xFF	; 255
    2bf0:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg>
    2bf4:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2bf8:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2bfc:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2c00:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x4>
    2c04:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x5>
    2c08:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    2c0c:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <disp_seg+0x7>
    2c10:	87 ef       	ldi	r24, 0xF7	; 247
    2c12:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x3>
    2c16:	8b ef       	ldi	r24, 0xFB	; 251
    2c18:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x1>
    2c1c:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2c20:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2c24:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2c28:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    2c2c:	85 30       	cpi	r24, 0x05	; 5
    2c2e:	09 f4       	brne	.+2      	; 0x2c32 <main+0x1dba>
    2c30:	4b c0       	rjmp	.+150    	; 0x2cc8 <main+0x1e50>
    2c32:	08 f0       	brcs	.+2      	; 0x2c36 <main+0x1dbe>
    2c34:	41 c0       	rjmp	.+130    	; 0x2cb8 <main+0x1e40>
    2c36:	83 30       	cpi	r24, 0x03	; 3
    2c38:	09 f4       	brne	.+2      	; 0x2c3c <main+0x1dc4>
    2c3a:	4b c0       	rjmp	.+150    	; 0x2cd2 <main+0x1e5a>
    2c3c:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <adc_temp_val>
    2c40:	8e 31       	cpi	r24, 0x1E	; 30
    2c42:	08 f0       	brcs	.+2      	; 0x2c46 <main+0x1dce>
    2c44:	58 c0       	rjmp	.+176    	; 0x2cf6 <main+0x1e7e>
    2c46:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x2>
    2c4a:	98 60       	ori	r25, 0x08	; 8
    2c4c:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x2>
    2c50:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg>
    2c54:	9c 60       	ori	r25, 0x0C	; 12
    2c56:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg>
    2c5a:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x1>
    2c5e:	98 60       	ori	r25, 0x08	; 8
    2c60:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x1>
    2c64:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x3>
    2c68:	98 60       	ori	r25, 0x08	; 8
    2c6a:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x3>
    2c6e:	90 91 0d 01 	lds	r25, 0x010D	; 0x80010d <disp_seg+0x7>
    2c72:	80 ff       	sbrs	r24, 0
    2c74:	34 c0       	rjmp	.+104    	; 0x2cde <main+0x1e66>
    2c76:	98 60       	ori	r25, 0x08	; 8
    2c78:	90 93 0d 01 	sts	0x010D, r25	; 0x80010d <disp_seg+0x7>
    2c7c:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x5>
    2c80:	81 ff       	sbrs	r24, 1
    2c82:	2f c0       	rjmp	.+94     	; 0x2ce2 <main+0x1e6a>
    2c84:	98 60       	ori	r25, 0x08	; 8
    2c86:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x5>
    2c8a:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x1>
    2c8e:	82 ff       	sbrs	r24, 2
    2c90:	2a c0       	rjmp	.+84     	; 0x2ce6 <main+0x1e6e>
    2c92:	94 60       	ori	r25, 0x04	; 4
    2c94:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x1>
    2c98:	90 91 0a 01 	lds	r25, 0x010A	; 0x80010a <disp_seg+0x4>
    2c9c:	83 ff       	sbrs	r24, 3
    2c9e:	25 c0       	rjmp	.+74     	; 0x2cea <main+0x1e72>
    2ca0:	98 60       	ori	r25, 0x08	; 8
    2ca2:	90 93 0a 01 	sts	0x010A, r25	; 0x80010a <disp_seg+0x4>
    2ca6:	84 ff       	sbrs	r24, 4
    2ca8:	22 c0       	rjmp	.+68     	; 0x2cee <main+0x1e76>
    2caa:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    2cae:	88 60       	ori	r24, 0x08	; 8
    2cb0:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <disp_seg+0x6>
    2cb4:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2cb8:	87 30       	cpi	r24, 0x07	; 7
    2cba:	71 f0       	breq	.+28     	; 0x2cd8 <main+0x1e60>
    2cbc:	89 30       	cpi	r24, 0x09	; 9
    2cbe:	09 f0       	breq	.+2      	; 0x2cc2 <main+0x1e4a>
    2cc0:	bd cf       	rjmp	.-134    	; 0x2c3c <main+0x1dc4>
    2cc2:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <test_sensor+0x2>
    2cc6:	02 c0       	rjmp	.+4      	; 0x2ccc <main+0x1e54>
    2cc8:	80 91 e8 00 	lds	r24, 0x00E8	; 0x8000e8 <test_sensor+0x1>
    2ccc:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <adc_temp_val>
    2cd0:	b5 cf       	rjmp	.-150    	; 0x2c3c <main+0x1dc4>
    2cd2:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <test_sensor>
    2cd6:	fa cf       	rjmp	.-12     	; 0x2ccc <main+0x1e54>
    2cd8:	80 91 ea 00 	lds	r24, 0x00EA	; 0x8000ea <test_sensor+0x3>
    2cdc:	f7 cf       	rjmp	.-18     	; 0x2ccc <main+0x1e54>
    2cde:	97 7f       	andi	r25, 0xF7	; 247
    2ce0:	cb cf       	rjmp	.-106    	; 0x2c78 <main+0x1e00>
    2ce2:	97 7f       	andi	r25, 0xF7	; 247
    2ce4:	d0 cf       	rjmp	.-96     	; 0x2c86 <main+0x1e0e>
    2ce6:	9b 7f       	andi	r25, 0xFB	; 251
    2ce8:	d5 cf       	rjmp	.-86     	; 0x2c94 <main+0x1e1c>
    2cea:	97 7f       	andi	r25, 0xF7	; 247
    2cec:	da cf       	rjmp	.-76     	; 0x2ca2 <main+0x1e2a>
    2cee:	80 91 0c 01 	lds	r24, 0x010C	; 0x80010c <disp_seg+0x6>
    2cf2:	87 7f       	andi	r24, 0xF7	; 247
    2cf4:	dd cf       	rjmp	.-70     	; 0x2cb0 <main+0x1e38>
    2cf6:	8e 51       	subi	r24, 0x1E	; 30
    2cf8:	90 91 0c 01 	lds	r25, 0x010C	; 0x80010c <disp_seg+0x6>
    2cfc:	98 60       	ori	r25, 0x08	; 8
    2cfe:	90 93 0c 01 	sts	0x010C, r25	; 0x80010c <disp_seg+0x6>
    2d02:	90 91 0a 01 	lds	r25, 0x010A	; 0x80010a <disp_seg+0x4>
    2d06:	98 60       	ori	r25, 0x08	; 8
    2d08:	90 93 0a 01 	sts	0x010A, r25	; 0x80010a <disp_seg+0x4>
    2d0c:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x1>
    2d10:	94 60       	ori	r25, 0x04	; 4
    2d12:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x1>
    2d16:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x5>
    2d1a:	98 60       	ori	r25, 0x08	; 8
    2d1c:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x5>
    2d20:	90 91 0d 01 	lds	r25, 0x010D	; 0x80010d <disp_seg+0x7>
    2d24:	98 60       	ori	r25, 0x08	; 8
    2d26:	90 93 0d 01 	sts	0x010D, r25	; 0x80010d <disp_seg+0x7>
    2d2a:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x3>
    2d2e:	80 ff       	sbrs	r24, 0
    2d30:	21 c0       	rjmp	.+66     	; 0x2d74 <main+0x1efc>
    2d32:	97 7f       	andi	r25, 0xF7	; 247
    2d34:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x3>
    2d38:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x1>
    2d3c:	81 ff       	sbrs	r24, 1
    2d3e:	1c c0       	rjmp	.+56     	; 0x2d78 <main+0x1f00>
    2d40:	97 7f       	andi	r25, 0xF7	; 247
    2d42:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x1>
    2d46:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg>
    2d4a:	82 ff       	sbrs	r24, 2
    2d4c:	17 c0       	rjmp	.+46     	; 0x2d7c <main+0x1f04>
    2d4e:	9b 7f       	andi	r25, 0xFB	; 251
    2d50:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg>
    2d54:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg>
    2d58:	83 ff       	sbrs	r24, 3
    2d5a:	12 c0       	rjmp	.+36     	; 0x2d80 <main+0x1f08>
    2d5c:	97 7f       	andi	r25, 0xF7	; 247
    2d5e:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg>
    2d62:	84 ff       	sbrs	r24, 4
    2d64:	0f c0       	rjmp	.+30     	; 0x2d84 <main+0x1f0c>
    2d66:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2d6a:	87 7f       	andi	r24, 0xF7	; 247
    2d6c:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x2>
    2d70:	0c 94 11 08 	jmp	0x1022	; 0x1022 <main+0x1aa>
    2d74:	98 60       	ori	r25, 0x08	; 8
    2d76:	de cf       	rjmp	.-68     	; 0x2d34 <main+0x1ebc>
    2d78:	98 60       	ori	r25, 0x08	; 8
    2d7a:	e3 cf       	rjmp	.-58     	; 0x2d42 <main+0x1eca>
    2d7c:	94 60       	ori	r25, 0x04	; 4
    2d7e:	e8 cf       	rjmp	.-48     	; 0x2d50 <main+0x1ed8>
    2d80:	98 60       	ori	r25, 0x08	; 8
    2d82:	ed cf       	rjmp	.-38     	; 0x2d5e <main+0x1ee6>
    2d84:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x2>
    2d88:	88 60       	ori	r24, 0x08	; 8
    2d8a:	f0 cf       	rjmp	.-32     	; 0x2d6c <main+0x1ef4>

00002d8c <__tablejump2__>:
    2d8c:	ee 0f       	add	r30, r30
    2d8e:	ff 1f       	adc	r31, r31
    2d90:	05 90       	lpm	r0, Z+
    2d92:	f4 91       	lpm	r31, Z
    2d94:	e0 2d       	mov	r30, r0
    2d96:	09 94       	ijmp

00002d98 <_exit>:
    2d98:	f8 94       	cli

00002d9a <__stop_program>:
    2d9a:	ff cf       	rjmp	.-2      	; 0x2d9a <__stop_program>
