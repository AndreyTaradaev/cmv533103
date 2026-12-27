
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
      2c:	0c 94 89 06 	jmp	0xd12	; 0xd12 <__vector_11>
      30:	0c 94 f8 06 	jmp	0xdf0	; 0xdf0 <__vector_12>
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
     104:	00 c7       	rjmp	.+3584   	; 0xf06 <main+0x8a>
     106:	00 c8       	rjmp	.-4096   	; 0xfffff108 <__eeprom_end+0xff7ef108>
     108:	00 c6       	rjmp	.+3072   	; 0xd0a <__vector_4+0x36c>
     10a:	00 c5       	rjmp	.+2560   	; 0xb0c <__vector_4+0x16e>
     10c:	00 c2       	rjmp	.+1024   	; 0x50e <__stack+0xaf>
     10e:	00 d1       	rcall	.+512    	; 0x310 <update_timers_1sec+0x72>
     110:	01 d2       	rcall	.+1026   	; 0x514 <__stack+0xb5>
     112:	01 d3       	rcall	.+1538   	; 0x716 <__stack+0x2b7>
     114:	01 d4       	rcall	.+2050   	; 0x918 <check_door_switches+0x24>
     116:	01 d5       	rcall	.+2562   	; 0xb1a <__vector_4+0x17c>
     118:	01 d6       	rcall	.+3074   	; 0xd1c <__vector_11+0xa>
     11a:	01 bc       	out	0x21, r0	; 33
     11c:	00 20       	and	r0, r0
     11e:	02 df       	rcall	.-508    	; 0xffffff24 <__eeprom_end+0xff7eff24>
     120:	00 db       	rcall	.-2560   	; 0xfffff722 <__eeprom_end+0xff7ef722>
     122:	01 bc       	out	0x21, r0	; 33
     124:	01 e3       	ldi	r16, 0x31	; 49
     126:	01 d6       	rcall	.+3074   	; 0xd2a <__vector_11+0x18>
     128:	00 e7       	ldi	r16, 0x70	; 112
     12a:	01 cd       	rjmp	.-1534   	; 0xfffffb2e <__eeprom_end+0xff7efb2e>
     12c:	00 e4       	ldi	r16, 0x40	; 64
     12e:	01 be       	out	0x31, r0	; 49
     130:	00 f1       	brcs	.+64     	; 0x172 <__do_copy_data+0x10>
     132:	01 c6       	rjmp	.+3074   	; 0xd36 <__vector_11+0x24>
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
     168:	ee eb       	ldi	r30, 0xBE	; 190
     16a:	fe e2       	ldi	r31, 0x2E	; 46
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
     188:	0e 94 3e 07 	call	0xe7c	; 0xe7c <main>
     18c:	0c 94 5d 17 	jmp	0x2eba	; 0x2eba <_exit>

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
     1f4:	c4 5b       	subi	r28, 0xB4	; 180
     1f6:	de 4f       	sbci	r29, 0xFE	; 254
     1f8:	00 23       	and	r16, r16
     1fa:	e9 f0       	breq	.+58     	; 0x236 <button_scan_poll+0x5c>
     1fc:	90 91 3e 01 	lds	r25, 0x013E	; 0x80013e <state_flags>
     200:	91 fd       	sbrc	r25, 1
     202:	04 c0       	rjmp	.+8      	; 0x20c <button_scan_poll+0x32>
     204:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <sensor_status>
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
     24a:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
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
     264:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <btn_edge_flags>
     268:	98 2b       	or	r25, r24
     26a:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <btn_edge_flags>
     26e:	90 91 c9 00 	lds	r25, 0x00C9	; 0x8000c9 <btn_latch_flags>
     272:	89 2b       	or	r24, r25
     274:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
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
     28e:	c4 e4       	ldi	r28, 0x44	; 68
     290:	d1 e0       	ldi	r29, 0x01	; 1
     292:	86 30       	cpi	r24, 0x06	; 6
     294:	09 f0       	breq	.+2      	; 0x298 <button_scan_poll+0xbe>
     296:	b0 cf       	rjmp	.-160    	; 0x1f8 <button_scan_poll+0x1e>
     298:	c8 e4       	ldi	r28, 0x48	; 72
     29a:	d1 e0       	ldi	r29, 0x01	; 1
     29c:	ad cf       	rjmp	.-166    	; 0x1f8 <button_scan_poll+0x1e>

0000029e <update_timers_1sec>:
     29e:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     2a2:	8f 5f       	subi	r24, 0xFF	; 255
     2a4:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <sec_cnt>
     2a8:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     2ac:	88 23       	and	r24, r24
     2ae:	29 f0       	breq	.+10     	; 0x2ba <update_timers_1sec+0x1c>
     2b0:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     2b4:	81 50       	subi	r24, 0x01	; 1
     2b6:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
     2ba:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     2be:	81 11       	cpse	r24, r1
     2c0:	ec c1       	rjmp	.+984    	; 0x69a <__stack+0x23b>
     2c2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     2c6:	81 72       	andi	r24, 0x21	; 33
     2c8:	19 f0       	breq	.+6      	; 0x2d0 <update_timers_1sec+0x32>
     2ca:	82 e0       	ldi	r24, 0x02	; 2
     2cc:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <defrost_tmr4>
     2d0:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     2d4:	81 11       	cpse	r24, r1
     2d6:	e5 c1       	rjmp	.+970    	; 0x6a2 <__stack+0x243>
     2d8:	81 e0       	ldi	r24, 0x01	; 1
     2da:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <buzzer_timer>
     2de:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     2e2:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     2e6:	89 2b       	or	r24, r25
     2e8:	49 f0       	breq	.+18     	; 0x2fc <update_timers_1sec+0x5e>
     2ea:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     2ee:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     2f2:	01 97       	sbiw	r24, 0x01	; 1
     2f4:	90 93 e8 00 	sts	0x00E8, r25	; 0x8000e8 <timer_16_a+0x1>
     2f8:	80 93 e7 00 	sts	0x00E7, r24	; 0x8000e7 <timer_16_a>
     2fc:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     300:	80 ff       	sbrs	r24, 0
     302:	d3 c1       	rjmp	.+934    	; 0x6aa <__stack+0x24b>
     304:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     308:	8f 3f       	cpi	r24, 0xFF	; 255
     30a:	09 f4       	brne	.+2      	; 0x30e <update_timers_1sec+0x70>
     30c:	ce c1       	rjmp	.+924    	; 0x6aa <__stack+0x24b>
     30e:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     312:	8f 5f       	subi	r24, 0xFF	; 255
     314:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <btn1_hold_timer>
     318:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     31c:	81 ff       	sbrs	r24, 1
     31e:	c8 c1       	rjmp	.+912    	; 0x6b0 <__stack+0x251>
     320:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     324:	8f 3f       	cpi	r24, 0xFF	; 255
     326:	09 f4       	brne	.+2      	; 0x32a <update_timers_1sec+0x8c>
     328:	c3 c1       	rjmp	.+902    	; 0x6b0 <__stack+0x251>
     32a:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     32e:	8f 5f       	subi	r24, 0xFF	; 255
     330:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <btn2_hold_timer>
     334:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     338:	88 23       	and	r24, r24
     33a:	29 f0       	breq	.+10     	; 0x346 <update_timers_1sec+0xa8>
     33c:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     340:	81 50       	subi	r24, 0x01	; 1
     342:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <defrost_lock_cnt>
     346:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     34a:	8f 3f       	cpi	r24, 0xFF	; 255
     34c:	29 f0       	breq	.+10     	; 0x358 <update_timers_1sec+0xba>
     34e:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     352:	8f 5f       	subi	r24, 0xFF	; 255
     354:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <test_hold_cnt>
     358:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     35c:	80 ff       	sbrs	r24, 0
     35e:	05 c0       	rjmp	.+10     	; 0x36a <update_timers_1sec+0xcc>
     360:	80 91 b9 00 	lds	r24, 0x00B9	; 0x8000b9 <test_elapsed>
     364:	8f 5f       	subi	r24, 0xFF	; 255
     366:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <test_elapsed>
     36a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     36e:	86 70       	andi	r24, 0x06	; 6
     370:	82 30       	cpi	r24, 0x02	; 2
     372:	39 f4       	brne	.+14     	; 0x382 <update_timers_1sec+0xe4>
     374:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     378:	84 60       	ori	r24, 0x04	; 4
     37a:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     37e:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     382:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     386:	82 fd       	sbrc	r24, 2
     388:	1d c0       	rjmp	.+58     	; 0x3c4 <update_timers_1sec+0x126>
     38a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     38e:	80 ff       	sbrs	r24, 0
     390:	19 c0       	rjmp	.+50     	; 0x3c4 <update_timers_1sec+0x126>
     392:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     396:	82 fd       	sbrc	r24, 2
     398:	15 c0       	rjmp	.+42     	; 0x3c4 <update_timers_1sec+0x126>
     39a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     39e:	82 fd       	sbrc	r24, 2
     3a0:	11 c0       	rjmp	.+34     	; 0x3c4 <update_timers_1sec+0x126>
     3a2:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     3a6:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     3aa:	07 97       	sbiw	r24, 0x07	; 7
     3ac:	58 f0       	brcs	.+22     	; 0x3c4 <update_timers_1sec+0x126>
     3ae:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3b2:	84 60       	ori	r24, 0x04	; 4
     3b4:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     3b8:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     3bc:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
     3c0:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
     3c4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3c8:	82 fd       	sbrc	r24, 2
     3ca:	75 c1       	rjmp	.+746    	; 0x6b6 <__stack+0x257>
     3cc:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     3d0:	80 ff       	sbrs	r24, 0
     3d2:	71 c1       	rjmp	.+738    	; 0x6b6 <__stack+0x257>
     3d4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     3d8:	82 fd       	sbrc	r24, 2
     3da:	6d c1       	rjmp	.+730    	; 0x6b6 <__stack+0x257>
     3dc:	82 e3       	ldi	r24, 0x32	; 50
     3de:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     3e2:	84 e0       	ldi	r24, 0x04	; 4
     3e4:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     3e8:	88 e0       	ldi	r24, 0x08	; 8
     3ea:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
     3ee:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3f2:	82 ff       	sbrs	r24, 2
     3f4:	10 c0       	rjmp	.+32     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3f6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     3fa:	80 ff       	sbrs	r24, 0
     3fc:	0c c0       	rjmp	.+24     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     3fe:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     402:	89 31       	cpi	r24, 0x19	; 25
     404:	40 f0       	brcs	.+16     	; 0x416 <__LOCK_REGION_LENGTH__+0x16>
     406:	82 e0       	ldi	r24, 0x02	; 2
     408:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flag_2>
     40c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     410:	88 60       	ori	r24, 0x08	; 8
     412:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     416:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     41a:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     41e:	89 2b       	or	r24, r25
     420:	69 f0       	breq	.+26     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     422:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     426:	80 ff       	sbrs	r24, 0
     428:	09 c0       	rjmp	.+18     	; 0x43c <__LOCK_REGION_LENGTH__+0x3c>
     42a:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     42e:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     432:	01 97       	sbiw	r24, 0x01	; 1
     434:	90 93 e4 00 	sts	0x00E4, r25	; 0x8000e4 <timer_16_c+0x1>
     438:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <timer_16_c>
     43c:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     440:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     444:	89 2b       	or	r24, r25
     446:	49 f0       	breq	.+18     	; 0x45a <__LOCK_REGION_LENGTH__+0x5a>
     448:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     44c:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     450:	01 97       	sbiw	r24, 0x01	; 1
     452:	90 93 e2 00 	sts	0x00E2, r25	; 0x8000e2 <timer_16_d+0x1>
     456:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <timer_16_d>
     45a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     45e:	80 fd       	sbrc	r24, 0
     460:	32 c1       	rjmp	.+612    	; 0x6c6 <__stack+0x267>
     462:	8a e0       	ldi	r24, 0x0A	; 10
     464:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     468:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     46c:	81 11       	cpse	r24, r1
     46e:	2f c1       	rjmp	.+606    	; 0x6ce <__stack+0x26f>
     470:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     474:	80 64       	ori	r24, 0x40	; 64
     476:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     47a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     47e:	81 fd       	sbrc	r24, 1
     480:	2a c1       	rjmp	.+596    	; 0x6d6 <__stack+0x277>
     482:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     486:	84 35       	cpi	r24, 0x54	; 84
     488:	48 f0       	brcs	.+18     	; 0x49c <__stack+0x3d>
     48a:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     48e:	90 91 da 00 	lds	r25, 0x00DA	; 0x8000da <uptime_lo>
     492:	84 55       	subi	r24, 0x54	; 84
     494:	90 36       	cpi	r25, 0x60	; 96
     496:	a0 f4       	brcc	.+40     	; 0x4c0 <__stack+0x61>
     498:	81 30       	cpi	r24, 0x01	; 1
     49a:	90 f4       	brcc	.+36     	; 0x4c0 <__stack+0x61>
     49c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     4a0:	82 fd       	sbrc	r24, 2
     4a2:	0e c0       	rjmp	.+28     	; 0x4c0 <__stack+0x61>
     4a4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     4a8:	8f 5f       	subi	r24, 0xFF	; 255
     4aa:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <uptime_lo>
     4ae:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     4b2:	81 11       	cpse	r24, r1
     4b4:	05 c0       	rjmp	.+10     	; 0x4c0 <__stack+0x61>
     4b6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     4ba:	8f 5f       	subi	r24, 0xFF	; 255
     4bc:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <uptime_hi>
     4c0:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     4c4:	80 ff       	sbrs	r24, 0
     4c6:	05 c0       	rjmp	.+10     	; 0x4d2 <__stack+0x73>
     4c8:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
     4cc:	80 61       	ori	r24, 0x10	; 16
     4ce:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
     4d2:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
     4d6:	81 11       	cpse	r24, r1
     4d8:	0e c1       	rjmp	.+540    	; 0x6f6 <__stack+0x297>
     4da:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     4de:	8f 7d       	andi	r24, 0xDF	; 223
     4e0:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <flags_0202>
     4e4:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     4e8:	8e 31       	cpi	r24, 0x1E	; 30
     4ea:	48 f0       	brcs	.+18     	; 0x4fe <__stack+0x9f>
     4ec:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     4f0:	80 fd       	sbrc	r24, 0
     4f2:	05 c0       	rjmp	.+10     	; 0x4fe <__stack+0x9f>
     4f4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     4f8:	82 60       	ori	r24, 0x02	; 2
     4fa:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     4fe:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     502:	8c 33       	cpi	r24, 0x3C	; 60
     504:	08 f4       	brcc	.+2      	; 0x508 <__stack+0xa9>
     506:	a1 c1       	rjmp	.+834    	; 0x84a <__stack+0x3eb>
     508:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <sec_cnt>
     50c:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     510:	8f 5f       	subi	r24, 0xFF	; 255
     512:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <min_cnt>
     516:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     51a:	82 ff       	sbrs	r24, 2
     51c:	09 c0       	rjmp	.+18     	; 0x530 <__stack+0xd1>
     51e:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     522:	8f 30       	cpi	r24, 0x0F	; 15
     524:	28 f4       	brcc	.+10     	; 0x530 <__stack+0xd1>
     526:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     52a:	8f 5f       	subi	r24, 0xFF	; 255
     52c:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <start_delay_15>
     530:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     534:	83 fd       	sbrc	r24, 3
     536:	e3 c0       	rjmp	.+454    	; 0x6fe <__stack+0x29f>
     538:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     53c:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     540:	8c 33       	cpi	r24, 0x3C	; 60
     542:	08 f0       	brcs	.+2      	; 0x546 <__stack+0xe7>
     544:	e2 c0       	rjmp	.+452    	; 0x70a <__stack+0x2ab>
     546:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     54a:	8f 5f       	subi	r24, 0xFF	; 255
     54c:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <defrost_accum_min>
     550:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     554:	88 23       	and	r24, r24
     556:	29 f0       	breq	.+10     	; 0x562 <__stack+0x103>
     558:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     55c:	81 50       	subi	r24, 0x01	; 1
     55e:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
     562:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     566:	88 23       	and	r24, r24
     568:	09 f4       	brne	.+2      	; 0x56c <__stack+0x10d>
     56a:	de c0       	rjmp	.+444    	; 0x728 <__stack+0x2c9>
     56c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     570:	80 fd       	sbrc	r24, 0
     572:	da c0       	rjmp	.+436    	; 0x728 <__stack+0x2c9>
     574:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     578:	81 50       	subi	r24, 0x01	; 1
     57a:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     57e:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     582:	88 23       	and	r24, r24
     584:	49 f0       	breq	.+18     	; 0x598 <__stack+0x139>
     586:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     58a:	80 ff       	sbrs	r24, 0
     58c:	05 c0       	rjmp	.+10     	; 0x598 <__stack+0x139>
     58e:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     592:	81 50       	subi	r24, 0x01	; 1
     594:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     598:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     59c:	80 fd       	sbrc	r24, 0
     59e:	d7 c0       	rjmp	.+430    	; 0x74e <__stack+0x2ef>
     5a0:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     5a4:	88 23       	and	r24, r24
     5a6:	29 f0       	breq	.+10     	; 0x5b2 <__stack+0x153>
     5a8:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     5ac:	81 50       	subi	r24, 0x01	; 1
     5ae:	80 93 eb 00 	sts	0x00EB, r24	; 0x8000eb <door_close_cnt4>
     5b2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     5b6:	82 fd       	sbrc	r24, 2
     5b8:	16 c0       	rjmp	.+44     	; 0x5e6 <__stack+0x187>
     5ba:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     5be:	86 fd       	sbrc	r24, 6
     5c0:	12 c0       	rjmp	.+36     	; 0x5e6 <__stack+0x187>
     5c2:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     5c6:	88 23       	and	r24, r24
     5c8:	29 f0       	breq	.+10     	; 0x5d4 <__stack+0x175>
     5ca:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     5ce:	81 50       	subi	r24, 0x01	; 1
     5d0:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <defrost_tmr1>
     5d4:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     5d8:	88 23       	and	r24, r24
     5da:	29 f0       	breq	.+10     	; 0x5e6 <__stack+0x187>
     5dc:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     5e0:	81 50       	subi	r24, 0x01	; 1
     5e2:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <defrost_tmr3>
     5e6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     5ea:	80 ff       	sbrs	r24, 0
     5ec:	bb c0       	rjmp	.+374    	; 0x764 <__stack+0x305>
     5ee:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     5f2:	80 33       	cpi	r24, 0x30	; 48
     5f4:	08 f0       	brcs	.+2      	; 0x5f8 <__stack+0x199>
     5f6:	b6 c0       	rjmp	.+364    	; 0x764 <__stack+0x305>
     5f8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     5fc:	82 fd       	sbrc	r24, 2
     5fe:	b2 c0       	rjmp	.+356    	; 0x764 <__stack+0x305>
     600:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     604:	88 23       	and	r24, r24
     606:	29 f0       	breq	.+10     	; 0x612 <__stack+0x1b3>
     608:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     60c:	81 50       	subi	r24, 0x01	; 1
     60e:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <defrost_tmr2>
     612:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     616:	85 ff       	sbrs	r24, 5
     618:	a7 c0       	rjmp	.+334    	; 0x768 <__stack+0x309>
     61a:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
     61e:	85 38       	cpi	r24, 0x85	; 133
     620:	08 f0       	brcs	.+2      	; 0x624 <__stack+0x1c5>
     622:	a2 c0       	rjmp	.+324    	; 0x768 <__stack+0x309>
     624:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     628:	82 fd       	sbrc	r24, 2
     62a:	9e c0       	rjmp	.+316    	; 0x768 <__stack+0x309>
     62c:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     630:	88 23       	and	r24, r24
     632:	29 f0       	breq	.+10     	; 0x63e <__stack+0x1df>
     634:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     638:	81 50       	subi	r24, 0x01	; 1
     63a:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <defrost_tmr5>
     63e:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     642:	88 23       	and	r24, r24
     644:	49 f0       	breq	.+18     	; 0x658 <__stack+0x1f9>
     646:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     64a:	89 70       	andi	r24, 0x09	; 9
     64c:	29 f0       	breq	.+10     	; 0x658 <__stack+0x1f9>
     64e:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     652:	81 50       	subi	r24, 0x01	; 1
     654:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     658:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     65c:	88 23       	and	r24, r24
     65e:	49 f0       	breq	.+18     	; 0x672 <__stack+0x213>
     660:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     664:	89 70       	andi	r24, 0x09	; 9
     666:	29 f0       	breq	.+10     	; 0x672 <__stack+0x213>
     668:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     66c:	81 50       	subi	r24, 0x01	; 1
     66e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     672:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     676:	81 30       	cpi	r24, 0x01	; 1
     678:	09 f0       	breq	.+2      	; 0x67c <__stack+0x21d>
     67a:	78 c0       	rjmp	.+240    	; 0x76c <__stack+0x30d>
     67c:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
     680:	8a e1       	ldi	r24, 0x1A	; 26
     682:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     686:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     68a:	82 ff       	sbrs	r24, 2
     68c:	74 c0       	rjmp	.+232    	; 0x776 <__stack+0x317>
     68e:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <alarm_blink_phase>
     692:	84 e2       	ldi	r24, 0x24	; 36
     694:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     698:	6e c0       	rjmp	.+220    	; 0x776 <__stack+0x317>
     69a:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     69e:	81 50       	subi	r24, 0x01	; 1
     6a0:	15 ce       	rjmp	.-982    	; 0x2cc <update_timers_1sec+0x2e>
     6a2:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     6a6:	81 50       	subi	r24, 0x01	; 1
     6a8:	18 ce       	rjmp	.-976    	; 0x2da <update_timers_1sec+0x3c>
     6aa:	10 92 bc 00 	sts	0x00BC, r1	; 0x8000bc <btn1_hold_timer>
     6ae:	34 ce       	rjmp	.-920    	; 0x318 <update_timers_1sec+0x7a>
     6b0:	10 92 bb 00 	sts	0x00BB, r1	; 0x8000bb <btn2_hold_timer>
     6b4:	3f ce       	rjmp	.-898    	; 0x334 <update_timers_1sec+0x96>
     6b6:	89 e1       	ldi	r24, 0x19	; 25
     6b8:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     6bc:	83 e0       	ldi	r24, 0x03	; 3
     6be:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     6c2:	84 e0       	ldi	r24, 0x04	; 4
     6c4:	92 ce       	rjmp	.-732    	; 0x3ea <update_timers_1sec+0x14c>
     6c6:	86 e0       	ldi	r24, 0x06	; 6
     6c8:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     6cc:	cd ce       	rjmp	.-614    	; 0x468 <__stack+0x9>
     6ce:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     6d2:	8f 7b       	andi	r24, 0xBF	; 191
     6d4:	d0 ce       	rjmp	.-608    	; 0x476 <__stack+0x17>
     6d6:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     6da:	8c 33       	cpi	r24, 0x3C	; 60
     6dc:	28 f4       	brcc	.+10     	; 0x6e8 <__stack+0x289>
     6de:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     6e2:	8f 5f       	subi	r24, 0xFF	; 255
     6e4:	80 93 f0 00 	sts	0x00F0, r24	; 0x8000f0 <door_open_timer>
     6e8:	10 92 da 00 	sts	0x00DA, r1	; 0x8000da <uptime_lo>
     6ec:	10 92 d9 00 	sts	0x00D9, r1	; 0x8000d9 <uptime_hi>
     6f0:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     6f4:	e5 ce       	rjmp	.-566    	; 0x4c0 <__stack+0x61>
     6f6:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     6fa:	81 50       	subi	r24, 0x01	; 1
     6fc:	f1 ce       	rjmp	.-542    	; 0x4e0 <__stack+0x81>
     6fe:	80 91 ce 00 	lds	r24, 0x00CE	; 0x8000ce <heating_time_cnt>
     702:	8f 5f       	subi	r24, 0xFF	; 255
     704:	80 93 ce 00 	sts	0x00CE, r24	; 0x8000ce <heating_time_cnt>
     708:	19 cf       	rjmp	.-462    	; 0x53c <__stack+0xdd>
     70a:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
     70e:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     712:	8f 3f       	cpi	r24, 0xFF	; 255
     714:	31 f0       	breq	.+12     	; 0x722 <__stack+0x2c3>
     716:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     71a:	8f 5f       	subi	r24, 0xFF	; 255
     71c:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
     720:	17 cf       	rjmp	.-466    	; 0x550 <__stack+0xf1>
     722:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
     726:	14 cf       	rjmp	.-472    	; 0x550 <__stack+0xf1>
     728:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     72c:	81 11       	cpse	r24, r1
     72e:	27 cf       	rjmp	.-434    	; 0x57e <__stack+0x11f>
     730:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     734:	87 ff       	sbrs	r24, 7
     736:	23 cf       	rjmp	.-442    	; 0x57e <__stack+0x11f>
     738:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     73c:	8f 77       	andi	r24, 0x7F	; 127
     73e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     742:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     746:	80 61       	ori	r24, 0x10	; 16
     748:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
     74c:	18 cf       	rjmp	.-464    	; 0x57e <__stack+0x11f>
     74e:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     752:	88 23       	and	r24, r24
     754:	09 f4       	brne	.+2      	; 0x758 <__stack+0x2f9>
     756:	2d cf       	rjmp	.-422    	; 0x5b2 <__stack+0x153>
     758:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     75c:	81 50       	subi	r24, 0x01	; 1
     75e:	80 93 ed 00 	sts	0x00ED, r24	; 0x8000ed <door_close_cnt2>
     762:	27 cf       	rjmp	.-434    	; 0x5b2 <__stack+0x153>
     764:	8c e3       	ldi	r24, 0x3C	; 60
     766:	53 cf       	rjmp	.-346    	; 0x60e <__stack+0x1af>
     768:	85 e0       	ldi	r24, 0x05	; 5
     76a:	67 cf       	rjmp	.-306    	; 0x63a <__stack+0x1db>
     76c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     770:	81 30       	cpi	r24, 0x01	; 1
     772:	09 f4       	brne	.+2      	; 0x776 <__stack+0x317>
     774:	8c cf       	rjmp	.-232    	; 0x68e <__stack+0x22f>
     776:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     77a:	88 30       	cpi	r24, 0x08	; 8
     77c:	98 f1       	brcs	.+102    	; 0x7e4 <__stack+0x385>
     77e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     782:	81 fd       	sbrc	r24, 1
     784:	98 c0       	rjmp	.+304    	; 0x8b6 <__stack+0x457>
     786:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     78a:	80 fd       	sbrc	r24, 0
     78c:	94 c0       	rjmp	.+296    	; 0x8b6 <__stack+0x457>
     78e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     792:	81 fd       	sbrc	r24, 1
     794:	90 c0       	rjmp	.+288    	; 0x8b6 <__stack+0x457>
     796:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <timer_16_b>
     79a:	90 91 e6 00 	lds	r25, 0x00E6	; 0x8000e6 <timer_16_b+0x1>
     79e:	01 96       	adiw	r24, 0x01	; 1
     7a0:	90 93 e6 00 	sts	0x00E6, r25	; 0x8000e6 <timer_16_b+0x1>
     7a4:	80 93 e5 00 	sts	0x00E5, r24	; 0x8000e5 <timer_16_b>
     7a8:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     7ac:	88 23       	and	r24, r24
     7ae:	49 f0       	breq	.+18     	; 0x7c2 <__stack+0x363>
     7b0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     7b4:	81 ff       	sbrs	r24, 1
     7b6:	05 c0       	rjmp	.+10     	; 0x7c2 <__stack+0x363>
     7b8:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     7bc:	81 50       	subi	r24, 0x01	; 1
     7be:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
     7c2:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
     7c6:	87 ff       	sbrs	r24, 7
     7c8:	0d c0       	rjmp	.+26     	; 0x7e4 <__stack+0x385>
     7ca:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     7ce:	81 fd       	sbrc	r24, 1
     7d0:	77 c0       	rjmp	.+238    	; 0x8c0 <__stack+0x461>
     7d2:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <timer_16_comp>
     7d6:	90 91 dc 00 	lds	r25, 0x00DC	; 0x8000dc <timer_16_comp+0x1>
     7da:	01 96       	adiw	r24, 0x01	; 1
     7dc:	90 93 dc 00 	sts	0x00DC, r25	; 0x8000dc <timer_16_comp+0x1>
     7e0:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <timer_16_comp>
     7e4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     7e8:	85 ff       	sbrs	r24, 5
     7ea:	09 c0       	rjmp	.+18     	; 0x7fe <__stack+0x39f>
     7ec:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     7f0:	8f 3f       	cpi	r24, 0xFF	; 255
     7f2:	29 f0       	breq	.+10     	; 0x7fe <__stack+0x39f>
     7f4:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     7f8:	8f 5f       	subi	r24, 0xFF	; 255
     7fa:	80 93 cc 00 	sts	0x00CC, r24	; 0x8000cc <comp_off_timer>
     7fe:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     802:	88 23       	and	r24, r24
     804:	29 f0       	breq	.+10     	; 0x810 <__stack+0x3b1>
     806:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     80a:	81 50       	subi	r24, 0x01	; 1
     80c:	80 93 d2 00 	sts	0x00D2, r24	; 0x8000d2 <defrost_delay_cnt>
     810:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     814:	88 23       	and	r24, r24
     816:	29 f0       	breq	.+10     	; 0x822 <__stack+0x3c3>
     818:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     81c:	81 50       	subi	r24, 0x01	; 1
     81e:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <high_temp_mute>
     822:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     826:	8f 36       	cpi	r24, 0x6F	; 111
     828:	08 f0       	brcs	.+2      	; 0x82c <__stack+0x3cd>
     82a:	4f c0       	rjmp	.+158    	; 0x8ca <__stack+0x46b>
     82c:	10 92 f6 00 	sts	0x00F6, r1	; 0x8000f6 <temp_alarm_delay>
     830:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     834:	80 ff       	sbrs	r24, 0
     836:	09 c0       	rjmp	.+18     	; 0x84a <__stack+0x3eb>
     838:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     83c:	81 11       	cpse	r24, r1
     83e:	50 c0       	rjmp	.+160    	; 0x8e0 <__stack+0x481>
     840:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     844:	88 60       	ori	r24, 0x08	; 8
     846:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     84a:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     84e:	8c 33       	cpi	r24, 0x3C	; 60
     850:	88 f1       	brcs	.+98     	; 0x8b4 <__stack+0x455>
     852:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <min_cnt>
     856:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     85a:	80 68       	ori	r24, 0x80	; 128
     85c:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     860:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     864:	8f 3f       	cpi	r24, 0xFF	; 255
     866:	41 f0       	breq	.+16     	; 0x878 <__stack+0x419>
     868:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     86c:	82 fd       	sbrc	r24, 2
     86e:	04 c0       	rjmp	.+8      	; 0x878 <__stack+0x419>
     870:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     874:	81 72       	andi	r24, 0x21	; 33
     876:	d1 f1       	breq	.+116    	; 0x8ec <__stack+0x48d>
     878:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     87c:	82 ff       	sbrs	r24, 2
     87e:	08 c0       	rjmp	.+16     	; 0x890 <__stack+0x431>
     880:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
     884:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
     888:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
     88c:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
     890:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     894:	8f 3f       	cpi	r24, 0xFF	; 255
     896:	29 f0       	breq	.+10     	; 0x8a2 <__stack+0x443>
     898:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     89c:	8f 5f       	subi	r24, 0xFF	; 255
     89e:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <work_minutes>
     8a2:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     8a6:	8f 3f       	cpi	r24, 0xFF	; 255
     8a8:	29 f0       	breq	.+10     	; 0x8b4 <__stack+0x455>
     8aa:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     8ae:	8f 5f       	subi	r24, 0xFF	; 255
     8b0:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <high_temp_cnt>
     8b4:	08 95       	ret
     8b6:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
     8ba:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
     8be:	74 cf       	rjmp	.-280    	; 0x7a8 <__stack+0x349>
     8c0:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <timer_16_comp+0x1>
     8c4:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <timer_16_comp>
     8c8:	8d cf       	rjmp	.-230    	; 0x7e4 <__stack+0x385>
     8ca:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     8ce:	8f 3f       	cpi	r24, 0xFF	; 255
     8d0:	09 f4       	brne	.+2      	; 0x8d4 <__stack+0x475>
     8d2:	ae cf       	rjmp	.-164    	; 0x830 <__stack+0x3d1>
     8d4:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     8d8:	8f 5f       	subi	r24, 0xFF	; 255
     8da:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <temp_alarm_delay>
     8de:	a8 cf       	rjmp	.-176    	; 0x830 <__stack+0x3d1>
     8e0:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     8e4:	81 50       	subi	r24, 0x01	; 1
     8e6:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     8ea:	af cf       	rjmp	.-162    	; 0x84a <__stack+0x3eb>
     8ec:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     8f0:	8f 5f       	subi	r24, 0xFF	; 255
     8f2:	cc cf       	rjmp	.-104    	; 0x88c <__stack+0x42d>

000008f4 <check_door_switches>:
     8f4:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     8f8:	82 33       	cpi	r24, 0x32	; 50
     8fa:	30 f5       	brcc	.+76     	; 0x948 <check_door_switches+0x54>
     8fc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     900:	88 60       	ori	r24, 0x08	; 8
     902:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     906:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     90a:	82 33       	cpi	r24, 0x32	; 50
     90c:	08 f5       	brcc	.+66     	; 0x950 <check_door_switches+0x5c>
     90e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     912:	80 61       	ori	r24, 0x10	; 16
     914:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     918:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     91c:	88 71       	andi	r24, 0x18	; 24
     91e:	e1 f4       	brne	.+56     	; 0x958 <check_door_switches+0x64>
     920:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     924:	8d 7f       	andi	r24, 0xFD	; 253
     926:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     92a:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
     92e:	10 92 ef 00 	sts	0x00EF, r1	; 0x8000ef <door_closed_flag>
     932:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     936:	8f 7b       	andi	r24, 0xBF	; 191
     938:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     93c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     940:	8f 7b       	andi	r24, 0xBF	; 191
     942:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     946:	08 95       	ret
     948:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     94c:	87 7f       	andi	r24, 0xF7	; 247
     94e:	d9 cf       	rjmp	.-78     	; 0x902 <check_door_switches+0xe>
     950:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     954:	8f 7e       	andi	r24, 0xEF	; 239
     956:	de cf       	rjmp	.-68     	; 0x914 <check_door_switches+0x20>
     958:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     95c:	82 60       	ori	r24, 0x02	; 2
     95e:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     962:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     966:	88 30       	cpi	r24, 0x08	; 8
     968:	28 f0       	brcs	.+10     	; 0x974 <check_door_switches+0x80>
     96a:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     96e:	81 60       	ori	r24, 0x01	; 1
     970:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     974:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     978:	8c 33       	cpi	r24, 0x3C	; 60
     97a:	80 f0       	brcs	.+32     	; 0x99c <check_door_switches+0xa8>
     97c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     980:	86 fd       	sbrc	r24, 6
     982:	0c c0       	rjmp	.+24     	; 0x99c <check_door_switches+0xa8>
     984:	4c e3       	ldi	r20, 0x3C	; 60
     986:	62 e3       	ldi	r22, 0x32	; 50
     988:	82 e3       	ldi	r24, 0x32	; 50
     98a:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     98e:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
     992:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     996:	80 64       	ori	r24, 0x40	; 64
     998:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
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
     9c6:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
     9ca:	8f 5f       	subi	r24, 0xFF	; 255
     9cc:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <wdt_clear_flag>
     9d0:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
     9d4:	88 23       	and	r24, r24
     9d6:	19 f0       	breq	.+6      	; 0x9de <__vector_4+0x40>
     9d8:	a8 95       	wdr
     9da:	10 92 28 01 	sts	0x0128, r1	; 0x800128 <wdt_timeout_cnt>
     9de:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
     9e2:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
     9e6:	89 2b       	or	r24, r25
     9e8:	49 f0       	breq	.+18     	; 0x9fc <__vector_4+0x5e>
     9ea:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
     9ee:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
     9f2:	01 97       	sbiw	r24, 0x01	; 1
     9f4:	90 93 ea 00 	sts	0x00EA, r25	; 0x8000ea <delay_cnt16+0x1>
     9f8:	80 93 e9 00 	sts	0x00E9, r24	; 0x8000e9 <delay_cnt16>
     9fc:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     a00:	81 60       	ori	r24, 0x01	; 1
     a02:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     a06:	80 91 c6 00 	lds	r24, 0x00C6	; 0x8000c6 <btn_sm_state>
     a0a:	8f 3e       	cpi	r24, 0xEF	; 239
     a0c:	09 f4       	brne	.+2      	; 0xa10 <__vector_4+0x72>
     a0e:	2c c1       	rjmp	.+600    	; 0xc68 <__vector_4+0x2ca>
     a10:	80 f4       	brcc	.+32     	; 0xa32 <__vector_4+0x94>
     a12:	8f 3b       	cpi	r24, 0xBF	; 191
     a14:	59 f1       	breq	.+86     	; 0xa6c <__vector_4+0xce>
     a16:	8f 3d       	cpi	r24, 0xDF	; 223
     a18:	09 f4       	brne	.+2      	; 0xa1c <__vector_4+0x7e>
     a1a:	1d c1       	rjmp	.+570    	; 0xc56 <__vector_4+0x2b8>
     a1c:	8f 37       	cpi	r24, 0x7F	; 127
     a1e:	81 f4       	brne	.+32     	; 0xa40 <__vector_4+0xa2>
     a20:	87 e0       	ldi	r24, 0x07	; 7
     a22:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a26:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <btn_scan_hi>
     a2a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     a2e:	8f eb       	ldi	r24, 0xBF	; 191
     a30:	25 c0       	rjmp	.+74     	; 0xa7c <__vector_4+0xde>
     a32:	8b 3f       	cpi	r24, 0xFB	; 251
     a34:	09 f4       	brne	.+2      	; 0xa38 <__vector_4+0x9a>
     a36:	2a c1       	rjmp	.+596    	; 0xc8c <__vector_4+0x2ee>
     a38:	58 f4       	brcc	.+22     	; 0xa50 <__vector_4+0xb2>
     a3a:	87 3f       	cpi	r24, 0xF7	; 247
     a3c:	09 f4       	brne	.+2      	; 0xa40 <__vector_4+0xa2>
     a3e:	1d c1       	rjmp	.+570    	; 0xc7a <__vector_4+0x2dc>
     a40:	8f eb       	ldi	r24, 0xBF	; 191
     a42:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
     a46:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
     a4a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     a4e:	18 c0       	rjmp	.+48     	; 0xa80 <__vector_4+0xe2>
     a50:	8d 3f       	cpi	r24, 0xFD	; 253
     a52:	09 f4       	brne	.+2      	; 0xa56 <__vector_4+0xb8>
     a54:	24 c1       	rjmp	.+584    	; 0xc9e <__vector_4+0x300>
     a56:	8e 3f       	cpi	r24, 0xFE	; 254
     a58:	99 f7       	brne	.-26     	; 0xa40 <__vector_4+0xa2>
     a5a:	86 e0       	ldi	r24, 0x06	; 6
     a5c:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a60:	80 91 c4 00 	lds	r24, 0x00C4	; 0x8000c4 <btn_scan_lo>
     a64:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     a68:	8f e7       	ldi	r24, 0x7F	; 127
     a6a:	08 c0       	rjmp	.+16     	; 0xa7c <__vector_4+0xde>
     a6c:	80 e0       	ldi	r24, 0x00	; 0
     a6e:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     a72:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
     a76:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     a7a:	8f ed       	ldi	r24, 0xDF	; 223
     a7c:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
     a80:	20 91 c6 00 	lds	r18, 0x00C6	; 0x8000c6 <btn_sm_state>
     a84:	40 91 c5 00 	lds	r20, 0x00C5	; 0x8000c5 <btn_adc_mux>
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
     aa0:	07 c1       	rjmp	.+526    	; 0xcb0 <__vector_4+0x312>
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
     ac6:	f6 c0       	rjmp	.+492    	; 0xcb4 <__vector_4+0x316>
     ac8:	a9 9a       	sbi	0x15, 1	; 21
     aca:	a8 9a       	sbi	0x15, 0	; 21
     acc:	a8 98       	cbi	0x15, 0	; 21
     ace:	01 96       	adiw	r24, 0x01	; 1
     ad0:	88 30       	cpi	r24, 0x08	; 8
     ad2:	91 05       	cpc	r25, r1
     ad4:	81 f7       	brne	.-32     	; 0xab6 <__vector_4+0x118>
     ad6:	ae 9a       	sbi	0x15, 6	; 21
     ad8:	a9 98       	cbi	0x15, 1	; 21
     ada:	a8 98       	cbi	0x15, 0	; 21
     adc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     ae0:	80 ff       	sbrs	r24, 0
     ae2:	ea c0       	rjmp	.+468    	; 0xcb8 <__vector_4+0x31a>
     ae4:	95 98       	cbi	0x12, 5	; 18
     ae6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     aea:	83 ff       	sbrs	r24, 3
     aec:	e7 c0       	rjmp	.+462    	; 0xcbc <__vector_4+0x31e>
     aee:	96 98       	cbi	0x12, 6	; 18
     af0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     af4:	84 ff       	sbrs	r24, 4
     af6:	e4 c0       	rjmp	.+456    	; 0xcc0 <__vector_4+0x322>
     af8:	c2 98       	cbi	0x18, 2	; 24
     afa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     afe:	81 ff       	sbrs	r24, 1
     b00:	e1 c0       	rjmp	.+450    	; 0xcc4 <__vector_4+0x326>
     b02:	c4 98       	cbi	0x18, 4	; 24
     b04:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b08:	82 ff       	sbrs	r24, 2
     b0a:	de c0       	rjmp	.+444    	; 0xcc8 <__vector_4+0x32a>
     b0c:	c1 98       	cbi	0x18, 1	; 24
     b0e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b12:	85 ff       	sbrs	r24, 5
     b14:	db c0       	rjmp	.+438    	; 0xccc <__vector_4+0x32e>
     b16:	c0 98       	cbi	0x18, 0	; 24
     b18:	36 99       	sbic	0x06, 6	; 6
     b1a:	39 c0       	rjmp	.+114    	; 0xb8e <__vector_4+0x1f0>
     b1c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b20:	84 30       	cpi	r24, 0x04	; 4
     b22:	08 f0       	brcs	.+2      	; 0xb26 <__vector_4+0x188>
     b24:	d5 c0       	rjmp	.+426    	; 0xcd0 <__vector_4+0x332>
     b26:	85 b1       	in	r24, 0x05	; 5
     b28:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <adc_ch_prev>
     b2c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     b30:	86 fd       	sbrc	r24, 6
     b32:	2d c0       	rjmp	.+90     	; 0xb8e <__vector_4+0x1f0>
     b34:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <adc_ch_prev>
     b38:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
     b3c:	f0 e0       	ldi	r31, 0x00	; 0
     b3e:	ee 0f       	add	r30, r30
     b40:	ff 1f       	adc	r31, r31
     b42:	eb 5f       	subi	r30, 0xFB	; 251
     b44:	fe 4f       	sbci	r31, 0xFE	; 254
     b46:	20 81       	ld	r18, Z
     b48:	31 81       	ldd	r19, Z+1	; 0x01
     b4a:	82 0f       	add	r24, r18
     b4c:	93 2f       	mov	r25, r19
     b4e:	91 1d       	adc	r25, r1
     b50:	91 83       	std	Z+1, r25	; 0x01
     b52:	80 83       	st	Z, r24
     b54:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b58:	8f 5f       	subi	r24, 0xFF	; 255
     b5a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <adc_ch_idx>
     b5e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b62:	84 30       	cpi	r24, 0x04	; 4
     b64:	60 f0       	brcs	.+24     	; 0xb7e <__vector_4+0x1e0>
     b66:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <adc_ch_idx>
     b6a:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
     b6e:	8f 5f       	subi	r24, 0xFF	; 255
     b70:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <adc_scan_state>
     b74:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     b78:	80 64       	ori	r24, 0x40	; 64
     b7a:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
     b7e:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
     b82:	f0 e0       	ldi	r31, 0x00	; 0
     b84:	e0 5a       	subi	r30, 0xA0	; 160
     b86:	ff 4f       	sbci	r31, 0xFF	; 255
     b88:	80 81       	ld	r24, Z
     b8a:	87 b9       	out	0x07, r24	; 7
     b8c:	36 9a       	sbi	0x06, 6	; 6
     b8e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     b92:	81 ff       	sbrs	r24, 1
     b94:	0b c0       	rjmp	.+22     	; 0xbac <__vector_4+0x20e>
     b96:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
     b9a:	81 11       	cpse	r24, r1
     b9c:	9c c0       	rjmp	.+312    	; 0xcd6 <__vector_4+0x338>
     b9e:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
     ba2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     ba6:	8d 7f       	andi	r24, 0xFD	; 253
     ba8:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     bac:	80 91 af 00 	lds	r24, 0x00AF	; 0x8000af <scan_enable_flag>
     bb0:	80 fd       	sbrc	r24, 0
     bb2:	9a c0       	rjmp	.+308    	; 0xce8 <__vector_4+0x34a>
     bb4:	84 99       	sbic	0x10, 4	; 16
     bb6:	95 c0       	rjmp	.+298    	; 0xce2 <__vector_4+0x344>
     bb8:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     bbc:	8f 3f       	cpi	r24, 0xFF	; 255
     bbe:	29 f0       	breq	.+10     	; 0xbca <__vector_4+0x22c>
     bc0:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     bc4:	8f 5f       	subi	r24, 0xFF	; 255
     bc6:	80 93 f4 00 	sts	0x00F4, r24	; 0x8000f4 <door1_debounce>
     bca:	83 99       	sbic	0x10, 3	; 16
     bcc:	8f c0       	rjmp	.+286    	; 0xcec <__vector_4+0x34e>
     bce:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     bd2:	8f 3f       	cpi	r24, 0xFF	; 255
     bd4:	29 f0       	breq	.+10     	; 0xbe0 <__vector_4+0x242>
     bd6:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     bda:	8f 5f       	subi	r24, 0xFF	; 255
     bdc:	80 93 f3 00 	sts	0x00F3, r24	; 0x8000f3 <door2_debounce>
     be0:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <tick_10>
     be4:	8f 5f       	subi	r24, 0xFF	; 255
     be6:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <tick_10>
     bea:	8a 30       	cpi	r24, 0x0A	; 10
     bec:	18 f1       	brcs	.+70     	; 0xc34 <__vector_4+0x296>
     bee:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <tick_10>
     bf2:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
     bf6:	88 23       	and	r24, r24
     bf8:	29 f0       	breq	.+10     	; 0xc04 <__vector_4+0x266>
     bfa:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
     bfe:	81 50       	subi	r24, 0x01	; 1
     c00:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <beep_on_cnt>
     c04:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
     c08:	88 23       	and	r24, r24
     c0a:	29 f0       	breq	.+10     	; 0xc16 <__vector_4+0x278>
     c0c:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
     c10:	81 50       	subi	r24, 0x01	; 1
     c12:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <beep_off_cnt>
     c16:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     c1a:	8f 5f       	subi	r24, 0xFF	; 255
     c1c:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <tick_100>
     c20:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     c24:	82 33       	cpi	r24, 0x32	; 50
     c26:	09 f0       	breq	.+2      	; 0xc2a <__vector_4+0x28c>
     c28:	64 c0       	rjmp	.+200    	; 0xcf2 <__vector_4+0x354>
     c2a:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
     c2e:	82 60       	ori	r24, 0x02	; 2
     c30:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
     c34:	ff 91       	pop	r31
     c36:	ef 91       	pop	r30
     c38:	bf 91       	pop	r27
     c3a:	af 91       	pop	r26
     c3c:	9f 91       	pop	r25
     c3e:	8f 91       	pop	r24
     c40:	7f 91       	pop	r23
     c42:	6f 91       	pop	r22
     c44:	5f 91       	pop	r21
     c46:	4f 91       	pop	r20
     c48:	3f 91       	pop	r19
     c4a:	2f 91       	pop	r18
     c4c:	0f 90       	pop	r0
     c4e:	0f be       	out	0x3f, r0	; 63
     c50:	0f 90       	pop	r0
     c52:	1f 90       	pop	r1
     c54:	18 95       	reti
     c56:	81 e0       	ldi	r24, 0x01	; 1
     c58:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c5c:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <btn_state+0x1>
     c60:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c64:	8f ee       	ldi	r24, 0xEF	; 239
     c66:	0a cf       	rjmp	.-492    	; 0xa7c <__vector_4+0xde>
     c68:	82 e0       	ldi	r24, 0x02	; 2
     c6a:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c6e:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <btn_state+0x2>
     c72:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c76:	87 ef       	ldi	r24, 0xF7	; 247
     c78:	01 cf       	rjmp	.-510    	; 0xa7c <__vector_4+0xde>
     c7a:	83 e0       	ldi	r24, 0x03	; 3
     c7c:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c80:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <btn_state+0x3>
     c84:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c88:	8b ef       	ldi	r24, 0xFB	; 251
     c8a:	f8 ce       	rjmp	.-528    	; 0xa7c <__vector_4+0xde>
     c8c:	84 e0       	ldi	r24, 0x04	; 4
     c8e:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c92:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <btn_state+0x4>
     c96:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c9a:	8d ef       	ldi	r24, 0xFD	; 253
     c9c:	ef ce       	rjmp	.-546    	; 0xa7c <__vector_4+0xde>
     c9e:	85 e0       	ldi	r24, 0x05	; 5
     ca0:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     ca4:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <btn_state+0x5>
     ca8:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     cac:	8e ef       	ldi	r24, 0xFE	; 254
     cae:	e6 ce       	rjmp	.-564    	; 0xa7c <__vector_4+0xde>
     cb0:	a9 98       	cbi	0x15, 1	; 21
     cb2:	f8 ce       	rjmp	.-528    	; 0xaa4 <__vector_4+0x106>
     cb4:	a9 98       	cbi	0x15, 1	; 21
     cb6:	09 cf       	rjmp	.-494    	; 0xaca <__vector_4+0x12c>
     cb8:	95 9a       	sbi	0x12, 5	; 18
     cba:	15 cf       	rjmp	.-470    	; 0xae6 <__vector_4+0x148>
     cbc:	96 9a       	sbi	0x12, 6	; 18
     cbe:	18 cf       	rjmp	.-464    	; 0xaf0 <__vector_4+0x152>
     cc0:	c2 9a       	sbi	0x18, 2	; 24
     cc2:	1b cf       	rjmp	.-458    	; 0xafa <__vector_4+0x15c>
     cc4:	c4 9a       	sbi	0x18, 4	; 24
     cc6:	1e cf       	rjmp	.-452    	; 0xb04 <__vector_4+0x166>
     cc8:	c1 9a       	sbi	0x18, 1	; 24
     cca:	21 cf       	rjmp	.-446    	; 0xb0e <__vector_4+0x170>
     ccc:	c0 9a       	sbi	0x18, 0	; 24
     cce:	24 cf       	rjmp	.-440    	; 0xb18 <__vector_4+0x17a>
     cd0:	85 b1       	in	r24, 0x05	; 5
     cd2:	80 95       	com	r24
     cd4:	29 cf       	rjmp	.-430    	; 0xb28 <__vector_4+0x18a>
     cd6:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
     cda:	81 50       	subi	r24, 0x01	; 1
     cdc:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
     ce0:	65 cf       	rjmp	.-310    	; 0xbac <__vector_4+0x20e>
     ce2:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
     ce6:	71 cf       	rjmp	.-286    	; 0xbca <__vector_4+0x22c>
     ce8:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
     cec:	10 92 f3 00 	sts	0x00F3, r1	; 0x8000f3 <door2_debounce>
     cf0:	77 cf       	rjmp	.-274    	; 0xbe0 <__vector_4+0x242>
     cf2:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     cf6:	84 36       	cpi	r24, 0x64	; 100
     cf8:	08 f4       	brcc	.+2      	; 0xcfc <__vector_4+0x35e>
     cfa:	9c cf       	rjmp	.-200    	; 0xc34 <__vector_4+0x296>
     cfc:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <tick_100>
     d00:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
     d04:	81 60       	ori	r24, 0x01	; 1
     d06:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
     d0a:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
     d0e:	8d 7f       	andi	r24, 0xFD	; 253
     d10:	8f cf       	rjmp	.-226    	; 0xc30 <__vector_4+0x292>

00000d12 <__vector_11>:
     d12:	1f 92       	push	r1
     d14:	0f 92       	push	r0
     d16:	0f b6       	in	r0, 0x3f	; 63
     d18:	0f 92       	push	r0
     d1a:	11 24       	eor	r1, r1
     d1c:	2f 93       	push	r18
     d1e:	3f 93       	push	r19
     d20:	8f 93       	push	r24
     d22:	9f 93       	push	r25
     d24:	ef 93       	push	r30
     d26:	ff 93       	push	r31
     d28:	9c b1       	in	r25, 0x0c	; 12
     d2a:	90 93 a7 00 	sts	0x00A7, r25	; 0x8000a7 <uart_rx_byte>
     d2e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d32:	80 fd       	sbrc	r24, 0
     d34:	4e c0       	rjmp	.+156    	; 0xdd2 <__vector_11+0xc0>
     d36:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d3a:	81 fd       	sbrc	r24, 1
     d3c:	08 c0       	rjmp	.+16     	; 0xd4e <__vector_11+0x3c>
     d3e:	80 ef       	ldi	r24, 0xF0	; 240
     d40:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
     d44:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d48:	82 60       	ori	r24, 0x02	; 2
     d4a:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     d4e:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
     d52:	80 31       	cpi	r24, 0x10	; 16
     d54:	30 f4       	brcc	.+12     	; 0xd62 <__vector_11+0x50>
     d56:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
     d5a:	f0 e0       	ldi	r31, 0x00	; 0
     d5c:	e2 57       	subi	r30, 0x72	; 114
     d5e:	ff 4f       	sbci	r31, 0xFF	; 255
     d60:	90 83       	st	Z, r25
     d62:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d66:	8f 5f       	subi	r24, 0xFF	; 255
     d68:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <proto_cnt_c>
     d6c:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d70:	85 30       	cpi	r24, 0x05	; 5
     d72:	48 f0       	brcs	.+18     	; 0xd86 <__vector_11+0x74>
     d74:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d78:	83 ff       	sbrs	r24, 3
     d7a:	36 c0       	rjmp	.+108    	; 0xde8 <__vector_11+0xd6>
     d7c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d80:	87 7f       	andi	r24, 0xF7	; 247
     d82:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     d86:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <proto_cnt_a>
     d8a:	30 91 a3 00 	lds	r19, 0x00A3	; 0x8000a3 <proto_cnt_b>
     d8e:	20 91 a2 00 	lds	r18, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d92:	90 91 a1 00 	lds	r25, 0x00A1	; 0x8000a1 <proto_cnt_d>
     d96:	83 0f       	add	r24, r19
     d98:	82 0f       	add	r24, r18
     d9a:	89 0f       	add	r24, r25
     d9c:	8f 3f       	cpi	r24, 0xFF	; 255
     d9e:	91 f4       	brne	.+36     	; 0xdc4 <__vector_11+0xb2>
     da0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     da4:	8d 7c       	andi	r24, 0xCD	; 205
     da6:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     daa:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     dae:	81 60       	ori	r24, 0x01	; 1
     db0:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     db4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     db8:	83 fd       	sbrc	r24, 3
     dba:	09 c0       	rjmp	.+18     	; 0xdce <__vector_11+0xbc>
     dbc:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
     dc0:	87 ff       	sbrs	r24, 7
     dc2:	05 c0       	rjmp	.+10     	; 0xdce <__vector_11+0xbc>
     dc4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     dc8:	8e 7f       	andi	r24, 0xFE	; 254
     dca:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     dce:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
     dd2:	ff 91       	pop	r31
     dd4:	ef 91       	pop	r30
     dd6:	9f 91       	pop	r25
     dd8:	8f 91       	pop	r24
     dda:	3f 91       	pop	r19
     ddc:	2f 91       	pop	r18
     dde:	0f 90       	pop	r0
     de0:	0f be       	out	0x3f, r0	; 63
     de2:	0f 90       	pop	r0
     de4:	1f 90       	pop	r1
     de6:	18 95       	reti
     de8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     dec:	88 60       	ori	r24, 0x08	; 8
     dee:	c9 cf       	rjmp	.-110    	; 0xd82 <__vector_11+0x70>

00000df0 <__vector_12>:
     df0:	1f 92       	push	r1
     df2:	0f 92       	push	r0
     df4:	0f b6       	in	r0, 0x3f	; 63
     df6:	0f 92       	push	r0
     df8:	11 24       	eor	r1, r1
     dfa:	8f 93       	push	r24
     dfc:	9f 93       	push	r25
     dfe:	ef 93       	push	r30
     e00:	ff 93       	push	r31
     e02:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e06:	86 ff       	sbrs	r24, 6
     e08:	11 c0       	rjmp	.+34     	; 0xe2c <__vector_12+0x3c>
     e0a:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
     e0e:	8c b9       	out	0x0c, r24	; 12
     e10:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e14:	8f 7b       	andi	r24, 0xBF	; 191
     e16:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     e1a:	ff 91       	pop	r31
     e1c:	ef 91       	pop	r30
     e1e:	9f 91       	pop	r25
     e20:	8f 91       	pop	r24
     e22:	0f 90       	pop	r0
     e24:	0f be       	out	0x3f, r0	; 63
     e26:	0f 90       	pop	r0
     e28:	1f 90       	pop	r1
     e2a:	18 95       	reti
     e2c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e30:	82 ff       	sbrs	r24, 2
     e32:	0a c0       	rjmp	.+20     	; 0xe48 <__vector_12+0x58>
     e34:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
     e38:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
     e3c:	8c b9       	out	0x0c, r24	; 12
     e3e:	55 98       	cbi	0x0a, 5	; 10
     e40:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e44:	8b 7f       	andi	r24, 0xFB	; 251
     e46:	e7 cf       	rjmp	.-50     	; 0xe16 <__vector_12+0x26>
     e48:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e4c:	88 30       	cpi	r24, 0x08	; 8
     e4e:	10 f0       	brcs	.+4      	; 0xe54 <__vector_12+0x64>
     e50:	55 98       	cbi	0x0a, 5	; 10
     e52:	e3 cf       	rjmp	.-58     	; 0xe1a <__vector_12+0x2a>
     e54:	e0 91 a0 00 	lds	r30, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e58:	f0 e0       	ldi	r31, 0x00	; 0
     e5a:	ea 57       	subi	r30, 0x7A	; 122
     e5c:	ff 4f       	sbci	r31, 0xFF	; 255
     e5e:	90 81       	ld	r25, Z
     e60:	90 93 a6 00 	sts	0x00A6, r25	; 0x8000a6 <proto_rx_byte>
     e64:	9c b9       	out	0x0c, r25	; 12
     e66:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e6a:	8f 5f       	subi	r24, 0xFF	; 255
     e6c:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
     e70:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
     e74:	89 1b       	sub	r24, r25
     e76:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
     e7a:	cf cf       	rjmp	.-98     	; 0xe1a <__vector_12+0x2a>

00000e7c <main>:
     e7c:	e0 ef       	ldi	r30, 0xF0	; 240
     e7e:	ff e3       	ldi	r31, 0x3F	; 63
     e80:	e4 91       	lpm	r30, Z
     e82:	e1 bf       	out	0x31, r30	; 49
     e84:	80 e5       	ldi	r24, 0x50	; 80
     e86:	9f ef       	ldi	r25, 0xFF	; 255
     e88:	01 97       	sbiw	r24, 0x01	; 1
     e8a:	09 f0       	breq	.+2      	; 0xe8e <main+0x12>
     e8c:	37 c1       	rjmp	.+622    	; 0x10fc <main+0x280>
     e8e:	8f e0       	ldi	r24, 0x0F	; 15
     e90:	81 bd       	out	0x21, r24	; 33
     e92:	84 e0       	ldi	r24, 0x04	; 4
     e94:	85 bd       	out	0x25, r24	; 37
     e96:	8f eb       	ldi	r24, 0xBF	; 191
     e98:	84 bd       	out	0x24, r24	; 36
     e9a:	89 b7       	in	r24, 0x39	; 57
     e9c:	80 64       	ori	r24, 0x40	; 64
     e9e:	89 bf       	out	0x39, r24	; 57
     ea0:	86 e8       	ldi	r24, 0x86	; 134
     ea2:	86 b9       	out	0x06, r24	; 6
     ea4:	91 e6       	ldi	r25, 0x61	; 97
     ea6:	97 b9       	out	0x07, r25	; 7
     ea8:	36 9a       	sbi	0x06, 6	; 6
     eaa:	1a ba       	out	0x1a, r1	; 26
     eac:	1b ba       	out	0x1b, r1	; 27
     eae:	9f e3       	ldi	r25, 0x3F	; 63
     eb0:	97 bb       	out	0x17, r25	; 23
     eb2:	97 ef       	ldi	r25, 0xF7	; 247
     eb4:	98 bb       	out	0x18, r25	; 24
     eb6:	c3 9a       	sbi	0x18, 3	; 24
     eb8:	c1 9a       	sbi	0x18, 1	; 24
     eba:	93 ec       	ldi	r25, 0xC3	; 195
     ebc:	94 bb       	out	0x14, r25	; 20
     ebe:	9c eb       	ldi	r25, 0xBC	; 188
     ec0:	95 bb       	out	0x15, r25	; 21
     ec2:	af 98       	cbi	0x15, 7	; 21
     ec4:	92 e6       	ldi	r25, 0x62	; 98
     ec6:	91 bb       	out	0x11, r25	; 17
     ec8:	93 e6       	ldi	r25, 0x63	; 99
     eca:	92 bb       	out	0x12, r25	; 18
     ecc:	93 e3       	ldi	r25, 0x33	; 51
     ece:	99 b9       	out	0x09, r25	; 9
     ed0:	92 e0       	ldi	r25, 0x02	; 2
     ed2:	9b b9       	out	0x0b, r25	; 11
     ed4:	98 e9       	ldi	r25, 0x98	; 152
     ed6:	9a b9       	out	0x0a, r25	; 10
     ed8:	80 bd       	out	0x20, r24	; 32
     eda:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <reset_state_flag>
     ede:	10 92 3f 01 	sts	0x013F, r1	; 0x80013f <alarm_flags>
     ee2:	10 92 3d 01 	sts	0x013D, r1	; 0x80013d <defrost_flags>
     ee6:	8f e7       	ldi	r24, 0x7F	; 127
     ee8:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     eec:	8a 3a       	cpi	r24, 0xAA	; 170
     eee:	01 f1       	breq	.+64     	; 0xf30 <main+0xb4>
     ef0:	60 e0       	ldi	r22, 0x00	; 0
     ef2:	8b e4       	ldi	r24, 0x4B	; 75
     ef4:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     ef8:	60 e0       	ldi	r22, 0x00	; 0
     efa:	89 e1       	ldi	r24, 0x19	; 25
     efc:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f00:	6a ea       	ldi	r22, 0xAA	; 170
     f02:	8f e7       	ldi	r24, 0x7F	; 127
     f04:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f08:	60 e0       	ldi	r22, 0x00	; 0
     f0a:	85 e0       	ldi	r24, 0x05	; 5
     f0c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f10:	62 e0       	ldi	r22, 0x02	; 2
     f12:	81 e4       	ldi	r24, 0x41	; 65
     f14:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f18:	6d e0       	ldi	r22, 0x0D	; 13
     f1a:	8f e0       	ldi	r24, 0x0F	; 15
     f1c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f20:	60 e0       	ldi	r22, 0x00	; 0
     f22:	8d e2       	ldi	r24, 0x2D	; 45
     f24:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f28:	60 e0       	ldi	r22, 0x00	; 0
     f2a:	87 e3       	ldi	r24, 0x37	; 55
     f2c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f30:	8b e4       	ldi	r24, 0x4B	; 75
     f32:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f36:	80 ff       	sbrs	r24, 0
     f38:	e3 c0       	rjmp	.+454    	; 0x1100 <main+0x284>
     f3a:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     f3e:	86 60       	ori	r24, 0x06	; 6
     f40:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     f44:	89 e1       	ldi	r24, 0x19	; 25
     f46:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f4a:	81 30       	cpi	r24, 0x01	; 1
     f4c:	09 f0       	breq	.+2      	; 0xf50 <main+0xd4>
     f4e:	dc c0       	rjmp	.+440    	; 0x1108 <main+0x28c>
     f50:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     f54:	81 60       	ori	r24, 0x01	; 1
     f56:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     f5a:	85 e0       	ldi	r24, 0x05	; 5
     f5c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f60:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     f64:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     f68:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     f6c:	81 e4       	ldi	r24, 0x41	; 65
     f6e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f72:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     f76:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     f7a:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     f7e:	8f e0       	ldi	r24, 0x0F	; 15
     f80:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f84:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
     f88:	8d e2       	ldi	r24, 0x2D	; 45
     f8a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f8e:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
     f92:	87 e3       	ldi	r24, 0x37	; 55
     f94:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f98:	80 ff       	sbrs	r24, 0
     f9a:	ba c0       	rjmp	.+372    	; 0x1110 <main+0x294>
     f9c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     fa0:	82 60       	ori	r24, 0x02	; 2
     fa2:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     fa6:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <work_minutes>
     faa:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     fae:	80 ff       	sbrs	r24, 0
     fb0:	b3 c0       	rjmp	.+358    	; 0x1118 <main+0x29c>
     fb2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     fb6:	82 fd       	sbrc	r24, 2
     fb8:	af c0       	rjmp	.+350    	; 0x1118 <main+0x29c>
     fba:	85 e0       	ldi	r24, 0x05	; 5
     fbc:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     fc0:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
     fc4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
     fc8:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
     fcc:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
     fd0:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
     fd4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     fd8:	87 7f       	andi	r24, 0xF7	; 247
     fda:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     fde:	90 e0       	ldi	r25, 0x00	; 0
     fe0:	80 e0       	ldi	r24, 0x00	; 0
     fe2:	fc 01       	movw	r30, r24
     fe4:	e5 57       	subi	r30, 0x75	; 117
     fe6:	ff 4f       	sbci	r31, 0xFF	; 255
     fe8:	e4 91       	lpm	r30, Z
     fea:	dc 01       	movw	r26, r24
     fec:	a4 5e       	subi	r26, 0xE4	; 228
     fee:	be 4f       	sbci	r27, 0xFE	; 254
     ff0:	ec 93       	st	X, r30
     ff2:	01 96       	adiw	r24, 0x01	; 1
     ff4:	88 30       	cpi	r24, 0x08	; 8
     ff6:	91 05       	cpc	r25, r1
     ff8:	a1 f7       	brne	.-24     	; 0xfe2 <main+0x166>
     ffa:	e3 e9       	ldi	r30, 0x93	; 147
     ffc:	f0 e0       	ldi	r31, 0x00	; 0
     ffe:	e4 91       	lpm	r30, Z
    1000:	e0 93 13 01 	sts	0x0113, r30	; 0x800113 <alarm_blink_phase>
    1004:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
    1008:	78 94       	sei
    100a:	f4 e0       	ldi	r31, 0x04	; 4
    100c:	3f 2e       	mov	r3, r31
    100e:	a4 e0       	ldi	r26, 0x04	; 4
    1010:	4a 2e       	mov	r4, r26
    1012:	bc e3       	ldi	r27, 0x3C	; 60
    1014:	5b 2e       	mov	r5, r27
    1016:	c6 e0       	ldi	r28, 0x06	; 6
    1018:	ac 2e       	mov	r10, r28
    101a:	dc e3       	ldi	r29, 0x3C	; 60
    101c:	ed 2e       	mov	r14, r29
    101e:	f1 2c       	mov	r15, r1
    1020:	00 ee       	ldi	r16, 0xE0	; 224
    1022:	11 e0       	ldi	r17, 0x01	; 1
    1024:	8c ed       	ldi	r24, 0xDC	; 220
    1026:	c8 2e       	mov	r12, r24
    1028:	85 e0       	ldi	r24, 0x05	; 5
    102a:	d8 2e       	mov	r13, r24
    102c:	e4 e1       	ldi	r30, 0x14	; 20
    102e:	6e 2e       	mov	r6, r30
    1030:	cf e1       	ldi	r28, 0x1F	; 31
    1032:	4e e1       	ldi	r20, 0x1E	; 30
    1034:	b4 2e       	mov	r11, r20
    1036:	5d e1       	ldi	r21, 0x1D	; 29
    1038:	95 2e       	mov	r9, r21
    103a:	6c e1       	ldi	r22, 0x1C	; 28
    103c:	76 2e       	mov	r7, r22
    103e:	7e ef       	ldi	r23, 0xFE	; 254
    1040:	87 2e       	mov	r8, r23
    1042:	df ef       	ldi	r29, 0xFF	; 255
    1044:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    1048:	88 23       	and	r24, r24
    104a:	31 f1       	breq	.+76     	; 0x1098 <main+0x21c>
    104c:	90 e0       	ldi	r25, 0x00	; 0
    104e:	80 e0       	ldi	r24, 0x00	; 0
    1050:	fc 01       	movw	r30, r24
    1052:	ee 0f       	add	r30, r30
    1054:	ff 1f       	adc	r31, r31
    1056:	ee 0f       	add	r30, r30
    1058:	ff 1f       	adc	r31, r31
    105a:	e4 5b       	subi	r30, 0xB4	; 180
    105c:	fe 4f       	sbci	r31, 0xFE	; 254
    105e:	10 82       	st	Z, r1
    1060:	11 82       	std	Z+1, r1	; 0x01
    1062:	12 82       	std	Z+2, r1	; 0x02
    1064:	13 82       	std	Z+3, r1	; 0x03
    1066:	01 96       	adiw	r24, 0x01	; 1
    1068:	86 30       	cpi	r24, 0x06	; 6
    106a:	91 05       	cpc	r25, r1
    106c:	89 f7       	brne	.-30     	; 0x1050 <main+0x1d4>
    106e:	10 92 48 01 	sts	0x0148, r1	; 0x800148 <btn_aux_cnt>
    1072:	10 92 49 01 	sts	0x0149, r1	; 0x800149 <btn_aux_cnt+0x1>
    1076:	10 92 4a 01 	sts	0x014A, r1	; 0x80014a <btn_aux_cnt+0x2>
    107a:	10 92 4b 01 	sts	0x014B, r1	; 0x80014b <btn_aux_cnt+0x3>
    107e:	10 92 44 01 	sts	0x0144, r1	; 0x800144 <btn_aux2_cnt>
    1082:	10 92 45 01 	sts	0x0145, r1	; 0x800145 <btn_aux2_cnt+0x1>
    1086:	10 92 46 01 	sts	0x0146, r1	; 0x800146 <btn_aux2_cnt+0x2>
    108a:	10 92 47 01 	sts	0x0147, r1	; 0x800147 <btn_aux2_cnt+0x3>
    108e:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    1092:	81 50       	subi	r24, 0x01	; 1
    1094:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    1098:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    109c:	80 fd       	sbrc	r24, 0
    109e:	8c c1       	rjmp	.+792    	; 0x13b8 <main+0x53c>
    10a0:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    10a4:	86 fd       	sbrc	r24, 6
    10a6:	7e c0       	rjmp	.+252    	; 0x11a4 <main+0x328>
    10a8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    10ac:	84 fd       	sbrc	r24, 4
    10ae:	f0 c4       	rjmp	.+2528   	; 0x1a90 <main+0xc14>
    10b0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    10b4:	81 11       	cpse	r24, r1
    10b6:	cd c4       	rjmp	.+2458   	; 0x1a52 <main+0xbd6>
    10b8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    10bc:	87 fd       	sbrc	r24, 7
    10be:	c9 c4       	rjmp	.+2450   	; 0x1a52 <main+0xbd6>
    10c0:	e0 91 fa 00 	lds	r30, 0x00FA	; 0x8000fa <sec_cnt>
    10c4:	e4 31       	cpi	r30, 0x14	; 20
    10c6:	08 f0       	brcs	.+2      	; 0x10ca <main+0x24e>
    10c8:	51 c0       	rjmp	.+162    	; 0x116c <main+0x2f0>
    10ca:	f0 e0       	ldi	r31, 0x00	; 0
    10cc:	e6 59       	subi	r30, 0x96	; 150
    10ce:	f7 4f       	sbci	r31, 0xF7	; 247
    10d0:	0c 94 57 17 	jmp	0x2eae	; 0x2eae <__tablejump2__>
    10d4:	b4 08       	sbc	r11, r4
    10d6:	b6 08       	sbc	r11, r6
    10d8:	91 08       	sbc	r9, r1
    10da:	b6 08       	sbc	r11, r6
    10dc:	b4 08       	sbc	r11, r4
    10de:	97 08       	sbc	r9, r7
    10e0:	b6 08       	sbc	r11, r6
    10e2:	b4 08       	sbc	r11, r4
    10e4:	a8 08       	sbc	r10, r8
    10e6:	b6 08       	sbc	r11, r6
    10e8:	b4 08       	sbc	r11, r4
    10ea:	ac 08       	sbc	r10, r12
    10ec:	b6 08       	sbc	r11, r6
    10ee:	b4 08       	sbc	r11, r4
    10f0:	f6 0c       	add	r15, r6
    10f2:	b6 08       	sbc	r11, r6
    10f4:	b6 08       	sbc	r11, r6
    10f6:	b6 08       	sbc	r11, r6
    10f8:	b6 08       	sbc	r11, r6
    10fa:	fa 0c       	add	r15, r10
    10fc:	a8 95       	wdr
    10fe:	c4 ce       	rjmp	.-632    	; 0xe88 <main+0xc>
    1100:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1104:	89 7f       	andi	r24, 0xF9	; 249
    1106:	1c cf       	rjmp	.-456    	; 0xf40 <main+0xc4>
    1108:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    110c:	8e 7f       	andi	r24, 0xFE	; 254
    110e:	23 cf       	rjmp	.-442    	; 0xf56 <main+0xda>
    1110:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1114:	8d 7f       	andi	r24, 0xFD	; 253
    1116:	45 cf       	rjmp	.-374    	; 0xfa2 <main+0x126>
    1118:	83 e0       	ldi	r24, 0x03	; 3
    111a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    111e:	82 e0       	ldi	r24, 0x02	; 2
    1120:	4f cf       	rjmp	.-354    	; 0xfc0 <main+0x144>
    1122:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1126:	80 62       	ori	r24, 0x20	; 32
    1128:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    112c:	1f c0       	rjmp	.+62     	; 0x116c <main+0x2f0>
    112e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1132:	83 ff       	sbrs	r24, 3
    1134:	09 c0       	rjmp	.+18     	; 0x1148 <main+0x2cc>
    1136:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    113a:	8f 7e       	andi	r24, 0xEF	; 239
    113c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1140:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1144:	82 60       	ori	r24, 0x02	; 2
    1146:	f0 cf       	rjmp	.-32     	; 0x1128 <main+0x2ac>
    1148:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    114c:	80 61       	ori	r24, 0x10	; 16
    114e:	f6 cf       	rjmp	.-20     	; 0x113c <main+0x2c0>
    1150:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1154:	88 60       	ori	r24, 0x08	; 8
    1156:	e8 cf       	rjmp	.-48     	; 0x1128 <main+0x2ac>
    1158:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    115c:	84 ff       	sbrs	r24, 4
    115e:	dd c7       	rjmp	.+4026   	; 0x211a <main+0x129e>
    1160:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1164:	8b 7f       	andi	r24, 0xFB	; 251
    1166:	e0 cf       	rjmp	.-64     	; 0x1128 <main+0x2ac>
    1168:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    116c:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1170:	87 ff       	sbrs	r24, 7
    1172:	18 c0       	rjmp	.+48     	; 0x11a4 <main+0x328>
    1174:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1178:	8f 77       	andi	r24, 0x7F	; 127
    117a:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    117e:	60 91 2e 01 	lds	r22, 0x012E	; 0x80012e <defrost_counter>
    1182:	8f e0       	ldi	r24, 0x0F	; 15
    1184:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1188:	60 91 30 01 	lds	r22, 0x0130	; 0x800130 <defrost_retry_cnt>
    118c:	8d e2       	ldi	r24, 0x2D	; 45
    118e:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1192:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    1196:	88 31       	cpi	r24, 0x18	; 24
    1198:	28 f4       	brcc	.+10     	; 0x11a4 <main+0x328>
    119a:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    119e:	8f 5f       	subi	r24, 0xFF	; 255
    11a0:	80 93 31 01 	sts	0x0131, r24	; 0x800131 <save_cycle_cnt>
    11a4:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    11a8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    11ac:	83 ff       	sbrs	r24, 3
    11ae:	44 c0       	rjmp	.+136    	; 0x1238 <main+0x3bc>
    11b0:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    11b4:	8b 3f       	cpi	r24, 0xFB	; 251
    11b6:	10 f0       	brcs	.+4      	; 0x11bc <main+0x340>
    11b8:	0c 94 bd 11 	jmp	0x237a	; 0x237a <main+0x14fe>
    11bc:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    11c0:	85 30       	cpi	r24, 0x05	; 5
    11c2:	10 f4       	brcc	.+4      	; 0x11c8 <main+0x34c>
    11c4:	0c 94 bd 11 	jmp	0x237a	; 0x237a <main+0x14fe>
    11c8:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    11cc:	8e 7f       	andi	r24, 0xFE	; 254
    11ce:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    11d2:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    11d6:	8b 3f       	cpi	r24, 0xFB	; 251
    11d8:	10 f0       	brcs	.+4      	; 0x11de <main+0x362>
    11da:	0c 94 c2 11 	jmp	0x2384	; 0x2384 <main+0x1508>
    11de:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    11e2:	85 30       	cpi	r24, 0x05	; 5
    11e4:	10 f4       	brcc	.+4      	; 0x11ea <main+0x36e>
    11e6:	0c 94 c2 11 	jmp	0x2384	; 0x2384 <main+0x1508>
    11ea:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    11ee:	8b 7f       	andi	r24, 0xFB	; 251
    11f0:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    11f4:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    11f8:	8b 3f       	cpi	r24, 0xFB	; 251
    11fa:	10 f0       	brcs	.+4      	; 0x1200 <main+0x384>
    11fc:	0c 94 c7 11 	jmp	0x238e	; 0x238e <main+0x1512>
    1200:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1204:	85 30       	cpi	r24, 0x05	; 5
    1206:	10 f4       	brcc	.+4      	; 0x120c <main+0x390>
    1208:	0c 94 c7 11 	jmp	0x238e	; 0x238e <main+0x1512>
    120c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1210:	87 7f       	andi	r24, 0xF7	; 247
    1212:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1216:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    121a:	8b 3f       	cpi	r24, 0xFB	; 251
    121c:	10 f0       	brcs	.+4      	; 0x1222 <main+0x3a6>
    121e:	0c 94 cc 11 	jmp	0x2398	; 0x2398 <main+0x151c>
    1222:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1226:	85 30       	cpi	r24, 0x05	; 5
    1228:	10 f4       	brcc	.+4      	; 0x122e <main+0x3b2>
    122a:	0c 94 cc 11 	jmp	0x2398	; 0x2398 <main+0x151c>
    122e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1232:	8f 7e       	andi	r24, 0xEF	; 239
    1234:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1238:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    123c:	8f 36       	cpi	r24, 0x6F	; 111
    123e:	10 f4       	brcc	.+4      	; 0x1244 <main+0x3c8>
    1240:	0c 94 d1 11 	jmp	0x23a2	; 0x23a2 <main+0x1526>
    1244:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
    1248:	88 31       	cpi	r24, 0x18	; 24
    124a:	68 f0       	brcs	.+26     	; 0x1266 <main+0x3ea>
    124c:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
    1250:	81 11       	cpse	r24, r1
    1252:	09 c0       	rjmp	.+18     	; 0x1266 <main+0x3ea>
    1254:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
    1258:	8c 33       	cpi	r24, 0x3C	; 60
    125a:	28 f0       	brcs	.+10     	; 0x1266 <main+0x3ea>
    125c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1260:	80 64       	ori	r24, 0x40	; 64
    1262:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1266:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    126a:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <alarm_mask_copy>
    126e:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    1272:	88 23       	and	r24, r24
    1274:	49 f1       	breq	.+82     	; 0x12c8 <main+0x44c>
    1276:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    127a:	84 ff       	sbrs	r24, 4
    127c:	25 c0       	rjmp	.+74     	; 0x12c8 <main+0x44c>
    127e:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1282:	82 ff       	sbrs	r24, 2
    1284:	02 c0       	rjmp	.+4      	; 0x128a <main+0x40e>
    1286:	0c 94 e0 11 	jmp	0x23c0	; 0x23c0 <main+0x1544>
    128a:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    128e:	8f 5f       	subi	r24, 0xFF	; 255
    1290:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_blink_idx>
    1294:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1298:	88 30       	cpi	r24, 0x08	; 8
    129a:	10 f0       	brcs	.+4      	; 0x12a0 <main+0x424>
    129c:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_blink_idx>
    12a0:	e0 91 f5 00 	lds	r30, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    12a4:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    12a8:	f0 e0       	ldi	r31, 0x00	; 0
    12aa:	ec 59       	subi	r30, 0x9C	; 156
    12ac:	ff 4f       	sbci	r31, 0xFF	; 255
    12ae:	90 81       	ld	r25, Z
    12b0:	89 23       	and	r24, r25
    12b2:	29 f0       	breq	.+10     	; 0x12be <main+0x442>
    12b4:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    12b8:	84 60       	ori	r24, 0x04	; 4
    12ba:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    12be:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    12c2:	8f 7e       	andi	r24, 0xEF	; 239
    12c4:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    12c8:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    12cc:	84 30       	cpi	r24, 0x04	; 4
    12ce:	10 f0       	brcs	.+4      	; 0x12d4 <main+0x458>
    12d0:	0c 94 e7 11 	jmp	0x23ce	; 0x23ce <main+0x1552>
    12d4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    12d8:	8f 77       	andi	r24, 0x7F	; 127
    12da:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    12de:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    12e2:	83 ff       	sbrs	r24, 3
    12e4:	69 c0       	rjmp	.+210    	; 0x13b8 <main+0x53c>
    12e6:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    12ea:	81 fd       	sbrc	r24, 1
    12ec:	65 c0       	rjmp	.+202    	; 0x13b8 <main+0x53c>
    12ee:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    12f2:	82 60       	ori	r24, 0x02	; 2
    12f4:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    12f8:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    12fc:	8f 39       	cpi	r24, 0x9F	; 159
    12fe:	c0 f0       	brcs	.+48     	; 0x1330 <main+0x4b4>
    1300:	60 e0       	ldi	r22, 0x00	; 0
    1302:	89 e1       	ldi	r24, 0x19	; 25
    1304:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1308:	60 e0       	ldi	r22, 0x00	; 0
    130a:	8b e4       	ldi	r24, 0x4B	; 75
    130c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1310:	60 e0       	ldi	r22, 0x00	; 0
    1312:	85 e0       	ldi	r24, 0x05	; 5
    1314:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1318:	62 e0       	ldi	r22, 0x02	; 2
    131a:	81 e4       	ldi	r24, 0x41	; 65
    131c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1320:	6d e0       	ldi	r22, 0x0D	; 13
    1322:	8f e0       	ldi	r24, 0x0F	; 15
    1324:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1328:	60 e0       	ldi	r22, 0x00	; 0
    132a:	87 e3       	ldi	r24, 0x37	; 55
    132c:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1330:	8b e4       	ldi	r24, 0x4B	; 75
    1332:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1336:	80 fd       	sbrc	r24, 0
    1338:	02 c0       	rjmp	.+4      	; 0x133e <main+0x4c2>
    133a:	0c 94 f0 11 	jmp	0x23e0	; 0x23e0 <main+0x1564>
    133e:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1342:	86 60       	ori	r24, 0x06	; 6
    1344:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    1348:	89 e1       	ldi	r24, 0x19	; 25
    134a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    134e:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    1352:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
    1356:	81 30       	cpi	r24, 0x01	; 1
    1358:	11 f0       	breq	.+4      	; 0x135e <main+0x4e2>
    135a:	0c 94 f5 11 	jmp	0x23ea	; 0x23ea <main+0x156e>
    135e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1362:	81 60       	ori	r24, 0x01	; 1
    1364:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1368:	85 e0       	ldi	r24, 0x05	; 5
    136a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    136e:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    1372:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1376:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    137a:	81 e4       	ldi	r24, 0x41	; 65
    137c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1380:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    1384:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1388:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    138c:	8f e0       	ldi	r24, 0x0F	; 15
    138e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1392:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    1396:	8d e2       	ldi	r24, 0x2D	; 45
    1398:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    139c:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    13a0:	87 e3       	ldi	r24, 0x37	; 55
    13a2:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    13a6:	80 fd       	sbrc	r24, 0
    13a8:	02 c0       	rjmp	.+4      	; 0x13ae <main+0x532>
    13aa:	0c 94 fa 11 	jmp	0x23f4	; 0x23f4 <main+0x1578>
    13ae:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    13b2:	82 60       	ori	r24, 0x02	; 2
    13b4:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    13b8:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    13bc:	80 fd       	sbrc	r24, 0
    13be:	4a c0       	rjmp	.+148    	; 0x1454 <main+0x5d8>
    13c0:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    13c4:	83 fd       	sbrc	r24, 3
    13c6:	02 c0       	rjmp	.+4      	; 0x13cc <main+0x550>
    13c8:	0c 94 07 12 	jmp	0x240e	; 0x240e <main+0x1592>
    13cc:	80 92 1c 01 	sts	0x011C, r8	; 0x80011c <disp_seg>
    13d0:	d0 93 1d 01 	sts	0x011D, r29	; 0x80011d <disp_seg+0x1>
    13d4:	d0 93 1e 01 	sts	0x011E, r29	; 0x80011e <disp_seg+0x2>
    13d8:	d0 93 1f 01 	sts	0x011F, r29	; 0x80011f <disp_seg+0x3>
    13dc:	d0 93 20 01 	sts	0x0120, r29	; 0x800120 <disp_seg+0x4>
    13e0:	d0 93 21 01 	sts	0x0121, r29	; 0x800121 <disp_seg+0x5>
    13e4:	d0 93 22 01 	sts	0x0122, r29	; 0x800122 <disp_seg+0x6>
    13e8:	d0 93 23 01 	sts	0x0123, r29	; 0x800123 <disp_seg+0x7>
    13ec:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    13f0:	81 30       	cpi	r24, 0x01	; 1
    13f2:	81 f5       	brne	.+96     	; 0x1454 <main+0x5d8>
    13f4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    13f8:	83 fd       	sbrc	r24, 3
    13fa:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    13fe:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1402:	82 fd       	sbrc	r24, 2
    1404:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    1408:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    140c:	80 fd       	sbrc	r24, 0
    140e:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    1412:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1416:	84 fd       	sbrc	r24, 4
    1418:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    141c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1420:	87 fd       	sbrc	r24, 7
    1422:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    1426:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    142a:	86 fd       	sbrc	r24, 6
    142c:	04 c0       	rjmp	.+8      	; 0x1436 <main+0x5ba>
    142e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1432:	86 ff       	sbrs	r24, 6
    1434:	e4 c7       	rjmp	.+4040   	; 0x23fe <main+0x1582>
    1436:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    143a:	8d 7f       	andi	r24, 0xFD	; 253
    143c:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    1440:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1444:	88 23       	and	r24, r24
    1446:	09 f4       	brne	.+2      	; 0x144a <main+0x5ce>
    1448:	de c7       	rjmp	.+4028   	; 0x2406 <main+0x158a>
    144a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    144e:	8d 7f       	andi	r24, 0xFD	; 253
    1450:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    1454:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1458:	80 93 c4 00 	sts	0x00C4, r24	; 0x8000c4 <btn_scan_lo>
    145c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    1460:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <btn_scan_hi>
    1464:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    1468:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <btn_state>
    146c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    1470:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <btn_state+0x1>
    1474:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    1478:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <btn_state+0x2>
    147c:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    1480:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <btn_state+0x3>
    1484:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    1488:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <btn_state+0x4>
    148c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    1490:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <btn_state+0x5>
    1494:	88 e0       	ldi	r24, 0x08	; 8
    1496:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    149a:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    149e:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    14a2:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    14a6:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    14aa:	89 2b       	or	r24, r25
    14ac:	8a 2b       	or	r24, r26
    14ae:	8b 2b       	or	r24, r27
    14b0:	c9 f4       	brne	.+50     	; 0x14e4 <main+0x668>
    14b2:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    14b6:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    14ba:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    14be:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    14c2:	89 2b       	or	r24, r25
    14c4:	8a 2b       	or	r24, r26
    14c6:	8b 2b       	or	r24, r27
    14c8:	69 f4       	brne	.+26     	; 0x14e4 <main+0x668>
    14ca:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    14ce:	80 fd       	sbrc	r24, 0
    14d0:	09 c0       	rjmp	.+18     	; 0x14e4 <main+0x668>
    14d2:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    14d6:	82 ff       	sbrs	r24, 2
    14d8:	05 c0       	rjmp	.+10     	; 0x14e4 <main+0x668>
    14da:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    14de:	8b 7f       	andi	r24, 0xFB	; 251
    14e0:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    14e4:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    14e8:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    14ec:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    14f0:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    14f4:	8b 3f       	cpi	r24, 0xFB	; 251
    14f6:	91 05       	cpc	r25, r1
    14f8:	a1 05       	cpc	r26, r1
    14fa:	b1 05       	cpc	r27, r1
    14fc:	10 f4       	brcc	.+4      	; 0x1502 <main+0x686>
    14fe:	0c 94 30 14 	jmp	0x2860	; 0x2860 <main+0x19e4>
    1502:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1506:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    150a:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    150e:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1512:	89 2b       	or	r24, r25
    1514:	8a 2b       	or	r24, r26
    1516:	8b 2b       	or	r24, r27
    1518:	11 f0       	breq	.+4      	; 0x151e <main+0x6a2>
    151a:	0c 94 30 14 	jmp	0x2860	; 0x2860 <main+0x19e4>
    151e:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1522:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1526:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    152a:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    152e:	89 2b       	or	r24, r25
    1530:	8a 2b       	or	r24, r26
    1532:	8b 2b       	or	r24, r27
    1534:	11 f0       	breq	.+4      	; 0x153a <main+0x6be>
    1536:	0c 94 30 14 	jmp	0x2860	; 0x2860 <main+0x19e4>
    153a:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    153e:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1542:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1546:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    154a:	89 2b       	or	r24, r25
    154c:	8a 2b       	or	r24, r26
    154e:	8b 2b       	or	r24, r27
    1550:	11 f0       	breq	.+4      	; 0x1556 <main+0x6da>
    1552:	0c 94 30 14 	jmp	0x2860	; 0x2860 <main+0x19e4>
    1556:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    155a:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <service_flags>
    155e:	89 2b       	or	r24, r25
    1560:	80 fd       	sbrc	r24, 0
    1562:	03 c0       	rjmp	.+6      	; 0x156a <main+0x6ee>
    1564:	89 e0       	ldi	r24, 0x09	; 9
    1566:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    156a:	80 91 5c 01 	lds	r24, 0x015C	; 0x80015c <btn_hold_cnt+0x10>
    156e:	90 91 5d 01 	lds	r25, 0x015D	; 0x80015d <btn_hold_cnt+0x11>
    1572:	a0 91 5e 01 	lds	r26, 0x015E	; 0x80015e <btn_hold_cnt+0x12>
    1576:	b0 91 5f 01 	lds	r27, 0x015F	; 0x80015f <btn_hold_cnt+0x13>
    157a:	8b 3f       	cpi	r24, 0xFB	; 251
    157c:	91 05       	cpc	r25, r1
    157e:	a1 05       	cpc	r26, r1
    1580:	b1 05       	cpc	r27, r1
    1582:	80 f1       	brcs	.+96     	; 0x15e4 <main+0x768>
    1584:	80 91 60 01 	lds	r24, 0x0160	; 0x800160 <btn_hold_cnt+0x14>
    1588:	90 91 61 01 	lds	r25, 0x0161	; 0x800161 <btn_hold_cnt+0x15>
    158c:	a0 91 62 01 	lds	r26, 0x0162	; 0x800162 <btn_hold_cnt+0x16>
    1590:	b0 91 63 01 	lds	r27, 0x0163	; 0x800163 <btn_hold_cnt+0x17>
    1594:	8b 3f       	cpi	r24, 0xFB	; 251
    1596:	91 05       	cpc	r25, r1
    1598:	a1 05       	cpc	r26, r1
    159a:	b1 05       	cpc	r27, r1
    159c:	18 f1       	brcs	.+70     	; 0x15e4 <main+0x768>
    159e:	80 91 48 01 	lds	r24, 0x0148	; 0x800148 <btn_aux_cnt>
    15a2:	90 91 49 01 	lds	r25, 0x0149	; 0x800149 <btn_aux_cnt+0x1>
    15a6:	a0 91 4a 01 	lds	r26, 0x014A	; 0x80014a <btn_aux_cnt+0x2>
    15aa:	b0 91 4b 01 	lds	r27, 0x014B	; 0x80014b <btn_aux_cnt+0x3>
    15ae:	89 2b       	or	r24, r25
    15b0:	8a 2b       	or	r24, r26
    15b2:	8b 2b       	or	r24, r27
    15b4:	b9 f4       	brne	.+46     	; 0x15e4 <main+0x768>
    15b6:	80 91 44 01 	lds	r24, 0x0144	; 0x800144 <btn_aux2_cnt>
    15ba:	90 91 45 01 	lds	r25, 0x0145	; 0x800145 <btn_aux2_cnt+0x1>
    15be:	a0 91 46 01 	lds	r26, 0x0146	; 0x800146 <btn_aux2_cnt+0x2>
    15c2:	b0 91 47 01 	lds	r27, 0x0147	; 0x800147 <btn_aux2_cnt+0x3>
    15c6:	89 2b       	or	r24, r25
    15c8:	8a 2b       	or	r24, r26
    15ca:	8b 2b       	or	r24, r27
    15cc:	59 f4       	brne	.+22     	; 0x15e4 <main+0x768>
    15ce:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    15d2:	80 fd       	sbrc	r24, 0
    15d4:	07 c0       	rjmp	.+14     	; 0x15e4 <main+0x768>
    15d6:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    15da:	82 fd       	sbrc	r24, 2
    15dc:	03 c0       	rjmp	.+6      	; 0x15e4 <main+0x768>
    15de:	81 e0       	ldi	r24, 0x01	; 1
    15e0:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    15e4:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    15e8:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    15ec:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    15f0:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    15f4:	8d 32       	cpi	r24, 0x2D	; 45
    15f6:	91 40       	sbci	r25, 0x01	; 1
    15f8:	a1 05       	cpc	r26, r1
    15fa:	b1 05       	cpc	r27, r1
    15fc:	60 f1       	brcs	.+88     	; 0x1656 <main+0x7da>
    15fe:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1602:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1606:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    160a:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    160e:	8d 32       	cpi	r24, 0x2D	; 45
    1610:	91 40       	sbci	r25, 0x01	; 1
    1612:	a1 05       	cpc	r26, r1
    1614:	b1 05       	cpc	r27, r1
    1616:	f8 f0       	brcs	.+62     	; 0x1656 <main+0x7da>
    1618:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    161c:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1620:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1624:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1628:	89 2b       	or	r24, r25
    162a:	8a 2b       	or	r24, r26
    162c:	8b 2b       	or	r24, r27
    162e:	99 f4       	brne	.+38     	; 0x1656 <main+0x7da>
    1630:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1634:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1638:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    163c:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1640:	89 2b       	or	r24, r25
    1642:	8a 2b       	or	r24, r26
    1644:	8b 2b       	or	r24, r27
    1646:	39 f4       	brne	.+14     	; 0x1656 <main+0x7da>
    1648:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    164c:	83 70       	andi	r24, 0x03	; 3
    164e:	19 f4       	brne	.+6      	; 0x1656 <main+0x7da>
    1650:	85 e0       	ldi	r24, 0x05	; 5
    1652:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1656:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    165a:	80 ff       	sbrs	r24, 0
    165c:	07 c0       	rjmp	.+14     	; 0x166c <main+0x7f0>
    165e:	0e 94 4f 01 	call	0x29e	; 0x29e <update_timers_1sec>
    1662:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1666:	8e 7f       	andi	r24, 0xFE	; 254
    1668:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    166c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1670:	86 ff       	sbrs	r24, 6
    1672:	44 c0       	rjmp	.+136    	; 0x16fc <main+0x880>
    1674:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    1678:	8f 3f       	cpi	r24, 0xFF	; 255
    167a:	b1 f5       	brne	.+108    	; 0x16e8 <main+0x86c>
    167c:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <adc_scan_state>
    1680:	10 92 0d 01 	sts	0x010D, r1	; 0x80010d <alarm_mask_copy>
    1684:	90 e0       	ldi	r25, 0x00	; 0
    1686:	80 e0       	ldi	r24, 0x00	; 0
    1688:	fc 01       	movw	r30, r24
    168a:	ee 0f       	add	r30, r30
    168c:	ff 1f       	adc	r31, r31
    168e:	eb 5f       	subi	r30, 0xFB	; 251
    1690:	fe 4f       	sbci	r31, 0xFE	; 254
    1692:	20 81       	ld	r18, Z
    1694:	31 81       	ldd	r19, Z+1	; 0x01
    1696:	30 93 0e 01 	sts	0x010E, r19	; 0x80010e <adc_temp_val>
    169a:	11 82       	std	Z+1, r1	; 0x01
    169c:	10 82       	st	Z, r1
    169e:	20 91 42 01 	lds	r18, 0x0142	; 0x800142 <task_flags>
    16a2:	23 ff       	sbrs	r18, 3
    16a4:	02 c0       	rjmp	.+4      	; 0x16aa <main+0x82e>
    16a6:	0c 94 b9 14 	jmp	0x2972	; 0x2972 <main+0x1af6>
    16aa:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    16ae:	fc 01       	movw	r30, r24
    16b0:	ef 5f       	subi	r30, 0xFF	; 255
    16b2:	fe 4f       	sbci	r31, 0xFE	; 254
    16b4:	20 83       	st	Z, r18
    16b6:	01 96       	adiw	r24, 0x01	; 1
    16b8:	84 30       	cpi	r24, 0x04	; 4
    16ba:	91 05       	cpc	r25, r1
    16bc:	29 f7       	brne	.-54     	; 0x1688 <main+0x80c>
    16be:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16c2:	88 60       	ori	r24, 0x08	; 8
    16c4:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16c8:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <sensor_filtered>
    16cc:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <sensor4_raw>
    16d0:	80 91 02 01 	lds	r24, 0x0102	; 0x800102 <sensor_filtered+0x1>
    16d4:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <sensor1_raw>
    16d8:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <sensor_filtered+0x2>
    16dc:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <sensor3_raw>
    16e0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <sensor_filtered+0x3>
    16e4:	80 93 35 01 	sts	0x0135, r24	; 0x800135 <sensor2_raw>
    16e8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16ec:	80 62       	ori	r24, 0x20	; 32
    16ee:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16f2:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16f6:	8f 7b       	andi	r24, 0xBF	; 191
    16f8:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16fc:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1700:	85 ff       	sbrs	r24, 5
    1702:	1f c1       	rjmp	.+574    	; 0x1942 <main+0xac6>
    1704:	90 91 c7 00 	lds	r25, 0x00C7	; 0x8000c7 <mode_code_prev>
    1708:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    170c:	98 13       	cpse	r25, r24
    170e:	0c 94 e4 14 	jmp	0x29c8	; 0x29c8 <main+0x1b4c>
    1712:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    1716:	8f 3f       	cpi	r24, 0xFF	; 255
    1718:	29 f0       	breq	.+10     	; 0x1724 <main+0x8a8>
    171a:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    171e:	8f 5f       	subi	r24, 0xFF	; 255
    1720:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <btn_hold_tick>
    1724:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1728:	80 93 c7 00 	sts	0x00C7, r24	; 0x8000c7 <mode_code_prev>
    172c:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1730:	82 30       	cpi	r24, 0x02	; 2
    1732:	21 f1       	breq	.+72     	; 0x177c <main+0x900>
    1734:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1738:	84 30       	cpi	r24, 0x04	; 4
    173a:	01 f1       	breq	.+64     	; 0x177c <main+0x900>
    173c:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1740:	86 30       	cpi	r24, 0x06	; 6
    1742:	e1 f0       	breq	.+56     	; 0x177c <main+0x900>
    1744:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1748:	88 30       	cpi	r24, 0x08	; 8
    174a:	c1 f0       	breq	.+48     	; 0x177c <main+0x900>
    174c:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    1750:	81 32       	cpi	r24, 0x21	; 33
    1752:	a0 f0       	brcs	.+40     	; 0x177c <main+0x900>
    1754:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
    1758:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    175c:	87 fd       	sbrc	r24, 7
    175e:	0e c0       	rjmp	.+28     	; 0x177c <main+0x900>
    1760:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    1764:	80 68       	ori	r24, 0x80	; 128
    1766:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    176a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    176e:	80 fd       	sbrc	r24, 0
    1770:	05 c0       	rjmp	.+10     	; 0x177c <main+0x900>
    1772:	40 e0       	ldi	r20, 0x00	; 0
    1774:	60 e0       	ldi	r22, 0x00	; 0
    1776:	8f e0       	ldi	r24, 0x0F	; 15
    1778:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    177c:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1780:	83 30       	cpi	r24, 0x03	; 3
    1782:	11 f4       	brne	.+4      	; 0x1788 <main+0x90c>
    1784:	0c 94 3c 15 	jmp	0x2a78	; 0x2a78 <main+0x1bfc>
    1788:	10 f0       	brcs	.+4      	; 0x178e <main+0x912>
    178a:	0c 94 fc 14 	jmp	0x29f8	; 0x29f8 <main+0x1b7c>
    178e:	88 23       	and	r24, r24
    1790:	11 f4       	brne	.+4      	; 0x1796 <main+0x91a>
    1792:	0c 94 15 15 	jmp	0x2a2a	; 0x2a2a <main+0x1bae>
    1796:	81 30       	cpi	r24, 0x01	; 1
    1798:	11 f4       	brne	.+4      	; 0x179e <main+0x922>
    179a:	0c 94 22 15 	jmp	0x2a44	; 0x2a44 <main+0x1bc8>
    179e:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    17a2:	80 ff       	sbrs	r24, 0
    17a4:	2d c0       	rjmp	.+90     	; 0x1800 <main+0x984>
    17a6:	82 e0       	ldi	r24, 0x02	; 2
    17a8:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    17ac:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    17b0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    17b4:	8e 7f       	andi	r24, 0xFE	; 254
    17b6:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    17ba:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    17be:	84 60       	ori	r24, 0x04	; 4
    17c0:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    17c4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    17c8:	80 fd       	sbrc	r24, 0
    17ca:	13 c0       	rjmp	.+38     	; 0x17f2 <main+0x976>
    17cc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    17d0:	80 ff       	sbrs	r24, 0
    17d2:	02 c0       	rjmp	.+4      	; 0x17d8 <main+0x95c>
    17d4:	0c 94 7c 15 	jmp	0x2af8	; 0x2af8 <main+0x1c7c>
    17d8:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    17dc:	82 60       	ori	r24, 0x02	; 2
    17de:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    17e2:	10 92 50 01 	sts	0x0150, r1	; 0x800150 <btn_hold_cnt+0x4>
    17e6:	10 92 51 01 	sts	0x0151, r1	; 0x800151 <btn_hold_cnt+0x5>
    17ea:	10 92 52 01 	sts	0x0152, r1	; 0x800152 <btn_hold_cnt+0x6>
    17ee:	10 92 53 01 	sts	0x0153, r1	; 0x800153 <btn_hold_cnt+0x7>
    17f2:	60 91 3e 01 	lds	r22, 0x013E	; 0x80013e <state_flags>
    17f6:	66 95       	lsr	r22
    17f8:	61 70       	andi	r22, 0x01	; 1
    17fa:	87 e3       	ldi	r24, 0x37	; 55
    17fc:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1800:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    1804:	81 ff       	sbrs	r24, 1
    1806:	2b c0       	rjmp	.+86     	; 0x185e <main+0x9e2>
    1808:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    180c:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    1810:	8d 7f       	andi	r24, 0xFD	; 253
    1812:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    1816:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    181a:	84 60       	ori	r24, 0x04	; 4
    181c:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    1820:	40 e0       	ldi	r20, 0x00	; 0
    1822:	60 e0       	ldi	r22, 0x00	; 0
    1824:	8f e0       	ldi	r24, 0x0F	; 15
    1826:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    182a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    182e:	80 ff       	sbrs	r24, 0
    1830:	02 c0       	rjmp	.+4      	; 0x1836 <main+0x9ba>
    1832:	0c 94 87 15 	jmp	0x2b0e	; 0x2b0e <main+0x1c92>
    1836:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    183a:	83 30       	cpi	r24, 0x03	; 3
    183c:	10 f0       	brcs	.+4      	; 0x1842 <main+0x9c6>
    183e:	0c 94 83 15 	jmp	0x2b06	; 0x2b06 <main+0x1c8a>
    1842:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    1846:	8f 5f       	subi	r24, 0xFF	; 255
    1848:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    184c:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    1850:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    1854:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
    1858:	85 e0       	ldi	r24, 0x05	; 5
    185a:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    185e:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    1862:	82 ff       	sbrs	r24, 2
    1864:	2b c0       	rjmp	.+86     	; 0x18bc <main+0xa40>
    1866:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    186a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    186e:	8b 7f       	andi	r24, 0xFB	; 251
    1870:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    1874:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1878:	84 60       	ori	r24, 0x04	; 4
    187a:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    187e:	40 e0       	ldi	r20, 0x00	; 0
    1880:	60 e0       	ldi	r22, 0x00	; 0
    1882:	8f e0       	ldi	r24, 0x0F	; 15
    1884:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1888:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    188c:	80 ff       	sbrs	r24, 0
    188e:	02 c0       	rjmp	.+4      	; 0x1894 <main+0xa18>
    1890:	0c 94 9e 15 	jmp	0x2b3c	; 0x2b3c <main+0x1cc0>
    1894:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1898:	83 30       	cpi	r24, 0x03	; 3
    189a:	10 f0       	brcs	.+4      	; 0x18a0 <main+0xa24>
    189c:	0c 94 9a 15 	jmp	0x2b34	; 0x2b34 <main+0x1cb8>
    18a0:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    18a4:	8f 5f       	subi	r24, 0xFF	; 255
    18a6:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    18aa:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    18ae:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    18b2:	60 91 37 01 	lds	r22, 0x0137	; 0x800137 <frz_temp_val>
    18b6:	81 e4       	ldi	r24, 0x41	; 65
    18b8:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    18bc:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    18c0:	83 ff       	sbrs	r24, 3
    18c2:	1c c0       	rjmp	.+56     	; 0x18fc <main+0xa80>
    18c4:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    18c8:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    18cc:	80 fd       	sbrc	r24, 0
    18ce:	16 c0       	rjmp	.+44     	; 0x18fc <main+0xa80>
    18d0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    18d4:	87 7f       	andi	r24, 0xF7	; 247
    18d6:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    18da:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    18de:	80 61       	ori	r24, 0x10	; 16
    18e0:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    18e4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    18e8:	82 60       	ori	r24, 0x02	; 2
    18ea:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    18ee:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
    18f2:	8e 31       	cpi	r24, 0x1E	; 30
    18f4:	19 f4       	brne	.+6      	; 0x18fc <main+0xa80>
    18f6:	81 e0       	ldi	r24, 0x01	; 1
    18f8:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    18fc:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    1900:	87 ff       	sbrs	r24, 7
    1902:	1a c0       	rjmp	.+52     	; 0x1938 <main+0xabc>
    1904:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    1908:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    190c:	80 fd       	sbrc	r24, 0
    190e:	14 c0       	rjmp	.+40     	; 0x1938 <main+0xabc>
    1910:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1914:	83 30       	cpi	r24, 0x03	; 3
    1916:	10 f0       	brcs	.+4      	; 0x191c <main+0xaa0>
    1918:	0c 94 b1 15 	jmp	0x2b62	; 0x2b62 <main+0x1ce6>
    191c:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    1920:	8f 5f       	subi	r24, 0xFF	; 255
    1922:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1926:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    192a:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    192e:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
    1932:	85 e0       	ldi	r24, 0x05	; 5
    1934:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1938:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    193c:	8f 7d       	andi	r24, 0xDF	; 223
    193e:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1942:	83 b7       	in	r24, 0x33	; 51
    1944:	8a 36       	cpi	r24, 0x6A	; 106
    1946:	79 f4       	brne	.+30     	; 0x1966 <main+0xaea>
    1948:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    194c:	81 11       	cpse	r24, r1
    194e:	0b c0       	rjmp	.+22     	; 0x1966 <main+0xaea>
    1950:	88 e6       	ldi	r24, 0x68	; 104
    1952:	83 bf       	out	0x33, r24	; 51
    1954:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1958:	88 23       	and	r24, r24
    195a:	29 f0       	breq	.+10     	; 0x1966 <main+0xaea>
    195c:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1960:	81 50       	subi	r24, 0x01	; 1
    1962:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <beep_repeats>
    1966:	83 b7       	in	r24, 0x33	; 51
    1968:	88 36       	cpi	r24, 0x68	; 104
    196a:	81 f4       	brne	.+32     	; 0x198c <main+0xb10>
    196c:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    1970:	81 11       	cpse	r24, r1
    1972:	0c c0       	rjmp	.+24     	; 0x198c <main+0xb10>
    1974:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1978:	88 23       	and	r24, r24
    197a:	41 f0       	breq	.+16     	; 0x198c <main+0xb10>
    197c:	40 91 a8 00 	lds	r20, 0x00A8	; 0x8000a8 <beep_repeats>
    1980:	60 91 a9 00 	lds	r22, 0x00A9	; 0x8000a9 <beep_off_saved>
    1984:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <beep_on_saved>
    1988:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    198c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
    1990:	8f 5f       	subi	r24, 0xFF	; 255
    1992:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <wdt_timeout_cnt>
    1996:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
    199a:	88 23       	and	r24, r24
    199c:	19 f0       	breq	.+6      	; 0x19a4 <main+0xb28>
    199e:	a8 95       	wdr
    19a0:	10 92 27 01 	sts	0x0127, r1	; 0x800127 <wdt_clear_flag>
    19a4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    19a8:	80 ff       	sbrs	r24, 0
    19aa:	02 c0       	rjmp	.+4      	; 0x19b0 <main+0xb34>
    19ac:	0c 94 b5 15 	jmp	0x2b6a	; 0x2b6a <main+0x1cee>
    19b0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    19b4:	8e 7f       	andi	r24, 0xFE	; 254
    19b6:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    19ba:	8f e3       	ldi	r24, 0x3F	; 63
    19bc:	87 bb       	out	0x17, r24	; 23
    19be:	82 e6       	ldi	r24, 0x62	; 98
    19c0:	81 bb       	out	0x11, r24	; 17
    19c2:	8f e0       	ldi	r24, 0x0F	; 15
    19c4:	81 bd       	out	0x21, r24	; 33
    19c6:	35 bc       	out	0x25, r3	; 37
    19c8:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19cc:	83 fd       	sbrc	r24, 3
    19ce:	02 c0       	rjmp	.+4      	; 0x19d4 <main+0xb58>
    19d0:	0c 94 39 16 	jmp	0x2c72	; 0x2c72 <main+0x1df6>
    19d4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19d8:	87 7f       	andi	r24, 0xF7	; 247
    19da:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    19de:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19e2:	80 fd       	sbrc	r24, 0
    19e4:	02 c0       	rjmp	.+4      	; 0x19ea <main+0xb6e>
    19e6:	0c 94 2d 16 	jmp	0x2c5a	; 0x2c5a <main+0x1dde>
    19ea:	ff cf       	rjmp	.-2      	; 0x19ea <main+0xb6e>
    19ec:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19f0:	81 60       	ori	r24, 0x01	; 1
    19f2:	9a cb       	rjmp	.-2252   	; 0x1128 <main+0x2ac>
    19f4:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    19f8:	8f 39       	cpi	r24, 0x9F	; 159
    19fa:	c0 f0       	brcs	.+48     	; 0x1a2c <main+0xbb0>
    19fc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a00:	81 60       	ori	r24, 0x01	; 1
    1a02:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a06:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1a0a:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1a0e:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1a12:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1a16:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a1a:	80 61       	ori	r24, 0x10	; 16
    1a1c:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1a20:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1a24:	80 61       	ori	r24, 0x10	; 16
    1a26:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1a2a:	a0 cb       	rjmp	.-2240   	; 0x116c <main+0x2f0>
    1a2c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a30:	8e 7f       	andi	r24, 0xFE	; 254
    1a32:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a36:	a0 92 ec 00 	sts	0x00EC, r10	; 0x8000ec <door_close_cnt3>
    1a3a:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1a3e:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1a42:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1a46:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1a4a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a4e:	8f 7e       	andi	r24, 0xEF	; 239
    1a50:	e5 cf       	rjmp	.-54     	; 0x1a1c <main+0xba0>
    1a52:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a56:	87 fd       	sbrc	r24, 7
    1a58:	89 cb       	rjmp	.-2286   	; 0x116c <main+0x2f0>
    1a5a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a5e:	8e 7f       	andi	r24, 0xFE	; 254
    1a60:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a64:	8f e0       	ldi	r24, 0x0F	; 15
    1a66:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
    1a6a:	d0 92 e4 00 	sts	0x00E4, r13	; 0x8000e4 <timer_16_c+0x1>
    1a6e:	c0 92 e3 00 	sts	0x00E3, r12	; 0x8000e3 <timer_16_c>
    1a72:	d0 92 e2 00 	sts	0x00E2, r13	; 0x8000e2 <timer_16_d+0x1>
    1a76:	c0 92 e1 00 	sts	0x00E1, r12	; 0x8000e1 <timer_16_d>
    1a7a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a7e:	8f 7e       	andi	r24, 0xEF	; 239
    1a80:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1a84:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a88:	80 68       	ori	r24, 0x80	; 128
    1a8a:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1a8e:	6e cb       	rjmp	.-2340   	; 0x116c <main+0x2f0>
    1a90:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a94:	82 fd       	sbrc	r24, 2
    1a96:	ee c1       	rjmp	.+988    	; 0x1e74 <main+0xff8>
    1a98:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1a9c:	89 70       	andi	r24, 0x09	; 9
    1a9e:	09 f0       	breq	.+2      	; 0x1aa2 <main+0xc26>
    1aa0:	69 c3       	rjmp	.+1746   	; 0x2174 <main+0x12f8>
    1aa2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1aa6:	80 fd       	sbrc	r24, 0
    1aa8:	3d c1       	rjmp	.+634    	; 0x1d24 <main+0xea8>
    1aaa:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1aae:	85 30       	cpi	r24, 0x05	; 5
    1ab0:	08 f0       	brcs	.+2      	; 0x1ab4 <main+0xc38>
    1ab2:	84 e0       	ldi	r24, 0x04	; 4
    1ab4:	90 e0       	ldi	r25, 0x00	; 0
    1ab6:	fc 01       	movw	r30, r24
    1ab8:	e5 58       	subi	r30, 0x85	; 133
    1aba:	ff 4f       	sbci	r31, 0xFF	; 255
    1abc:	20 81       	ld	r18, Z
    1abe:	20 93 19 01 	sts	0x0119, r18	; 0x800119 <frz_damper_lo>
    1ac2:	8a 58       	subi	r24, 0x8A	; 138
    1ac4:	9f 4f       	sbci	r25, 0xFF	; 255
    1ac6:	fc 01       	movw	r30, r24
    1ac8:	80 81       	ld	r24, Z
    1aca:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    1ace:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1ad2:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    1ad6:	98 17       	cp	r25, r24
    1ad8:	50 f4       	brcc	.+20     	; 0x1aee <main+0xc72>
    1ada:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1ade:	88 60       	ori	r24, 0x08	; 8
    1ae0:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1ae4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ae8:	80 62       	ori	r24, 0x20	; 32
    1aea:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1aee:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1af2:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    1af6:	89 17       	cp	r24, r25
    1af8:	70 f4       	brcc	.+28     	; 0x1b16 <main+0xc9a>
    1afa:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1afe:	83 ff       	sbrs	r24, 3
    1b00:	0a c0       	rjmp	.+20     	; 0x1b16 <main+0xc9a>
    1b02:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1b06:	87 7f       	andi	r24, 0xF7	; 247
    1b08:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1b0c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b10:	8f 7d       	andi	r24, 0xDF	; 223
    1b12:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1b16:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1b1a:	83 fd       	sbrc	r24, 3
    1b1c:	0d c0       	rjmp	.+26     	; 0x1b38 <main+0xcbc>
    1b1e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1b22:	85 ff       	sbrs	r24, 5
    1b24:	09 c0       	rjmp	.+18     	; 0x1b38 <main+0xcbc>
    1b26:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b2a:	80 ff       	sbrs	r24, 0
    1b2c:	fd c0       	rjmp	.+506    	; 0x1d28 <main+0xeac>
    1b2e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b32:	8f 7d       	andi	r24, 0xDF	; 223
    1b34:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1b38:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1b3c:	80 fd       	sbrc	r24, 0
    1b3e:	f8 c0       	rjmp	.+496    	; 0x1d30 <main+0xeb4>
    1b40:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1b44:	85 30       	cpi	r24, 0x05	; 5
    1b46:	08 f0       	brcs	.+2      	; 0x1b4a <main+0xcce>
    1b48:	84 e0       	ldi	r24, 0x04	; 4
    1b4a:	90 e0       	ldi	r25, 0x00	; 0
    1b4c:	fc 01       	movw	r30, r24
    1b4e:	ef 58       	subi	r30, 0x8F	; 143
    1b50:	ff 4f       	sbci	r31, 0xFF	; 255
    1b52:	20 81       	ld	r18, Z
    1b54:	20 93 17 01 	sts	0x0117, r18	; 0x800117 <frz_fan_lo>
    1b58:	84 59       	subi	r24, 0x94	; 148
    1b5a:	9f 4f       	sbci	r25, 0xFF	; 255
    1b5c:	fc 01       	movw	r30, r24
    1b5e:	80 81       	ld	r24, Z
    1b60:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    1b64:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1b68:	82 fd       	sbrc	r24, 2
    1b6a:	e4 c0       	rjmp	.+456    	; 0x1d34 <main+0xeb8>
    1b6c:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1b70:	80 ff       	sbrs	r24, 0
    1b72:	e0 c0       	rjmp	.+448    	; 0x1d34 <main+0xeb8>
    1b74:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1b78:	85 fd       	sbrc	r24, 5
    1b7a:	dc c0       	rjmp	.+440    	; 0x1d34 <main+0xeb8>
    1b7c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b80:	80 ff       	sbrs	r24, 0
    1b82:	11 c0       	rjmp	.+34     	; 0x1ba6 <main+0xd2a>
    1b84:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1b88:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    1b8c:	98 17       	cp	r25, r24
    1b8e:	58 f0       	brcs	.+22     	; 0x1ba6 <main+0xd2a>
    1b90:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    1b94:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    1b98:	89 2b       	or	r24, r25
    1b9a:	29 f4       	brne	.+10     	; 0x1ba6 <main+0xd2a>
    1b9c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1ba0:	82 60       	ori	r24, 0x02	; 2
    1ba2:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1ba6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1baa:	80 ff       	sbrs	r24, 0
    1bac:	06 c0       	rjmp	.+12     	; 0x1bba <main+0xd3e>
    1bae:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1bb2:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    1bb6:	89 17       	cp	r24, r25
    1bb8:	70 f0       	brcs	.+28     	; 0x1bd6 <main+0xd5a>
    1bba:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1bbe:	8d 7f       	andi	r24, 0xFD	; 253
    1bc0:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1bc4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1bc8:	8f 7e       	andi	r24, 0xEF	; 239
    1bca:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1bce:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    1bd2:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    1bd6:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1bda:	81 ff       	sbrs	r24, 1
    1bdc:	09 c0       	rjmp	.+18     	; 0x1bf0 <main+0xd74>
    1bde:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1be2:	83 fd       	sbrc	r24, 3
    1be4:	cd c0       	rjmp	.+410    	; 0x1d80 <main+0xf04>
    1be6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1bea:	80 61       	ori	r24, 0x10	; 16
    1bec:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1bf0:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1bf4:	80 ff       	sbrs	r24, 0
    1bf6:	37 c0       	rjmp	.+110    	; 0x1c66 <main+0xdea>
    1bf8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1bfc:	81 fd       	sbrc	r24, 1
    1bfe:	33 c0       	rjmp	.+102    	; 0x1c66 <main+0xdea>
    1c00:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c04:	83 71       	andi	r24, 0x13	; 19
    1c06:	80 31       	cpi	r24, 0x10	; 16
    1c08:	a9 f4       	brne	.+42     	; 0x1c34 <main+0xdb8>
    1c0a:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c0e:	87 fd       	sbrc	r24, 7
    1c10:	bb c0       	rjmp	.+374    	; 0x1d88 <main+0xf0c>
    1c12:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c16:	80 68       	ori	r24, 0x80	; 128
    1c18:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_flags>
    1c1c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c20:	82 60       	ori	r24, 0x02	; 2
    1c22:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1c26:	8f e0       	ldi	r24, 0x0F	; 15
    1c28:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1c2c:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    1c30:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    1c34:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c38:	87 fd       	sbrc	r24, 7
    1c3a:	15 c0       	rjmp	.+42     	; 0x1c66 <main+0xdea>
    1c3c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1c40:	81 fd       	sbrc	r24, 1
    1c42:	11 c0       	rjmp	.+34     	; 0x1c66 <main+0xdea>
    1c44:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1c48:	80 fd       	sbrc	r24, 0
    1c4a:	0d c0       	rjmp	.+26     	; 0x1c66 <main+0xdea>
    1c4c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c50:	81 fd       	sbrc	r24, 1
    1c52:	09 c0       	rjmp	.+18     	; 0x1c66 <main+0xdea>
    1c54:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1c58:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1c5c:	01 96       	adiw	r24, 0x01	; 1
    1c5e:	90 93 de 00 	sts	0x00DE, r25	; 0x8000de <comp_timer_16+0x1>
    1c62:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <comp_timer_16>
    1c66:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1c6a:	88 23       	and	r24, r24
    1c6c:	b9 f0       	breq	.+46     	; 0x1c9c <main+0xe20>
    1c6e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c72:	82 71       	andi	r24, 0x12	; 18
    1c74:	80 31       	cpi	r24, 0x10	; 16
    1c76:	91 f4       	brne	.+36     	; 0x1c9c <main+0xe20>
    1c78:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1c7c:	81 fd       	sbrc	r24, 1
    1c7e:	0e c0       	rjmp	.+28     	; 0x1c9c <main+0xe20>
    1c80:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c84:	80 fd       	sbrc	r24, 0
    1c86:	0a c0       	rjmp	.+20     	; 0x1c9c <main+0xe20>
    1c88:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c8c:	82 60       	ori	r24, 0x02	; 2
    1c8e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1c92:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1c96:	81 50       	subi	r24, 0x01	; 1
    1c98:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1c9c:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1ca0:	80 fd       	sbrc	r24, 0
    1ca2:	40 c2       	rjmp	.+1152   	; 0x2124 <main+0x12a8>
    1ca4:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1ca8:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1cac:	80 3e       	cpi	r24, 0xE0	; 224
    1cae:	91 05       	cpc	r25, r1
    1cb0:	c8 f0       	brcs	.+50     	; 0x1ce4 <main+0xe68>
    1cb2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cb6:	82 71       	andi	r24, 0x12	; 18
    1cb8:	80 31       	cpi	r24, 0x10	; 16
    1cba:	a1 f4       	brne	.+40     	; 0x1ce4 <main+0xe68>
    1cbc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1cc0:	81 fd       	sbrc	r24, 1
    1cc2:	10 c0       	rjmp	.+32     	; 0x1ce4 <main+0xe68>
    1cc4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cc8:	80 fd       	sbrc	r24, 0
    1cca:	0c c0       	rjmp	.+24     	; 0x1ce4 <main+0xe68>
    1ccc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cd0:	82 60       	ori	r24, 0x02	; 2
    1cd2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1cd6:	8f e0       	ldi	r24, 0x0F	; 15
    1cd8:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1cdc:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    1ce0:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    1ce4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ce8:	84 ff       	sbrs	r24, 4
    1cea:	12 c0       	rjmp	.+36     	; 0x1d10 <main+0xe94>
    1cec:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1cf0:	88 23       	and	r24, r24
    1cf2:	71 f0       	breq	.+28     	; 0x1d10 <main+0xe94>
    1cf4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1cf8:	81 fd       	sbrc	r24, 1
    1cfa:	0a c0       	rjmp	.+20     	; 0x1d10 <main+0xe94>
    1cfc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d00:	83 70       	andi	r24, 0x03	; 3
    1d02:	83 30       	cpi	r24, 0x03	; 3
    1d04:	29 f4       	brne	.+10     	; 0x1d10 <main+0xe94>
    1d06:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d0a:	8d 7f       	andi	r24, 0xFD	; 253
    1d0c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d10:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d14:	81 ff       	sbrs	r24, 1
    1d16:	40 c0       	rjmp	.+128    	; 0x1d98 <main+0xf1c>
    1d18:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d1c:	8e 7f       	andi	r24, 0xFE	; 254
    1d1e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d22:	3a c0       	rjmp	.+116    	; 0x1d98 <main+0xf1c>
    1d24:	84 e0       	ldi	r24, 0x04	; 4
    1d26:	c3 ce       	rjmp	.-634    	; 0x1aae <main+0xc32>
    1d28:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d2c:	80 62       	ori	r24, 0x20	; 32
    1d2e:	02 cf       	rjmp	.-508    	; 0x1b34 <main+0xcb8>
    1d30:	84 e0       	ldi	r24, 0x04	; 4
    1d32:	08 cf       	rjmp	.-496    	; 0x1b44 <main+0xcc8>
    1d34:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d38:	80 ff       	sbrs	r24, 0
    1d3a:	07 c0       	rjmp	.+14     	; 0x1d4a <main+0xece>
    1d3c:	90 91 16 01 	lds	r25, 0x0116	; 0x800116 <frz_fan_hi>
    1d40:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1d44:	98 17       	cp	r25, r24
    1d46:	08 f0       	brcs	.+2      	; 0x1d4a <main+0xece>
    1d48:	38 cf       	rjmp	.-400    	; 0x1bba <main+0xd3e>
    1d4a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d4e:	84 ff       	sbrs	r24, 4
    1d50:	0c c0       	rjmp	.+24     	; 0x1d6a <main+0xeee>
    1d52:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    1d56:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    1d5a:	89 2b       	or	r24, r25
    1d5c:	31 f0       	breq	.+12     	; 0x1d6a <main+0xeee>
    1d5e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1d62:	8d 7f       	andi	r24, 0xFD	; 253
    1d64:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1d68:	36 cf       	rjmp	.-404    	; 0x1bd6 <main+0xd5a>
    1d6a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1d6e:	82 60       	ori	r24, 0x02	; 2
    1d70:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1d74:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d78:	8f 7e       	andi	r24, 0xEF	; 239
    1d7a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1d7e:	2b cf       	rjmp	.-426    	; 0x1bd6 <main+0xd5a>
    1d80:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d84:	8f 7e       	andi	r24, 0xEF	; 239
    1d86:	32 cf       	rjmp	.-412    	; 0x1bec <main+0xd70>
    1d88:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1d8c:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1d90:	88 37       	cpi	r24, 0x78	; 120
    1d92:	91 05       	cpc	r25, r1
    1d94:	08 f0       	brcs	.+2      	; 0x1d98 <main+0xf1c>
    1d96:	4e cf       	rjmp	.-356    	; 0x1c34 <main+0xdb8>
    1d98:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1d9c:	80 ff       	sbrs	r24, 0
    1d9e:	1d c0       	rjmp	.+58     	; 0x1dda <main+0xf5e>
    1da0:	10 92 e8 00 	sts	0x00E8, r1	; 0x8000e8 <timer_16_a+0x1>
    1da4:	10 92 e7 00 	sts	0x00E7, r1	; 0x8000e7 <timer_16_a>
    1da8:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
    1dac:	88 23       	and	r24, r24
    1dae:	61 f0       	breq	.+24     	; 0x1dc8 <main+0xf4c>
    1db0:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1db4:	80 33       	cpi	r24, 0x30	; 48
    1db6:	88 f4       	brcc	.+34     	; 0x1dda <main+0xf5e>
    1db8:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
    1dbc:	81 11       	cpse	r24, r1
    1dbe:	0d c0       	rjmp	.+26     	; 0x1dda <main+0xf5e>
    1dc0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1dc4:	89 70       	andi	r24, 0x09	; 9
    1dc6:	49 f4       	brne	.+18     	; 0x1dda <main+0xf5e>
    1dc8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1dcc:	8e 7f       	andi	r24, 0xFE	; 254
    1dce:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    1dd2:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1dd6:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1dda:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1dde:	85 ff       	sbrs	r24, 5
    1de0:	1d c0       	rjmp	.+58     	; 0x1e1c <main+0xfa0>
    1de2:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
    1de6:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
    1dea:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
    1dee:	88 23       	and	r24, r24
    1df0:	61 f0       	breq	.+24     	; 0x1e0a <main+0xf8e>
    1df2:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1df6:	85 38       	cpi	r24, 0x85	; 133
    1df8:	88 f4       	brcc	.+34     	; 0x1e1c <main+0xfa0>
    1dfa:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
    1dfe:	81 11       	cpse	r24, r1
    1e00:	0d c0       	rjmp	.+26     	; 0x1e1c <main+0xfa0>
    1e02:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1e06:	89 70       	andi	r24, 0x09	; 9
    1e08:	49 f4       	brne	.+18     	; 0x1e1c <main+0xfa0>
    1e0a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e0e:	8f 7d       	andi	r24, 0xDF	; 223
    1e10:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    1e14:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1e18:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1e1c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e20:	8c 70       	andi	r24, 0x0C	; 12
    1e22:	41 f5       	brne	.+80     	; 0x1e74 <main+0xff8>
    1e24:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e28:	85 fd       	sbrc	r24, 5
    1e2a:	24 c0       	rjmp	.+72     	; 0x1e74 <main+0xff8>
    1e2c:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <defrost_counter>
    1e30:	80 91 d0 00 	lds	r24, 0x00D0	; 0x8000d0 <stage_timeout_val>
    1e34:	98 17       	cp	r25, r24
    1e36:	f0 f0       	brcs	.+60     	; 0x1e74 <main+0xff8>
    1e38:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1e3c:	80 ff       	sbrs	r24, 0
    1e3e:	1a c0       	rjmp	.+52     	; 0x1e74 <main+0xff8>
    1e40:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e44:	81 72       	andi	r24, 0x21	; 33
    1e46:	b1 f4       	brne	.+44     	; 0x1e74 <main+0xff8>
    1e48:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1e4c:	86 fd       	sbrc	r24, 6
    1e4e:	12 c0       	rjmp	.+36     	; 0x1e74 <main+0xff8>
    1e50:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e54:	84 60       	ori	r24, 0x04	; 4
    1e56:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1e5a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1e5e:	81 7f       	andi	r24, 0xF1	; 241
    1e60:	82 60       	ori	r24, 0x02	; 2
    1e62:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1e66:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e6a:	82 ff       	sbrs	r24, 2
    1e6c:	02 c2       	rjmp	.+1028   	; 0x2272 <main+0x13f6>
    1e6e:	85 e0       	ldi	r24, 0x05	; 5
    1e70:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
    1e74:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e78:	82 ff       	sbrs	r24, 2
    1e7a:	23 c1       	rjmp	.+582    	; 0x20c2 <main+0x1246>
    1e7c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e80:	8c 7f       	andi	r24, 0xFC	; 252
    1e82:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1e86:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    1e8a:	e5 30       	cpi	r30, 0x05	; 5
    1e8c:	08 f0       	brcs	.+2      	; 0x1e90 <main+0x1014>
    1e8e:	e4 e0       	ldi	r30, 0x04	; 4
    1e90:	f0 e0       	ldi	r31, 0x00	; 0
    1e92:	e0 58       	subi	r30, 0x80	; 128
    1e94:	ff 4f       	sbci	r31, 0xFF	; 255
    1e96:	80 81       	ld	r24, Z
    1e98:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    1e9c:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    1ea0:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    1ea4:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ea8:	e5 30       	cpi	r30, 0x05	; 5
    1eaa:	08 f0       	brcs	.+2      	; 0x1eae <main+0x1032>
    1eac:	e4 e0       	ldi	r30, 0x04	; 4
    1eae:	f0 e0       	ldi	r31, 0x00	; 0
    1eb0:	ef 58       	subi	r30, 0x8F	; 143
    1eb2:	ff 4f       	sbci	r31, 0xFF	; 255
    1eb4:	80 81       	ld	r24, Z
    1eb6:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    1eba:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ebe:	e5 30       	cpi	r30, 0x05	; 5
    1ec0:	08 f0       	brcs	.+2      	; 0x1ec4 <main+0x1048>
    1ec2:	e4 e0       	ldi	r30, 0x04	; 4
    1ec4:	f0 e0       	ldi	r31, 0x00	; 0
    1ec6:	e4 59       	subi	r30, 0x94	; 148
    1ec8:	ff 4f       	sbci	r31, 0xFF	; 255
    1eca:	80 81       	ld	r24, Z
    1ecc:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    1ed0:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ed4:	e5 30       	cpi	r30, 0x05	; 5
    1ed6:	08 f0       	brcs	.+2      	; 0x1eda <main+0x105e>
    1ed8:	e4 e0       	ldi	r30, 0x04	; 4
    1eda:	f0 e0       	ldi	r31, 0x00	; 0
    1edc:	e5 58       	subi	r30, 0x85	; 133
    1ede:	ff 4f       	sbci	r31, 0xFF	; 255
    1ee0:	80 81       	ld	r24, Z
    1ee2:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    1ee6:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1eea:	e5 30       	cpi	r30, 0x05	; 5
    1eec:	08 f0       	brcs	.+2      	; 0x1ef0 <main+0x1074>
    1eee:	e4 e0       	ldi	r30, 0x04	; 4
    1ef0:	f0 e0       	ldi	r31, 0x00	; 0
    1ef2:	ea 58       	subi	r30, 0x8A	; 138
    1ef4:	ff 4f       	sbci	r31, 0xFF	; 255
    1ef6:	80 81       	ld	r24, Z
    1ef8:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    1efc:	90 91 36 01 	lds	r25, 0x0136	; 0x800136 <sensor1_raw>
    1f00:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    1f04:	89 17       	cp	r24, r25
    1f06:	08 f0       	brcs	.+2      	; 0x1f0a <main+0x108e>
    1f08:	b7 c1       	rjmp	.+878    	; 0x2278 <main+0x13fc>
    1f0a:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    1f0e:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
    1f12:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
    1f16:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f1a:	81 7f       	andi	r24, 0xF1	; 241
    1f1c:	82 60       	ori	r24, 0x02	; 2
    1f1e:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1f22:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f26:	86 70       	andi	r24, 0x06	; 6
    1f28:	82 30       	cpi	r24, 0x02	; 2
    1f2a:	21 f5       	brne	.+72     	; 0x1f74 <main+0x10f8>
    1f2c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1f30:	83 fd       	sbrc	r24, 3
    1f32:	b4 c1       	rjmp	.+872    	; 0x229c <main+0x1420>
    1f34:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f38:	85 60       	ori	r24, 0x05	; 5
    1f3a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f3e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f42:	8f 7e       	andi	r24, 0xEF	; 239
    1f44:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f48:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1f4c:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    1f50:	98 17       	cp	r25, r24
    1f52:	28 f4       	brcc	.+10     	; 0x1f5e <main+0x10e2>
    1f54:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f58:	80 62       	ori	r24, 0x20	; 32
    1f5a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f5e:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1f62:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    1f66:	89 17       	cp	r24, r25
    1f68:	28 f4       	brcc	.+10     	; 0x1f74 <main+0x10f8>
    1f6a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f6e:	8f 7d       	andi	r24, 0xDF	; 223
    1f70:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f74:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1f78:	8c 7f       	andi	r24, 0xFC	; 252
    1f7a:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1f7e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1f82:	8f 39       	cpi	r24, 0x9F	; 159
    1f84:	20 f0       	brcs	.+8      	; 0x1f8e <main+0x1112>
    1f86:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1f8a:	84 ff       	sbrs	r24, 4
    1f8c:	18 c0       	rjmp	.+48     	; 0x1fbe <main+0x1142>
    1f8e:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    1f92:	88 23       	and	r24, r24
    1f94:	a1 f0       	breq	.+40     	; 0x1fbe <main+0x1142>
    1f96:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f9a:	82 ff       	sbrs	r24, 2
    1f9c:	10 c0       	rjmp	.+32     	; 0x1fbe <main+0x1142>
    1f9e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1fa2:	81 7f       	andi	r24, 0xF1	; 241
    1fa4:	84 60       	ori	r24, 0x04	; 4
    1fa6:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1faa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fae:	8a 7f       	andi	r24, 0xFA	; 250
    1fb0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1fb4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fb8:	88 60       	ori	r24, 0x08	; 8
    1fba:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1fbe:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1fc2:	82 ff       	sbrs	r24, 2
    1fc4:	1e c0       	rjmp	.+60     	; 0x2002 <main+0x1186>
    1fc6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1fca:	84 fd       	sbrc	r24, 4
    1fcc:	1a c0       	rjmp	.+52     	; 0x2002 <main+0x1186>
    1fce:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1fd2:	82 fd       	sbrc	r24, 2
    1fd4:	04 c0       	rjmp	.+8      	; 0x1fde <main+0x1162>
    1fd6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1fda:	80 fd       	sbrc	r24, 0
    1fdc:	12 c0       	rjmp	.+36     	; 0x2002 <main+0x1186>
    1fde:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    1fe2:	84 30       	cpi	r24, 0x04	; 4
    1fe4:	08 f0       	brcs	.+2      	; 0x1fe8 <main+0x116c>
    1fe6:	63 c1       	rjmp	.+710    	; 0x22ae <main+0x1432>
    1fe8:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1fec:	8f 39       	cpi	r24, 0x9F	; 159
    1fee:	48 f4       	brcc	.+18     	; 0x2002 <main+0x1186>
    1ff0:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    1ff4:	81 11       	cpse	r24, r1
    1ff6:	05 c0       	rjmp	.+10     	; 0x2002 <main+0x1186>
    1ff8:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    1ffc:	8f 5f       	subi	r24, 0xFF	; 255
    1ffe:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    2002:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2006:	81 7f       	andi	r24, 0xF1	; 241
    2008:	88 60       	ori	r24, 0x08	; 8
    200a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    200e:	a0 92 14 01 	sts	0x0114, r10	; 0x800114 <defrost_work_state>
    2012:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2016:	82 7c       	andi	r24, 0xC2	; 194
    2018:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    201c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2020:	82 fd       	sbrc	r24, 2
    2022:	52 c1       	rjmp	.+676    	; 0x22c8 <main+0x144c>
    2024:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2028:	81 60       	ori	r24, 0x01	; 1
    202a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    202e:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    2032:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    2036:	98 17       	cp	r25, r24
    2038:	c0 f0       	brcs	.+48     	; 0x206a <main+0x11ee>
    203a:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    203e:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2042:	89 2b       	or	r24, r25
    2044:	91 f4       	brne	.+36     	; 0x206a <main+0x11ee>
    2046:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    204a:	8c 70       	andi	r24, 0x0C	; 12
    204c:	71 f0       	breq	.+28     	; 0x206a <main+0x11ee>
    204e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2052:	83 fd       	sbrc	r24, 3
    2054:	3d c1       	rjmp	.+634    	; 0x22d0 <main+0x1454>
    2056:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    205a:	80 61       	ori	r24, 0x10	; 16
    205c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2060:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2064:	80 62       	ori	r24, 0x20	; 32
    2066:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    206a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    206e:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    2072:	89 17       	cp	r24, r25
    2074:	68 f0       	brcs	.+26     	; 0x2090 <main+0x1214>
    2076:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    207a:	8c 70       	andi	r24, 0x0C	; 12
    207c:	49 f0       	breq	.+18     	; 0x2090 <main+0x1214>
    207e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2082:	8f 7c       	andi	r24, 0xCF	; 207
    2084:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2088:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    208c:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    2090:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2094:	8c 7f       	andi	r24, 0xFC	; 252
    2096:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    209a:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    209e:	88 23       	and	r24, r24
    20a0:	09 f4       	brne	.+2      	; 0x20a4 <main+0x1228>
    20a2:	1a c1       	rjmp	.+564    	; 0x22d8 <main+0x145c>
    20a4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20a8:	83 ff       	sbrs	r24, 3
    20aa:	0b c0       	rjmp	.+22     	; 0x20c2 <main+0x1246>
    20ac:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20b0:	81 7f       	andi	r24, 0xF1	; 241
    20b2:	88 60       	ori	r24, 0x08	; 8
    20b4:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    20b8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    20bc:	82 7f       	andi	r24, 0xF2	; 242
    20be:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    20c2:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    20c6:	83 30       	cpi	r24, 0x03	; 3
    20c8:	09 f0       	breq	.+2      	; 0x20cc <main+0x1250>
    20ca:	4f c1       	rjmp	.+670    	; 0x236a <main+0x14ee>
    20cc:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    20d0:	83 30       	cpi	r24, 0x03	; 3
    20d2:	09 f0       	breq	.+2      	; 0x20d6 <main+0x125a>
    20d4:	4a c1       	rjmp	.+660    	; 0x236a <main+0x14ee>
    20d6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    20da:	89 70       	andi	r24, 0x09	; 9
    20dc:	09 f0       	breq	.+2      	; 0x20e0 <main+0x1264>
    20de:	45 c1       	rjmp	.+650    	; 0x236a <main+0x14ee>
    20e0:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20e4:	80 62       	ori	r24, 0x20	; 32
    20e6:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20ea:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    20ee:	81 ff       	sbrs	r24, 1
    20f0:	40 c1       	rjmp	.+640    	; 0x2372 <main+0x14f6>
    20f2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20f6:	80 64       	ori	r24, 0x40	; 64
    20f8:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20fc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2100:	80 ff       	sbrs	r24, 0
    2102:	2e c8       	rjmp	.-4004   	; 0x1160 <main+0x2e4>
    2104:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2108:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    210c:	89 2b       	or	r24, r25
    210e:	29 f0       	breq	.+10     	; 0x211a <main+0x129e>
    2110:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2114:	8b 34       	cpi	r24, 0x4B	; 75
    2116:	08 f0       	brcs	.+2      	; 0x211a <main+0x129e>
    2118:	23 c8       	rjmp	.-4026   	; 0x1160 <main+0x2e4>
    211a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    211e:	84 60       	ori	r24, 0x04	; 4
    2120:	0c 94 94 08 	jmp	0x1128	; 0x1128 <main+0x2ac>
    2124:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    2128:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    212c:	88 37       	cpi	r24, 0x78	; 120
    212e:	91 05       	cpc	r25, r1
    2130:	08 f4       	brcc	.+2      	; 0x2134 <main+0x12b8>
    2132:	d8 cd       	rjmp	.-1104   	; 0x1ce4 <main+0xe68>
    2134:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2138:	82 71       	andi	r24, 0x12	; 18
    213a:	80 31       	cpi	r24, 0x10	; 16
    213c:	09 f0       	breq	.+2      	; 0x2140 <main+0x12c4>
    213e:	d2 cd       	rjmp	.-1116   	; 0x1ce4 <main+0xe68>
    2140:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2144:	81 fd       	sbrc	r24, 1
    2146:	ce cd       	rjmp	.-1124   	; 0x1ce4 <main+0xe68>
    2148:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    214c:	80 fd       	sbrc	r24, 0
    214e:	ca cd       	rjmp	.-1132   	; 0x1ce4 <main+0xe68>
    2150:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2154:	82 60       	ori	r24, 0x02	; 2
    2156:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    215a:	8f e0       	ldi	r24, 0x0F	; 15
    215c:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    2160:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    2164:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2168:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    216c:	8e 7f       	andi	r24, 0xFE	; 254
    216e:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    2172:	b8 cd       	rjmp	.-1168   	; 0x1ce4 <main+0xe68>
    2174:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    2178:	e5 30       	cpi	r30, 0x05	; 5
    217a:	08 f0       	brcs	.+2      	; 0x217e <main+0x1302>
    217c:	e4 e0       	ldi	r30, 0x04	; 4
    217e:	f0 e0       	ldi	r31, 0x00	; 0
    2180:	e0 58       	subi	r30, 0x80	; 128
    2182:	ff 4f       	sbci	r31, 0xFF	; 255
    2184:	80 81       	ld	r24, Z
    2186:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    218a:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    218e:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    2192:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2196:	e5 30       	cpi	r30, 0x05	; 5
    2198:	08 f0       	brcs	.+2      	; 0x219c <main+0x1320>
    219a:	e4 e0       	ldi	r30, 0x04	; 4
    219c:	f0 e0       	ldi	r31, 0x00	; 0
    219e:	ef 58       	subi	r30, 0x8F	; 143
    21a0:	ff 4f       	sbci	r31, 0xFF	; 255
    21a2:	80 81       	ld	r24, Z
    21a4:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    21a8:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21ac:	e5 30       	cpi	r30, 0x05	; 5
    21ae:	08 f0       	brcs	.+2      	; 0x21b2 <main+0x1336>
    21b0:	e4 e0       	ldi	r30, 0x04	; 4
    21b2:	f0 e0       	ldi	r31, 0x00	; 0
    21b4:	e4 59       	subi	r30, 0x94	; 148
    21b6:	ff 4f       	sbci	r31, 0xFF	; 255
    21b8:	80 81       	ld	r24, Z
    21ba:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    21be:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21c2:	e5 30       	cpi	r30, 0x05	; 5
    21c4:	08 f0       	brcs	.+2      	; 0x21c8 <main+0x134c>
    21c6:	e4 e0       	ldi	r30, 0x04	; 4
    21c8:	f0 e0       	ldi	r31, 0x00	; 0
    21ca:	e5 58       	subi	r30, 0x85	; 133
    21cc:	ff 4f       	sbci	r31, 0xFF	; 255
    21ce:	80 81       	ld	r24, Z
    21d0:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    21d4:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21d8:	e5 30       	cpi	r30, 0x05	; 5
    21da:	08 f0       	brcs	.+2      	; 0x21de <main+0x1362>
    21dc:	e4 e0       	ldi	r30, 0x04	; 4
    21de:	f0 e0       	ldi	r31, 0x00	; 0
    21e0:	ea 58       	subi	r30, 0x8A	; 138
    21e2:	ff 4f       	sbci	r31, 0xFF	; 255
    21e4:	80 81       	ld	r24, Z
    21e6:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    21ea:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    21ee:	86 7d       	andi	r24, 0xD6	; 214
    21f0:	81 60       	ori	r24, 0x01	; 1
    21f2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    21f6:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
    21fa:	88 23       	and	r24, r24
    21fc:	89 f0       	breq	.+34     	; 0x2220 <main+0x13a4>
    21fe:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
    2202:	81 11       	cpse	r24, r1
    2204:	0d c0       	rjmp	.+26     	; 0x2220 <main+0x13a4>
    2206:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    220a:	8a 7e       	andi	r24, 0xEA	; 234
    220c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2210:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    2214:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2218:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    221c:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    2220:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2224:	80 ff       	sbrs	r24, 0
    2226:	1d c0       	rjmp	.+58     	; 0x2262 <main+0x13e6>
    2228:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    222c:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    2230:	89 2b       	or	r24, r25
    2232:	21 f0       	breq	.+8      	; 0x223c <main+0x13c0>
    2234:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2238:	8b 34       	cpi	r24, 0x4B	; 75
    223a:	98 f4       	brcc	.+38     	; 0x2262 <main+0x13e6>
    223c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2240:	84 60       	ori	r24, 0x04	; 4
    2242:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2246:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    224a:	80 ff       	sbrs	r24, 0
    224c:	0e c0       	rjmp	.+28     	; 0x226a <main+0x13ee>
    224e:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    2252:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2256:	89 2b       	or	r24, r25
    2258:	41 f4       	brne	.+16     	; 0x226a <main+0x13ee>
    225a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    225e:	80 61       	ori	r24, 0x10	; 16
    2260:	5e cd       	rjmp	.-1348   	; 0x1d1e <main+0xea2>
    2262:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2266:	8b 7f       	andi	r24, 0xFB	; 251
    2268:	ec cf       	rjmp	.-40     	; 0x2242 <main+0x13c6>
    226a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    226e:	8f 7e       	andi	r24, 0xEF	; 239
    2270:	56 cd       	rjmp	.-1364   	; 0x1d1e <main+0xea2>
    2272:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    2276:	fe cd       	rjmp	.-1028   	; 0x1e74 <main+0xff8>
    2278:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    227c:	81 7f       	andi	r24, 0xF1	; 241
    227e:	84 60       	ori	r24, 0x04	; 4
    2280:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2284:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2288:	8a 7c       	andi	r24, 0xCA	; 202
    228a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    228e:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    2292:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2296:	60 92 14 01 	sts	0x0114, r6	; 0x800114 <defrost_work_state>
    229a:	43 ce       	rjmp	.-890    	; 0x1f22 <main+0x10a6>
    229c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22a0:	81 60       	ori	r24, 0x01	; 1
    22a2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22a6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22aa:	8b 7e       	andi	r24, 0xEB	; 235
    22ac:	4b ce       	rjmp	.-874    	; 0x1f44 <main+0x10c8>
    22ae:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    22b2:	8f 39       	cpi	r24, 0x9F	; 159
    22b4:	08 f4       	brcc	.+2      	; 0x22b8 <main+0x143c>
    22b6:	a5 ce       	rjmp	.-694    	; 0x2002 <main+0x1186>
    22b8:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    22bc:	88 23       	and	r24, r24
    22be:	09 f4       	brne	.+2      	; 0x22c2 <main+0x1446>
    22c0:	a0 ce       	rjmp	.-704    	; 0x2002 <main+0x1186>
    22c2:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <defrost_retry_cnt>
    22c6:	9d ce       	rjmp	.-710    	; 0x2002 <main+0x1186>
    22c8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22cc:	8e 7f       	andi	r24, 0xFE	; 254
    22ce:	ad ce       	rjmp	.-678    	; 0x202a <main+0x11ae>
    22d0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22d4:	8f 7e       	andi	r24, 0xEF	; 239
    22d6:	c2 ce       	rjmp	.-636    	; 0x205c <main+0x11e0>
    22d8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22dc:	83 ff       	sbrs	r24, 3
    22de:	f1 ce       	rjmp	.-542    	; 0x20c2 <main+0x1246>
    22e0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22e4:	87 7f       	andi	r24, 0xF7	; 247
    22e6:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    22ea:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    22ee:	83 7f       	andi	r24, 0xF3	; 243
    22f0:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    22f4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22f8:	8f 7d       	andi	r24, 0xDF	; 223
    22fa:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22fe:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
    2302:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
    2306:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
    230a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    230e:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <frz_exit_thr>
    2312:	98 17       	cp	r25, r24
    2314:	e0 f0       	brcs	.+56     	; 0x234e <main+0x14d2>
    2316:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    231a:	8a 38       	cpi	r24, 0x8A	; 138
    231c:	c0 f0       	brcs	.+48     	; 0x234e <main+0x14d2>
    231e:	10 92 d1 00 	sts	0x00D1, r1	; 0x8000d1 <precool_time_val>
    2322:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <comp_run_min>
    2326:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    232a:	8f 7c       	andi	r24, 0xCF	; 207
    232c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2330:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2334:	82 fd       	sbrc	r24, 2
    2336:	15 c0       	rjmp	.+42     	; 0x2362 <main+0x14e6>
    2338:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    233c:	81 60       	ori	r24, 0x01	; 1
    233e:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2342:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2346:	8b 7f       	andi	r24, 0xFB	; 251
    2348:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    234c:	ba ce       	rjmp	.-652    	; 0x20c2 <main+0x1246>
    234e:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    2352:	82 50       	subi	r24, 0x02	; 2
    2354:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    2358:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    235c:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    2360:	e2 cf       	rjmp	.-60     	; 0x2326 <main+0x14aa>
    2362:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2366:	8e 7f       	andi	r24, 0xFE	; 254
    2368:	ea cf       	rjmp	.-44     	; 0x233e <main+0x14c2>
    236a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    236e:	8f 7d       	andi	r24, 0xDF	; 223
    2370:	ba ce       	rjmp	.-652    	; 0x20e6 <main+0x126a>
    2372:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2376:	8f 7b       	andi	r24, 0xBF	; 191
    2378:	bf ce       	rjmp	.-642    	; 0x20f8 <main+0x127c>
    237a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    237e:	81 60       	ori	r24, 0x01	; 1
    2380:	0c 94 e7 08 	jmp	0x11ce	; 0x11ce <main+0x352>
    2384:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2388:	84 60       	ori	r24, 0x04	; 4
    238a:	0c 94 f8 08 	jmp	0x11f0	; 0x11f0 <main+0x374>
    238e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2392:	88 60       	ori	r24, 0x08	; 8
    2394:	0c 94 09 09 	jmp	0x1212	; 0x1212 <main+0x396>
    2398:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    239c:	80 61       	ori	r24, 0x10	; 16
    239e:	0c 94 1a 09 	jmp	0x1234	; 0x1234 <main+0x3b8>
    23a2:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    23a6:	83 36       	cpi	r24, 0x63	; 99
    23a8:	10 f0       	brcs	.+4      	; 0x23ae <main+0x1532>
    23aa:	0c 94 33 09 	jmp	0x1266	; 0x1266 <main+0x3ea>
    23ae:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    23b2:	8f 7b       	andi	r24, 0xBF	; 191
    23b4:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    23b8:	50 92 f7 00 	sts	0x00F7, r5	; 0x8000f7 <high_temp_mute>
    23bc:	0c 94 33 09 	jmp	0x1266	; 0x1266 <main+0x3ea>
    23c0:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    23c4:	8b 7f       	andi	r24, 0xFB	; 251
    23c6:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    23ca:	0c 94 64 09 	jmp	0x12c8	; 0x12c8 <main+0x44c>
    23ce:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    23d2:	80 68       	ori	r24, 0x80	; 128
    23d4:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    23d8:	40 92 30 01 	sts	0x0130, r4	; 0x800130 <defrost_retry_cnt>
    23dc:	0c 94 6f 09 	jmp	0x12de	; 0x12de <main+0x462>
    23e0:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    23e4:	89 7f       	andi	r24, 0xF9	; 249
    23e6:	0c 94 a2 09 	jmp	0x1344	; 0x1344 <main+0x4c8>
    23ea:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    23ee:	8e 7f       	andi	r24, 0xFE	; 254
    23f0:	0c 94 b2 09 	jmp	0x1364	; 0x1364 <main+0x4e8>
    23f4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    23f8:	8d 7f       	andi	r24, 0xFD	; 253
    23fa:	0c 94 da 09 	jmp	0x13b4	; 0x13b4 <main+0x538>
    23fe:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2402:	82 60       	ori	r24, 0x02	; 2
    2404:	1b c8       	rjmp	.-4042   	; 0x143c <main+0x5c0>
    2406:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    240a:	82 60       	ori	r24, 0x02	; 2
    240c:	21 c8       	rjmp	.-4030   	; 0x1450 <main+0x5d4>
    240e:	c0 93 1c 01 	sts	0x011C, r28	; 0x80011c <disp_seg>
    2412:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    2416:	c0 93 1e 01 	sts	0x011E, r28	; 0x80011e <disp_seg+0x2>
    241a:	c0 93 1f 01 	sts	0x011F, r28	; 0x80011f <disp_seg+0x3>
    241e:	c0 93 20 01 	sts	0x0120, r28	; 0x800120 <disp_seg+0x4>
    2422:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    2426:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    242a:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    242e:	b0 92 1e 01 	sts	0x011E, r11	; 0x80011e <disp_seg+0x2>
    2432:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2436:	82 30       	cpi	r24, 0x02	; 2
    2438:	49 f1       	breq	.+82     	; 0x248c <main+0x1610>
    243a:	83 30       	cpi	r24, 0x03	; 3
    243c:	59 f1       	breq	.+86     	; 0x2494 <main+0x1618>
    243e:	81 30       	cpi	r24, 0x01	; 1
    2440:	69 f5       	brne	.+90     	; 0x249c <main+0x1620>
    2442:	8f e0       	ldi	r24, 0x0F	; 15
    2444:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2448:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    244c:	81 fd       	sbrc	r24, 1
    244e:	90 92 1f 01 	sts	0x011F, r9	; 0x80011f <disp_seg+0x3>
    2452:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2456:	82 fd       	sbrc	r24, 2
    2458:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    245c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2460:	80 fd       	sbrc	r24, 0
    2462:	70 92 1e 01 	sts	0x011E, r7	; 0x80011e <disp_seg+0x2>
    2466:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    246a:	81 30       	cpi	r24, 0x01	; 1
    246c:	d9 f0       	breq	.+54     	; 0x24a4 <main+0x1628>
    246e:	82 30       	cpi	r24, 0x02	; 2
    2470:	49 f1       	breq	.+82     	; 0x24c4 <main+0x1648>
    2472:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2476:	81 11       	cpse	r24, r1
    2478:	f7 c0       	rjmp	.+494    	; 0x2668 <main+0x17ec>
    247a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    247e:	8f 7e       	andi	r24, 0xEF	; 239
    2480:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2484:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2488:	80 61       	ori	r24, 0x10	; 16
    248a:	14 c0       	rjmp	.+40     	; 0x24b4 <main+0x1638>
    248c:	8f e0       	ldi	r24, 0x0F	; 15
    248e:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2492:	da cf       	rjmp	.-76     	; 0x2448 <main+0x15cc>
    2494:	8f e0       	ldi	r24, 0x0F	; 15
    2496:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    249a:	d6 cf       	rjmp	.-84     	; 0x2448 <main+0x15cc>
    249c:	8f e0       	ldi	r24, 0x0F	; 15
    249e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    24a2:	d2 cf       	rjmp	.-92     	; 0x2448 <main+0x15cc>
    24a4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24a8:	80 61       	ori	r24, 0x10	; 16
    24aa:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    24ae:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    24b2:	8f 7e       	andi	r24, 0xEF	; 239
    24b4:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    24b8:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    24bc:	80 61       	ori	r24, 0x10	; 16
    24be:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    24c2:	12 c0       	rjmp	.+36     	; 0x24e8 <main+0x166c>
    24c4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24c8:	80 61       	ori	r24, 0x10	; 16
    24ca:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    24ce:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    24d2:	80 61       	ori	r24, 0x10	; 16
    24d4:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    24d8:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    24dc:	80 61       	ori	r24, 0x10	; 16
    24de:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    24e2:	8f e0       	ldi	r24, 0x0F	; 15
    24e4:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    24e8:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    24ec:	81 30       	cpi	r24, 0x01	; 1
    24ee:	09 f0       	breq	.+2      	; 0x24f2 <main+0x1676>
    24f0:	cd c0       	rjmp	.+410    	; 0x268c <main+0x1810>
    24f2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    24f6:	83 ff       	sbrs	r24, 3
    24f8:	05 c0       	rjmp	.+10     	; 0x2504 <main+0x1688>
    24fa:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24fe:	80 6e       	ori	r24, 0xE0	; 224
    2500:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2504:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2508:	82 ff       	sbrs	r24, 2
    250a:	05 c0       	rjmp	.+10     	; 0x2516 <main+0x169a>
    250c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2510:	80 6e       	ori	r24, 0xE0	; 224
    2512:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2516:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    251a:	80 ff       	sbrs	r24, 0
    251c:	05 c0       	rjmp	.+10     	; 0x2528 <main+0x16ac>
    251e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2522:	80 6e       	ori	r24, 0xE0	; 224
    2524:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2528:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    252c:	84 ff       	sbrs	r24, 4
    252e:	05 c0       	rjmp	.+10     	; 0x253a <main+0x16be>
    2530:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2534:	80 6e       	ori	r24, 0xE0	; 224
    2536:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    253a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    253e:	87 ff       	sbrs	r24, 7
    2540:	05 c0       	rjmp	.+10     	; 0x254c <main+0x16d0>
    2542:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2546:	80 6e       	ori	r24, 0xE0	; 224
    2548:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    254c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2550:	86 fd       	sbrc	r24, 6
    2552:	04 c0       	rjmp	.+8      	; 0x255c <main+0x16e0>
    2554:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2558:	86 ff       	sbrs	r24, 6
    255a:	be c0       	rjmp	.+380    	; 0x26d8 <main+0x185c>
    255c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2560:	8d 7f       	andi	r24, 0xFD	; 253
    2562:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2566:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    256a:	88 23       	and	r24, r24
    256c:	21 f0       	breq	.+8      	; 0x2576 <main+0x16fa>
    256e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2572:	82 ff       	sbrs	r24, 2
    2574:	05 c0       	rjmp	.+10     	; 0x2580 <main+0x1704>
    2576:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    257a:	81 72       	andi	r24, 0x21	; 33
    257c:	09 f4       	brne	.+2      	; 0x2580 <main+0x1704>
    257e:	b0 c0       	rjmp	.+352    	; 0x26e0 <main+0x1864>
    2580:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2584:	82 60       	ori	r24, 0x02	; 2
    2586:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    258a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    258e:	85 ff       	sbrs	r24, 5
    2590:	ab c0       	rjmp	.+342    	; 0x26e8 <main+0x186c>
    2592:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2596:	8b 7f       	andi	r24, 0xFB	; 251
    2598:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    259c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    25a0:	88 60       	ori	r24, 0x08	; 8
    25a2:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    25a6:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    25aa:	88 60       	ori	r24, 0x08	; 8
    25ac:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    25b0:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    25b4:	88 60       	ori	r24, 0x08	; 8
    25b6:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    25ba:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    25be:	88 60       	ori	r24, 0x08	; 8
    25c0:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    25c4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    25c8:	80 ff       	sbrs	r24, 0
    25ca:	92 c0       	rjmp	.+292    	; 0x26f0 <main+0x1874>
    25cc:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    25d0:	8b 7f       	andi	r24, 0xFB	; 251
    25d2:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    25d6:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    25da:	88 60       	ori	r24, 0x08	; 8
    25dc:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    25e0:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    25e4:	88 60       	ori	r24, 0x08	; 8
    25e6:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    25ea:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    25ee:	88 60       	ori	r24, 0x08	; 8
    25f0:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    25f4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    25f8:	88 60       	ori	r24, 0x08	; 8
    25fa:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    25fe:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2602:	81 72       	andi	r24, 0x21	; 33
    2604:	81 32       	cpi	r24, 0x21	; 33
    2606:	09 f0       	breq	.+2      	; 0x260a <main+0x178e>
    2608:	77 c0       	rjmp	.+238    	; 0x26f8 <main+0x187c>
    260a:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    260e:	82 30       	cpi	r24, 0x02	; 2
    2610:	09 f0       	breq	.+2      	; 0x2614 <main+0x1798>
    2612:	72 c0       	rjmp	.+228    	; 0x26f8 <main+0x187c>
    2614:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2618:	83 7f       	andi	r24, 0xF3	; 243
    261a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    261e:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2622:	88 60       	ori	r24, 0x08	; 8
    2624:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2628:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    262c:	88 60       	ori	r24, 0x08	; 8
    262e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2632:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2636:	83 7f       	andi	r24, 0xF3	; 243
    2638:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    263c:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2640:	87 7f       	andi	r24, 0xF7	; 247
    2642:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2646:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    264a:	87 7f       	andi	r24, 0xF7	; 247
    264c:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2650:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2654:	88 60       	ori	r24, 0x08	; 8
    2656:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    265a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    265e:	88 60       	ori	r24, 0x08	; 8
    2660:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2664:	0c 94 2a 0a 	jmp	0x1454	; 0x1454 <main+0x5d8>
    2668:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    266c:	80 61       	ori	r24, 0x10	; 16
    266e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2672:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2676:	80 61       	ori	r24, 0x10	; 16
    2678:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    267c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2680:	8f 7e       	andi	r24, 0xEF	; 239
    2682:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2686:	90 92 1d 01 	sts	0x011D, r9	; 0x80011d <disp_seg+0x1>
    268a:	2e cf       	rjmp	.-420    	; 0x24e8 <main+0x166c>
    268c:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    2690:	81 11       	cpse	r24, r1
    2692:	69 cf       	rjmp	.-302    	; 0x2566 <main+0x16ea>
    2694:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2698:	8f 71       	andi	r24, 0x1F	; 31
    269a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    269e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    26a2:	8f 71       	andi	r24, 0x1F	; 31
    26a4:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    26a8:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    26ac:	8f 71       	andi	r24, 0x1F	; 31
    26ae:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    26b2:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    26b6:	8f 71       	andi	r24, 0x1F	; 31
    26b8:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    26bc:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    26c0:	8f 71       	andi	r24, 0x1F	; 31
    26c2:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    26c6:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    26ca:	8f 71       	andi	r24, 0x1F	; 31
    26cc:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    26d0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26d4:	81 11       	cpse	r24, r1
    26d6:	42 cf       	rjmp	.-380    	; 0x255c <main+0x16e0>
    26d8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    26dc:	82 60       	ori	r24, 0x02	; 2
    26de:	41 cf       	rjmp	.-382    	; 0x2562 <main+0x16e6>
    26e0:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    26e4:	8d 7f       	andi	r24, 0xFD	; 253
    26e6:	4f cf       	rjmp	.-354    	; 0x2586 <main+0x170a>
    26e8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    26ec:	8c 60       	ori	r24, 0x0C	; 12
    26ee:	59 cf       	rjmp	.-334    	; 0x25a2 <main+0x1726>
    26f0:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    26f4:	84 60       	ori	r24, 0x04	; 4
    26f6:	6d cf       	rjmp	.-294    	; 0x25d2 <main+0x1756>
    26f8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    26fc:	85 ff       	sbrs	r24, 5
    26fe:	26 c0       	rjmp	.+76     	; 0x274c <main+0x18d0>
    2700:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2704:	82 30       	cpi	r24, 0x02	; 2
    2706:	11 f5       	brne	.+68     	; 0x274c <main+0x18d0>
    2708:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    270c:	83 7f       	andi	r24, 0xF3	; 243
    270e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2712:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2716:	88 60       	ori	r24, 0x08	; 8
    2718:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    271c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2720:	88 60       	ori	r24, 0x08	; 8
    2722:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2726:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    272a:	87 7f       	andi	r24, 0xF7	; 247
    272c:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2730:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2734:	84 60       	ori	r24, 0x04	; 4
    2736:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    273a:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    273e:	88 60       	ori	r24, 0x08	; 8
    2740:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2744:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2748:	88 60       	ori	r24, 0x08	; 8
    274a:	80 cf       	rjmp	.-256    	; 0x264c <main+0x17d0>
    274c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2750:	80 ff       	sbrs	r24, 0
    2752:	1c c0       	rjmp	.+56     	; 0x278c <main+0x1910>
    2754:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2758:	82 30       	cpi	r24, 0x02	; 2
    275a:	c1 f4       	brne	.+48     	; 0x278c <main+0x1910>
    275c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2760:	8c 60       	ori	r24, 0x0C	; 12
    2762:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2766:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    276a:	88 60       	ori	r24, 0x08	; 8
    276c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2770:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2774:	88 60       	ori	r24, 0x08	; 8
    2776:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    277a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    277e:	8b 7f       	andi	r24, 0xFB	; 251
    2780:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2784:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2788:	88 60       	ori	r24, 0x08	; 8
    278a:	56 cf       	rjmp	.-340    	; 0x2638 <main+0x17bc>
    278c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2790:	81 72       	andi	r24, 0x21	; 33
    2792:	81 32       	cpi	r24, 0x21	; 33
    2794:	59 f5       	brne	.+86     	; 0x27ec <main+0x1970>
    2796:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    279a:	81 30       	cpi	r24, 0x01	; 1
    279c:	39 f5       	brne	.+78     	; 0x27ec <main+0x1970>
    279e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    27a2:	83 7f       	andi	r24, 0xF3	; 243
    27a4:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    27a8:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    27ac:	87 7f       	andi	r24, 0xF7	; 247
    27ae:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    27b2:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    27b6:	87 7f       	andi	r24, 0xF7	; 247
    27b8:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    27bc:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    27c0:	83 7f       	andi	r24, 0xF3	; 243
    27c2:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    27c6:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    27ca:	87 7f       	andi	r24, 0xF7	; 247
    27cc:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    27d0:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    27d4:	87 7f       	andi	r24, 0xF7	; 247
    27d6:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    27da:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    27de:	87 7f       	andi	r24, 0xF7	; 247
    27e0:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    27e4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    27e8:	87 7f       	andi	r24, 0xF7	; 247
    27ea:	3a cf       	rjmp	.-396    	; 0x2660 <main+0x17e4>
    27ec:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    27f0:	85 ff       	sbrs	r24, 5
    27f2:	12 c0       	rjmp	.+36     	; 0x2818 <main+0x199c>
    27f4:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    27f8:	81 30       	cpi	r24, 0x01	; 1
    27fa:	71 f4       	brne	.+28     	; 0x2818 <main+0x199c>
    27fc:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2800:	83 7f       	andi	r24, 0xF3	; 243
    2802:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2806:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    280a:	87 7f       	andi	r24, 0xF7	; 247
    280c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2810:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2814:	87 7f       	andi	r24, 0xF7	; 247
    2816:	85 cf       	rjmp	.-246    	; 0x2722 <main+0x18a6>
    2818:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    281c:	80 fd       	sbrc	r24, 0
    281e:	02 c0       	rjmp	.+4      	; 0x2824 <main+0x19a8>
    2820:	0c 94 2a 0a 	jmp	0x1454	; 0x1454 <main+0x5d8>
    2824:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2828:	81 30       	cpi	r24, 0x01	; 1
    282a:	11 f0       	breq	.+4      	; 0x2830 <main+0x19b4>
    282c:	0c 94 2a 0a 	jmp	0x1454	; 0x1454 <main+0x5d8>
    2830:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2834:	8c 60       	ori	r24, 0x0C	; 12
    2836:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    283a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    283e:	88 60       	ori	r24, 0x08	; 8
    2840:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2844:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2848:	88 60       	ori	r24, 0x08	; 8
    284a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    284e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2852:	8b 7f       	andi	r24, 0xFB	; 251
    2854:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2858:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    285c:	88 60       	ori	r24, 0x08	; 8
    285e:	b1 cf       	rjmp	.-158    	; 0x27c2 <main+0x1946>
    2860:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2864:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2868:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    286c:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    2870:	8b 3f       	cpi	r24, 0xFB	; 251
    2872:	91 05       	cpc	r25, r1
    2874:	a1 05       	cpc	r26, r1
    2876:	b1 05       	cpc	r27, r1
    2878:	98 f1       	brcs	.+102    	; 0x28e0 <main+0x1a64>
    287a:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    287e:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2882:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2886:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    288a:	89 2b       	or	r24, r25
    288c:	8a 2b       	or	r24, r26
    288e:	8b 2b       	or	r24, r27
    2890:	39 f5       	brne	.+78     	; 0x28e0 <main+0x1a64>
    2892:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2896:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    289a:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    289e:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    28a2:	89 2b       	or	r24, r25
    28a4:	8a 2b       	or	r24, r26
    28a6:	8b 2b       	or	r24, r27
    28a8:	d9 f4       	brne	.+54     	; 0x28e0 <main+0x1a64>
    28aa:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    28ae:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    28b2:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    28b6:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    28ba:	89 2b       	or	r24, r25
    28bc:	8a 2b       	or	r24, r26
    28be:	8b 2b       	or	r24, r27
    28c0:	79 f4       	brne	.+30     	; 0x28e0 <main+0x1a64>
    28c2:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    28c6:	85 ff       	sbrs	r24, 5
    28c8:	02 c0       	rjmp	.+4      	; 0x28ce <main+0x1a52>
    28ca:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    28ce:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    28d2:	80 ff       	sbrs	r24, 0
    28d4:	02 c0       	rjmp	.+4      	; 0x28da <main+0x1a5e>
    28d6:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    28da:	83 e0       	ldi	r24, 0x03	; 3
    28dc:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ea>
    28e0:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    28e4:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    28e8:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    28ec:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    28f0:	8b 3f       	cpi	r24, 0xFB	; 251
    28f2:	91 05       	cpc	r25, r1
    28f4:	a1 05       	cpc	r26, r1
    28f6:	b1 05       	cpc	r27, r1
    28f8:	10 f4       	brcc	.+4      	; 0x28fe <main+0x1a82>
    28fa:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    28fe:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2902:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2906:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    290a:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    290e:	8b 3f       	cpi	r24, 0xFB	; 251
    2910:	91 05       	cpc	r25, r1
    2912:	a1 05       	cpc	r26, r1
    2914:	b1 05       	cpc	r27, r1
    2916:	10 f4       	brcc	.+4      	; 0x291c <main+0x1aa0>
    2918:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    291c:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    2920:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2924:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2928:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    292c:	89 2b       	or	r24, r25
    292e:	8a 2b       	or	r24, r26
    2930:	8b 2b       	or	r24, r27
    2932:	11 f0       	breq	.+4      	; 0x2938 <main+0x1abc>
    2934:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    2938:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    293c:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2940:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2944:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2948:	89 2b       	or	r24, r25
    294a:	8a 2b       	or	r24, r26
    294c:	8b 2b       	or	r24, r27
    294e:	11 f0       	breq	.+4      	; 0x2954 <main+0x1ad8>
    2950:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    2954:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2958:	80 ff       	sbrs	r24, 0
    295a:	02 c0       	rjmp	.+4      	; 0x2960 <main+0x1ae4>
    295c:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    2960:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2964:	82 ff       	sbrs	r24, 2
    2966:	02 c0       	rjmp	.+4      	; 0x296c <main+0x1af0>
    2968:	0c 94 b5 0a 	jmp	0x156a	; 0x156a <main+0x6ee>
    296c:	81 e0       	ldi	r24, 0x01	; 1
    296e:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ea>
    2972:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2976:	2f 3f       	cpi	r18, 0xFF	; 255
    2978:	81 f0       	breq	.+32     	; 0x299a <main+0x1b1e>
    297a:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    297e:	fc 01       	movw	r30, r24
    2980:	ef 5f       	subi	r30, 0xFF	; 255
    2982:	fe 4f       	sbci	r31, 0xFE	; 254
    2984:	40 81       	ld	r20, Z
    2986:	30 e0       	ldi	r19, 0x00	; 0
    2988:	2f 5f       	subi	r18, 0xFF	; 255
    298a:	3f 4f       	sbci	r19, 0xFF	; 255
    298c:	42 17       	cp	r20, r18
    298e:	13 06       	cpc	r1, r19
    2990:	21 f0       	breq	.+8      	; 0x299a <main+0x1b1e>
    2992:	18 f0       	brcs	.+6      	; 0x299a <main+0x1b1e>
    2994:	20 81       	ld	r18, Z
    2996:	21 50       	subi	r18, 0x01	; 1
    2998:	20 83       	st	Z, r18
    299a:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    299e:	22 23       	and	r18, r18
    29a0:	11 f4       	brne	.+4      	; 0x29a6 <main+0x1b2a>
    29a2:	0c 94 5b 0b 	jmp	0x16b6	; 0x16b6 <main+0x83a>
    29a6:	fc 01       	movw	r30, r24
    29a8:	ef 5f       	subi	r30, 0xFF	; 255
    29aa:	fe 4f       	sbci	r31, 0xFE	; 254
    29ac:	40 81       	ld	r20, Z
    29ae:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    29b2:	21 50       	subi	r18, 0x01	; 1
    29b4:	33 0b       	sbc	r19, r19
    29b6:	42 17       	cp	r20, r18
    29b8:	13 06       	cpc	r1, r19
    29ba:	10 f0       	brcs	.+4      	; 0x29c0 <main+0x1b44>
    29bc:	0c 94 5b 0b 	jmp	0x16b6	; 0x16b6 <main+0x83a>
    29c0:	20 81       	ld	r18, Z
    29c2:	2f 5f       	subi	r18, 0xFF	; 255
    29c4:	0c 94 5a 0b 	jmp	0x16b4	; 0x16b4 <main+0x838>
    29c8:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    29cc:	8f 7d       	andi	r24, 0xDF	; 223
    29ce:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    29d2:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
    29d6:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    29da:	8f 71       	andi	r24, 0x1F	; 31
    29dc:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    29e0:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    29e4:	8c 77       	andi	r24, 0x7C	; 124
    29e6:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    29ea:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    29ee:	8f 7b       	andi	r24, 0xBF	; 191
    29f0:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    29f4:	0c 94 92 0b 	jmp	0x1724	; 0x1724 <main+0x8a8>
    29f8:	87 30       	cpi	r24, 0x07	; 7
    29fa:	09 f4       	brne	.+2      	; 0x29fe <main+0x1b82>
    29fc:	52 c0       	rjmp	.+164    	; 0x2aa2 <main+0x1c26>
    29fe:	89 30       	cpi	r24, 0x09	; 9
    2a00:	09 f4       	brne	.+2      	; 0x2a04 <main+0x1b88>
    2a02:	63 c0       	rjmp	.+198    	; 0x2aca <main+0x1c4e>
    2a04:	85 30       	cpi	r24, 0x05	; 5
    2a06:	11 f0       	breq	.+4      	; 0x2a0c <main+0x1b90>
    2a08:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a0c:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a10:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2a14:	86 ff       	sbrs	r24, 6
    2a16:	02 c0       	rjmp	.+4      	; 0x2a1c <main+0x1ba0>
    2a18:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a1c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2a20:	80 66       	ori	r24, 0x60	; 96
    2a22:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2a26:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a2a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a2e:	87 ff       	sbrs	r24, 7
    2a30:	02 c0       	rjmp	.+4      	; 0x2a36 <main+0x1bba>
    2a32:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a36:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a3a:	84 68       	ori	r24, 0x84	; 132
    2a3c:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    2a40:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a44:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a48:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2a4c:	86 ff       	sbrs	r24, 6
    2a4e:	0a c0       	rjmp	.+20     	; 0x2a64 <main+0x1be8>
    2a50:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2a54:	80 64       	ori	r24, 0x40	; 64
    2a56:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    2a5a:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2a5e:	8f 7b       	andi	r24, 0xBF	; 191
    2a60:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    2a64:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a68:	85 ff       	sbrs	r24, 5
    2a6a:	02 c0       	rjmp	.+4      	; 0x2a70 <main+0x1bf4>
    2a6c:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2a70:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a74:	81 62       	ori	r24, 0x21	; 33
    2a76:	e2 cf       	rjmp	.-60     	; 0x2a3c <main+0x1bc0>
    2a78:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a7c:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <cfg_val_19>
    2a80:	81 e0       	ldi	r24, 0x01	; 1
    2a82:	91 11       	cpse	r25, r1
    2a84:	80 e0       	ldi	r24, 0x00	; 0
    2a86:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    2a8a:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2a8e:	80 62       	ori	r24, 0x20	; 32
    2a90:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    2a94:	60 91 2f 01 	lds	r22, 0x012F	; 0x80012f <cfg_val_19>
    2a98:	89 e1       	ldi	r24, 0x19	; 25
    2a9a:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    2a9e:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2aa2:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2aa6:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2aaa:	80 ff       	sbrs	r24, 0
    2aac:	02 c0       	rjmp	.+4      	; 0x2ab2 <main+0x1c36>
    2aae:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2ab2:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2ab6:	88 60       	ori	r24, 0x08	; 8
    2ab8:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    2abc:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2ac0:	81 60       	ori	r24, 0x01	; 1
    2ac2:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    2ac6:	0c 94 cf 0b 	jmp	0x179e	; 0x179e <main+0x922>
    2aca:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2ace:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2ad2:	61 e0       	ldi	r22, 0x01	; 1
    2ad4:	98 2f       	mov	r25, r24
    2ad6:	92 70       	andi	r25, 0x02	; 2
    2ad8:	81 fd       	sbrc	r24, 1
    2ada:	60 e0       	ldi	r22, 0x00	; 0
    2adc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2ae0:	8d 7f       	andi	r24, 0xFD	; 253
    2ae2:	91 11       	cpse	r25, r1
    2ae4:	07 c0       	rjmp	.+14     	; 0x2af4 <main+0x1c78>
    2ae6:	92 e0       	ldi	r25, 0x02	; 2
    2ae8:	89 2b       	or	r24, r25
    2aea:	81 60       	ori	r24, 0x01	; 1
    2aec:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    2af0:	8b e4       	ldi	r24, 0x4B	; 75
    2af2:	d3 cf       	rjmp	.-90     	; 0x2a9a <main+0x1c1e>
    2af4:	90 e0       	ldi	r25, 0x00	; 0
    2af6:	f8 cf       	rjmp	.-16     	; 0x2ae8 <main+0x1c6c>
    2af8:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2afc:	8d 7f       	andi	r24, 0xFD	; 253
    2afe:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    2b02:	0c 94 f9 0b 	jmp	0x17f2	; 0x17f2 <main+0x976>
    2b06:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
    2b0a:	0c 94 26 0c 	jmp	0x184c	; 0x184c <main+0x9d0>
    2b0e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2b12:	84 ff       	sbrs	r24, 4
    2b14:	02 c0       	rjmp	.+4      	; 0x2b1a <main+0x1c9e>
    2b16:	0c 94 2f 0c 	jmp	0x185e	; 0x185e <main+0x9e2>
    2b1a:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b1e:	81 30       	cpi	r24, 0x01	; 1
    2b20:	11 f4       	brne	.+4      	; 0x2b26 <main+0x1caa>
    2b22:	0c 94 2f 0c 	jmp	0x185e	; 0x185e <main+0x9e2>
    2b26:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b2a:	8f 5f       	subi	r24, 0xFF	; 255
    2b2c:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2b30:	0c 94 2f 0c 	jmp	0x185e	; 0x185e <main+0x9e2>
    2b34:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <frz_temp_set>
    2b38:	0c 94 55 0c 	jmp	0x18aa	; 0x18aa <main+0xa2e>
    2b3c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2b40:	84 ff       	sbrs	r24, 4
    2b42:	02 c0       	rjmp	.+4      	; 0x2b48 <main+0x1ccc>
    2b44:	0c 94 5e 0c 	jmp	0x18bc	; 0x18bc <main+0xa40>
    2b48:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b4c:	81 30       	cpi	r24, 0x01	; 1
    2b4e:	11 f4       	brne	.+4      	; 0x2b54 <main+0x1cd8>
    2b50:	0c 94 5e 0c 	jmp	0x18bc	; 0x18bc <main+0xa40>
    2b54:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b58:	8f 5f       	subi	r24, 0xFF	; 255
    2b5a:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2b5e:	0c 94 5e 0c 	jmp	0x18bc	; 0x18bc <main+0xa40>
    2b62:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
    2b66:	0c 94 93 0c 	jmp	0x1926	; 0x1926 <main+0xaaa>
    2b6a:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    2b6e:	83 30       	cpi	r24, 0x03	; 3
    2b70:	09 f4       	brne	.+2      	; 0x2b74 <main+0x1cf8>
    2b72:	44 c0       	rjmp	.+136    	; 0x2bfc <main+0x1d80>
    2b74:	40 f4       	brcc	.+16     	; 0x2b86 <main+0x1d0a>
    2b76:	81 30       	cpi	r24, 0x01	; 1
    2b78:	29 f1       	breq	.+74     	; 0x2bc4 <main+0x1d48>
    2b7a:	82 30       	cpi	r24, 0x02	; 2
    2b7c:	e9 f1       	breq	.+122    	; 0x2bf8 <main+0x1d7c>
    2b7e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2b82:	8e 7f       	andi	r24, 0xFE	; 254
    2b84:	34 c0       	rjmp	.+104    	; 0x2bee <main+0x1d72>
    2b86:	84 30       	cpi	r24, 0x04	; 4
    2b88:	09 f4       	brne	.+2      	; 0x2b8c <main+0x1d10>
    2b8a:	48 c0       	rjmp	.+144    	; 0x2c1c <main+0x1da0>
    2b8c:	85 30       	cpi	r24, 0x05	; 5
    2b8e:	b9 f7       	brne	.-18     	; 0x2b7e <main+0x1d02>
    2b90:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2b94:	8a 32       	cpi	r24, 0x2A	; 42
    2b96:	68 f4       	brcc	.+26     	; 0x2bb2 <main+0x1d36>
    2b98:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2b9c:	88 30       	cpi	r24, 0x08	; 8
    2b9e:	08 f0       	brcs	.+2      	; 0x2ba2 <main+0x1d26>
    2ba0:	49 c0       	rjmp	.+146    	; 0x2c34 <main+0x1db8>
    2ba2:	e0 91 a3 00 	lds	r30, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2ba6:	f0 e0       	ldi	r31, 0x00	; 0
    2ba8:	ea 57       	subi	r30, 0x7A	; 122
    2baa:	ff 4f       	sbci	r31, 0xFF	; 255
    2bac:	80 81       	ld	r24, Z
    2bae:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2bb2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2bb6:	80 fd       	sbrc	r24, 0
    2bb8:	3f c0       	rjmp	.+126    	; 0x2c38 <main+0x1dbc>
    2bba:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2bbe:	8b 78       	andi	r24, 0x8B	; 139
    2bc0:	0c 94 db 0c 	jmp	0x19b6	; 0x19b6 <main+0xb3a>
    2bc4:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2bc8:	86 30       	cpi	r24, 0x06	; 6
    2bca:	10 f0       	brcs	.+4      	; 0x2bd0 <main+0x1d54>
    2bcc:	0c 94 d8 0c 	jmp	0x19b0	; 0x19b0 <main+0xb34>
    2bd0:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    2bd4:	80 31       	cpi	r24, 0x10	; 16
    2bd6:	70 f4       	brcc	.+28     	; 0x2bf4 <main+0x1d78>
    2bd8:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    2bdc:	f0 e0       	ldi	r31, 0x00	; 0
    2bde:	e2 57       	subi	r30, 0x72	; 114
    2be0:	ff 4f       	sbci	r31, 0xFF	; 255
    2be2:	80 81       	ld	r24, Z
    2be4:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2be8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2bec:	80 64       	ori	r24, 0x40	; 64
    2bee:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2bf2:	df cf       	rjmp	.-66     	; 0x2bb2 <main+0x1d36>
    2bf4:	80 e0       	ldi	r24, 0x00	; 0
    2bf6:	f6 cf       	rjmp	.-20     	; 0x2be4 <main+0x1d68>
    2bf8:	8a ea       	ldi	r24, 0xAA	; 170
    2bfa:	f4 cf       	rjmp	.-24     	; 0x2be4 <main+0x1d68>
    2bfc:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_buf>
    2c00:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2c04:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2c08:	80 95       	com	r24
    2c0a:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2c0e:	81 e0       	ldi	r24, 0x01	; 1
    2c10:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    2c14:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c18:	80 65       	ori	r24, 0x50	; 80
    2c1a:	e9 cf       	rjmp	.-46     	; 0x2bee <main+0x1d72>
    2c1c:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    2c20:	8f 77       	andi	r24, 0x7F	; 127
    2c22:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <proto_tick_snap>
    2c26:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2c2a:	88 23       	and	r24, r24
    2c2c:	b9 f3       	breq	.-18     	; 0x2c1c <main+0x1da0>
    2c2e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2c32:	d8 cf       	rjmp	.-80     	; 0x2be4 <main+0x1d68>
    2c34:	80 e0       	ldi	r24, 0x00	; 0
    2c36:	bb cf       	rjmp	.-138    	; 0x2bae <main+0x1d32>
    2c38:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c3c:	80 73       	andi	r24, 0x30	; 48
    2c3e:	51 f4       	brne	.+20     	; 0x2c54 <main+0x1dd8>
    2c40:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c44:	84 60       	ori	r24, 0x04	; 4
    2c46:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2c4a:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2c4e:	80 95       	com	r24
    2c50:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2c54:	55 9a       	sbi	0x0a, 5	; 10
    2c56:	0c 94 dd 0c 	jmp	0x19ba	; 0x19ba <main+0xb3e>
    2c5a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c5e:	81 60       	ori	r24, 0x01	; 1
    2c60:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2c64:	b0 92 2c 01 	sts	0x012C, r11	; 0x80012c <test_timer>
    2c68:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    2c6c:	81 e0       	ldi	r24, 0x01	; 1
    2c6e:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2c72:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c76:	80 fd       	sbrc	r24, 0
    2c78:	02 c0       	rjmp	.+4      	; 0x2c7e <main+0x1e02>
    2c7a:	0c 94 22 08 	jmp	0x1044	; 0x1044 <main+0x1c8>
    2c7e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c82:	8f 7b       	andi	r24, 0xBF	; 191
    2c84:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2c88:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2c8c:	82 30       	cpi	r24, 0x02	; 2
    2c8e:	09 f4       	brne	.+2      	; 0x2c92 <main+0x1e16>
    2c90:	3f c0       	rjmp	.+126    	; 0x2d10 <main+0x1e94>
    2c92:	30 f5       	brcc	.+76     	; 0x2ce0 <main+0x1e64>
    2c94:	81 30       	cpi	r24, 0x01	; 1
    2c96:	11 f0       	breq	.+4      	; 0x2c9c <main+0x1e20>
    2c98:	0c 94 18 08 	jmp	0x1030	; 0x1030 <main+0x1b4>
    2c9c:	30 e0       	ldi	r19, 0x00	; 0
    2c9e:	20 e0       	ldi	r18, 0x00	; 0
    2ca0:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    2ca4:	86 95       	lsr	r24
    2ca6:	81 70       	andi	r24, 0x01	; 1
    2ca8:	81 95       	neg	r24
    2caa:	f9 01       	movw	r30, r18
    2cac:	e4 5e       	subi	r30, 0xE4	; 228
    2cae:	fe 4f       	sbci	r31, 0xFE	; 254
    2cb0:	80 83       	st	Z, r24
    2cb2:	2f 5f       	subi	r18, 0xFF	; 255
    2cb4:	3f 4f       	sbci	r19, 0xFF	; 255
    2cb6:	28 30       	cpi	r18, 0x08	; 8
    2cb8:	31 05       	cpc	r19, r1
    2cba:	91 f7       	brne	.-28     	; 0x2ca0 <main+0x1e24>
    2cbc:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2cc0:	84 ff       	sbrs	r24, 4
    2cc2:	02 c0       	rjmp	.+4      	; 0x2cc8 <main+0x1e4c>
    2cc4:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b0>
    2cc8:	40 e0       	ldi	r20, 0x00	; 0
    2cca:	60 e0       	ldi	r22, 0x00	; 0
    2ccc:	8f ef       	ldi	r24, 0xFF	; 255
    2cce:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    2cd2:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2cd6:	80 61       	ori	r24, 0x10	; 16
    2cd8:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <test_init_flags>
    2cdc:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b0>
    2ce0:	83 30       	cpi	r24, 0x03	; 3
    2ce2:	89 f1       	breq	.+98     	; 0x2d46 <main+0x1eca>
    2ce4:	84 30       	cpi	r24, 0x04	; 4
    2ce6:	11 f0       	breq	.+4      	; 0x2cec <main+0x1e70>
    2ce8:	0c 94 18 08 	jmp	0x1030	; 0x1030 <main+0x1b4>
    2cec:	8f ef       	ldi	r24, 0xFF	; 255
    2cee:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2cf2:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2cf6:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2cfa:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2cfe:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2d02:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2d06:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2d0a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2d0e:	17 c0       	rjmp	.+46     	; 0x2d3e <main+0x1ec2>
    2d10:	8f ef       	ldi	r24, 0xFF	; 255
    2d12:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2d16:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d1a:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2d1e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2d22:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2d26:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2d2a:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2d2e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2d32:	87 ef       	ldi	r24, 0xF7	; 247
    2d34:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2d38:	8b ef       	ldi	r24, 0xFB	; 251
    2d3a:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d3e:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2d42:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b0>
    2d46:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2d4a:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
    2d4e:	85 30       	cpi	r24, 0x05	; 5
    2d50:	09 f4       	brne	.+2      	; 0x2d54 <main+0x1ed8>
    2d52:	4b c0       	rjmp	.+150    	; 0x2dea <main+0x1f6e>
    2d54:	08 f0       	brcs	.+2      	; 0x2d58 <main+0x1edc>
    2d56:	41 c0       	rjmp	.+130    	; 0x2dda <main+0x1f5e>
    2d58:	83 30       	cpi	r24, 0x03	; 3
    2d5a:	09 f4       	brne	.+2      	; 0x2d5e <main+0x1ee2>
    2d5c:	4b c0       	rjmp	.+150    	; 0x2df4 <main+0x1f78>
    2d5e:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <adc_temp_val>
    2d62:	8e 31       	cpi	r24, 0x1E	; 30
    2d64:	08 f0       	brcs	.+2      	; 0x2d68 <main+0x1eec>
    2d66:	58 c0       	rjmp	.+176    	; 0x2e18 <main+0x1f9c>
    2d68:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <disp_seg+0x2>
    2d6c:	98 60       	ori	r25, 0x08	; 8
    2d6e:	90 93 1e 01 	sts	0x011E, r25	; 0x80011e <disp_seg+0x2>
    2d72:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2d76:	9c 60       	ori	r25, 0x0C	; 12
    2d78:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2d7c:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2d80:	98 60       	ori	r25, 0x08	; 8
    2d82:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2d86:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2d8a:	98 60       	ori	r25, 0x08	; 8
    2d8c:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2d90:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2d94:	80 ff       	sbrs	r24, 0
    2d96:	34 c0       	rjmp	.+104    	; 0x2e00 <main+0x1f84>
    2d98:	98 60       	ori	r25, 0x08	; 8
    2d9a:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2d9e:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2da2:	81 ff       	sbrs	r24, 1
    2da4:	2f c0       	rjmp	.+94     	; 0x2e04 <main+0x1f88>
    2da6:	98 60       	ori	r25, 0x08	; 8
    2da8:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2dac:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2db0:	82 ff       	sbrs	r24, 2
    2db2:	2a c0       	rjmp	.+84     	; 0x2e08 <main+0x1f8c>
    2db4:	94 60       	ori	r25, 0x04	; 4
    2db6:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2dba:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2dbe:	83 ff       	sbrs	r24, 3
    2dc0:	25 c0       	rjmp	.+74     	; 0x2e0c <main+0x1f90>
    2dc2:	98 60       	ori	r25, 0x08	; 8
    2dc4:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2dc8:	84 ff       	sbrs	r24, 4
    2dca:	22 c0       	rjmp	.+68     	; 0x2e10 <main+0x1f94>
    2dcc:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2dd0:	88 60       	ori	r24, 0x08	; 8
    2dd2:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2dd6:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b0>
    2dda:	87 30       	cpi	r24, 0x07	; 7
    2ddc:	71 f0       	breq	.+28     	; 0x2dfa <main+0x1f7e>
    2dde:	89 30       	cpi	r24, 0x09	; 9
    2de0:	09 f0       	breq	.+2      	; 0x2de4 <main+0x1f68>
    2de2:	bd cf       	rjmp	.-134    	; 0x2d5e <main+0x1ee2>
    2de4:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <test_sensor+0x2>
    2de8:	02 c0       	rjmp	.+4      	; 0x2dee <main+0x1f72>
    2dea:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <test_sensor+0x1>
    2dee:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <adc_temp_val>
    2df2:	b5 cf       	rjmp	.-150    	; 0x2d5e <main+0x1ee2>
    2df4:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <test_sensor>
    2df8:	fa cf       	rjmp	.-12     	; 0x2dee <main+0x1f72>
    2dfa:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <test_sensor+0x3>
    2dfe:	f7 cf       	rjmp	.-18     	; 0x2dee <main+0x1f72>
    2e00:	97 7f       	andi	r25, 0xF7	; 247
    2e02:	cb cf       	rjmp	.-106    	; 0x2d9a <main+0x1f1e>
    2e04:	97 7f       	andi	r25, 0xF7	; 247
    2e06:	d0 cf       	rjmp	.-96     	; 0x2da8 <main+0x1f2c>
    2e08:	9b 7f       	andi	r25, 0xFB	; 251
    2e0a:	d5 cf       	rjmp	.-86     	; 0x2db6 <main+0x1f3a>
    2e0c:	97 7f       	andi	r25, 0xF7	; 247
    2e0e:	da cf       	rjmp	.-76     	; 0x2dc4 <main+0x1f48>
    2e10:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2e14:	87 7f       	andi	r24, 0xF7	; 247
    2e16:	dd cf       	rjmp	.-70     	; 0x2dd2 <main+0x1f56>
    2e18:	8e 51       	subi	r24, 0x1E	; 30
    2e1a:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <disp_seg+0x6>
    2e1e:	98 60       	ori	r25, 0x08	; 8
    2e20:	90 93 22 01 	sts	0x0122, r25	; 0x800122 <disp_seg+0x6>
    2e24:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2e28:	98 60       	ori	r25, 0x08	; 8
    2e2a:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2e2e:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2e32:	94 60       	ori	r25, 0x04	; 4
    2e34:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2e38:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2e3c:	98 60       	ori	r25, 0x08	; 8
    2e3e:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2e42:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2e46:	98 60       	ori	r25, 0x08	; 8
    2e48:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2e4c:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2e50:	80 ff       	sbrs	r24, 0
    2e52:	21 c0       	rjmp	.+66     	; 0x2e96 <main+0x201a>
    2e54:	97 7f       	andi	r25, 0xF7	; 247
    2e56:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2e5a:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2e5e:	81 ff       	sbrs	r24, 1
    2e60:	1c c0       	rjmp	.+56     	; 0x2e9a <main+0x201e>
    2e62:	97 7f       	andi	r25, 0xF7	; 247
    2e64:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2e68:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2e6c:	82 ff       	sbrs	r24, 2
    2e6e:	17 c0       	rjmp	.+46     	; 0x2e9e <main+0x2022>
    2e70:	9b 7f       	andi	r25, 0xFB	; 251
    2e72:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2e76:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2e7a:	83 ff       	sbrs	r24, 3
    2e7c:	12 c0       	rjmp	.+36     	; 0x2ea2 <main+0x2026>
    2e7e:	97 7f       	andi	r25, 0xF7	; 247
    2e80:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2e84:	84 ff       	sbrs	r24, 4
    2e86:	0f c0       	rjmp	.+30     	; 0x2ea6 <main+0x202a>
    2e88:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2e8c:	87 7f       	andi	r24, 0xF7	; 247
    2e8e:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e92:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b0>
    2e96:	98 60       	ori	r25, 0x08	; 8
    2e98:	de cf       	rjmp	.-68     	; 0x2e56 <main+0x1fda>
    2e9a:	98 60       	ori	r25, 0x08	; 8
    2e9c:	e3 cf       	rjmp	.-58     	; 0x2e64 <main+0x1fe8>
    2e9e:	94 60       	ori	r25, 0x04	; 4
    2ea0:	e8 cf       	rjmp	.-48     	; 0x2e72 <main+0x1ff6>
    2ea2:	98 60       	ori	r25, 0x08	; 8
    2ea4:	ed cf       	rjmp	.-38     	; 0x2e80 <main+0x2004>
    2ea6:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2eaa:	88 60       	ori	r24, 0x08	; 8
    2eac:	f0 cf       	rjmp	.-32     	; 0x2e8e <main+0x2012>

00002eae <__tablejump2__>:
    2eae:	ee 0f       	add	r30, r30
    2eb0:	ff 1f       	adc	r31, r31
    2eb2:	05 90       	lpm	r0, Z+
    2eb4:	f4 91       	lpm	r31, Z
    2eb6:	e0 2d       	mov	r30, r0
    2eb8:	09 94       	ijmp

00002eba <_exit>:
    2eba:	f8 94       	cli

00002ebc <__stop_program>:
    2ebc:	ff cf       	rjmp	.-2      	; 0x2ebc <__stop_program>
