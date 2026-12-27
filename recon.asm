
main.elf:     file format elf32-avr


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
     168:	ea eb       	ldi	r30, 0xBA	; 186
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
     188:	0e 94 3c 07 	call	0xe78	; 0xe78 <main>
     18c:	0c 94 5b 17 	jmp	0x2eb6	; 0x2eb6 <_exit>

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
     a26:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <btn_scan_hi>
     a2a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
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
     a42:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
     a46:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
     a4a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     a4e:	18 c0       	rjmp	.+48     	; 0xa80 <__vector_4+0xe2>
     a50:	8d 3f       	cpi	r24, 0xFD	; 253
     a52:	09 f4       	brne	.+2      	; 0xa56 <__vector_4+0xb8>
     a54:	22 c1       	rjmp	.+580    	; 0xc9a <__vector_4+0x2fc>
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
     ad8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     adc:	80 ff       	sbrs	r24, 0
     ade:	ea c0       	rjmp	.+468    	; 0xcb4 <__vector_4+0x316>
     ae0:	95 98       	cbi	0x12, 5	; 18
     ae2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     ae6:	83 ff       	sbrs	r24, 3
     ae8:	e7 c0       	rjmp	.+462    	; 0xcb8 <__vector_4+0x31a>
     aea:	96 98       	cbi	0x12, 6	; 18
     aec:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     af0:	84 ff       	sbrs	r24, 4
     af2:	e4 c0       	rjmp	.+456    	; 0xcbc <__vector_4+0x31e>
     af4:	c2 98       	cbi	0x18, 2	; 24
     af6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     afa:	81 ff       	sbrs	r24, 1
     afc:	e1 c0       	rjmp	.+450    	; 0xcc0 <__vector_4+0x322>
     afe:	c4 98       	cbi	0x18, 4	; 24
     b00:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b04:	82 ff       	sbrs	r24, 2
     b06:	de c0       	rjmp	.+444    	; 0xcc4 <__vector_4+0x326>
     b08:	c1 98       	cbi	0x18, 1	; 24
     b0a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     b0e:	85 ff       	sbrs	r24, 5
     b10:	db c0       	rjmp	.+438    	; 0xcc8 <__vector_4+0x32a>
     b12:	c0 98       	cbi	0x18, 0	; 24
     b14:	36 99       	sbic	0x06, 6	; 6
     b16:	39 c0       	rjmp	.+114    	; 0xb8a <__vector_4+0x1ec>
     b18:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b1c:	84 30       	cpi	r24, 0x04	; 4
     b1e:	08 f0       	brcs	.+2      	; 0xb22 <__vector_4+0x184>
     b20:	d5 c0       	rjmp	.+426    	; 0xccc <__vector_4+0x32e>
     b22:	85 b1       	in	r24, 0x05	; 5
     b24:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <adc_ch_prev>
     b28:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     b2c:	86 fd       	sbrc	r24, 6
     b2e:	2d c0       	rjmp	.+90     	; 0xb8a <__vector_4+0x1ec>
     b30:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <adc_ch_prev>
     b34:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
     b38:	f0 e0       	ldi	r31, 0x00	; 0
     b3a:	ee 0f       	add	r30, r30
     b3c:	ff 1f       	adc	r31, r31
     b3e:	eb 5f       	subi	r30, 0xFB	; 251
     b40:	fe 4f       	sbci	r31, 0xFE	; 254
     b42:	20 81       	ld	r18, Z
     b44:	31 81       	ldd	r19, Z+1	; 0x01
     b46:	82 0f       	add	r24, r18
     b48:	93 2f       	mov	r25, r19
     b4a:	91 1d       	adc	r25, r1
     b4c:	91 83       	std	Z+1, r25	; 0x01
     b4e:	80 83       	st	Z, r24
     b50:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b54:	8f 5f       	subi	r24, 0xFF	; 255
     b56:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <adc_ch_idx>
     b5a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
     b5e:	84 30       	cpi	r24, 0x04	; 4
     b60:	60 f0       	brcs	.+24     	; 0xb7a <__vector_4+0x1dc>
     b62:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <adc_ch_idx>
     b66:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
     b6a:	8f 5f       	subi	r24, 0xFF	; 255
     b6c:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <adc_scan_state>
     b70:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     b74:	80 64       	ori	r24, 0x40	; 64
     b76:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
     b7a:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
     b7e:	f0 e0       	ldi	r31, 0x00	; 0
     b80:	e0 5a       	subi	r30, 0xA0	; 160
     b82:	ff 4f       	sbci	r31, 0xFF	; 255
     b84:	80 81       	ld	r24, Z
     b86:	87 b9       	out	0x07, r24	; 7
     b88:	36 9a       	sbi	0x06, 6	; 6
     b8a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     b8e:	81 ff       	sbrs	r24, 1
     b90:	0b c0       	rjmp	.+22     	; 0xba8 <__vector_4+0x20a>
     b92:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
     b96:	81 11       	cpse	r24, r1
     b98:	9c c0       	rjmp	.+312    	; 0xcd2 <__vector_4+0x334>
     b9a:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
     b9e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     ba2:	8d 7f       	andi	r24, 0xFD	; 253
     ba4:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     ba8:	80 91 af 00 	lds	r24, 0x00AF	; 0x8000af <scan_enable_flag>
     bac:	80 fd       	sbrc	r24, 0
     bae:	9a c0       	rjmp	.+308    	; 0xce4 <__vector_4+0x346>
     bb0:	84 99       	sbic	0x10, 4	; 16
     bb2:	95 c0       	rjmp	.+298    	; 0xcde <__vector_4+0x340>
     bb4:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     bb8:	8f 3f       	cpi	r24, 0xFF	; 255
     bba:	29 f0       	breq	.+10     	; 0xbc6 <__vector_4+0x228>
     bbc:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     bc0:	8f 5f       	subi	r24, 0xFF	; 255
     bc2:	80 93 f4 00 	sts	0x00F4, r24	; 0x8000f4 <door1_debounce>
     bc6:	83 99       	sbic	0x10, 3	; 16
     bc8:	8f c0       	rjmp	.+286    	; 0xce8 <__vector_4+0x34a>
     bca:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     bce:	8f 3f       	cpi	r24, 0xFF	; 255
     bd0:	29 f0       	breq	.+10     	; 0xbdc <__vector_4+0x23e>
     bd2:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     bd6:	8f 5f       	subi	r24, 0xFF	; 255
     bd8:	80 93 f3 00 	sts	0x00F3, r24	; 0x8000f3 <door2_debounce>
     bdc:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <tick_10>
     be0:	8f 5f       	subi	r24, 0xFF	; 255
     be2:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <tick_10>
     be6:	8a 30       	cpi	r24, 0x0A	; 10
     be8:	18 f1       	brcs	.+70     	; 0xc30 <__vector_4+0x292>
     bea:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <tick_10>
     bee:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
     bf2:	88 23       	and	r24, r24
     bf4:	29 f0       	breq	.+10     	; 0xc00 <__vector_4+0x262>
     bf6:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
     bfa:	81 50       	subi	r24, 0x01	; 1
     bfc:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <beep_on_cnt>
     c00:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
     c04:	88 23       	and	r24, r24
     c06:	29 f0       	breq	.+10     	; 0xc12 <__vector_4+0x274>
     c08:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
     c0c:	81 50       	subi	r24, 0x01	; 1
     c0e:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <beep_off_cnt>
     c12:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     c16:	8f 5f       	subi	r24, 0xFF	; 255
     c18:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <tick_100>
     c1c:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     c20:	82 33       	cpi	r24, 0x32	; 50
     c22:	09 f0       	breq	.+2      	; 0xc26 <__vector_4+0x288>
     c24:	64 c0       	rjmp	.+200    	; 0xcee <__vector_4+0x350>
     c26:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
     c2a:	82 60       	ori	r24, 0x02	; 2
     c2c:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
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
     c58:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <btn_state+0x1>
     c5c:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c60:	8f ee       	ldi	r24, 0xEF	; 239
     c62:	0c cf       	rjmp	.-488    	; 0xa7c <__vector_4+0xde>
     c64:	82 e0       	ldi	r24, 0x02	; 2
     c66:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c6a:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <btn_state+0x2>
     c6e:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c72:	87 ef       	ldi	r24, 0xF7	; 247
     c74:	03 cf       	rjmp	.-506    	; 0xa7c <__vector_4+0xde>
     c76:	83 e0       	ldi	r24, 0x03	; 3
     c78:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c7c:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <btn_state+0x3>
     c80:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c84:	8b ef       	ldi	r24, 0xFB	; 251
     c86:	fa ce       	rjmp	.-524    	; 0xa7c <__vector_4+0xde>
     c88:	84 e0       	ldi	r24, 0x04	; 4
     c8a:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     c8e:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <btn_state+0x4>
     c92:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     c96:	8d ef       	ldi	r24, 0xFD	; 253
     c98:	f1 ce       	rjmp	.-542    	; 0xa7c <__vector_4+0xde>
     c9a:	85 e0       	ldi	r24, 0x05	; 5
     c9c:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     ca0:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <btn_state+0x5>
     ca4:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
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
     cd2:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
     cd6:	81 50       	subi	r24, 0x01	; 1
     cd8:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
     cdc:	65 cf       	rjmp	.-310    	; 0xba8 <__vector_4+0x20a>
     cde:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
     ce2:	71 cf       	rjmp	.-286    	; 0xbc6 <__vector_4+0x228>
     ce4:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
     ce8:	10 92 f3 00 	sts	0x00F3, r1	; 0x8000f3 <door2_debounce>
     cec:	77 cf       	rjmp	.-274    	; 0xbdc <__vector_4+0x23e>
     cee:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
     cf2:	84 36       	cpi	r24, 0x64	; 100
     cf4:	08 f4       	brcc	.+2      	; 0xcf8 <__vector_4+0x35a>
     cf6:	9c cf       	rjmp	.-200    	; 0xc30 <__vector_4+0x292>
     cf8:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <tick_100>
     cfc:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
     d00:	81 60       	ori	r24, 0x01	; 1
     d02:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
     d06:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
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
     d26:	90 93 a7 00 	sts	0x00A7, r25	; 0x8000a7 <uart_rx_byte>
     d2a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d2e:	80 fd       	sbrc	r24, 0
     d30:	4e c0       	rjmp	.+156    	; 0xdce <__vector_11+0xc0>
     d32:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d36:	81 fd       	sbrc	r24, 1
     d38:	08 c0       	rjmp	.+16     	; 0xd4a <__vector_11+0x3c>
     d3a:	80 ef       	ldi	r24, 0xF0	; 240
     d3c:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
     d40:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d44:	82 60       	ori	r24, 0x02	; 2
     d46:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     d4a:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
     d4e:	80 31       	cpi	r24, 0x10	; 16
     d50:	30 f4       	brcc	.+12     	; 0xd5e <__vector_11+0x50>
     d52:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
     d56:	f0 e0       	ldi	r31, 0x00	; 0
     d58:	e2 57       	subi	r30, 0x72	; 114
     d5a:	ff 4f       	sbci	r31, 0xFF	; 255
     d5c:	90 83       	st	Z, r25
     d5e:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d62:	8f 5f       	subi	r24, 0xFF	; 255
     d64:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <proto_cnt_c>
     d68:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d6c:	85 30       	cpi	r24, 0x05	; 5
     d6e:	48 f0       	brcs	.+18     	; 0xd82 <__vector_11+0x74>
     d70:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d74:	83 ff       	sbrs	r24, 3
     d76:	36 c0       	rjmp	.+108    	; 0xde4 <__vector_11+0xd6>
     d78:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     d7c:	87 7f       	andi	r24, 0xF7	; 247
     d7e:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     d82:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <proto_cnt_a>
     d86:	30 91 a3 00 	lds	r19, 0x00A3	; 0x8000a3 <proto_cnt_b>
     d8a:	20 91 a2 00 	lds	r18, 0x00A2	; 0x8000a2 <proto_cnt_c>
     d8e:	90 91 a1 00 	lds	r25, 0x00A1	; 0x8000a1 <proto_cnt_d>
     d92:	83 0f       	add	r24, r19
     d94:	82 0f       	add	r24, r18
     d96:	89 0f       	add	r24, r25
     d98:	8f 3f       	cpi	r24, 0xFF	; 255
     d9a:	91 f4       	brne	.+36     	; 0xdc0 <__vector_11+0xb2>
     d9c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     da0:	8d 7c       	andi	r24, 0xCD	; 205
     da2:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     da6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     daa:	81 60       	ori	r24, 0x01	; 1
     dac:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     db0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     db4:	83 fd       	sbrc	r24, 3
     db6:	09 c0       	rjmp	.+18     	; 0xdca <__vector_11+0xbc>
     db8:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
     dbc:	87 ff       	sbrs	r24, 7
     dbe:	05 c0       	rjmp	.+10     	; 0xdca <__vector_11+0xbc>
     dc0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     dc4:	8e 7f       	andi	r24, 0xFE	; 254
     dc6:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     dca:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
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
     de4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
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
     dfe:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e02:	86 ff       	sbrs	r24, 6
     e04:	11 c0       	rjmp	.+34     	; 0xe28 <__vector_12+0x3c>
     e06:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
     e0a:	8c b9       	out	0x0c, r24	; 12
     e0c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e10:	8f 7b       	andi	r24, 0xBF	; 191
     e12:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
     e16:	ff 91       	pop	r31
     e18:	ef 91       	pop	r30
     e1a:	9f 91       	pop	r25
     e1c:	8f 91       	pop	r24
     e1e:	0f 90       	pop	r0
     e20:	0f be       	out	0x3f, r0	; 63
     e22:	0f 90       	pop	r0
     e24:	1f 90       	pop	r1
     e26:	18 95       	reti
     e28:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e2c:	82 ff       	sbrs	r24, 2
     e2e:	0a c0       	rjmp	.+20     	; 0xe44 <__vector_12+0x58>
     e30:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
     e34:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
     e38:	8c b9       	out	0x0c, r24	; 12
     e3a:	55 98       	cbi	0x0a, 5	; 10
     e3c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
     e40:	8b 7f       	andi	r24, 0xFB	; 251
     e42:	e7 cf       	rjmp	.-50     	; 0xe12 <__vector_12+0x26>
     e44:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e48:	88 30       	cpi	r24, 0x08	; 8
     e4a:	10 f0       	brcs	.+4      	; 0xe50 <__vector_12+0x64>
     e4c:	55 98       	cbi	0x0a, 5	; 10
     e4e:	e3 cf       	rjmp	.-58     	; 0xe16 <__vector_12+0x2a>
     e50:	e0 91 a0 00 	lds	r30, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e54:	f0 e0       	ldi	r31, 0x00	; 0
     e56:	ea 57       	subi	r30, 0x7A	; 122
     e58:	ff 4f       	sbci	r31, 0xFF	; 255
     e5a:	90 81       	ld	r25, Z
     e5c:	90 93 a6 00 	sts	0x00A6, r25	; 0x8000a6 <proto_rx_byte>
     e60:	9c b9       	out	0x0c, r25	; 12
     e62:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
     e66:	8f 5f       	subi	r24, 0xFF	; 255
     e68:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
     e6c:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
     e70:	89 1b       	sub	r24, r25
     e72:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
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
     e88:	37 c1       	rjmp	.+622    	; 0x10f8 <main+0x280>
     e8a:	8f e0       	ldi	r24, 0x0F	; 15
     e8c:	81 bd       	out	0x21, r24	; 33
     e8e:	84 e0       	ldi	r24, 0x04	; 4
     e90:	85 bd       	out	0x25, r24	; 37
     e92:	8f eb       	ldi	r24, 0xBF	; 191
     e94:	84 bd       	out	0x24, r24	; 36
     e96:	89 b7       	in	r24, 0x39	; 57
     e98:	80 64       	ori	r24, 0x40	; 64
     e9a:	89 bf       	out	0x39, r24	; 57
     e9c:	86 e8       	ldi	r24, 0x86	; 134
     e9e:	86 b9       	out	0x06, r24	; 6
     ea0:	91 e6       	ldi	r25, 0x61	; 97
     ea2:	97 b9       	out	0x07, r25	; 7
     ea4:	36 9a       	sbi	0x06, 6	; 6
     ea6:	1a ba       	out	0x1a, r1	; 26
     ea8:	1b ba       	out	0x1b, r1	; 27
     eaa:	9f e3       	ldi	r25, 0x3F	; 63
     eac:	97 bb       	out	0x17, r25	; 23
     eae:	97 ef       	ldi	r25, 0xF7	; 247
     eb0:	98 bb       	out	0x18, r25	; 24
     eb2:	c3 9a       	sbi	0x18, 3	; 24
     eb4:	c1 9a       	sbi	0x18, 1	; 24
     eb6:	93 ec       	ldi	r25, 0xC3	; 195
     eb8:	94 bb       	out	0x14, r25	; 20
     eba:	9c eb       	ldi	r25, 0xBC	; 188
     ebc:	95 bb       	out	0x15, r25	; 21
     ebe:	af 98       	cbi	0x15, 7	; 21
     ec0:	92 e6       	ldi	r25, 0x62	; 98
     ec2:	91 bb       	out	0x11, r25	; 17
     ec4:	93 e6       	ldi	r25, 0x63	; 99
     ec6:	92 bb       	out	0x12, r25	; 18
     ec8:	93 e3       	ldi	r25, 0x33	; 51
     eca:	99 b9       	out	0x09, r25	; 9
     ecc:	92 e0       	ldi	r25, 0x02	; 2
     ece:	9b b9       	out	0x0b, r25	; 11
     ed0:	98 e9       	ldi	r25, 0x98	; 152
     ed2:	9a b9       	out	0x0a, r25	; 10
     ed4:	80 bd       	out	0x20, r24	; 32
     ed6:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <reset_state_flag>
     eda:	10 92 3f 01 	sts	0x013F, r1	; 0x80013f <alarm_flags>
     ede:	10 92 3d 01 	sts	0x013D, r1	; 0x80013d <defrost_flags>
     ee2:	8f e7       	ldi	r24, 0x7F	; 127
     ee4:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     ee8:	8a 3a       	cpi	r24, 0xAA	; 170
     eea:	01 f1       	breq	.+64     	; 0xf2c <main+0xb4>
     eec:	60 e0       	ldi	r22, 0x00	; 0
     eee:	8b e4       	ldi	r24, 0x4B	; 75
     ef0:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     ef4:	60 e0       	ldi	r22, 0x00	; 0
     ef6:	89 e1       	ldi	r24, 0x19	; 25
     ef8:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     efc:	6a ea       	ldi	r22, 0xAA	; 170
     efe:	8f e7       	ldi	r24, 0x7F	; 127
     f00:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f04:	60 e0       	ldi	r22, 0x00	; 0
     f06:	85 e0       	ldi	r24, 0x05	; 5
     f08:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f0c:	62 e0       	ldi	r22, 0x02	; 2
     f0e:	81 e4       	ldi	r24, 0x41	; 65
     f10:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f14:	6d e0       	ldi	r22, 0x0D	; 13
     f16:	8f e0       	ldi	r24, 0x0F	; 15
     f18:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f1c:	60 e0       	ldi	r22, 0x00	; 0
     f1e:	8d e2       	ldi	r24, 0x2D	; 45
     f20:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f24:	60 e0       	ldi	r22, 0x00	; 0
     f26:	87 e3       	ldi	r24, 0x37	; 55
     f28:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     f2c:	8b e4       	ldi	r24, 0x4B	; 75
     f2e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f32:	80 ff       	sbrs	r24, 0
     f34:	e3 c0       	rjmp	.+454    	; 0x10fc <main+0x284>
     f36:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     f3a:	86 60       	ori	r24, 0x06	; 6
     f3c:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     f40:	89 e1       	ldi	r24, 0x19	; 25
     f42:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f46:	81 30       	cpi	r24, 0x01	; 1
     f48:	09 f0       	breq	.+2      	; 0xf4c <main+0xd4>
     f4a:	dc c0       	rjmp	.+440    	; 0x1104 <main+0x28c>
     f4c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     f50:	81 60       	ori	r24, 0x01	; 1
     f52:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     f56:	85 e0       	ldi	r24, 0x05	; 5
     f58:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f5c:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     f60:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     f64:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     f68:	81 e4       	ldi	r24, 0x41	; 65
     f6a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f6e:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     f72:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     f76:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     f7a:	8f e0       	ldi	r24, 0x0F	; 15
     f7c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f80:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
     f84:	8d e2       	ldi	r24, 0x2D	; 45
     f86:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f8a:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
     f8e:	87 e3       	ldi	r24, 0x37	; 55
     f90:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
     f94:	80 ff       	sbrs	r24, 0
     f96:	ba c0       	rjmp	.+372    	; 0x110c <main+0x294>
     f98:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     f9c:	82 60       	ori	r24, 0x02	; 2
     f9e:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     fa2:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <work_minutes>
     fa6:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     faa:	80 ff       	sbrs	r24, 0
     fac:	b3 c0       	rjmp	.+358    	; 0x1114 <main+0x29c>
     fae:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     fb2:	82 fd       	sbrc	r24, 2
     fb4:	af c0       	rjmp	.+350    	; 0x1114 <main+0x29c>
     fb6:	85 e0       	ldi	r24, 0x05	; 5
     fb8:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     fbc:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
     fc0:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
     fc4:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
     fc8:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
     fcc:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
     fd0:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     fd4:	87 7f       	andi	r24, 0xF7	; 247
     fd6:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     fda:	90 e0       	ldi	r25, 0x00	; 0
     fdc:	80 e0       	ldi	r24, 0x00	; 0
     fde:	fc 01       	movw	r30, r24
     fe0:	e5 57       	subi	r30, 0x75	; 117
     fe2:	ff 4f       	sbci	r31, 0xFF	; 255
     fe4:	e4 91       	lpm	r30, Z
     fe6:	dc 01       	movw	r26, r24
     fe8:	a4 5e       	subi	r26, 0xE4	; 228
     fea:	be 4f       	sbci	r27, 0xFE	; 254
     fec:	ec 93       	st	X, r30
     fee:	01 96       	adiw	r24, 0x01	; 1
     ff0:	88 30       	cpi	r24, 0x08	; 8
     ff2:	91 05       	cpc	r25, r1
     ff4:	a1 f7       	brne	.-24     	; 0xfde <main+0x166>
     ff6:	e3 e9       	ldi	r30, 0x93	; 147
     ff8:	f0 e0       	ldi	r31, 0x00	; 0
     ffa:	e4 91       	lpm	r30, Z
     ffc:	e0 93 13 01 	sts	0x0113, r30	; 0x800113 <alarm_blink_phase>
    1000:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
    1004:	78 94       	sei
    1006:	f4 e0       	ldi	r31, 0x04	; 4
    1008:	3f 2e       	mov	r3, r31
    100a:	a4 e0       	ldi	r26, 0x04	; 4
    100c:	4a 2e       	mov	r4, r26
    100e:	bc e3       	ldi	r27, 0x3C	; 60
    1010:	5b 2e       	mov	r5, r27
    1012:	c6 e0       	ldi	r28, 0x06	; 6
    1014:	ac 2e       	mov	r10, r28
    1016:	dc e3       	ldi	r29, 0x3C	; 60
    1018:	ed 2e       	mov	r14, r29
    101a:	f1 2c       	mov	r15, r1
    101c:	00 ee       	ldi	r16, 0xE0	; 224
    101e:	11 e0       	ldi	r17, 0x01	; 1
    1020:	8c ed       	ldi	r24, 0xDC	; 220
    1022:	c8 2e       	mov	r12, r24
    1024:	85 e0       	ldi	r24, 0x05	; 5
    1026:	d8 2e       	mov	r13, r24
    1028:	e4 e1       	ldi	r30, 0x14	; 20
    102a:	6e 2e       	mov	r6, r30
    102c:	cf e1       	ldi	r28, 0x1F	; 31
    102e:	4e e1       	ldi	r20, 0x1E	; 30
    1030:	b4 2e       	mov	r11, r20
    1032:	5d e1       	ldi	r21, 0x1D	; 29
    1034:	95 2e       	mov	r9, r21
    1036:	6c e1       	ldi	r22, 0x1C	; 28
    1038:	76 2e       	mov	r7, r22
    103a:	7e ef       	ldi	r23, 0xFE	; 254
    103c:	87 2e       	mov	r8, r23
    103e:	df ef       	ldi	r29, 0xFF	; 255
    1040:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    1044:	88 23       	and	r24, r24
    1046:	31 f1       	breq	.+76     	; 0x1094 <main+0x21c>
    1048:	90 e0       	ldi	r25, 0x00	; 0
    104a:	80 e0       	ldi	r24, 0x00	; 0
    104c:	fc 01       	movw	r30, r24
    104e:	ee 0f       	add	r30, r30
    1050:	ff 1f       	adc	r31, r31
    1052:	ee 0f       	add	r30, r30
    1054:	ff 1f       	adc	r31, r31
    1056:	e4 5b       	subi	r30, 0xB4	; 180
    1058:	fe 4f       	sbci	r31, 0xFE	; 254
    105a:	10 82       	st	Z, r1
    105c:	11 82       	std	Z+1, r1	; 0x01
    105e:	12 82       	std	Z+2, r1	; 0x02
    1060:	13 82       	std	Z+3, r1	; 0x03
    1062:	01 96       	adiw	r24, 0x01	; 1
    1064:	86 30       	cpi	r24, 0x06	; 6
    1066:	91 05       	cpc	r25, r1
    1068:	89 f7       	brne	.-30     	; 0x104c <main+0x1d4>
    106a:	10 92 48 01 	sts	0x0148, r1	; 0x800148 <btn_aux_cnt>
    106e:	10 92 49 01 	sts	0x0149, r1	; 0x800149 <btn_aux_cnt+0x1>
    1072:	10 92 4a 01 	sts	0x014A, r1	; 0x80014a <btn_aux_cnt+0x2>
    1076:	10 92 4b 01 	sts	0x014B, r1	; 0x80014b <btn_aux_cnt+0x3>
    107a:	10 92 44 01 	sts	0x0144, r1	; 0x800144 <btn_aux2_cnt>
    107e:	10 92 45 01 	sts	0x0145, r1	; 0x800145 <btn_aux2_cnt+0x1>
    1082:	10 92 46 01 	sts	0x0146, r1	; 0x800146 <btn_aux2_cnt+0x2>
    1086:	10 92 47 01 	sts	0x0147, r1	; 0x800147 <btn_aux2_cnt+0x3>
    108a:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    108e:	81 50       	subi	r24, 0x01	; 1
    1090:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    1094:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1098:	80 fd       	sbrc	r24, 0
    109a:	8c c1       	rjmp	.+792    	; 0x13b4 <main+0x53c>
    109c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    10a0:	86 fd       	sbrc	r24, 6
    10a2:	7e c0       	rjmp	.+252    	; 0x11a0 <main+0x328>
    10a4:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    10a8:	84 fd       	sbrc	r24, 4
    10aa:	f0 c4       	rjmp	.+2528   	; 0x1a8c <main+0xc14>
    10ac:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    10b0:	81 11       	cpse	r24, r1
    10b2:	cd c4       	rjmp	.+2458   	; 0x1a4e <main+0xbd6>
    10b4:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    10b8:	87 fd       	sbrc	r24, 7
    10ba:	c9 c4       	rjmp	.+2450   	; 0x1a4e <main+0xbd6>
    10bc:	e0 91 fa 00 	lds	r30, 0x00FA	; 0x8000fa <sec_cnt>
    10c0:	e4 31       	cpi	r30, 0x14	; 20
    10c2:	08 f0       	brcs	.+2      	; 0x10c6 <main+0x24e>
    10c4:	51 c0       	rjmp	.+162    	; 0x1168 <main+0x2f0>
    10c6:	f0 e0       	ldi	r31, 0x00	; 0
    10c8:	e8 59       	subi	r30, 0x98	; 152
    10ca:	f7 4f       	sbci	r31, 0xF7	; 247
    10cc:	0c 94 55 17 	jmp	0x2eaa	; 0x2eaa <__tablejump2__>
    10d0:	b2 08       	sbc	r11, r2
    10d2:	b4 08       	sbc	r11, r4
    10d4:	8f 08       	sbc	r8, r15
    10d6:	b4 08       	sbc	r11, r4
    10d8:	b2 08       	sbc	r11, r2
    10da:	95 08       	sbc	r9, r5
    10dc:	b4 08       	sbc	r11, r4
    10de:	b2 08       	sbc	r11, r2
    10e0:	a6 08       	sbc	r10, r6
    10e2:	b4 08       	sbc	r11, r4
    10e4:	b2 08       	sbc	r11, r2
    10e6:	aa 08       	sbc	r10, r10
    10e8:	b4 08       	sbc	r11, r4
    10ea:	b2 08       	sbc	r11, r2
    10ec:	f4 0c       	add	r15, r4
    10ee:	b4 08       	sbc	r11, r4
    10f0:	b4 08       	sbc	r11, r4
    10f2:	b4 08       	sbc	r11, r4
    10f4:	b4 08       	sbc	r11, r4
    10f6:	f8 0c       	add	r15, r8
    10f8:	a8 95       	wdr
    10fa:	c4 ce       	rjmp	.-632    	; 0xe84 <main+0xc>
    10fc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1100:	89 7f       	andi	r24, 0xF9	; 249
    1102:	1c cf       	rjmp	.-456    	; 0xf3c <main+0xc4>
    1104:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1108:	8e 7f       	andi	r24, 0xFE	; 254
    110a:	23 cf       	rjmp	.-442    	; 0xf52 <main+0xda>
    110c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1110:	8d 7f       	andi	r24, 0xFD	; 253
    1112:	45 cf       	rjmp	.-374    	; 0xf9e <main+0x126>
    1114:	83 e0       	ldi	r24, 0x03	; 3
    1116:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    111a:	82 e0       	ldi	r24, 0x02	; 2
    111c:	4f cf       	rjmp	.-354    	; 0xfbc <main+0x144>
    111e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1122:	80 62       	ori	r24, 0x20	; 32
    1124:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1128:	1f c0       	rjmp	.+62     	; 0x1168 <main+0x2f0>
    112a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    112e:	83 ff       	sbrs	r24, 3
    1130:	09 c0       	rjmp	.+18     	; 0x1144 <main+0x2cc>
    1132:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1136:	8f 7e       	andi	r24, 0xEF	; 239
    1138:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    113c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1140:	82 60       	ori	r24, 0x02	; 2
    1142:	f0 cf       	rjmp	.-32     	; 0x1124 <main+0x2ac>
    1144:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1148:	80 61       	ori	r24, 0x10	; 16
    114a:	f6 cf       	rjmp	.-20     	; 0x1138 <main+0x2c0>
    114c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1150:	88 60       	ori	r24, 0x08	; 8
    1152:	e8 cf       	rjmp	.-48     	; 0x1124 <main+0x2ac>
    1154:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1158:	84 ff       	sbrs	r24, 4
    115a:	dd c7       	rjmp	.+4026   	; 0x2116 <main+0x129e>
    115c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1160:	8b 7f       	andi	r24, 0xFB	; 251
    1162:	e0 cf       	rjmp	.-64     	; 0x1124 <main+0x2ac>
    1164:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    1168:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    116c:	87 ff       	sbrs	r24, 7
    116e:	18 c0       	rjmp	.+48     	; 0x11a0 <main+0x328>
    1170:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1174:	8f 77       	andi	r24, 0x7F	; 127
    1176:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    117a:	60 91 2e 01 	lds	r22, 0x012E	; 0x80012e <defrost_counter>
    117e:	8f e0       	ldi	r24, 0x0F	; 15
    1180:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1184:	60 91 30 01 	lds	r22, 0x0130	; 0x800130 <defrost_retry_cnt>
    1188:	8d e2       	ldi	r24, 0x2D	; 45
    118a:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    118e:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    1192:	88 31       	cpi	r24, 0x18	; 24
    1194:	28 f4       	brcc	.+10     	; 0x11a0 <main+0x328>
    1196:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    119a:	8f 5f       	subi	r24, 0xFF	; 255
    119c:	80 93 31 01 	sts	0x0131, r24	; 0x800131 <save_cycle_cnt>
    11a0:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    11a4:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    11a8:	83 ff       	sbrs	r24, 3
    11aa:	44 c0       	rjmp	.+136    	; 0x1234 <main+0x3bc>
    11ac:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    11b0:	8b 3f       	cpi	r24, 0xFB	; 251
    11b2:	10 f0       	brcs	.+4      	; 0x11b8 <main+0x340>
    11b4:	0c 94 bb 11 	jmp	0x2376	; 0x2376 <main+0x14fe>
    11b8:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    11bc:	85 30       	cpi	r24, 0x05	; 5
    11be:	10 f4       	brcc	.+4      	; 0x11c4 <main+0x34c>
    11c0:	0c 94 bb 11 	jmp	0x2376	; 0x2376 <main+0x14fe>
    11c4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    11c8:	8e 7f       	andi	r24, 0xFE	; 254
    11ca:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    11ce:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    11d2:	8b 3f       	cpi	r24, 0xFB	; 251
    11d4:	10 f0       	brcs	.+4      	; 0x11da <main+0x362>
    11d6:	0c 94 c0 11 	jmp	0x2380	; 0x2380 <main+0x1508>
    11da:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    11de:	85 30       	cpi	r24, 0x05	; 5
    11e0:	10 f4       	brcc	.+4      	; 0x11e6 <main+0x36e>
    11e2:	0c 94 c0 11 	jmp	0x2380	; 0x2380 <main+0x1508>
    11e6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    11ea:	8b 7f       	andi	r24, 0xFB	; 251
    11ec:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    11f0:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    11f4:	8b 3f       	cpi	r24, 0xFB	; 251
    11f6:	10 f0       	brcs	.+4      	; 0x11fc <main+0x384>
    11f8:	0c 94 c5 11 	jmp	0x238a	; 0x238a <main+0x1512>
    11fc:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1200:	85 30       	cpi	r24, 0x05	; 5
    1202:	10 f4       	brcc	.+4      	; 0x1208 <main+0x390>
    1204:	0c 94 c5 11 	jmp	0x238a	; 0x238a <main+0x1512>
    1208:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    120c:	87 7f       	andi	r24, 0xF7	; 247
    120e:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1212:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1216:	8b 3f       	cpi	r24, 0xFB	; 251
    1218:	10 f0       	brcs	.+4      	; 0x121e <main+0x3a6>
    121a:	0c 94 ca 11 	jmp	0x2394	; 0x2394 <main+0x151c>
    121e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1222:	85 30       	cpi	r24, 0x05	; 5
    1224:	10 f4       	brcc	.+4      	; 0x122a <main+0x3b2>
    1226:	0c 94 ca 11 	jmp	0x2394	; 0x2394 <main+0x151c>
    122a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    122e:	8f 7e       	andi	r24, 0xEF	; 239
    1230:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1234:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1238:	8f 36       	cpi	r24, 0x6F	; 111
    123a:	10 f4       	brcc	.+4      	; 0x1240 <main+0x3c8>
    123c:	0c 94 cf 11 	jmp	0x239e	; 0x239e <main+0x1526>
    1240:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
    1244:	88 31       	cpi	r24, 0x18	; 24
    1246:	68 f0       	brcs	.+26     	; 0x1262 <main+0x3ea>
    1248:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
    124c:	81 11       	cpse	r24, r1
    124e:	09 c0       	rjmp	.+18     	; 0x1262 <main+0x3ea>
    1250:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
    1254:	8c 33       	cpi	r24, 0x3C	; 60
    1256:	28 f0       	brcs	.+10     	; 0x1262 <main+0x3ea>
    1258:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    125c:	80 64       	ori	r24, 0x40	; 64
    125e:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1262:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1266:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <alarm_mask_copy>
    126a:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    126e:	88 23       	and	r24, r24
    1270:	49 f1       	breq	.+82     	; 0x12c4 <main+0x44c>
    1272:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1276:	84 ff       	sbrs	r24, 4
    1278:	25 c0       	rjmp	.+74     	; 0x12c4 <main+0x44c>
    127a:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    127e:	82 ff       	sbrs	r24, 2
    1280:	02 c0       	rjmp	.+4      	; 0x1286 <main+0x40e>
    1282:	0c 94 de 11 	jmp	0x23bc	; 0x23bc <main+0x1544>
    1286:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    128a:	8f 5f       	subi	r24, 0xFF	; 255
    128c:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_blink_idx>
    1290:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1294:	88 30       	cpi	r24, 0x08	; 8
    1296:	10 f0       	brcs	.+4      	; 0x129c <main+0x424>
    1298:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_blink_idx>
    129c:	e0 91 f5 00 	lds	r30, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    12a0:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    12a4:	f0 e0       	ldi	r31, 0x00	; 0
    12a6:	ec 59       	subi	r30, 0x9C	; 156
    12a8:	ff 4f       	sbci	r31, 0xFF	; 255
    12aa:	90 81       	ld	r25, Z
    12ac:	89 23       	and	r24, r25
    12ae:	29 f0       	breq	.+10     	; 0x12ba <main+0x442>
    12b0:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    12b4:	84 60       	ori	r24, 0x04	; 4
    12b6:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    12ba:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    12be:	8f 7e       	andi	r24, 0xEF	; 239
    12c0:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    12c4:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    12c8:	84 30       	cpi	r24, 0x04	; 4
    12ca:	10 f0       	brcs	.+4      	; 0x12d0 <main+0x458>
    12cc:	0c 94 e5 11 	jmp	0x23ca	; 0x23ca <main+0x1552>
    12d0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    12d4:	8f 77       	andi	r24, 0x7F	; 127
    12d6:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    12da:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    12de:	83 ff       	sbrs	r24, 3
    12e0:	69 c0       	rjmp	.+210    	; 0x13b4 <main+0x53c>
    12e2:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    12e6:	81 fd       	sbrc	r24, 1
    12e8:	65 c0       	rjmp	.+202    	; 0x13b4 <main+0x53c>
    12ea:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    12ee:	82 60       	ori	r24, 0x02	; 2
    12f0:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    12f4:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    12f8:	8f 39       	cpi	r24, 0x9F	; 159
    12fa:	c0 f0       	brcs	.+48     	; 0x132c <main+0x4b4>
    12fc:	60 e0       	ldi	r22, 0x00	; 0
    12fe:	89 e1       	ldi	r24, 0x19	; 25
    1300:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1304:	60 e0       	ldi	r22, 0x00	; 0
    1306:	8b e4       	ldi	r24, 0x4B	; 75
    1308:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    130c:	60 e0       	ldi	r22, 0x00	; 0
    130e:	85 e0       	ldi	r24, 0x05	; 5
    1310:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1314:	62 e0       	ldi	r22, 0x02	; 2
    1316:	81 e4       	ldi	r24, 0x41	; 65
    1318:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    131c:	6d e0       	ldi	r22, 0x0D	; 13
    131e:	8f e0       	ldi	r24, 0x0F	; 15
    1320:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1324:	60 e0       	ldi	r22, 0x00	; 0
    1326:	87 e3       	ldi	r24, 0x37	; 55
    1328:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    132c:	8b e4       	ldi	r24, 0x4B	; 75
    132e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1332:	80 fd       	sbrc	r24, 0
    1334:	02 c0       	rjmp	.+4      	; 0x133a <main+0x4c2>
    1336:	0c 94 ee 11 	jmp	0x23dc	; 0x23dc <main+0x1564>
    133a:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    133e:	86 60       	ori	r24, 0x06	; 6
    1340:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    1344:	89 e1       	ldi	r24, 0x19	; 25
    1346:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    134a:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    134e:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
    1352:	81 30       	cpi	r24, 0x01	; 1
    1354:	11 f0       	breq	.+4      	; 0x135a <main+0x4e2>
    1356:	0c 94 f3 11 	jmp	0x23e6	; 0x23e6 <main+0x156e>
    135a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    135e:	81 60       	ori	r24, 0x01	; 1
    1360:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1364:	85 e0       	ldi	r24, 0x05	; 5
    1366:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    136a:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    136e:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1372:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1376:	81 e4       	ldi	r24, 0x41	; 65
    1378:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    137c:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    1380:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1384:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1388:	8f e0       	ldi	r24, 0x0F	; 15
    138a:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    138e:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    1392:	8d e2       	ldi	r24, 0x2D	; 45
    1394:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1398:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    139c:	87 e3       	ldi	r24, 0x37	; 55
    139e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    13a2:	80 fd       	sbrc	r24, 0
    13a4:	02 c0       	rjmp	.+4      	; 0x13aa <main+0x532>
    13a6:	0c 94 f8 11 	jmp	0x23f0	; 0x23f0 <main+0x1578>
    13aa:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    13ae:	82 60       	ori	r24, 0x02	; 2
    13b0:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    13b4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    13b8:	80 fd       	sbrc	r24, 0
    13ba:	4a c0       	rjmp	.+148    	; 0x1450 <main+0x5d8>
    13bc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    13c0:	83 fd       	sbrc	r24, 3
    13c2:	02 c0       	rjmp	.+4      	; 0x13c8 <main+0x550>
    13c4:	0c 94 05 12 	jmp	0x240a	; 0x240a <main+0x1592>
    13c8:	80 92 1c 01 	sts	0x011C, r8	; 0x80011c <disp_seg>
    13cc:	d0 93 1d 01 	sts	0x011D, r29	; 0x80011d <disp_seg+0x1>
    13d0:	d0 93 1e 01 	sts	0x011E, r29	; 0x80011e <disp_seg+0x2>
    13d4:	d0 93 1f 01 	sts	0x011F, r29	; 0x80011f <disp_seg+0x3>
    13d8:	d0 93 20 01 	sts	0x0120, r29	; 0x800120 <disp_seg+0x4>
    13dc:	d0 93 21 01 	sts	0x0121, r29	; 0x800121 <disp_seg+0x5>
    13e0:	d0 93 22 01 	sts	0x0122, r29	; 0x800122 <disp_seg+0x6>
    13e4:	d0 93 23 01 	sts	0x0123, r29	; 0x800123 <disp_seg+0x7>
    13e8:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    13ec:	81 30       	cpi	r24, 0x01	; 1
    13ee:	81 f5       	brne	.+96     	; 0x1450 <main+0x5d8>
    13f0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    13f4:	83 fd       	sbrc	r24, 3
    13f6:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    13fa:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    13fe:	82 fd       	sbrc	r24, 2
    1400:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    1404:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1408:	80 fd       	sbrc	r24, 0
    140a:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    140e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1412:	84 fd       	sbrc	r24, 4
    1414:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    1418:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    141c:	87 fd       	sbrc	r24, 7
    141e:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    1422:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1426:	86 fd       	sbrc	r24, 6
    1428:	04 c0       	rjmp	.+8      	; 0x1432 <main+0x5ba>
    142a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    142e:	86 ff       	sbrs	r24, 6
    1430:	e4 c7       	rjmp	.+4040   	; 0x23fa <main+0x1582>
    1432:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1436:	8d 7f       	andi	r24, 0xFD	; 253
    1438:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    143c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1440:	88 23       	and	r24, r24
    1442:	09 f4       	brne	.+2      	; 0x1446 <main+0x5ce>
    1444:	de c7       	rjmp	.+4028   	; 0x2402 <main+0x158a>
    1446:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    144a:	8d 7f       	andi	r24, 0xFD	; 253
    144c:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    1450:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1454:	80 93 c4 00 	sts	0x00C4, r24	; 0x8000c4 <btn_scan_lo>
    1458:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    145c:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <btn_scan_hi>
    1460:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    1464:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <btn_state>
    1468:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    146c:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <btn_state+0x1>
    1470:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    1474:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <btn_state+0x2>
    1478:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    147c:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <btn_state+0x3>
    1480:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    1484:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <btn_state+0x4>
    1488:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    148c:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <btn_state+0x5>
    1490:	88 e0       	ldi	r24, 0x08	; 8
    1492:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1496:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    149a:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    149e:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    14a2:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    14a6:	89 2b       	or	r24, r25
    14a8:	8a 2b       	or	r24, r26
    14aa:	8b 2b       	or	r24, r27
    14ac:	c9 f4       	brne	.+50     	; 0x14e0 <main+0x668>
    14ae:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    14b2:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    14b6:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    14ba:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    14be:	89 2b       	or	r24, r25
    14c0:	8a 2b       	or	r24, r26
    14c2:	8b 2b       	or	r24, r27
    14c4:	69 f4       	brne	.+26     	; 0x14e0 <main+0x668>
    14c6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    14ca:	80 fd       	sbrc	r24, 0
    14cc:	09 c0       	rjmp	.+18     	; 0x14e0 <main+0x668>
    14ce:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    14d2:	82 ff       	sbrs	r24, 2
    14d4:	05 c0       	rjmp	.+10     	; 0x14e0 <main+0x668>
    14d6:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    14da:	8b 7f       	andi	r24, 0xFB	; 251
    14dc:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    14e0:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    14e4:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    14e8:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    14ec:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    14f0:	8b 3f       	cpi	r24, 0xFB	; 251
    14f2:	91 05       	cpc	r25, r1
    14f4:	a1 05       	cpc	r26, r1
    14f6:	b1 05       	cpc	r27, r1
    14f8:	10 f4       	brcc	.+4      	; 0x14fe <main+0x686>
    14fa:	0c 94 2e 14 	jmp	0x285c	; 0x285c <main+0x19e4>
    14fe:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1502:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1506:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    150a:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    150e:	89 2b       	or	r24, r25
    1510:	8a 2b       	or	r24, r26
    1512:	8b 2b       	or	r24, r27
    1514:	11 f0       	breq	.+4      	; 0x151a <main+0x6a2>
    1516:	0c 94 2e 14 	jmp	0x285c	; 0x285c <main+0x19e4>
    151a:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    151e:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1522:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1526:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    152a:	89 2b       	or	r24, r25
    152c:	8a 2b       	or	r24, r26
    152e:	8b 2b       	or	r24, r27
    1530:	11 f0       	breq	.+4      	; 0x1536 <main+0x6be>
    1532:	0c 94 2e 14 	jmp	0x285c	; 0x285c <main+0x19e4>
    1536:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    153a:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    153e:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1542:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1546:	89 2b       	or	r24, r25
    1548:	8a 2b       	or	r24, r26
    154a:	8b 2b       	or	r24, r27
    154c:	11 f0       	breq	.+4      	; 0x1552 <main+0x6da>
    154e:	0c 94 2e 14 	jmp	0x285c	; 0x285c <main+0x19e4>
    1552:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1556:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <service_flags>
    155a:	89 2b       	or	r24, r25
    155c:	80 fd       	sbrc	r24, 0
    155e:	03 c0       	rjmp	.+6      	; 0x1566 <main+0x6ee>
    1560:	89 e0       	ldi	r24, 0x09	; 9
    1562:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1566:	80 91 5c 01 	lds	r24, 0x015C	; 0x80015c <btn_hold_cnt+0x10>
    156a:	90 91 5d 01 	lds	r25, 0x015D	; 0x80015d <btn_hold_cnt+0x11>
    156e:	a0 91 5e 01 	lds	r26, 0x015E	; 0x80015e <btn_hold_cnt+0x12>
    1572:	b0 91 5f 01 	lds	r27, 0x015F	; 0x80015f <btn_hold_cnt+0x13>
    1576:	8b 3f       	cpi	r24, 0xFB	; 251
    1578:	91 05       	cpc	r25, r1
    157a:	a1 05       	cpc	r26, r1
    157c:	b1 05       	cpc	r27, r1
    157e:	80 f1       	brcs	.+96     	; 0x15e0 <main+0x768>
    1580:	80 91 60 01 	lds	r24, 0x0160	; 0x800160 <btn_hold_cnt+0x14>
    1584:	90 91 61 01 	lds	r25, 0x0161	; 0x800161 <btn_hold_cnt+0x15>
    1588:	a0 91 62 01 	lds	r26, 0x0162	; 0x800162 <btn_hold_cnt+0x16>
    158c:	b0 91 63 01 	lds	r27, 0x0163	; 0x800163 <btn_hold_cnt+0x17>
    1590:	8b 3f       	cpi	r24, 0xFB	; 251
    1592:	91 05       	cpc	r25, r1
    1594:	a1 05       	cpc	r26, r1
    1596:	b1 05       	cpc	r27, r1
    1598:	18 f1       	brcs	.+70     	; 0x15e0 <main+0x768>
    159a:	80 91 48 01 	lds	r24, 0x0148	; 0x800148 <btn_aux_cnt>
    159e:	90 91 49 01 	lds	r25, 0x0149	; 0x800149 <btn_aux_cnt+0x1>
    15a2:	a0 91 4a 01 	lds	r26, 0x014A	; 0x80014a <btn_aux_cnt+0x2>
    15a6:	b0 91 4b 01 	lds	r27, 0x014B	; 0x80014b <btn_aux_cnt+0x3>
    15aa:	89 2b       	or	r24, r25
    15ac:	8a 2b       	or	r24, r26
    15ae:	8b 2b       	or	r24, r27
    15b0:	b9 f4       	brne	.+46     	; 0x15e0 <main+0x768>
    15b2:	80 91 44 01 	lds	r24, 0x0144	; 0x800144 <btn_aux2_cnt>
    15b6:	90 91 45 01 	lds	r25, 0x0145	; 0x800145 <btn_aux2_cnt+0x1>
    15ba:	a0 91 46 01 	lds	r26, 0x0146	; 0x800146 <btn_aux2_cnt+0x2>
    15be:	b0 91 47 01 	lds	r27, 0x0147	; 0x800147 <btn_aux2_cnt+0x3>
    15c2:	89 2b       	or	r24, r25
    15c4:	8a 2b       	or	r24, r26
    15c6:	8b 2b       	or	r24, r27
    15c8:	59 f4       	brne	.+22     	; 0x15e0 <main+0x768>
    15ca:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    15ce:	80 fd       	sbrc	r24, 0
    15d0:	07 c0       	rjmp	.+14     	; 0x15e0 <main+0x768>
    15d2:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    15d6:	82 fd       	sbrc	r24, 2
    15d8:	03 c0       	rjmp	.+6      	; 0x15e0 <main+0x768>
    15da:	81 e0       	ldi	r24, 0x01	; 1
    15dc:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    15e0:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    15e4:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    15e8:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    15ec:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    15f0:	8d 32       	cpi	r24, 0x2D	; 45
    15f2:	91 40       	sbci	r25, 0x01	; 1
    15f4:	a1 05       	cpc	r26, r1
    15f6:	b1 05       	cpc	r27, r1
    15f8:	60 f1       	brcs	.+88     	; 0x1652 <main+0x7da>
    15fa:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    15fe:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1602:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1606:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    160a:	8d 32       	cpi	r24, 0x2D	; 45
    160c:	91 40       	sbci	r25, 0x01	; 1
    160e:	a1 05       	cpc	r26, r1
    1610:	b1 05       	cpc	r27, r1
    1612:	f8 f0       	brcs	.+62     	; 0x1652 <main+0x7da>
    1614:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1618:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    161c:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1620:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1624:	89 2b       	or	r24, r25
    1626:	8a 2b       	or	r24, r26
    1628:	8b 2b       	or	r24, r27
    162a:	99 f4       	brne	.+38     	; 0x1652 <main+0x7da>
    162c:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1630:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1634:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1638:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    163c:	89 2b       	or	r24, r25
    163e:	8a 2b       	or	r24, r26
    1640:	8b 2b       	or	r24, r27
    1642:	39 f4       	brne	.+14     	; 0x1652 <main+0x7da>
    1644:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1648:	83 70       	andi	r24, 0x03	; 3
    164a:	19 f4       	brne	.+6      	; 0x1652 <main+0x7da>
    164c:	85 e0       	ldi	r24, 0x05	; 5
    164e:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1652:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1656:	80 ff       	sbrs	r24, 0
    1658:	07 c0       	rjmp	.+14     	; 0x1668 <main+0x7f0>
    165a:	0e 94 4f 01 	call	0x29e	; 0x29e <update_timers_1sec>
    165e:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1662:	8e 7f       	andi	r24, 0xFE	; 254
    1664:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    1668:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    166c:	86 ff       	sbrs	r24, 6
    166e:	44 c0       	rjmp	.+136    	; 0x16f8 <main+0x880>
    1670:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    1674:	8f 3f       	cpi	r24, 0xFF	; 255
    1676:	b1 f5       	brne	.+108    	; 0x16e4 <main+0x86c>
    1678:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <adc_scan_state>
    167c:	10 92 0d 01 	sts	0x010D, r1	; 0x80010d <alarm_mask_copy>
    1680:	90 e0       	ldi	r25, 0x00	; 0
    1682:	80 e0       	ldi	r24, 0x00	; 0
    1684:	fc 01       	movw	r30, r24
    1686:	ee 0f       	add	r30, r30
    1688:	ff 1f       	adc	r31, r31
    168a:	eb 5f       	subi	r30, 0xFB	; 251
    168c:	fe 4f       	sbci	r31, 0xFE	; 254
    168e:	20 81       	ld	r18, Z
    1690:	31 81       	ldd	r19, Z+1	; 0x01
    1692:	30 93 0e 01 	sts	0x010E, r19	; 0x80010e <adc_temp_val>
    1696:	11 82       	std	Z+1, r1	; 0x01
    1698:	10 82       	st	Z, r1
    169a:	20 91 42 01 	lds	r18, 0x0142	; 0x800142 <task_flags>
    169e:	23 ff       	sbrs	r18, 3
    16a0:	02 c0       	rjmp	.+4      	; 0x16a6 <main+0x82e>
    16a2:	0c 94 b7 14 	jmp	0x296e	; 0x296e <main+0x1af6>
    16a6:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    16aa:	fc 01       	movw	r30, r24
    16ac:	ef 5f       	subi	r30, 0xFF	; 255
    16ae:	fe 4f       	sbci	r31, 0xFE	; 254
    16b0:	20 83       	st	Z, r18
    16b2:	01 96       	adiw	r24, 0x01	; 1
    16b4:	84 30       	cpi	r24, 0x04	; 4
    16b6:	91 05       	cpc	r25, r1
    16b8:	29 f7       	brne	.-54     	; 0x1684 <main+0x80c>
    16ba:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16be:	88 60       	ori	r24, 0x08	; 8
    16c0:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16c4:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <sensor_filtered>
    16c8:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <sensor4_raw>
    16cc:	80 91 02 01 	lds	r24, 0x0102	; 0x800102 <sensor_filtered+0x1>
    16d0:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <sensor1_raw>
    16d4:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <sensor_filtered+0x2>
    16d8:	80 93 35 01 	sts	0x0135, r24	; 0x800135 <sensor2_raw>
    16dc:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <sensor_filtered+0x3>
    16e0:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <sensor3_raw>
    16e4:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16e8:	80 62       	ori	r24, 0x20	; 32
    16ea:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16ee:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16f2:	8f 7b       	andi	r24, 0xBF	; 191
    16f4:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    16f8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    16fc:	85 ff       	sbrs	r24, 5
    16fe:	1f c1       	rjmp	.+574    	; 0x193e <main+0xac6>
    1700:	90 91 c7 00 	lds	r25, 0x00C7	; 0x8000c7 <mode_code_prev>
    1704:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1708:	98 13       	cpse	r25, r24
    170a:	0c 94 e2 14 	jmp	0x29c4	; 0x29c4 <main+0x1b4c>
    170e:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    1712:	8f 3f       	cpi	r24, 0xFF	; 255
    1714:	29 f0       	breq	.+10     	; 0x1720 <main+0x8a8>
    1716:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    171a:	8f 5f       	subi	r24, 0xFF	; 255
    171c:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <btn_hold_tick>
    1720:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1724:	80 93 c7 00 	sts	0x00C7, r24	; 0x8000c7 <mode_code_prev>
    1728:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    172c:	82 30       	cpi	r24, 0x02	; 2
    172e:	21 f1       	breq	.+72     	; 0x1778 <main+0x900>
    1730:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1734:	84 30       	cpi	r24, 0x04	; 4
    1736:	01 f1       	breq	.+64     	; 0x1778 <main+0x900>
    1738:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    173c:	86 30       	cpi	r24, 0x06	; 6
    173e:	e1 f0       	breq	.+56     	; 0x1778 <main+0x900>
    1740:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    1744:	88 30       	cpi	r24, 0x08	; 8
    1746:	c1 f0       	breq	.+48     	; 0x1778 <main+0x900>
    1748:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
    174c:	81 32       	cpi	r24, 0x21	; 33
    174e:	a0 f0       	brcs	.+40     	; 0x1778 <main+0x900>
    1750:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
    1754:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    1758:	87 fd       	sbrc	r24, 7
    175a:	0e c0       	rjmp	.+28     	; 0x1778 <main+0x900>
    175c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    1760:	80 68       	ori	r24, 0x80	; 128
    1762:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    1766:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    176a:	80 fd       	sbrc	r24, 0
    176c:	05 c0       	rjmp	.+10     	; 0x1778 <main+0x900>
    176e:	40 e0       	ldi	r20, 0x00	; 0
    1770:	60 e0       	ldi	r22, 0x00	; 0
    1772:	8f e0       	ldi	r24, 0x0F	; 15
    1774:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1778:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
    177c:	83 30       	cpi	r24, 0x03	; 3
    177e:	11 f4       	brne	.+4      	; 0x1784 <main+0x90c>
    1780:	0c 94 3a 15 	jmp	0x2a74	; 0x2a74 <main+0x1bfc>
    1784:	10 f0       	brcs	.+4      	; 0x178a <main+0x912>
    1786:	0c 94 fa 14 	jmp	0x29f4	; 0x29f4 <main+0x1b7c>
    178a:	88 23       	and	r24, r24
    178c:	11 f4       	brne	.+4      	; 0x1792 <main+0x91a>
    178e:	0c 94 13 15 	jmp	0x2a26	; 0x2a26 <main+0x1bae>
    1792:	81 30       	cpi	r24, 0x01	; 1
    1794:	11 f4       	brne	.+4      	; 0x179a <main+0x922>
    1796:	0c 94 20 15 	jmp	0x2a40	; 0x2a40 <main+0x1bc8>
    179a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    179e:	80 ff       	sbrs	r24, 0
    17a0:	2d c0       	rjmp	.+90     	; 0x17fc <main+0x984>
    17a2:	82 e0       	ldi	r24, 0x02	; 2
    17a4:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    17a8:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    17ac:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    17b0:	8e 7f       	andi	r24, 0xFE	; 254
    17b2:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    17b6:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    17ba:	84 60       	ori	r24, 0x04	; 4
    17bc:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    17c0:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    17c4:	80 fd       	sbrc	r24, 0
    17c6:	13 c0       	rjmp	.+38     	; 0x17ee <main+0x976>
    17c8:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    17cc:	80 ff       	sbrs	r24, 0
    17ce:	02 c0       	rjmp	.+4      	; 0x17d4 <main+0x95c>
    17d0:	0c 94 7a 15 	jmp	0x2af4	; 0x2af4 <main+0x1c7c>
    17d4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    17d8:	82 60       	ori	r24, 0x02	; 2
    17da:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    17de:	10 92 50 01 	sts	0x0150, r1	; 0x800150 <btn_hold_cnt+0x4>
    17e2:	10 92 51 01 	sts	0x0151, r1	; 0x800151 <btn_hold_cnt+0x5>
    17e6:	10 92 52 01 	sts	0x0152, r1	; 0x800152 <btn_hold_cnt+0x6>
    17ea:	10 92 53 01 	sts	0x0153, r1	; 0x800153 <btn_hold_cnt+0x7>
    17ee:	60 91 3e 01 	lds	r22, 0x013E	; 0x80013e <state_flags>
    17f2:	66 95       	lsr	r22
    17f4:	61 70       	andi	r22, 0x01	; 1
    17f6:	87 e3       	ldi	r24, 0x37	; 55
    17f8:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    17fc:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    1800:	81 ff       	sbrs	r24, 1
    1802:	2b c0       	rjmp	.+86     	; 0x185a <main+0x9e2>
    1804:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    1808:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    180c:	8d 7f       	andi	r24, 0xFD	; 253
    180e:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    1812:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1816:	84 60       	ori	r24, 0x04	; 4
    1818:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    181c:	40 e0       	ldi	r20, 0x00	; 0
    181e:	60 e0       	ldi	r22, 0x00	; 0
    1820:	8f e0       	ldi	r24, 0x0F	; 15
    1822:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1826:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    182a:	80 ff       	sbrs	r24, 0
    182c:	02 c0       	rjmp	.+4      	; 0x1832 <main+0x9ba>
    182e:	0c 94 85 15 	jmp	0x2b0a	; 0x2b0a <main+0x1c92>
    1832:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1836:	83 30       	cpi	r24, 0x03	; 3
    1838:	10 f0       	brcs	.+4      	; 0x183e <main+0x9c6>
    183a:	0c 94 81 15 	jmp	0x2b02	; 0x2b02 <main+0x1c8a>
    183e:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    1842:	8f 5f       	subi	r24, 0xFF	; 255
    1844:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1848:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    184c:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    1850:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
    1854:	85 e0       	ldi	r24, 0x05	; 5
    1856:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    185a:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    185e:	82 ff       	sbrs	r24, 2
    1860:	2b c0       	rjmp	.+86     	; 0x18b8 <main+0xa40>
    1862:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    1866:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    186a:	8b 7f       	andi	r24, 0xFB	; 251
    186c:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    1870:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1874:	84 60       	ori	r24, 0x04	; 4
    1876:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    187a:	40 e0       	ldi	r20, 0x00	; 0
    187c:	60 e0       	ldi	r22, 0x00	; 0
    187e:	8f e0       	ldi	r24, 0x0F	; 15
    1880:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1884:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1888:	80 ff       	sbrs	r24, 0
    188a:	02 c0       	rjmp	.+4      	; 0x1890 <main+0xa18>
    188c:	0c 94 9c 15 	jmp	0x2b38	; 0x2b38 <main+0x1cc0>
    1890:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1894:	83 30       	cpi	r24, 0x03	; 3
    1896:	10 f0       	brcs	.+4      	; 0x189c <main+0xa24>
    1898:	0c 94 98 15 	jmp	0x2b30	; 0x2b30 <main+0x1cb8>
    189c:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    18a0:	8f 5f       	subi	r24, 0xFF	; 255
    18a2:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    18a6:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    18aa:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    18ae:	60 91 37 01 	lds	r22, 0x0137	; 0x800137 <frz_temp_val>
    18b2:	81 e4       	ldi	r24, 0x41	; 65
    18b4:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    18b8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    18bc:	83 ff       	sbrs	r24, 3
    18be:	1c c0       	rjmp	.+56     	; 0x18f8 <main+0xa80>
    18c0:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    18c4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    18c8:	80 fd       	sbrc	r24, 0
    18ca:	16 c0       	rjmp	.+44     	; 0x18f8 <main+0xa80>
    18cc:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    18d0:	87 7f       	andi	r24, 0xF7	; 247
    18d2:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    18d6:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    18da:	80 61       	ori	r24, 0x10	; 16
    18dc:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    18e0:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    18e4:	82 60       	ori	r24, 0x02	; 2
    18e6:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    18ea:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
    18ee:	8e 31       	cpi	r24, 0x1E	; 30
    18f0:	19 f4       	brne	.+6      	; 0x18f8 <main+0xa80>
    18f2:	81 e0       	ldi	r24, 0x01	; 1
    18f4:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    18f8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    18fc:	87 ff       	sbrs	r24, 7
    18fe:	1a c0       	rjmp	.+52     	; 0x1934 <main+0xabc>
    1900:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    1904:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1908:	80 fd       	sbrc	r24, 0
    190a:	14 c0       	rjmp	.+40     	; 0x1934 <main+0xabc>
    190c:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1910:	83 30       	cpi	r24, 0x03	; 3
    1912:	10 f0       	brcs	.+4      	; 0x1918 <main+0xaa0>
    1914:	0c 94 af 15 	jmp	0x2b5e	; 0x2b5e <main+0x1ce6>
    1918:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    191c:	8f 5f       	subi	r24, 0xFF	; 255
    191e:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1922:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
    1926:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    192a:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
    192e:	85 e0       	ldi	r24, 0x05	; 5
    1930:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1934:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1938:	8f 7d       	andi	r24, 0xDF	; 223
    193a:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    193e:	83 b7       	in	r24, 0x33	; 51
    1940:	8a 36       	cpi	r24, 0x6A	; 106
    1942:	79 f4       	brne	.+30     	; 0x1962 <main+0xaea>
    1944:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    1948:	81 11       	cpse	r24, r1
    194a:	0b c0       	rjmp	.+22     	; 0x1962 <main+0xaea>
    194c:	88 e6       	ldi	r24, 0x68	; 104
    194e:	83 bf       	out	0x33, r24	; 51
    1950:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1954:	88 23       	and	r24, r24
    1956:	29 f0       	breq	.+10     	; 0x1962 <main+0xaea>
    1958:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    195c:	81 50       	subi	r24, 0x01	; 1
    195e:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <beep_repeats>
    1962:	83 b7       	in	r24, 0x33	; 51
    1964:	88 36       	cpi	r24, 0x68	; 104
    1966:	81 f4       	brne	.+32     	; 0x1988 <main+0xb10>
    1968:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    196c:	81 11       	cpse	r24, r1
    196e:	0c c0       	rjmp	.+24     	; 0x1988 <main+0xb10>
    1970:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1974:	88 23       	and	r24, r24
    1976:	41 f0       	breq	.+16     	; 0x1988 <main+0xb10>
    1978:	40 91 a8 00 	lds	r20, 0x00A8	; 0x8000a8 <beep_repeats>
    197c:	60 91 a9 00 	lds	r22, 0x00A9	; 0x8000a9 <beep_off_saved>
    1980:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <beep_on_saved>
    1984:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1988:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
    198c:	8f 5f       	subi	r24, 0xFF	; 255
    198e:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <wdt_timeout_cnt>
    1992:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
    1996:	88 23       	and	r24, r24
    1998:	19 f0       	breq	.+6      	; 0x19a0 <main+0xb28>
    199a:	a8 95       	wdr
    199c:	10 92 27 01 	sts	0x0127, r1	; 0x800127 <wdt_clear_flag>
    19a0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    19a4:	80 ff       	sbrs	r24, 0
    19a6:	02 c0       	rjmp	.+4      	; 0x19ac <main+0xb34>
    19a8:	0c 94 b3 15 	jmp	0x2b66	; 0x2b66 <main+0x1cee>
    19ac:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    19b0:	8e 7f       	andi	r24, 0xFE	; 254
    19b2:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    19b6:	8f e3       	ldi	r24, 0x3F	; 63
    19b8:	87 bb       	out	0x17, r24	; 23
    19ba:	82 e6       	ldi	r24, 0x62	; 98
    19bc:	81 bb       	out	0x11, r24	; 17
    19be:	8f e0       	ldi	r24, 0x0F	; 15
    19c0:	81 bd       	out	0x21, r24	; 33
    19c2:	35 bc       	out	0x25, r3	; 37
    19c4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19c8:	83 fd       	sbrc	r24, 3
    19ca:	02 c0       	rjmp	.+4      	; 0x19d0 <main+0xb58>
    19cc:	0c 94 37 16 	jmp	0x2c6e	; 0x2c6e <main+0x1df6>
    19d0:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19d4:	87 7f       	andi	r24, 0xF7	; 247
    19d6:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    19da:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    19de:	80 fd       	sbrc	r24, 0
    19e0:	02 c0       	rjmp	.+4      	; 0x19e6 <main+0xb6e>
    19e2:	0c 94 2b 16 	jmp	0x2c56	; 0x2c56 <main+0x1dde>
    19e6:	ff cf       	rjmp	.-2      	; 0x19e6 <main+0xb6e>
    19e8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19ec:	81 60       	ori	r24, 0x01	; 1
    19ee:	9a cb       	rjmp	.-2252   	; 0x1124 <main+0x2ac>
    19f0:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    19f4:	8f 39       	cpi	r24, 0x9F	; 159
    19f6:	c0 f0       	brcs	.+48     	; 0x1a28 <main+0xbb0>
    19f8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    19fc:	81 60       	ori	r24, 0x01	; 1
    19fe:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a02:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1a06:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1a0a:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1a0e:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1a12:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a16:	80 61       	ori	r24, 0x10	; 16
    1a18:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1a1c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1a20:	80 61       	ori	r24, 0x10	; 16
    1a22:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1a26:	a0 cb       	rjmp	.-2240   	; 0x1168 <main+0x2f0>
    1a28:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a2c:	8e 7f       	andi	r24, 0xFE	; 254
    1a2e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a32:	a0 92 ec 00 	sts	0x00EC, r10	; 0x8000ec <door_close_cnt3>
    1a36:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1a3a:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1a3e:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1a42:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1a46:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a4a:	8f 7e       	andi	r24, 0xEF	; 239
    1a4c:	e5 cf       	rjmp	.-54     	; 0x1a18 <main+0xba0>
    1a4e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a52:	87 fd       	sbrc	r24, 7
    1a54:	89 cb       	rjmp	.-2286   	; 0x1168 <main+0x2f0>
    1a56:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1a5a:	8e 7f       	andi	r24, 0xFE	; 254
    1a5c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1a60:	8f e0       	ldi	r24, 0x0F	; 15
    1a62:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
    1a66:	d0 92 e4 00 	sts	0x00E4, r13	; 0x8000e4 <timer_16_c+0x1>
    1a6a:	c0 92 e3 00 	sts	0x00E3, r12	; 0x8000e3 <timer_16_c>
    1a6e:	d0 92 e2 00 	sts	0x00E2, r13	; 0x8000e2 <timer_16_d+0x1>
    1a72:	c0 92 e1 00 	sts	0x00E1, r12	; 0x8000e1 <timer_16_d>
    1a76:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1a7a:	8f 7e       	andi	r24, 0xEF	; 239
    1a7c:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1a80:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a84:	80 68       	ori	r24, 0x80	; 128
    1a86:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1a8a:	6e cb       	rjmp	.-2340   	; 0x1168 <main+0x2f0>
    1a8c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1a90:	82 fd       	sbrc	r24, 2
    1a92:	ee c1       	rjmp	.+988    	; 0x1e70 <main+0xff8>
    1a94:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1a98:	89 70       	andi	r24, 0x09	; 9
    1a9a:	09 f0       	breq	.+2      	; 0x1a9e <main+0xc26>
    1a9c:	69 c3       	rjmp	.+1746   	; 0x2170 <main+0x12f8>
    1a9e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1aa2:	80 fd       	sbrc	r24, 0
    1aa4:	3d c1       	rjmp	.+634    	; 0x1d20 <main+0xea8>
    1aa6:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1aaa:	85 30       	cpi	r24, 0x05	; 5
    1aac:	08 f0       	brcs	.+2      	; 0x1ab0 <main+0xc38>
    1aae:	84 e0       	ldi	r24, 0x04	; 4
    1ab0:	90 e0       	ldi	r25, 0x00	; 0
    1ab2:	fc 01       	movw	r30, r24
    1ab4:	e5 58       	subi	r30, 0x85	; 133
    1ab6:	ff 4f       	sbci	r31, 0xFF	; 255
    1ab8:	20 81       	ld	r18, Z
    1aba:	20 93 19 01 	sts	0x0119, r18	; 0x800119 <frz_damper_lo>
    1abe:	8a 58       	subi	r24, 0x8A	; 138
    1ac0:	9f 4f       	sbci	r25, 0xFF	; 255
    1ac2:	fc 01       	movw	r30, r24
    1ac4:	80 81       	ld	r24, Z
    1ac6:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    1aca:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1ace:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    1ad2:	98 17       	cp	r25, r24
    1ad4:	50 f4       	brcc	.+20     	; 0x1aea <main+0xc72>
    1ad6:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1ada:	88 60       	ori	r24, 0x08	; 8
    1adc:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1ae0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ae4:	80 62       	ori	r24, 0x20	; 32
    1ae6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1aea:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1aee:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    1af2:	89 17       	cp	r24, r25
    1af4:	70 f4       	brcc	.+28     	; 0x1b12 <main+0xc9a>
    1af6:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1afa:	83 ff       	sbrs	r24, 3
    1afc:	0a c0       	rjmp	.+20     	; 0x1b12 <main+0xc9a>
    1afe:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1b02:	87 7f       	andi	r24, 0xF7	; 247
    1b04:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1b08:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b0c:	8f 7d       	andi	r24, 0xDF	; 223
    1b0e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1b12:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1b16:	83 fd       	sbrc	r24, 3
    1b18:	0d c0       	rjmp	.+26     	; 0x1b34 <main+0xcbc>
    1b1a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1b1e:	85 ff       	sbrs	r24, 5
    1b20:	09 c0       	rjmp	.+18     	; 0x1b34 <main+0xcbc>
    1b22:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b26:	80 ff       	sbrs	r24, 0
    1b28:	fd c0       	rjmp	.+506    	; 0x1d24 <main+0xeac>
    1b2a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b2e:	8f 7d       	andi	r24, 0xDF	; 223
    1b30:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1b34:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1b38:	80 fd       	sbrc	r24, 0
    1b3a:	f8 c0       	rjmp	.+496    	; 0x1d2c <main+0xeb4>
    1b3c:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1b40:	85 30       	cpi	r24, 0x05	; 5
    1b42:	08 f0       	brcs	.+2      	; 0x1b46 <main+0xcce>
    1b44:	84 e0       	ldi	r24, 0x04	; 4
    1b46:	90 e0       	ldi	r25, 0x00	; 0
    1b48:	fc 01       	movw	r30, r24
    1b4a:	ef 58       	subi	r30, 0x8F	; 143
    1b4c:	ff 4f       	sbci	r31, 0xFF	; 255
    1b4e:	20 81       	ld	r18, Z
    1b50:	20 93 17 01 	sts	0x0117, r18	; 0x800117 <frz_fan_lo>
    1b54:	84 59       	subi	r24, 0x94	; 148
    1b56:	9f 4f       	sbci	r25, 0xFF	; 255
    1b58:	fc 01       	movw	r30, r24
    1b5a:	80 81       	ld	r24, Z
    1b5c:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    1b60:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1b64:	82 fd       	sbrc	r24, 2
    1b66:	e4 c0       	rjmp	.+456    	; 0x1d30 <main+0xeb8>
    1b68:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1b6c:	80 ff       	sbrs	r24, 0
    1b6e:	e0 c0       	rjmp	.+448    	; 0x1d30 <main+0xeb8>
    1b70:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1b74:	85 fd       	sbrc	r24, 5
    1b76:	dc c0       	rjmp	.+440    	; 0x1d30 <main+0xeb8>
    1b78:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1b7c:	80 ff       	sbrs	r24, 0
    1b7e:	11 c0       	rjmp	.+34     	; 0x1ba2 <main+0xd2a>
    1b80:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1b84:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    1b88:	98 17       	cp	r25, r24
    1b8a:	58 f0       	brcs	.+22     	; 0x1ba2 <main+0xd2a>
    1b8c:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    1b90:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    1b94:	89 2b       	or	r24, r25
    1b96:	29 f4       	brne	.+10     	; 0x1ba2 <main+0xd2a>
    1b98:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1b9c:	82 60       	ori	r24, 0x02	; 2
    1b9e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1ba2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ba6:	80 ff       	sbrs	r24, 0
    1ba8:	06 c0       	rjmp	.+12     	; 0x1bb6 <main+0xd3e>
    1baa:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1bae:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    1bb2:	89 17       	cp	r24, r25
    1bb4:	70 f0       	brcs	.+28     	; 0x1bd2 <main+0xd5a>
    1bb6:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1bba:	8d 7f       	andi	r24, 0xFD	; 253
    1bbc:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1bc0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1bc4:	8f 7e       	andi	r24, 0xEF	; 239
    1bc6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1bca:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    1bce:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    1bd2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1bd6:	81 ff       	sbrs	r24, 1
    1bd8:	09 c0       	rjmp	.+18     	; 0x1bec <main+0xd74>
    1bda:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1bde:	83 fd       	sbrc	r24, 3
    1be0:	cd c0       	rjmp	.+410    	; 0x1d7c <main+0xf04>
    1be2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1be6:	80 61       	ori	r24, 0x10	; 16
    1be8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1bec:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1bf0:	80 ff       	sbrs	r24, 0
    1bf2:	37 c0       	rjmp	.+110    	; 0x1c62 <main+0xdea>
    1bf4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1bf8:	81 fd       	sbrc	r24, 1
    1bfa:	33 c0       	rjmp	.+102    	; 0x1c62 <main+0xdea>
    1bfc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c00:	83 71       	andi	r24, 0x13	; 19
    1c02:	80 31       	cpi	r24, 0x10	; 16
    1c04:	a9 f4       	brne	.+42     	; 0x1c30 <main+0xdb8>
    1c06:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c0a:	87 fd       	sbrc	r24, 7
    1c0c:	bb c0       	rjmp	.+374    	; 0x1d84 <main+0xf0c>
    1c0e:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c12:	80 68       	ori	r24, 0x80	; 128
    1c14:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_flags>
    1c18:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c1c:	82 60       	ori	r24, 0x02	; 2
    1c1e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1c22:	8f e0       	ldi	r24, 0x0F	; 15
    1c24:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1c28:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    1c2c:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    1c30:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1c34:	87 fd       	sbrc	r24, 7
    1c36:	15 c0       	rjmp	.+42     	; 0x1c62 <main+0xdea>
    1c38:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1c3c:	81 fd       	sbrc	r24, 1
    1c3e:	11 c0       	rjmp	.+34     	; 0x1c62 <main+0xdea>
    1c40:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1c44:	80 fd       	sbrc	r24, 0
    1c46:	0d c0       	rjmp	.+26     	; 0x1c62 <main+0xdea>
    1c48:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c4c:	81 fd       	sbrc	r24, 1
    1c4e:	09 c0       	rjmp	.+18     	; 0x1c62 <main+0xdea>
    1c50:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1c54:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1c58:	01 96       	adiw	r24, 0x01	; 1
    1c5a:	90 93 de 00 	sts	0x00DE, r25	; 0x8000de <comp_timer_16+0x1>
    1c5e:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <comp_timer_16>
    1c62:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1c66:	88 23       	and	r24, r24
    1c68:	b9 f0       	breq	.+46     	; 0x1c98 <main+0xe20>
    1c6a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c6e:	82 71       	andi	r24, 0x12	; 18
    1c70:	80 31       	cpi	r24, 0x10	; 16
    1c72:	91 f4       	brne	.+36     	; 0x1c98 <main+0xe20>
    1c74:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1c78:	81 fd       	sbrc	r24, 1
    1c7a:	0e c0       	rjmp	.+28     	; 0x1c98 <main+0xe20>
    1c7c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c80:	80 fd       	sbrc	r24, 0
    1c82:	0a c0       	rjmp	.+20     	; 0x1c98 <main+0xe20>
    1c84:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1c88:	82 60       	ori	r24, 0x02	; 2
    1c8a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1c8e:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1c92:	81 50       	subi	r24, 0x01	; 1
    1c94:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1c98:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1c9c:	80 fd       	sbrc	r24, 0
    1c9e:	40 c2       	rjmp	.+1152   	; 0x2120 <main+0x12a8>
    1ca0:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1ca4:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1ca8:	80 3e       	cpi	r24, 0xE0	; 224
    1caa:	91 05       	cpc	r25, r1
    1cac:	c8 f0       	brcs	.+50     	; 0x1ce0 <main+0xe68>
    1cae:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cb2:	82 71       	andi	r24, 0x12	; 18
    1cb4:	80 31       	cpi	r24, 0x10	; 16
    1cb6:	a1 f4       	brne	.+40     	; 0x1ce0 <main+0xe68>
    1cb8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1cbc:	81 fd       	sbrc	r24, 1
    1cbe:	10 c0       	rjmp	.+32     	; 0x1ce0 <main+0xe68>
    1cc0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cc4:	80 fd       	sbrc	r24, 0
    1cc6:	0c c0       	rjmp	.+24     	; 0x1ce0 <main+0xe68>
    1cc8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ccc:	82 60       	ori	r24, 0x02	; 2
    1cce:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1cd2:	8f e0       	ldi	r24, 0x0F	; 15
    1cd4:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1cd8:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    1cdc:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    1ce0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ce4:	84 ff       	sbrs	r24, 4
    1ce6:	12 c0       	rjmp	.+36     	; 0x1d0c <main+0xe94>
    1ce8:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1cec:	88 23       	and	r24, r24
    1cee:	71 f0       	breq	.+28     	; 0x1d0c <main+0xe94>
    1cf0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1cf4:	81 fd       	sbrc	r24, 1
    1cf6:	0a c0       	rjmp	.+20     	; 0x1d0c <main+0xe94>
    1cf8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1cfc:	83 70       	andi	r24, 0x03	; 3
    1cfe:	83 30       	cpi	r24, 0x03	; 3
    1d00:	29 f4       	brne	.+10     	; 0x1d0c <main+0xe94>
    1d02:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d06:	8d 7f       	andi	r24, 0xFD	; 253
    1d08:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d0c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d10:	81 ff       	sbrs	r24, 1
    1d12:	40 c0       	rjmp	.+128    	; 0x1d94 <main+0xf1c>
    1d14:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d18:	8e 7f       	andi	r24, 0xFE	; 254
    1d1a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d1e:	3a c0       	rjmp	.+116    	; 0x1d94 <main+0xf1c>
    1d20:	84 e0       	ldi	r24, 0x04	; 4
    1d22:	c3 ce       	rjmp	.-634    	; 0x1aaa <main+0xc32>
    1d24:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d28:	80 62       	ori	r24, 0x20	; 32
    1d2a:	02 cf       	rjmp	.-508    	; 0x1b30 <main+0xcb8>
    1d2c:	84 e0       	ldi	r24, 0x04	; 4
    1d2e:	08 cf       	rjmp	.-496    	; 0x1b40 <main+0xcc8>
    1d30:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d34:	80 ff       	sbrs	r24, 0
    1d36:	07 c0       	rjmp	.+14     	; 0x1d46 <main+0xece>
    1d38:	90 91 16 01 	lds	r25, 0x0116	; 0x800116 <frz_fan_hi>
    1d3c:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1d40:	98 17       	cp	r25, r24
    1d42:	08 f0       	brcs	.+2      	; 0x1d46 <main+0xece>
    1d44:	38 cf       	rjmp	.-400    	; 0x1bb6 <main+0xd3e>
    1d46:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d4a:	84 ff       	sbrs	r24, 4
    1d4c:	0c c0       	rjmp	.+24     	; 0x1d66 <main+0xeee>
    1d4e:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    1d52:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    1d56:	89 2b       	or	r24, r25
    1d58:	31 f0       	breq	.+12     	; 0x1d66 <main+0xeee>
    1d5a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1d5e:	8d 7f       	andi	r24, 0xFD	; 253
    1d60:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1d64:	36 cf       	rjmp	.-404    	; 0x1bd2 <main+0xd5a>
    1d66:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1d6a:	82 60       	ori	r24, 0x02	; 2
    1d6c:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1d70:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d74:	8f 7e       	andi	r24, 0xEF	; 239
    1d76:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1d7a:	2b cf       	rjmp	.-426    	; 0x1bd2 <main+0xd5a>
    1d7c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d80:	8f 7e       	andi	r24, 0xEF	; 239
    1d82:	32 cf       	rjmp	.-412    	; 0x1be8 <main+0xd70>
    1d84:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1d88:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1d8c:	88 37       	cpi	r24, 0x78	; 120
    1d8e:	91 05       	cpc	r25, r1
    1d90:	08 f0       	brcs	.+2      	; 0x1d94 <main+0xf1c>
    1d92:	4e cf       	rjmp	.-356    	; 0x1c30 <main+0xdb8>
    1d94:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1d98:	80 ff       	sbrs	r24, 0
    1d9a:	1d c0       	rjmp	.+58     	; 0x1dd6 <main+0xf5e>
    1d9c:	10 92 e8 00 	sts	0x00E8, r1	; 0x8000e8 <timer_16_a+0x1>
    1da0:	10 92 e7 00 	sts	0x00E7, r1	; 0x8000e7 <timer_16_a>
    1da4:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
    1da8:	88 23       	and	r24, r24
    1daa:	61 f0       	breq	.+24     	; 0x1dc4 <main+0xf4c>
    1dac:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1db0:	80 33       	cpi	r24, 0x30	; 48
    1db2:	88 f4       	brcc	.+34     	; 0x1dd6 <main+0xf5e>
    1db4:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
    1db8:	81 11       	cpse	r24, r1
    1dba:	0d c0       	rjmp	.+26     	; 0x1dd6 <main+0xf5e>
    1dbc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1dc0:	89 70       	andi	r24, 0x09	; 9
    1dc2:	49 f4       	brne	.+18     	; 0x1dd6 <main+0xf5e>
    1dc4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1dc8:	8e 7f       	andi	r24, 0xFE	; 254
    1dca:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    1dce:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    1dd2:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    1dd6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1dda:	85 ff       	sbrs	r24, 5
    1ddc:	1d c0       	rjmp	.+58     	; 0x1e18 <main+0xfa0>
    1dde:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
    1de2:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
    1de6:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
    1dea:	88 23       	and	r24, r24
    1dec:	61 f0       	breq	.+24     	; 0x1e06 <main+0xf8e>
    1dee:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    1df2:	80 33       	cpi	r24, 0x30	; 48
    1df4:	88 f4       	brcc	.+34     	; 0x1e18 <main+0xfa0>
    1df6:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
    1dfa:	81 11       	cpse	r24, r1
    1dfc:	0d c0       	rjmp	.+26     	; 0x1e18 <main+0xfa0>
    1dfe:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1e02:	89 70       	andi	r24, 0x09	; 9
    1e04:	49 f4       	brne	.+18     	; 0x1e18 <main+0xfa0>
    1e06:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e0a:	8f 7d       	andi	r24, 0xDF	; 223
    1e0c:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    1e10:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1e14:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1e18:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e1c:	8c 70       	andi	r24, 0x0C	; 12
    1e1e:	41 f5       	brne	.+80     	; 0x1e70 <main+0xff8>
    1e20:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e24:	85 fd       	sbrc	r24, 5
    1e26:	24 c0       	rjmp	.+72     	; 0x1e70 <main+0xff8>
    1e28:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <defrost_counter>
    1e2c:	80 91 d0 00 	lds	r24, 0x00D0	; 0x8000d0 <stage_timeout_val>
    1e30:	98 17       	cp	r25, r24
    1e32:	f0 f0       	brcs	.+60     	; 0x1e70 <main+0xff8>
    1e34:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1e38:	80 ff       	sbrs	r24, 0
    1e3a:	1a c0       	rjmp	.+52     	; 0x1e70 <main+0xff8>
    1e3c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e40:	81 72       	andi	r24, 0x21	; 33
    1e42:	b1 f4       	brne	.+44     	; 0x1e70 <main+0xff8>
    1e44:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1e48:	86 fd       	sbrc	r24, 6
    1e4a:	12 c0       	rjmp	.+36     	; 0x1e70 <main+0xff8>
    1e4c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e50:	84 60       	ori	r24, 0x04	; 4
    1e52:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1e56:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1e5a:	81 7f       	andi	r24, 0xF1	; 241
    1e5c:	82 60       	ori	r24, 0x02	; 2
    1e5e:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1e62:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e66:	82 ff       	sbrs	r24, 2
    1e68:	02 c2       	rjmp	.+1028   	; 0x226e <main+0x13f6>
    1e6a:	85 e0       	ldi	r24, 0x05	; 5
    1e6c:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
    1e70:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e74:	82 ff       	sbrs	r24, 2
    1e76:	23 c1       	rjmp	.+582    	; 0x20be <main+0x1246>
    1e78:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e7c:	8c 7f       	andi	r24, 0xFC	; 252
    1e7e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1e82:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    1e86:	e5 30       	cpi	r30, 0x05	; 5
    1e88:	08 f0       	brcs	.+2      	; 0x1e8c <main+0x1014>
    1e8a:	e4 e0       	ldi	r30, 0x04	; 4
    1e8c:	f0 e0       	ldi	r31, 0x00	; 0
    1e8e:	e0 58       	subi	r30, 0x80	; 128
    1e90:	ff 4f       	sbci	r31, 0xFF	; 255
    1e92:	80 81       	ld	r24, Z
    1e94:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    1e98:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    1e9c:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    1ea0:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ea4:	e5 30       	cpi	r30, 0x05	; 5
    1ea6:	08 f0       	brcs	.+2      	; 0x1eaa <main+0x1032>
    1ea8:	e4 e0       	ldi	r30, 0x04	; 4
    1eaa:	f0 e0       	ldi	r31, 0x00	; 0
    1eac:	ef 58       	subi	r30, 0x8F	; 143
    1eae:	ff 4f       	sbci	r31, 0xFF	; 255
    1eb0:	80 81       	ld	r24, Z
    1eb2:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    1eb6:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1eba:	e5 30       	cpi	r30, 0x05	; 5
    1ebc:	08 f0       	brcs	.+2      	; 0x1ec0 <main+0x1048>
    1ebe:	e4 e0       	ldi	r30, 0x04	; 4
    1ec0:	f0 e0       	ldi	r31, 0x00	; 0
    1ec2:	e4 59       	subi	r30, 0x94	; 148
    1ec4:	ff 4f       	sbci	r31, 0xFF	; 255
    1ec6:	80 81       	ld	r24, Z
    1ec8:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    1ecc:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ed0:	e5 30       	cpi	r30, 0x05	; 5
    1ed2:	08 f0       	brcs	.+2      	; 0x1ed6 <main+0x105e>
    1ed4:	e4 e0       	ldi	r30, 0x04	; 4
    1ed6:	f0 e0       	ldi	r31, 0x00	; 0
    1ed8:	e5 58       	subi	r30, 0x85	; 133
    1eda:	ff 4f       	sbci	r31, 0xFF	; 255
    1edc:	80 81       	ld	r24, Z
    1ede:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    1ee2:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    1ee6:	e5 30       	cpi	r30, 0x05	; 5
    1ee8:	08 f0       	brcs	.+2      	; 0x1eec <main+0x1074>
    1eea:	e4 e0       	ldi	r30, 0x04	; 4
    1eec:	f0 e0       	ldi	r31, 0x00	; 0
    1eee:	ea 58       	subi	r30, 0x8A	; 138
    1ef0:	ff 4f       	sbci	r31, 0xFF	; 255
    1ef2:	80 81       	ld	r24, Z
    1ef4:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    1ef8:	90 91 36 01 	lds	r25, 0x0136	; 0x800136 <sensor1_raw>
    1efc:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    1f00:	89 17       	cp	r24, r25
    1f02:	08 f0       	brcs	.+2      	; 0x1f06 <main+0x108e>
    1f04:	b7 c1       	rjmp	.+878    	; 0x2274 <main+0x13fc>
    1f06:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    1f0a:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
    1f0e:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
    1f12:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f16:	81 7f       	andi	r24, 0xF1	; 241
    1f18:	82 60       	ori	r24, 0x02	; 2
    1f1a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1f1e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f22:	86 70       	andi	r24, 0x06	; 6
    1f24:	82 30       	cpi	r24, 0x02	; 2
    1f26:	21 f5       	brne	.+72     	; 0x1f70 <main+0x10f8>
    1f28:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1f2c:	83 fd       	sbrc	r24, 3
    1f2e:	b4 c1       	rjmp	.+872    	; 0x2298 <main+0x1420>
    1f30:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f34:	85 60       	ori	r24, 0x05	; 5
    1f36:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f3a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f3e:	8f 7e       	andi	r24, 0xEF	; 239
    1f40:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f44:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1f48:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    1f4c:	98 17       	cp	r25, r24
    1f4e:	28 f4       	brcc	.+10     	; 0x1f5a <main+0x10e2>
    1f50:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f54:	80 62       	ori	r24, 0x20	; 32
    1f56:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f5a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1f5e:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    1f62:	89 17       	cp	r24, r25
    1f64:	28 f4       	brcc	.+10     	; 0x1f70 <main+0x10f8>
    1f66:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f6a:	8f 7d       	andi	r24, 0xDF	; 223
    1f6c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f70:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1f74:	8c 7f       	andi	r24, 0xFC	; 252
    1f76:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1f7a:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1f7e:	8f 39       	cpi	r24, 0x9F	; 159
    1f80:	20 f0       	brcs	.+8      	; 0x1f8a <main+0x1112>
    1f82:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1f86:	84 ff       	sbrs	r24, 4
    1f88:	18 c0       	rjmp	.+48     	; 0x1fba <main+0x1142>
    1f8a:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    1f8e:	88 23       	and	r24, r24
    1f90:	a1 f0       	breq	.+40     	; 0x1fba <main+0x1142>
    1f92:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f96:	82 ff       	sbrs	r24, 2
    1f98:	10 c0       	rjmp	.+32     	; 0x1fba <main+0x1142>
    1f9a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1f9e:	81 7f       	andi	r24, 0xF1	; 241
    1fa0:	84 60       	ori	r24, 0x04	; 4
    1fa2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1fa6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1faa:	8a 7f       	andi	r24, 0xFA	; 250
    1fac:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1fb0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fb4:	88 60       	ori	r24, 0x08	; 8
    1fb6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1fba:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1fbe:	82 ff       	sbrs	r24, 2
    1fc0:	1e c0       	rjmp	.+60     	; 0x1ffe <main+0x1186>
    1fc2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1fc6:	84 fd       	sbrc	r24, 4
    1fc8:	1a c0       	rjmp	.+52     	; 0x1ffe <main+0x1186>
    1fca:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1fce:	82 fd       	sbrc	r24, 2
    1fd0:	04 c0       	rjmp	.+8      	; 0x1fda <main+0x1162>
    1fd2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1fd6:	80 fd       	sbrc	r24, 0
    1fd8:	12 c0       	rjmp	.+36     	; 0x1ffe <main+0x1186>
    1fda:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    1fde:	84 30       	cpi	r24, 0x04	; 4
    1fe0:	08 f0       	brcs	.+2      	; 0x1fe4 <main+0x116c>
    1fe2:	63 c1       	rjmp	.+710    	; 0x22aa <main+0x1432>
    1fe4:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1fe8:	8f 39       	cpi	r24, 0x9F	; 159
    1fea:	48 f4       	brcc	.+18     	; 0x1ffe <main+0x1186>
    1fec:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    1ff0:	81 11       	cpse	r24, r1
    1ff2:	05 c0       	rjmp	.+10     	; 0x1ffe <main+0x1186>
    1ff4:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    1ff8:	8f 5f       	subi	r24, 0xFF	; 255
    1ffa:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    1ffe:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2002:	81 7f       	andi	r24, 0xF1	; 241
    2004:	88 60       	ori	r24, 0x08	; 8
    2006:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    200a:	a0 92 14 01 	sts	0x0114, r10	; 0x800114 <defrost_work_state>
    200e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2012:	82 7c       	andi	r24, 0xC2	; 194
    2014:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2018:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    201c:	82 fd       	sbrc	r24, 2
    201e:	52 c1       	rjmp	.+676    	; 0x22c4 <main+0x144c>
    2020:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2024:	81 60       	ori	r24, 0x01	; 1
    2026:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    202a:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    202e:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    2032:	98 17       	cp	r25, r24
    2034:	c0 f0       	brcs	.+48     	; 0x2066 <main+0x11ee>
    2036:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    203a:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    203e:	89 2b       	or	r24, r25
    2040:	91 f4       	brne	.+36     	; 0x2066 <main+0x11ee>
    2042:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2046:	8c 70       	andi	r24, 0x0C	; 12
    2048:	71 f0       	breq	.+28     	; 0x2066 <main+0x11ee>
    204a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    204e:	83 fd       	sbrc	r24, 3
    2050:	3d c1       	rjmp	.+634    	; 0x22cc <main+0x1454>
    2052:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2056:	80 61       	ori	r24, 0x10	; 16
    2058:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    205c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2060:	80 62       	ori	r24, 0x20	; 32
    2062:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2066:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    206a:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    206e:	89 17       	cp	r24, r25
    2070:	68 f0       	brcs	.+26     	; 0x208c <main+0x1214>
    2072:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2076:	8c 70       	andi	r24, 0x0C	; 12
    2078:	49 f0       	breq	.+18     	; 0x208c <main+0x1214>
    207a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    207e:	8f 7c       	andi	r24, 0xCF	; 207
    2080:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2084:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    2088:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    208c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2090:	8c 7f       	andi	r24, 0xFC	; 252
    2092:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2096:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    209a:	88 23       	and	r24, r24
    209c:	09 f4       	brne	.+2      	; 0x20a0 <main+0x1228>
    209e:	1a c1       	rjmp	.+564    	; 0x22d4 <main+0x145c>
    20a0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20a4:	83 ff       	sbrs	r24, 3
    20a6:	0b c0       	rjmp	.+22     	; 0x20be <main+0x1246>
    20a8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20ac:	81 7f       	andi	r24, 0xF1	; 241
    20ae:	88 60       	ori	r24, 0x08	; 8
    20b0:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    20b4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    20b8:	82 7f       	andi	r24, 0xF2	; 242
    20ba:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    20be:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    20c2:	83 30       	cpi	r24, 0x03	; 3
    20c4:	09 f0       	breq	.+2      	; 0x20c8 <main+0x1250>
    20c6:	4f c1       	rjmp	.+670    	; 0x2366 <main+0x14ee>
    20c8:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    20cc:	83 30       	cpi	r24, 0x03	; 3
    20ce:	09 f0       	breq	.+2      	; 0x20d2 <main+0x125a>
    20d0:	4a c1       	rjmp	.+660    	; 0x2366 <main+0x14ee>
    20d2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    20d6:	89 70       	andi	r24, 0x09	; 9
    20d8:	09 f0       	breq	.+2      	; 0x20dc <main+0x1264>
    20da:	45 c1       	rjmp	.+650    	; 0x2366 <main+0x14ee>
    20dc:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20e0:	80 62       	ori	r24, 0x20	; 32
    20e2:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20e6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    20ea:	81 ff       	sbrs	r24, 1
    20ec:	40 c1       	rjmp	.+640    	; 0x236e <main+0x14f6>
    20ee:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    20f2:	80 64       	ori	r24, 0x40	; 64
    20f4:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20f8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    20fc:	80 ff       	sbrs	r24, 0
    20fe:	2e c8       	rjmp	.-4004   	; 0x115c <main+0x2e4>
    2100:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2104:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    2108:	89 2b       	or	r24, r25
    210a:	29 f0       	breq	.+10     	; 0x2116 <main+0x129e>
    210c:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2110:	8b 34       	cpi	r24, 0x4B	; 75
    2112:	08 f0       	brcs	.+2      	; 0x2116 <main+0x129e>
    2114:	23 c8       	rjmp	.-4026   	; 0x115c <main+0x2e4>
    2116:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    211a:	84 60       	ori	r24, 0x04	; 4
    211c:	0c 94 92 08 	jmp	0x1124	; 0x1124 <main+0x2ac>
    2120:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    2124:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    2128:	88 37       	cpi	r24, 0x78	; 120
    212a:	91 05       	cpc	r25, r1
    212c:	08 f4       	brcc	.+2      	; 0x2130 <main+0x12b8>
    212e:	d8 cd       	rjmp	.-1104   	; 0x1ce0 <main+0xe68>
    2130:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2134:	82 71       	andi	r24, 0x12	; 18
    2136:	80 31       	cpi	r24, 0x10	; 16
    2138:	09 f0       	breq	.+2      	; 0x213c <main+0x12c4>
    213a:	d2 cd       	rjmp	.-1116   	; 0x1ce0 <main+0xe68>
    213c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2140:	81 fd       	sbrc	r24, 1
    2142:	ce cd       	rjmp	.-1124   	; 0x1ce0 <main+0xe68>
    2144:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2148:	80 fd       	sbrc	r24, 0
    214a:	ca cd       	rjmp	.-1132   	; 0x1ce0 <main+0xe68>
    214c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2150:	82 60       	ori	r24, 0x02	; 2
    2152:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2156:	8f e0       	ldi	r24, 0x0F	; 15
    2158:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    215c:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    2160:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2164:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    2168:	8e 7f       	andi	r24, 0xFE	; 254
    216a:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    216e:	b8 cd       	rjmp	.-1168   	; 0x1ce0 <main+0xe68>
    2170:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    2174:	e5 30       	cpi	r30, 0x05	; 5
    2176:	08 f0       	brcs	.+2      	; 0x217a <main+0x1302>
    2178:	e4 e0       	ldi	r30, 0x04	; 4
    217a:	f0 e0       	ldi	r31, 0x00	; 0
    217c:	e0 58       	subi	r30, 0x80	; 128
    217e:	ff 4f       	sbci	r31, 0xFF	; 255
    2180:	80 81       	ld	r24, Z
    2182:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    2186:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    218a:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    218e:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2192:	e5 30       	cpi	r30, 0x05	; 5
    2194:	08 f0       	brcs	.+2      	; 0x2198 <main+0x1320>
    2196:	e4 e0       	ldi	r30, 0x04	; 4
    2198:	f0 e0       	ldi	r31, 0x00	; 0
    219a:	ef 58       	subi	r30, 0x8F	; 143
    219c:	ff 4f       	sbci	r31, 0xFF	; 255
    219e:	80 81       	ld	r24, Z
    21a0:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    21a4:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21a8:	e5 30       	cpi	r30, 0x05	; 5
    21aa:	08 f0       	brcs	.+2      	; 0x21ae <main+0x1336>
    21ac:	e4 e0       	ldi	r30, 0x04	; 4
    21ae:	f0 e0       	ldi	r31, 0x00	; 0
    21b0:	e4 59       	subi	r30, 0x94	; 148
    21b2:	ff 4f       	sbci	r31, 0xFF	; 255
    21b4:	80 81       	ld	r24, Z
    21b6:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    21ba:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21be:	e5 30       	cpi	r30, 0x05	; 5
    21c0:	08 f0       	brcs	.+2      	; 0x21c4 <main+0x134c>
    21c2:	e4 e0       	ldi	r30, 0x04	; 4
    21c4:	f0 e0       	ldi	r31, 0x00	; 0
    21c6:	e5 58       	subi	r30, 0x85	; 133
    21c8:	ff 4f       	sbci	r31, 0xFF	; 255
    21ca:	80 81       	ld	r24, Z
    21cc:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    21d0:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21d4:	e5 30       	cpi	r30, 0x05	; 5
    21d6:	08 f0       	brcs	.+2      	; 0x21da <main+0x1362>
    21d8:	e4 e0       	ldi	r30, 0x04	; 4
    21da:	f0 e0       	ldi	r31, 0x00	; 0
    21dc:	ea 58       	subi	r30, 0x8A	; 138
    21de:	ff 4f       	sbci	r31, 0xFF	; 255
    21e0:	80 81       	ld	r24, Z
    21e2:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    21e6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    21ea:	86 7d       	andi	r24, 0xD6	; 214
    21ec:	81 60       	ori	r24, 0x01	; 1
    21ee:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    21f2:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
    21f6:	88 23       	and	r24, r24
    21f8:	89 f0       	breq	.+34     	; 0x221c <main+0x13a4>
    21fa:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
    21fe:	81 11       	cpse	r24, r1
    2200:	0d c0       	rjmp	.+26     	; 0x221c <main+0x13a4>
    2202:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2206:	8a 7e       	andi	r24, 0xEA	; 234
    2208:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    220c:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    2210:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2214:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    2218:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    221c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2220:	80 ff       	sbrs	r24, 0
    2222:	1d c0       	rjmp	.+58     	; 0x225e <main+0x13e6>
    2224:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2228:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    222c:	89 2b       	or	r24, r25
    222e:	21 f0       	breq	.+8      	; 0x2238 <main+0x13c0>
    2230:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2234:	8b 34       	cpi	r24, 0x4B	; 75
    2236:	98 f4       	brcc	.+38     	; 0x225e <main+0x13e6>
    2238:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    223c:	84 60       	ori	r24, 0x04	; 4
    223e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2242:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2246:	80 ff       	sbrs	r24, 0
    2248:	0e c0       	rjmp	.+28     	; 0x2266 <main+0x13ee>
    224a:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    224e:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2252:	89 2b       	or	r24, r25
    2254:	41 f4       	brne	.+16     	; 0x2266 <main+0x13ee>
    2256:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    225a:	80 61       	ori	r24, 0x10	; 16
    225c:	5e cd       	rjmp	.-1348   	; 0x1d1a <main+0xea2>
    225e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2262:	8b 7f       	andi	r24, 0xFB	; 251
    2264:	ec cf       	rjmp	.-40     	; 0x223e <main+0x13c6>
    2266:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    226a:	8f 7e       	andi	r24, 0xEF	; 239
    226c:	56 cd       	rjmp	.-1364   	; 0x1d1a <main+0xea2>
    226e:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    2272:	fe cd       	rjmp	.-1028   	; 0x1e70 <main+0xff8>
    2274:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2278:	81 7f       	andi	r24, 0xF1	; 241
    227a:	84 60       	ori	r24, 0x04	; 4
    227c:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2280:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2284:	8a 7c       	andi	r24, 0xCA	; 202
    2286:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    228a:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    228e:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2292:	60 92 14 01 	sts	0x0114, r6	; 0x800114 <defrost_work_state>
    2296:	43 ce       	rjmp	.-890    	; 0x1f1e <main+0x10a6>
    2298:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    229c:	81 60       	ori	r24, 0x01	; 1
    229e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22a2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22a6:	8b 7e       	andi	r24, 0xEB	; 235
    22a8:	4b ce       	rjmp	.-874    	; 0x1f40 <main+0x10c8>
    22aa:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    22ae:	8f 39       	cpi	r24, 0x9F	; 159
    22b0:	08 f4       	brcc	.+2      	; 0x22b4 <main+0x143c>
    22b2:	a5 ce       	rjmp	.-694    	; 0x1ffe <main+0x1186>
    22b4:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    22b8:	88 23       	and	r24, r24
    22ba:	09 f4       	brne	.+2      	; 0x22be <main+0x1446>
    22bc:	a0 ce       	rjmp	.-704    	; 0x1ffe <main+0x1186>
    22be:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <defrost_retry_cnt>
    22c2:	9d ce       	rjmp	.-710    	; 0x1ffe <main+0x1186>
    22c4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22c8:	8e 7f       	andi	r24, 0xFE	; 254
    22ca:	ad ce       	rjmp	.-678    	; 0x2026 <main+0x11ae>
    22cc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22d0:	8f 7e       	andi	r24, 0xEF	; 239
    22d2:	c2 ce       	rjmp	.-636    	; 0x2058 <main+0x11e0>
    22d4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22d8:	83 ff       	sbrs	r24, 3
    22da:	f1 ce       	rjmp	.-542    	; 0x20be <main+0x1246>
    22dc:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22e0:	87 7f       	andi	r24, 0xF7	; 247
    22e2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    22e6:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    22ea:	83 7f       	andi	r24, 0xF3	; 243
    22ec:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    22f0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22f4:	8f 7d       	andi	r24, 0xDF	; 223
    22f6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22fa:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
    22fe:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
    2302:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
    2306:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    230a:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <frz_exit_thr>
    230e:	98 17       	cp	r25, r24
    2310:	e0 f0       	brcs	.+56     	; 0x234a <main+0x14d2>
    2312:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    2316:	8a 38       	cpi	r24, 0x8A	; 138
    2318:	c0 f0       	brcs	.+48     	; 0x234a <main+0x14d2>
    231a:	10 92 d1 00 	sts	0x00D1, r1	; 0x8000d1 <precool_time_val>
    231e:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <comp_run_min>
    2322:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2326:	8f 7c       	andi	r24, 0xCF	; 207
    2328:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    232c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2330:	82 fd       	sbrc	r24, 2
    2332:	15 c0       	rjmp	.+42     	; 0x235e <main+0x14e6>
    2334:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2338:	81 60       	ori	r24, 0x01	; 1
    233a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    233e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2342:	8b 7f       	andi	r24, 0xFB	; 251
    2344:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2348:	ba ce       	rjmp	.-652    	; 0x20be <main+0x1246>
    234a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    234e:	82 50       	subi	r24, 0x02	; 2
    2350:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    2354:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    2358:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    235c:	e2 cf       	rjmp	.-60     	; 0x2322 <main+0x14aa>
    235e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2362:	8e 7f       	andi	r24, 0xFE	; 254
    2364:	ea cf       	rjmp	.-44     	; 0x233a <main+0x14c2>
    2366:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    236a:	8f 7d       	andi	r24, 0xDF	; 223
    236c:	ba ce       	rjmp	.-652    	; 0x20e2 <main+0x126a>
    236e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2372:	8f 7b       	andi	r24, 0xBF	; 191
    2374:	bf ce       	rjmp	.-642    	; 0x20f4 <main+0x127c>
    2376:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    237a:	81 60       	ori	r24, 0x01	; 1
    237c:	0c 94 e5 08 	jmp	0x11ca	; 0x11ca <main+0x352>
    2380:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2384:	84 60       	ori	r24, 0x04	; 4
    2386:	0c 94 f6 08 	jmp	0x11ec	; 0x11ec <main+0x374>
    238a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    238e:	88 60       	ori	r24, 0x08	; 8
    2390:	0c 94 07 09 	jmp	0x120e	; 0x120e <main+0x396>
    2394:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2398:	80 61       	ori	r24, 0x10	; 16
    239a:	0c 94 18 09 	jmp	0x1230	; 0x1230 <main+0x3b8>
    239e:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    23a2:	83 36       	cpi	r24, 0x63	; 99
    23a4:	10 f0       	brcs	.+4      	; 0x23aa <main+0x1532>
    23a6:	0c 94 31 09 	jmp	0x1262	; 0x1262 <main+0x3ea>
    23aa:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    23ae:	8f 7b       	andi	r24, 0xBF	; 191
    23b0:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    23b4:	50 92 f7 00 	sts	0x00F7, r5	; 0x8000f7 <high_temp_mute>
    23b8:	0c 94 31 09 	jmp	0x1262	; 0x1262 <main+0x3ea>
    23bc:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    23c0:	8b 7f       	andi	r24, 0xFB	; 251
    23c2:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    23c6:	0c 94 62 09 	jmp	0x12c4	; 0x12c4 <main+0x44c>
    23ca:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    23ce:	80 68       	ori	r24, 0x80	; 128
    23d0:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    23d4:	40 92 30 01 	sts	0x0130, r4	; 0x800130 <defrost_retry_cnt>
    23d8:	0c 94 6d 09 	jmp	0x12da	; 0x12da <main+0x462>
    23dc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    23e0:	89 7f       	andi	r24, 0xF9	; 249
    23e2:	0c 94 a0 09 	jmp	0x1340	; 0x1340 <main+0x4c8>
    23e6:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    23ea:	8e 7f       	andi	r24, 0xFE	; 254
    23ec:	0c 94 b0 09 	jmp	0x1360	; 0x1360 <main+0x4e8>
    23f0:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    23f4:	8d 7f       	andi	r24, 0xFD	; 253
    23f6:	0c 94 d8 09 	jmp	0x13b0	; 0x13b0 <main+0x538>
    23fa:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    23fe:	82 60       	ori	r24, 0x02	; 2
    2400:	1b c8       	rjmp	.-4042   	; 0x1438 <main+0x5c0>
    2402:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2406:	82 60       	ori	r24, 0x02	; 2
    2408:	21 c8       	rjmp	.-4030   	; 0x144c <main+0x5d4>
    240a:	c0 93 1c 01 	sts	0x011C, r28	; 0x80011c <disp_seg>
    240e:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    2412:	c0 93 1e 01 	sts	0x011E, r28	; 0x80011e <disp_seg+0x2>
    2416:	c0 93 1f 01 	sts	0x011F, r28	; 0x80011f <disp_seg+0x3>
    241a:	c0 93 20 01 	sts	0x0120, r28	; 0x800120 <disp_seg+0x4>
    241e:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    2422:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    2426:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    242a:	b0 92 1e 01 	sts	0x011E, r11	; 0x80011e <disp_seg+0x2>
    242e:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2432:	82 30       	cpi	r24, 0x02	; 2
    2434:	49 f1       	breq	.+82     	; 0x2488 <main+0x1610>
    2436:	83 30       	cpi	r24, 0x03	; 3
    2438:	59 f1       	breq	.+86     	; 0x2490 <main+0x1618>
    243a:	81 30       	cpi	r24, 0x01	; 1
    243c:	69 f5       	brne	.+90     	; 0x2498 <main+0x1620>
    243e:	8f e0       	ldi	r24, 0x0F	; 15
    2440:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2444:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2448:	81 fd       	sbrc	r24, 1
    244a:	90 92 1f 01 	sts	0x011F, r9	; 0x80011f <disp_seg+0x3>
    244e:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2452:	82 fd       	sbrc	r24, 2
    2454:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    2458:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    245c:	80 fd       	sbrc	r24, 0
    245e:	70 92 1e 01 	sts	0x011E, r7	; 0x80011e <disp_seg+0x2>
    2462:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    2466:	81 30       	cpi	r24, 0x01	; 1
    2468:	d9 f0       	breq	.+54     	; 0x24a0 <main+0x1628>
    246a:	82 30       	cpi	r24, 0x02	; 2
    246c:	49 f1       	breq	.+82     	; 0x24c0 <main+0x1648>
    246e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2472:	81 11       	cpse	r24, r1
    2474:	f7 c0       	rjmp	.+494    	; 0x2664 <main+0x17ec>
    2476:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    247a:	8f 7e       	andi	r24, 0xEF	; 239
    247c:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2480:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2484:	80 61       	ori	r24, 0x10	; 16
    2486:	14 c0       	rjmp	.+40     	; 0x24b0 <main+0x1638>
    2488:	8f e0       	ldi	r24, 0x0F	; 15
    248a:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    248e:	da cf       	rjmp	.-76     	; 0x2444 <main+0x15cc>
    2490:	8f e0       	ldi	r24, 0x0F	; 15
    2492:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2496:	d6 cf       	rjmp	.-84     	; 0x2444 <main+0x15cc>
    2498:	8f e0       	ldi	r24, 0x0F	; 15
    249a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    249e:	d2 cf       	rjmp	.-92     	; 0x2444 <main+0x15cc>
    24a0:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24a4:	80 61       	ori	r24, 0x10	; 16
    24a6:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    24aa:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    24ae:	8f 7e       	andi	r24, 0xEF	; 239
    24b0:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    24b4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    24b8:	80 61       	ori	r24, 0x10	; 16
    24ba:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    24be:	12 c0       	rjmp	.+36     	; 0x24e4 <main+0x166c>
    24c0:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24c4:	80 61       	ori	r24, 0x10	; 16
    24c6:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    24ca:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    24ce:	80 61       	ori	r24, 0x10	; 16
    24d0:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    24d4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    24d8:	80 61       	ori	r24, 0x10	; 16
    24da:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    24de:	8f e0       	ldi	r24, 0x0F	; 15
    24e0:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    24e4:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    24e8:	81 30       	cpi	r24, 0x01	; 1
    24ea:	09 f0       	breq	.+2      	; 0x24ee <main+0x1676>
    24ec:	cd c0       	rjmp	.+410    	; 0x2688 <main+0x1810>
    24ee:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    24f2:	83 ff       	sbrs	r24, 3
    24f4:	05 c0       	rjmp	.+10     	; 0x2500 <main+0x1688>
    24f6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    24fa:	80 6e       	ori	r24, 0xE0	; 224
    24fc:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2500:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2504:	82 ff       	sbrs	r24, 2
    2506:	05 c0       	rjmp	.+10     	; 0x2512 <main+0x169a>
    2508:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    250c:	80 6e       	ori	r24, 0xE0	; 224
    250e:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2512:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2516:	80 ff       	sbrs	r24, 0
    2518:	05 c0       	rjmp	.+10     	; 0x2524 <main+0x16ac>
    251a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    251e:	80 6e       	ori	r24, 0xE0	; 224
    2520:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2524:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2528:	84 ff       	sbrs	r24, 4
    252a:	05 c0       	rjmp	.+10     	; 0x2536 <main+0x16be>
    252c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2530:	80 6e       	ori	r24, 0xE0	; 224
    2532:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2536:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    253a:	87 ff       	sbrs	r24, 7
    253c:	05 c0       	rjmp	.+10     	; 0x2548 <main+0x16d0>
    253e:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2542:	80 6e       	ori	r24, 0xE0	; 224
    2544:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2548:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    254c:	86 fd       	sbrc	r24, 6
    254e:	04 c0       	rjmp	.+8      	; 0x2558 <main+0x16e0>
    2550:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2554:	86 ff       	sbrs	r24, 6
    2556:	be c0       	rjmp	.+380    	; 0x26d4 <main+0x185c>
    2558:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    255c:	8d 7f       	andi	r24, 0xFD	; 253
    255e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2562:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2566:	88 23       	and	r24, r24
    2568:	21 f0       	breq	.+8      	; 0x2572 <main+0x16fa>
    256a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    256e:	82 ff       	sbrs	r24, 2
    2570:	05 c0       	rjmp	.+10     	; 0x257c <main+0x1704>
    2572:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2576:	81 72       	andi	r24, 0x21	; 33
    2578:	09 f4       	brne	.+2      	; 0x257c <main+0x1704>
    257a:	b0 c0       	rjmp	.+352    	; 0x26dc <main+0x1864>
    257c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2580:	82 60       	ori	r24, 0x02	; 2
    2582:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2586:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    258a:	85 ff       	sbrs	r24, 5
    258c:	ab c0       	rjmp	.+342    	; 0x26e4 <main+0x186c>
    258e:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2592:	8b 7f       	andi	r24, 0xFB	; 251
    2594:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2598:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    259c:	88 60       	ori	r24, 0x08	; 8
    259e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    25a2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    25a6:	88 60       	ori	r24, 0x08	; 8
    25a8:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    25ac:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    25b0:	88 60       	ori	r24, 0x08	; 8
    25b2:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    25b6:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    25ba:	88 60       	ori	r24, 0x08	; 8
    25bc:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    25c0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    25c4:	80 ff       	sbrs	r24, 0
    25c6:	92 c0       	rjmp	.+292    	; 0x26ec <main+0x1874>
    25c8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    25cc:	8b 7f       	andi	r24, 0xFB	; 251
    25ce:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    25d2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    25d6:	88 60       	ori	r24, 0x08	; 8
    25d8:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    25dc:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    25e0:	88 60       	ori	r24, 0x08	; 8
    25e2:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    25e6:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    25ea:	88 60       	ori	r24, 0x08	; 8
    25ec:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    25f0:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    25f4:	88 60       	ori	r24, 0x08	; 8
    25f6:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    25fa:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    25fe:	81 72       	andi	r24, 0x21	; 33
    2600:	81 32       	cpi	r24, 0x21	; 33
    2602:	09 f0       	breq	.+2      	; 0x2606 <main+0x178e>
    2604:	77 c0       	rjmp	.+238    	; 0x26f4 <main+0x187c>
    2606:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    260a:	82 30       	cpi	r24, 0x02	; 2
    260c:	09 f0       	breq	.+2      	; 0x2610 <main+0x1798>
    260e:	72 c0       	rjmp	.+228    	; 0x26f4 <main+0x187c>
    2610:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2614:	83 7f       	andi	r24, 0xF3	; 243
    2616:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    261a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    261e:	88 60       	ori	r24, 0x08	; 8
    2620:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2624:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2628:	88 60       	ori	r24, 0x08	; 8
    262a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    262e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2632:	83 7f       	andi	r24, 0xF3	; 243
    2634:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2638:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    263c:	87 7f       	andi	r24, 0xF7	; 247
    263e:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2642:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2646:	87 7f       	andi	r24, 0xF7	; 247
    2648:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    264c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2650:	88 60       	ori	r24, 0x08	; 8
    2652:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2656:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    265a:	88 60       	ori	r24, 0x08	; 8
    265c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2660:	0c 94 28 0a 	jmp	0x1450	; 0x1450 <main+0x5d8>
    2664:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2668:	80 61       	ori	r24, 0x10	; 16
    266a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    266e:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2672:	80 61       	ori	r24, 0x10	; 16
    2674:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2678:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    267c:	8f 7e       	andi	r24, 0xEF	; 239
    267e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2682:	90 92 1d 01 	sts	0x011D, r9	; 0x80011d <disp_seg+0x1>
    2686:	2e cf       	rjmp	.-420    	; 0x24e4 <main+0x166c>
    2688:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    268c:	81 11       	cpse	r24, r1
    268e:	69 cf       	rjmp	.-302    	; 0x2562 <main+0x16ea>
    2690:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2694:	8f 71       	andi	r24, 0x1F	; 31
    2696:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    269a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    269e:	8f 71       	andi	r24, 0x1F	; 31
    26a0:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    26a4:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    26a8:	8f 71       	andi	r24, 0x1F	; 31
    26aa:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    26ae:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    26b2:	8f 71       	andi	r24, 0x1F	; 31
    26b4:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    26b8:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    26bc:	8f 71       	andi	r24, 0x1F	; 31
    26be:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    26c2:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    26c6:	8f 71       	andi	r24, 0x1F	; 31
    26c8:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    26cc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26d0:	81 11       	cpse	r24, r1
    26d2:	42 cf       	rjmp	.-380    	; 0x2558 <main+0x16e0>
    26d4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    26d8:	82 60       	ori	r24, 0x02	; 2
    26da:	41 cf       	rjmp	.-382    	; 0x255e <main+0x16e6>
    26dc:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    26e0:	8d 7f       	andi	r24, 0xFD	; 253
    26e2:	4f cf       	rjmp	.-354    	; 0x2582 <main+0x170a>
    26e4:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    26e8:	8c 60       	ori	r24, 0x0C	; 12
    26ea:	59 cf       	rjmp	.-334    	; 0x259e <main+0x1726>
    26ec:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    26f0:	84 60       	ori	r24, 0x04	; 4
    26f2:	6d cf       	rjmp	.-294    	; 0x25ce <main+0x1756>
    26f4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    26f8:	85 ff       	sbrs	r24, 5
    26fa:	26 c0       	rjmp	.+76     	; 0x2748 <main+0x18d0>
    26fc:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2700:	82 30       	cpi	r24, 0x02	; 2
    2702:	11 f5       	brne	.+68     	; 0x2748 <main+0x18d0>
    2704:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2708:	83 7f       	andi	r24, 0xF3	; 243
    270a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    270e:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2712:	88 60       	ori	r24, 0x08	; 8
    2714:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2718:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    271c:	88 60       	ori	r24, 0x08	; 8
    271e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2722:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2726:	87 7f       	andi	r24, 0xF7	; 247
    2728:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    272c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2730:	84 60       	ori	r24, 0x04	; 4
    2732:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2736:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    273a:	88 60       	ori	r24, 0x08	; 8
    273c:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2740:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2744:	88 60       	ori	r24, 0x08	; 8
    2746:	80 cf       	rjmp	.-256    	; 0x2648 <main+0x17d0>
    2748:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    274c:	80 ff       	sbrs	r24, 0
    274e:	1c c0       	rjmp	.+56     	; 0x2788 <main+0x1910>
    2750:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2754:	82 30       	cpi	r24, 0x02	; 2
    2756:	c1 f4       	brne	.+48     	; 0x2788 <main+0x1910>
    2758:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    275c:	8c 60       	ori	r24, 0x0C	; 12
    275e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2762:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2766:	88 60       	ori	r24, 0x08	; 8
    2768:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    276c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2770:	88 60       	ori	r24, 0x08	; 8
    2772:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2776:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    277a:	8b 7f       	andi	r24, 0xFB	; 251
    277c:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2780:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2784:	88 60       	ori	r24, 0x08	; 8
    2786:	56 cf       	rjmp	.-340    	; 0x2634 <main+0x17bc>
    2788:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    278c:	81 72       	andi	r24, 0x21	; 33
    278e:	81 32       	cpi	r24, 0x21	; 33
    2790:	59 f5       	brne	.+86     	; 0x27e8 <main+0x1970>
    2792:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2796:	81 30       	cpi	r24, 0x01	; 1
    2798:	39 f5       	brne	.+78     	; 0x27e8 <main+0x1970>
    279a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    279e:	83 7f       	andi	r24, 0xF3	; 243
    27a0:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    27a4:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    27a8:	87 7f       	andi	r24, 0xF7	; 247
    27aa:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    27ae:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    27b2:	87 7f       	andi	r24, 0xF7	; 247
    27b4:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    27b8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    27bc:	83 7f       	andi	r24, 0xF3	; 243
    27be:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    27c2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    27c6:	87 7f       	andi	r24, 0xF7	; 247
    27c8:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    27cc:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    27d0:	87 7f       	andi	r24, 0xF7	; 247
    27d2:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    27d6:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    27da:	87 7f       	andi	r24, 0xF7	; 247
    27dc:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    27e0:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    27e4:	87 7f       	andi	r24, 0xF7	; 247
    27e6:	3a cf       	rjmp	.-396    	; 0x265c <main+0x17e4>
    27e8:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    27ec:	85 ff       	sbrs	r24, 5
    27ee:	12 c0       	rjmp	.+36     	; 0x2814 <main+0x199c>
    27f0:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    27f4:	81 30       	cpi	r24, 0x01	; 1
    27f6:	71 f4       	brne	.+28     	; 0x2814 <main+0x199c>
    27f8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    27fc:	83 7f       	andi	r24, 0xF3	; 243
    27fe:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2802:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2806:	87 7f       	andi	r24, 0xF7	; 247
    2808:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    280c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2810:	87 7f       	andi	r24, 0xF7	; 247
    2812:	85 cf       	rjmp	.-246    	; 0x271e <main+0x18a6>
    2814:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2818:	80 fd       	sbrc	r24, 0
    281a:	02 c0       	rjmp	.+4      	; 0x2820 <main+0x19a8>
    281c:	0c 94 28 0a 	jmp	0x1450	; 0x1450 <main+0x5d8>
    2820:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2824:	81 30       	cpi	r24, 0x01	; 1
    2826:	11 f0       	breq	.+4      	; 0x282c <main+0x19b4>
    2828:	0c 94 28 0a 	jmp	0x1450	; 0x1450 <main+0x5d8>
    282c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2830:	8c 60       	ori	r24, 0x0C	; 12
    2832:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2836:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    283a:	88 60       	ori	r24, 0x08	; 8
    283c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2840:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2844:	88 60       	ori	r24, 0x08	; 8
    2846:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    284a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    284e:	8b 7f       	andi	r24, 0xFB	; 251
    2850:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2854:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2858:	88 60       	ori	r24, 0x08	; 8
    285a:	b1 cf       	rjmp	.-158    	; 0x27be <main+0x1946>
    285c:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2860:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2864:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2868:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    286c:	8b 3f       	cpi	r24, 0xFB	; 251
    286e:	91 05       	cpc	r25, r1
    2870:	a1 05       	cpc	r26, r1
    2872:	b1 05       	cpc	r27, r1
    2874:	98 f1       	brcs	.+102    	; 0x28dc <main+0x1a64>
    2876:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    287a:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    287e:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2882:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2886:	89 2b       	or	r24, r25
    2888:	8a 2b       	or	r24, r26
    288a:	8b 2b       	or	r24, r27
    288c:	39 f5       	brne	.+78     	; 0x28dc <main+0x1a64>
    288e:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2892:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2896:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    289a:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    289e:	89 2b       	or	r24, r25
    28a0:	8a 2b       	or	r24, r26
    28a2:	8b 2b       	or	r24, r27
    28a4:	d9 f4       	brne	.+54     	; 0x28dc <main+0x1a64>
    28a6:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    28aa:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    28ae:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    28b2:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    28b6:	89 2b       	or	r24, r25
    28b8:	8a 2b       	or	r24, r26
    28ba:	8b 2b       	or	r24, r27
    28bc:	79 f4       	brne	.+30     	; 0x28dc <main+0x1a64>
    28be:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    28c2:	85 ff       	sbrs	r24, 5
    28c4:	02 c0       	rjmp	.+4      	; 0x28ca <main+0x1a52>
    28c6:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    28ca:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    28ce:	80 ff       	sbrs	r24, 0
    28d0:	02 c0       	rjmp	.+4      	; 0x28d6 <main+0x1a5e>
    28d2:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    28d6:	83 e0       	ldi	r24, 0x03	; 3
    28d8:	0c 94 b1 0a 	jmp	0x1562	; 0x1562 <main+0x6ea>
    28dc:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    28e0:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    28e4:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    28e8:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    28ec:	8b 3f       	cpi	r24, 0xFB	; 251
    28ee:	91 05       	cpc	r25, r1
    28f0:	a1 05       	cpc	r26, r1
    28f2:	b1 05       	cpc	r27, r1
    28f4:	10 f4       	brcc	.+4      	; 0x28fa <main+0x1a82>
    28f6:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    28fa:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    28fe:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2902:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2906:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    290a:	8b 3f       	cpi	r24, 0xFB	; 251
    290c:	91 05       	cpc	r25, r1
    290e:	a1 05       	cpc	r26, r1
    2910:	b1 05       	cpc	r27, r1
    2912:	10 f4       	brcc	.+4      	; 0x2918 <main+0x1aa0>
    2914:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    2918:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    291c:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2920:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2924:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2928:	89 2b       	or	r24, r25
    292a:	8a 2b       	or	r24, r26
    292c:	8b 2b       	or	r24, r27
    292e:	11 f0       	breq	.+4      	; 0x2934 <main+0x1abc>
    2930:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    2934:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2938:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    293c:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2940:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2944:	89 2b       	or	r24, r25
    2946:	8a 2b       	or	r24, r26
    2948:	8b 2b       	or	r24, r27
    294a:	11 f0       	breq	.+4      	; 0x2950 <main+0x1ad8>
    294c:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    2950:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2954:	80 ff       	sbrs	r24, 0
    2956:	02 c0       	rjmp	.+4      	; 0x295c <main+0x1ae4>
    2958:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    295c:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2960:	82 ff       	sbrs	r24, 2
    2962:	02 c0       	rjmp	.+4      	; 0x2968 <main+0x1af0>
    2964:	0c 94 b3 0a 	jmp	0x1566	; 0x1566 <main+0x6ee>
    2968:	81 e0       	ldi	r24, 0x01	; 1
    296a:	0c 94 b1 0a 	jmp	0x1562	; 0x1562 <main+0x6ea>
    296e:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2972:	2f 3f       	cpi	r18, 0xFF	; 255
    2974:	81 f0       	breq	.+32     	; 0x2996 <main+0x1b1e>
    2976:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    297a:	fc 01       	movw	r30, r24
    297c:	ef 5f       	subi	r30, 0xFF	; 255
    297e:	fe 4f       	sbci	r31, 0xFE	; 254
    2980:	40 81       	ld	r20, Z
    2982:	30 e0       	ldi	r19, 0x00	; 0
    2984:	2f 5f       	subi	r18, 0xFF	; 255
    2986:	3f 4f       	sbci	r19, 0xFF	; 255
    2988:	42 17       	cp	r20, r18
    298a:	13 06       	cpc	r1, r19
    298c:	21 f0       	breq	.+8      	; 0x2996 <main+0x1b1e>
    298e:	18 f0       	brcs	.+6      	; 0x2996 <main+0x1b1e>
    2990:	20 81       	ld	r18, Z
    2992:	21 50       	subi	r18, 0x01	; 1
    2994:	20 83       	st	Z, r18
    2996:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    299a:	22 23       	and	r18, r18
    299c:	11 f4       	brne	.+4      	; 0x29a2 <main+0x1b2a>
    299e:	0c 94 59 0b 	jmp	0x16b2	; 0x16b2 <main+0x83a>
    29a2:	fc 01       	movw	r30, r24
    29a4:	ef 5f       	subi	r30, 0xFF	; 255
    29a6:	fe 4f       	sbci	r31, 0xFE	; 254
    29a8:	40 81       	ld	r20, Z
    29aa:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    29ae:	21 50       	subi	r18, 0x01	; 1
    29b0:	33 0b       	sbc	r19, r19
    29b2:	42 17       	cp	r20, r18
    29b4:	13 06       	cpc	r1, r19
    29b6:	10 f0       	brcs	.+4      	; 0x29bc <main+0x1b44>
    29b8:	0c 94 59 0b 	jmp	0x16b2	; 0x16b2 <main+0x83a>
    29bc:	20 81       	ld	r18, Z
    29be:	2f 5f       	subi	r18, 0xFF	; 255
    29c0:	0c 94 58 0b 	jmp	0x16b0	; 0x16b0 <main+0x838>
    29c4:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    29c8:	8f 7d       	andi	r24, 0xDF	; 223
    29ca:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    29ce:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
    29d2:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    29d6:	8f 71       	andi	r24, 0x1F	; 31
    29d8:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    29dc:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    29e0:	8c 77       	andi	r24, 0x7C	; 124
    29e2:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    29e6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    29ea:	8f 7b       	andi	r24, 0xBF	; 191
    29ec:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    29f0:	0c 94 90 0b 	jmp	0x1720	; 0x1720 <main+0x8a8>
    29f4:	87 30       	cpi	r24, 0x07	; 7
    29f6:	09 f4       	brne	.+2      	; 0x29fa <main+0x1b82>
    29f8:	52 c0       	rjmp	.+164    	; 0x2a9e <main+0x1c26>
    29fa:	89 30       	cpi	r24, 0x09	; 9
    29fc:	09 f4       	brne	.+2      	; 0x2a00 <main+0x1b88>
    29fe:	63 c0       	rjmp	.+198    	; 0x2ac6 <main+0x1c4e>
    2a00:	85 30       	cpi	r24, 0x05	; 5
    2a02:	11 f0       	breq	.+4      	; 0x2a08 <main+0x1b90>
    2a04:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a08:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a0c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2a10:	86 ff       	sbrs	r24, 6
    2a12:	02 c0       	rjmp	.+4      	; 0x2a18 <main+0x1ba0>
    2a14:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a18:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2a1c:	80 66       	ori	r24, 0x60	; 96
    2a1e:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2a22:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a26:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a2a:	87 ff       	sbrs	r24, 7
    2a2c:	02 c0       	rjmp	.+4      	; 0x2a32 <main+0x1bba>
    2a2e:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a32:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a36:	84 68       	ori	r24, 0x84	; 132
    2a38:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    2a3c:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a40:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a44:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2a48:	86 ff       	sbrs	r24, 6
    2a4a:	0a c0       	rjmp	.+20     	; 0x2a60 <main+0x1be8>
    2a4c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2a50:	80 64       	ori	r24, 0x40	; 64
    2a52:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    2a56:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    2a5a:	8f 7b       	andi	r24, 0xBF	; 191
    2a5c:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    2a60:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a64:	85 ff       	sbrs	r24, 5
    2a66:	02 c0       	rjmp	.+4      	; 0x2a6c <main+0x1bf4>
    2a68:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a6c:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2a70:	81 62       	ori	r24, 0x21	; 33
    2a72:	e2 cf       	rjmp	.-60     	; 0x2a38 <main+0x1bc0>
    2a74:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2a78:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <cfg_val_19>
    2a7c:	81 e0       	ldi	r24, 0x01	; 1
    2a7e:	91 11       	cpse	r25, r1
    2a80:	80 e0       	ldi	r24, 0x00	; 0
    2a82:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    2a86:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2a8a:	80 62       	ori	r24, 0x20	; 32
    2a8c:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    2a90:	60 91 2f 01 	lds	r22, 0x012F	; 0x80012f <cfg_val_19>
    2a94:	89 e1       	ldi	r24, 0x19	; 25
    2a96:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    2a9a:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2a9e:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2aa2:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2aa6:	80 ff       	sbrs	r24, 0
    2aa8:	02 c0       	rjmp	.+4      	; 0x2aae <main+0x1c36>
    2aaa:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2aae:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
    2ab2:	88 60       	ori	r24, 0x08	; 8
    2ab4:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
    2ab8:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
    2abc:	81 60       	ori	r24, 0x01	; 1
    2abe:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
    2ac2:	0c 94 cd 0b 	jmp	0x179a	; 0x179a <main+0x922>
    2ac6:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
    2aca:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2ace:	61 e0       	ldi	r22, 0x01	; 1
    2ad0:	98 2f       	mov	r25, r24
    2ad2:	92 70       	andi	r25, 0x02	; 2
    2ad4:	81 fd       	sbrc	r24, 1
    2ad6:	60 e0       	ldi	r22, 0x00	; 0
    2ad8:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2adc:	8d 7f       	andi	r24, 0xFD	; 253
    2ade:	91 11       	cpse	r25, r1
    2ae0:	07 c0       	rjmp	.+14     	; 0x2af0 <main+0x1c78>
    2ae2:	92 e0       	ldi	r25, 0x02	; 2
    2ae4:	89 2b       	or	r24, r25
    2ae6:	81 60       	ori	r24, 0x01	; 1
    2ae8:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    2aec:	8b e4       	ldi	r24, 0x4B	; 75
    2aee:	d3 cf       	rjmp	.-90     	; 0x2a96 <main+0x1c1e>
    2af0:	90 e0       	ldi	r25, 0x00	; 0
    2af2:	f8 cf       	rjmp	.-16     	; 0x2ae4 <main+0x1c6c>
    2af4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2af8:	8d 7f       	andi	r24, 0xFD	; 253
    2afa:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    2afe:	0c 94 f7 0b 	jmp	0x17ee	; 0x17ee <main+0x976>
    2b02:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
    2b06:	0c 94 24 0c 	jmp	0x1848	; 0x1848 <main+0x9d0>
    2b0a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2b0e:	84 ff       	sbrs	r24, 4
    2b10:	02 c0       	rjmp	.+4      	; 0x2b16 <main+0x1c9e>
    2b12:	0c 94 2d 0c 	jmp	0x185a	; 0x185a <main+0x9e2>
    2b16:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b1a:	81 30       	cpi	r24, 0x01	; 1
    2b1c:	11 f4       	brne	.+4      	; 0x2b22 <main+0x1caa>
    2b1e:	0c 94 2d 0c 	jmp	0x185a	; 0x185a <main+0x9e2>
    2b22:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b26:	8f 5f       	subi	r24, 0xFF	; 255
    2b28:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2b2c:	0c 94 2d 0c 	jmp	0x185a	; 0x185a <main+0x9e2>
    2b30:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <frz_temp_set>
    2b34:	0c 94 53 0c 	jmp	0x18a6	; 0x18a6 <main+0xa2e>
    2b38:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2b3c:	84 ff       	sbrs	r24, 4
    2b3e:	02 c0       	rjmp	.+4      	; 0x2b44 <main+0x1ccc>
    2b40:	0c 94 5c 0c 	jmp	0x18b8	; 0x18b8 <main+0xa40>
    2b44:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b48:	81 30       	cpi	r24, 0x01	; 1
    2b4a:	11 f4       	brne	.+4      	; 0x2b50 <main+0x1cd8>
    2b4c:	0c 94 5c 0c 	jmp	0x18b8	; 0x18b8 <main+0xa40>
    2b50:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2b54:	8f 5f       	subi	r24, 0xFF	; 255
    2b56:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2b5a:	0c 94 5c 0c 	jmp	0x18b8	; 0x18b8 <main+0xa40>
    2b5e:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
    2b62:	0c 94 91 0c 	jmp	0x1922	; 0x1922 <main+0xaaa>
    2b66:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    2b6a:	83 30       	cpi	r24, 0x03	; 3
    2b6c:	09 f4       	brne	.+2      	; 0x2b70 <main+0x1cf8>
    2b6e:	44 c0       	rjmp	.+136    	; 0x2bf8 <main+0x1d80>
    2b70:	40 f4       	brcc	.+16     	; 0x2b82 <main+0x1d0a>
    2b72:	81 30       	cpi	r24, 0x01	; 1
    2b74:	29 f1       	breq	.+74     	; 0x2bc0 <main+0x1d48>
    2b76:	82 30       	cpi	r24, 0x02	; 2
    2b78:	e9 f1       	breq	.+122    	; 0x2bf4 <main+0x1d7c>
    2b7a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2b7e:	8e 7f       	andi	r24, 0xFE	; 254
    2b80:	34 c0       	rjmp	.+104    	; 0x2bea <main+0x1d72>
    2b82:	84 30       	cpi	r24, 0x04	; 4
    2b84:	09 f4       	brne	.+2      	; 0x2b88 <main+0x1d10>
    2b86:	48 c0       	rjmp	.+144    	; 0x2c18 <main+0x1da0>
    2b88:	85 30       	cpi	r24, 0x05	; 5
    2b8a:	b9 f7       	brne	.-18     	; 0x2b7a <main+0x1d02>
    2b8c:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2b90:	8a 32       	cpi	r24, 0x2A	; 42
    2b92:	68 f4       	brcc	.+26     	; 0x2bae <main+0x1d36>
    2b94:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2b98:	88 30       	cpi	r24, 0x08	; 8
    2b9a:	08 f0       	brcs	.+2      	; 0x2b9e <main+0x1d26>
    2b9c:	49 c0       	rjmp	.+146    	; 0x2c30 <main+0x1db8>
    2b9e:	e0 91 a3 00 	lds	r30, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2ba2:	f0 e0       	ldi	r31, 0x00	; 0
    2ba4:	ea 57       	subi	r30, 0x7A	; 122
    2ba6:	ff 4f       	sbci	r31, 0xFF	; 255
    2ba8:	80 81       	ld	r24, Z
    2baa:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2bae:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2bb2:	80 fd       	sbrc	r24, 0
    2bb4:	3f c0       	rjmp	.+126    	; 0x2c34 <main+0x1dbc>
    2bb6:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2bba:	8b 78       	andi	r24, 0x8B	; 139
    2bbc:	0c 94 d9 0c 	jmp	0x19b2	; 0x19b2 <main+0xb3a>
    2bc0:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2bc4:	86 30       	cpi	r24, 0x06	; 6
    2bc6:	10 f0       	brcs	.+4      	; 0x2bcc <main+0x1d54>
    2bc8:	0c 94 d6 0c 	jmp	0x19ac	; 0x19ac <main+0xb34>
    2bcc:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    2bd0:	80 31       	cpi	r24, 0x10	; 16
    2bd2:	70 f4       	brcc	.+28     	; 0x2bf0 <main+0x1d78>
    2bd4:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    2bd8:	f0 e0       	ldi	r31, 0x00	; 0
    2bda:	e2 57       	subi	r30, 0x72	; 114
    2bdc:	ff 4f       	sbci	r31, 0xFF	; 255
    2bde:	80 81       	ld	r24, Z
    2be0:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2be4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2be8:	80 64       	ori	r24, 0x40	; 64
    2bea:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2bee:	df cf       	rjmp	.-66     	; 0x2bae <main+0x1d36>
    2bf0:	80 e0       	ldi	r24, 0x00	; 0
    2bf2:	f6 cf       	rjmp	.-20     	; 0x2be0 <main+0x1d68>
    2bf4:	8a ea       	ldi	r24, 0xAA	; 170
    2bf6:	f4 cf       	rjmp	.-24     	; 0x2be0 <main+0x1d68>
    2bf8:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_buf>
    2bfc:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2c00:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2c04:	80 95       	com	r24
    2c06:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2c0a:	81 e0       	ldi	r24, 0x01	; 1
    2c0c:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    2c10:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c14:	80 65       	ori	r24, 0x50	; 80
    2c16:	e9 cf       	rjmp	.-46     	; 0x2bea <main+0x1d72>
    2c18:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    2c1c:	8f 77       	andi	r24, 0x7F	; 127
    2c1e:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <proto_tick_snap>
    2c22:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2c26:	88 23       	and	r24, r24
    2c28:	b9 f3       	breq	.-18     	; 0x2c18 <main+0x1da0>
    2c2a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2c2e:	d8 cf       	rjmp	.-80     	; 0x2be0 <main+0x1d68>
    2c30:	80 e0       	ldi	r24, 0x00	; 0
    2c32:	bb cf       	rjmp	.-138    	; 0x2baa <main+0x1d32>
    2c34:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c38:	80 73       	andi	r24, 0x30	; 48
    2c3a:	51 f4       	brne	.+20     	; 0x2c50 <main+0x1dd8>
    2c3c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2c40:	84 60       	ori	r24, 0x04	; 4
    2c42:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2c46:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2c4a:	80 95       	com	r24
    2c4c:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2c50:	55 9a       	sbi	0x0a, 5	; 10
    2c52:	0c 94 db 0c 	jmp	0x19b6	; 0x19b6 <main+0xb3e>
    2c56:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c5a:	81 60       	ori	r24, 0x01	; 1
    2c5c:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2c60:	b0 92 2c 01 	sts	0x012C, r11	; 0x80012c <test_timer>
    2c64:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    2c68:	81 e0       	ldi	r24, 0x01	; 1
    2c6a:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2c6e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c72:	80 fd       	sbrc	r24, 0
    2c74:	02 c0       	rjmp	.+4      	; 0x2c7a <main+0x1e02>
    2c76:	0c 94 20 08 	jmp	0x1040	; 0x1040 <main+0x1c8>
    2c7a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c7e:	8f 7b       	andi	r24, 0xBF	; 191
    2c80:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2c84:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2c88:	82 30       	cpi	r24, 0x02	; 2
    2c8a:	09 f4       	brne	.+2      	; 0x2c8e <main+0x1e16>
    2c8c:	3f c0       	rjmp	.+126    	; 0x2d0c <main+0x1e94>
    2c8e:	30 f5       	brcc	.+76     	; 0x2cdc <main+0x1e64>
    2c90:	81 30       	cpi	r24, 0x01	; 1
    2c92:	11 f0       	breq	.+4      	; 0x2c98 <main+0x1e20>
    2c94:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b4>
    2c98:	30 e0       	ldi	r19, 0x00	; 0
    2c9a:	20 e0       	ldi	r18, 0x00	; 0
    2c9c:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    2ca0:	86 95       	lsr	r24
    2ca2:	81 70       	andi	r24, 0x01	; 1
    2ca4:	81 95       	neg	r24
    2ca6:	f9 01       	movw	r30, r18
    2ca8:	e4 5e       	subi	r30, 0xE4	; 228
    2caa:	fe 4f       	sbci	r31, 0xFE	; 254
    2cac:	80 83       	st	Z, r24
    2cae:	2f 5f       	subi	r18, 0xFF	; 255
    2cb0:	3f 4f       	sbci	r19, 0xFF	; 255
    2cb2:	28 30       	cpi	r18, 0x08	; 8
    2cb4:	31 05       	cpc	r19, r1
    2cb6:	91 f7       	brne	.-28     	; 0x2c9c <main+0x1e24>
    2cb8:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2cbc:	84 ff       	sbrs	r24, 4
    2cbe:	02 c0       	rjmp	.+4      	; 0x2cc4 <main+0x1e4c>
    2cc0:	0c 94 14 08 	jmp	0x1028	; 0x1028 <main+0x1b0>
    2cc4:	40 e0       	ldi	r20, 0x00	; 0
    2cc6:	60 e0       	ldi	r22, 0x00	; 0
    2cc8:	8f ef       	ldi	r24, 0xFF	; 255
    2cca:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    2cce:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2cd2:	80 61       	ori	r24, 0x10	; 16
    2cd4:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <test_init_flags>
    2cd8:	0c 94 14 08 	jmp	0x1028	; 0x1028 <main+0x1b0>
    2cdc:	83 30       	cpi	r24, 0x03	; 3
    2cde:	89 f1       	breq	.+98     	; 0x2d42 <main+0x1eca>
    2ce0:	84 30       	cpi	r24, 0x04	; 4
    2ce2:	11 f0       	breq	.+4      	; 0x2ce8 <main+0x1e70>
    2ce4:	0c 94 16 08 	jmp	0x102c	; 0x102c <main+0x1b4>
    2ce8:	8f ef       	ldi	r24, 0xFF	; 255
    2cea:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2cee:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2cf2:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2cf6:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2cfa:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2cfe:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2d02:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2d06:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2d0a:	17 c0       	rjmp	.+46     	; 0x2d3a <main+0x1ec2>
    2d0c:	8f ef       	ldi	r24, 0xFF	; 255
    2d0e:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2d12:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d16:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2d1a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2d1e:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2d22:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2d26:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2d2a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2d2e:	87 ef       	ldi	r24, 0xF7	; 247
    2d30:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2d34:	8b ef       	ldi	r24, 0xFB	; 251
    2d36:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2d3a:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2d3e:	0c 94 14 08 	jmp	0x1028	; 0x1028 <main+0x1b0>
    2d42:	0e 94 7a 04 	call	0x8f4	; 0x8f4 <check_door_switches>
    2d46:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
    2d4a:	85 30       	cpi	r24, 0x05	; 5
    2d4c:	09 f4       	brne	.+2      	; 0x2d50 <main+0x1ed8>
    2d4e:	4b c0       	rjmp	.+150    	; 0x2de6 <main+0x1f6e>
    2d50:	08 f0       	brcs	.+2      	; 0x2d54 <main+0x1edc>
    2d52:	41 c0       	rjmp	.+130    	; 0x2dd6 <main+0x1f5e>
    2d54:	83 30       	cpi	r24, 0x03	; 3
    2d56:	09 f4       	brne	.+2      	; 0x2d5a <main+0x1ee2>
    2d58:	4b c0       	rjmp	.+150    	; 0x2df0 <main+0x1f78>
    2d5a:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <adc_temp_val>
    2d5e:	8e 31       	cpi	r24, 0x1E	; 30
    2d60:	08 f0       	brcs	.+2      	; 0x2d64 <main+0x1eec>
    2d62:	58 c0       	rjmp	.+176    	; 0x2e14 <main+0x1f9c>
    2d64:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <disp_seg+0x2>
    2d68:	98 60       	ori	r25, 0x08	; 8
    2d6a:	90 93 1e 01 	sts	0x011E, r25	; 0x80011e <disp_seg+0x2>
    2d6e:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2d72:	9c 60       	ori	r25, 0x0C	; 12
    2d74:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2d78:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2d7c:	98 60       	ori	r25, 0x08	; 8
    2d7e:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2d82:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2d86:	98 60       	ori	r25, 0x08	; 8
    2d88:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2d8c:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2d90:	80 ff       	sbrs	r24, 0
    2d92:	34 c0       	rjmp	.+104    	; 0x2dfc <main+0x1f84>
    2d94:	98 60       	ori	r25, 0x08	; 8
    2d96:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2d9a:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2d9e:	81 ff       	sbrs	r24, 1
    2da0:	2f c0       	rjmp	.+94     	; 0x2e00 <main+0x1f88>
    2da2:	98 60       	ori	r25, 0x08	; 8
    2da4:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2da8:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2dac:	82 ff       	sbrs	r24, 2
    2dae:	2a c0       	rjmp	.+84     	; 0x2e04 <main+0x1f8c>
    2db0:	94 60       	ori	r25, 0x04	; 4
    2db2:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2db6:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2dba:	83 ff       	sbrs	r24, 3
    2dbc:	25 c0       	rjmp	.+74     	; 0x2e08 <main+0x1f90>
    2dbe:	98 60       	ori	r25, 0x08	; 8
    2dc0:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2dc4:	84 ff       	sbrs	r24, 4
    2dc6:	22 c0       	rjmp	.+68     	; 0x2e0c <main+0x1f94>
    2dc8:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2dcc:	88 60       	ori	r24, 0x08	; 8
    2dce:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2dd2:	0c 94 14 08 	jmp	0x1028	; 0x1028 <main+0x1b0>
    2dd6:	87 30       	cpi	r24, 0x07	; 7
    2dd8:	71 f0       	breq	.+28     	; 0x2df6 <main+0x1f7e>
    2dda:	89 30       	cpi	r24, 0x09	; 9
    2ddc:	09 f0       	breq	.+2      	; 0x2de0 <main+0x1f68>
    2dde:	bd cf       	rjmp	.-134    	; 0x2d5a <main+0x1ee2>
    2de0:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <test_sensor+0x2>
    2de4:	02 c0       	rjmp	.+4      	; 0x2dea <main+0x1f72>
    2de6:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <test_sensor+0x1>
    2dea:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <adc_temp_val>
    2dee:	b5 cf       	rjmp	.-150    	; 0x2d5a <main+0x1ee2>
    2df0:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <test_sensor>
    2df4:	fa cf       	rjmp	.-12     	; 0x2dea <main+0x1f72>
    2df6:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <test_sensor+0x3>
    2dfa:	f7 cf       	rjmp	.-18     	; 0x2dea <main+0x1f72>
    2dfc:	97 7f       	andi	r25, 0xF7	; 247
    2dfe:	cb cf       	rjmp	.-106    	; 0x2d96 <main+0x1f1e>
    2e00:	97 7f       	andi	r25, 0xF7	; 247
    2e02:	d0 cf       	rjmp	.-96     	; 0x2da4 <main+0x1f2c>
    2e04:	9b 7f       	andi	r25, 0xFB	; 251
    2e06:	d5 cf       	rjmp	.-86     	; 0x2db2 <main+0x1f3a>
    2e08:	97 7f       	andi	r25, 0xF7	; 247
    2e0a:	da cf       	rjmp	.-76     	; 0x2dc0 <main+0x1f48>
    2e0c:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2e10:	87 7f       	andi	r24, 0xF7	; 247
    2e12:	dd cf       	rjmp	.-70     	; 0x2dce <main+0x1f56>
    2e14:	8e 51       	subi	r24, 0x1E	; 30
    2e16:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <disp_seg+0x6>
    2e1a:	98 60       	ori	r25, 0x08	; 8
    2e1c:	90 93 22 01 	sts	0x0122, r25	; 0x800122 <disp_seg+0x6>
    2e20:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2e24:	98 60       	ori	r25, 0x08	; 8
    2e26:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2e2a:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2e2e:	94 60       	ori	r25, 0x04	; 4
    2e30:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2e34:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2e38:	98 60       	ori	r25, 0x08	; 8
    2e3a:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2e3e:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2e42:	98 60       	ori	r25, 0x08	; 8
    2e44:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2e48:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2e4c:	80 ff       	sbrs	r24, 0
    2e4e:	21 c0       	rjmp	.+66     	; 0x2e92 <main+0x201a>
    2e50:	97 7f       	andi	r25, 0xF7	; 247
    2e52:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2e56:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2e5a:	81 ff       	sbrs	r24, 1
    2e5c:	1c c0       	rjmp	.+56     	; 0x2e96 <main+0x201e>
    2e5e:	97 7f       	andi	r25, 0xF7	; 247
    2e60:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2e64:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2e68:	82 ff       	sbrs	r24, 2
    2e6a:	17 c0       	rjmp	.+46     	; 0x2e9a <main+0x2022>
    2e6c:	9b 7f       	andi	r25, 0xFB	; 251
    2e6e:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2e72:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2e76:	83 ff       	sbrs	r24, 3
    2e78:	12 c0       	rjmp	.+36     	; 0x2e9e <main+0x2026>
    2e7a:	97 7f       	andi	r25, 0xF7	; 247
    2e7c:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2e80:	84 ff       	sbrs	r24, 4
    2e82:	0f c0       	rjmp	.+30     	; 0x2ea2 <main+0x202a>
    2e84:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2e88:	87 7f       	andi	r24, 0xF7	; 247
    2e8a:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e8e:	0c 94 14 08 	jmp	0x1028	; 0x1028 <main+0x1b0>
    2e92:	98 60       	ori	r25, 0x08	; 8
    2e94:	de cf       	rjmp	.-68     	; 0x2e52 <main+0x1fda>
    2e96:	98 60       	ori	r25, 0x08	; 8
    2e98:	e3 cf       	rjmp	.-58     	; 0x2e60 <main+0x1fe8>
    2e9a:	94 60       	ori	r25, 0x04	; 4
    2e9c:	e8 cf       	rjmp	.-48     	; 0x2e6e <main+0x1ff6>
    2e9e:	98 60       	ori	r25, 0x08	; 8
    2ea0:	ed cf       	rjmp	.-38     	; 0x2e7c <main+0x2004>
    2ea2:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2ea6:	88 60       	ori	r24, 0x08	; 8
    2ea8:	f0 cf       	rjmp	.-32     	; 0x2e8a <main+0x2012>

00002eaa <__tablejump2__>:
    2eaa:	ee 0f       	add	r30, r30
    2eac:	ff 1f       	adc	r31, r31
    2eae:	05 90       	lpm	r0, Z+
    2eb0:	f4 91       	lpm	r31, Z
    2eb2:	e0 2d       	mov	r30, r0
    2eb4:	09 94       	ijmp

00002eb6 <_exit>:
    2eb6:	f8 94       	cli

00002eb8 <__stop_program>:
    2eb8:	ff cf       	rjmp	.-2      	; 0x2eb8 <__stop_program>
