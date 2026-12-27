
D:\Users\andrey\Documents\Arduino\avrdudeprog33\12\.\main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 ab 00 	jmp	0x156	; 0x156 <__ctors_end>
       4:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       8:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
       c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      10:	0c 94 91 07 	jmp	0xf22	; 0xf22 <__vector_4>
      14:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      18:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      1c:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      20:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      24:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      28:	0c 94 c8 00 	jmp	0x190	; 0x190 <__bad_interrupt>
      2c:	0c 94 4b 09 	jmp	0x1296	; 0x1296 <__vector_11>
      30:	0c 94 ba 09 	jmp	0x1374	; 0x1374 <__vector_12>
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
      ec:	c2 c4       	rjmp	.+2436   	; 0xa72 <handle_button_events+0x176>
      ee:	c5 c8       	rjmp	.-3702   	; 0xfffff27a <__eeprom_end+0xff7ef27a>
      f0:	c9 ca       	rjmp	.-2670   	; 0xfffff684 <__eeprom_end+0xff7ef684>
      f2:	ff 01       	movw	r30, r30
      f4:	02 04       	cpc	r0, r2
      f6:	08 10       	cpse	r0, r8
      f8:	20 40       	sbci	r18, 0x00	; 0
      fa:	80 2a       	or	r8, r16
      fc:	02 01       	movw	r0, r4
      fe:	0f 00       	.word	0x000f	; ????
     100:	00 d1       	rcall	.+512    	; 0x302 <update_timers_1sec+0x5c>
     102:	00 c3       	rjmp	.+1536   	; 0x704 <__stack+0x2a5>
     104:	00 c7       	rjmp	.+3584   	; 0xf06 <check_door_switches+0x8e>
     106:	00 c8       	rjmp	.-4096   	; 0xfffff108 <__eeprom_end+0xff7ef108>
     108:	00 c6       	rjmp	.+3072   	; 0xd0a <handle_button_events+0x40e>
     10a:	00 c5       	rjmp	.+2560   	; 0xb0c <handle_button_events+0x210>
     10c:	00 c2       	rjmp	.+1024   	; 0x50e <__stack+0xaf>
     10e:	00 d1       	rcall	.+512    	; 0x310 <update_timers_1sec+0x6a>
     110:	01 d2       	rcall	.+1026   	; 0x514 <__stack+0xb5>
     112:	01 d3       	rcall	.+1538   	; 0x716 <__stack+0x2b7>
     114:	01 d4       	rcall	.+2050   	; 0x918 <handle_button_events+0x1c>
     116:	01 d5       	rcall	.+2562   	; 0xb1a <handle_button_events+0x21e>
     118:	01 d6       	rcall	.+3074   	; 0xd1c <handle_button_events+0x420>
     11a:	01 bc       	out	0x21, r0	; 33
     11c:	00 20       	and	r0, r0
     11e:	02 df       	rcall	.-508    	; 0xffffff24 <__eeprom_end+0xff7eff24>
     120:	00 db       	rcall	.-2560   	; 0xfffff722 <__eeprom_end+0xff7ef722>
     122:	01 bc       	out	0x21, r0	; 33
     124:	01 e3       	ldi	r16, 0x31	; 49
     126:	01 d6       	rcall	.+3074   	; 0xd2a <handle_button_events+0x42e>
     128:	00 e7       	ldi	r16, 0x70	; 112
     12a:	01 cd       	rjmp	.-1534   	; 0xfffffb2e <__eeprom_end+0xff7efb2e>
     12c:	00 e4       	ldi	r16, 0x40	; 64
     12e:	01 be       	out	0x31, r0	; 49
     130:	00 f1       	brcs	.+64     	; 0x172 <__do_copy_data+0x10>
     132:	01 c6       	rjmp	.+3074   	; 0xd36 <handle_button_events+0x43a>
     134:	01 da       	rcall	.-3070   	; 0xfffff538 <__eeprom_end+0xff7ef538>
     136:	01 dc       	rcall	.-2046   	; 0xfffff93a <__eeprom_end+0xff7ef93a>
     138:	01 d9       	rcall	.-3582   	; 0xfffff33c <__eeprom_end+0xff7ef33c>
     13a:	01 ed       	ldi	r16, 0xD1	; 209
     13c:	01 e8       	ldi	r16, 0x81	; 129
     13e:	01 e9       	ldi	r16, 0x91	; 145
     140:	01 ea       	ldi	r16, 0xA1	; 161
     142:	01 ec       	ldi	r16, 0xC1	; 193
     144:	01 d0       	rcall	.+2      	; 0x148 <__trampolines_end+0xf4>
     146:	01 d4       	rcall	.+2050   	; 0x94a <handle_button_events+0x4e>
     148:	00 d5       	rcall	.+2560   	; 0xb4a <handle_button_events+0x24e>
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
     168:	e0 e3       	ldi	r30, 0x30	; 48
     16a:	f0 e3       	ldi	r31, 0x30	; 48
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
     188:	0e 94 00 0a 	call	0x1400	; 0x1400 <main>
     18c:	0c 94 16 18 	jmp	0x302c	; 0x302c <_exit>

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
     1da:	1f 93       	push	r17
     1dc:	cf 93       	push	r28
     1de:	df 93       	push	r29
     1e0:	29 b3       	in	r18, 0x19	; 25
     1e2:	20 71       	andi	r18, 0x10	; 16
     1e4:	86 30       	cpi	r24, 0x06	; 6
     1e6:	80 f5       	brcc	.+96     	; 0x248 <button_scan_poll+0x6e>
     1e8:	94 e0       	ldi	r25, 0x04	; 4
     1ea:	89 9f       	mul	r24, r25
     1ec:	e0 01       	movw	r28, r0
     1ee:	11 24       	eor	r1, r1
     1f0:	c4 5b       	subi	r28, 0xB4	; 180
     1f2:	de 4f       	sbci	r29, 0xFE	; 254
     1f4:	90 91 3e 01 	lds	r25, 0x013E	; 0x80013e <state_flags>
     1f8:	91 fd       	sbrc	r25, 1
     1fa:	2d c0       	rjmp	.+90     	; 0x256 <button_scan_poll+0x7c>
     1fc:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <sensor_status>
     200:	93 fb       	bst	r25, 3
     202:	99 27       	eor	r25, r25
     204:	90 f9       	bld	r25, 0
     206:	91 70       	andi	r25, 0x01	; 1
     208:	84 30       	cpi	r24, 0x04	; 4
     20a:	10 f4       	brcc	.+4      	; 0x210 <button_scan_poll+0x36>
     20c:	31 e0       	ldi	r19, 0x01	; 1
     20e:	93 27       	eor	r25, r19
     210:	22 23       	and	r18, r18
     212:	19 f1       	breq	.+70     	; 0x25a <button_scan_poll+0x80>
     214:	99 23       	and	r25, r25
     216:	a1 f0       	breq	.+40     	; 0x240 <button_scan_poll+0x66>
     218:	88 81       	ld	r24, Y
     21a:	99 81       	ldd	r25, Y+1	; 0x01
     21c:	aa 81       	ldd	r26, Y+2	; 0x02
     21e:	bb 81       	ldd	r27, Y+3	; 0x03
     220:	8f 3f       	cpi	r24, 0xFF	; 255
     222:	9f 4f       	sbci	r25, 0xFF	; 255
     224:	af 4f       	sbci	r26, 0xFF	; 255
     226:	bf 4f       	sbci	r27, 0xFF	; 255
     228:	59 f0       	breq	.+22     	; 0x240 <button_scan_poll+0x66>
     22a:	88 81       	ld	r24, Y
     22c:	99 81       	ldd	r25, Y+1	; 0x01
     22e:	aa 81       	ldd	r26, Y+2	; 0x02
     230:	bb 81       	ldd	r27, Y+3	; 0x03
     232:	01 96       	adiw	r24, 0x01	; 1
     234:	a1 1d       	adc	r26, r1
     236:	b1 1d       	adc	r27, r1
     238:	88 83       	st	Y, r24
     23a:	99 83       	std	Y+1, r25	; 0x01
     23c:	aa 83       	std	Y+2, r26	; 0x02
     23e:	bb 83       	std	Y+3, r27	; 0x03
     240:	df 91       	pop	r29
     242:	cf 91       	pop	r28
     244:	1f 91       	pop	r17
     246:	08 95       	ret
     248:	c4 e4       	ldi	r28, 0x44	; 68
     24a:	d1 e0       	ldi	r29, 0x01	; 1
     24c:	86 30       	cpi	r24, 0x06	; 6
     24e:	91 f6       	brne	.-92     	; 0x1f4 <button_scan_poll+0x1a>
     250:	c8 e4       	ldi	r28, 0x48	; 72
     252:	d1 e0       	ldi	r29, 0x01	; 1
     254:	cf cf       	rjmp	.-98     	; 0x1f4 <button_scan_poll+0x1a>
     256:	91 e0       	ldi	r25, 0x01	; 1
     258:	d6 cf       	rjmp	.-84     	; 0x206 <button_scan_poll+0x2c>
     25a:	48 81       	ld	r20, Y
     25c:	59 81       	ldd	r21, Y+1	; 0x01
     25e:	6a 81       	ldd	r22, Y+2	; 0x02
     260:	7b 81       	ldd	r23, Y+3	; 0x03
     262:	40 31       	cpi	r20, 0x10	; 16
     264:	51 05       	cpc	r21, r1
     266:	61 05       	cpc	r22, r1
     268:	71 05       	cpc	r23, r1
     26a:	c0 f0       	brcs	.+48     	; 0x29c <button_scan_poll+0xc2>
     26c:	18 2f       	mov	r17, r24
     26e:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     272:	40 e0       	ldi	r20, 0x00	; 0
     274:	60 e0       	ldi	r22, 0x00	; 0
     276:	8f e0       	ldi	r24, 0x0F	; 15
     278:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     27c:	81 e0       	ldi	r24, 0x01	; 1
     27e:	90 e0       	ldi	r25, 0x00	; 0
     280:	01 c0       	rjmp	.+2      	; 0x284 <button_scan_poll+0xaa>
     282:	88 0f       	add	r24, r24
     284:	1a 95       	dec	r17
     286:	ea f7       	brpl	.-6      	; 0x282 <button_scan_poll+0xa8>
     288:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <btn_edge_flags>
     28c:	98 2b       	or	r25, r24
     28e:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <btn_edge_flags>
     292:	90 91 c9 00 	lds	r25, 0x00C9	; 0x8000c9 <btn_latch_flags>
     296:	89 2b       	or	r24, r25
     298:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     29c:	18 82       	st	Y, r1
     29e:	19 82       	std	Y+1, r1	; 0x01
     2a0:	1a 82       	std	Y+2, r1	; 0x02
     2a2:	1b 82       	std	Y+3, r1	; 0x03
     2a4:	cd cf       	rjmp	.-102    	; 0x240 <button_scan_poll+0x66>

000002a6 <update_timers_1sec>:
     2a6:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     2aa:	8f 5f       	subi	r24, 0xFF	; 255
     2ac:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <sec_cnt>
     2b0:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     2b4:	88 23       	and	r24, r24
     2b6:	29 f0       	breq	.+10     	; 0x2c2 <update_timers_1sec+0x1c>
     2b8:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
     2bc:	81 50       	subi	r24, 0x01	; 1
     2be:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
     2c2:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     2c6:	81 11       	cpse	r24, r1
     2c8:	ec c1       	rjmp	.+984    	; 0x6a2 <__stack+0x243>
     2ca:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     2ce:	81 72       	andi	r24, 0x21	; 33
     2d0:	19 f0       	breq	.+6      	; 0x2d8 <update_timers_1sec+0x32>
     2d2:	82 e0       	ldi	r24, 0x02	; 2
     2d4:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <defrost_tmr4>
     2d8:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     2dc:	81 11       	cpse	r24, r1
     2de:	e5 c1       	rjmp	.+970    	; 0x6aa <__stack+0x24b>
     2e0:	81 e0       	ldi	r24, 0x01	; 1
     2e2:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <buzzer_timer>
     2e6:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     2ea:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     2ee:	89 2b       	or	r24, r25
     2f0:	49 f0       	breq	.+18     	; 0x304 <update_timers_1sec+0x5e>
     2f2:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <timer_16_a>
     2f6:	90 91 e8 00 	lds	r25, 0x00E8	; 0x8000e8 <timer_16_a+0x1>
     2fa:	01 97       	sbiw	r24, 0x01	; 1
     2fc:	90 93 e8 00 	sts	0x00E8, r25	; 0x8000e8 <timer_16_a+0x1>
     300:	80 93 e7 00 	sts	0x00E7, r24	; 0x8000e7 <timer_16_a>
     304:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     308:	80 ff       	sbrs	r24, 0
     30a:	d3 c1       	rjmp	.+934    	; 0x6b2 <__stack+0x253>
     30c:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     310:	8f 3f       	cpi	r24, 0xFF	; 255
     312:	09 f4       	brne	.+2      	; 0x316 <update_timers_1sec+0x70>
     314:	ce c1       	rjmp	.+924    	; 0x6b2 <__stack+0x253>
     316:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <btn1_hold_timer>
     31a:	8f 5f       	subi	r24, 0xFF	; 255
     31c:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <btn1_hold_timer>
     320:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     324:	81 ff       	sbrs	r24, 1
     326:	c8 c1       	rjmp	.+912    	; 0x6b8 <__stack+0x259>
     328:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     32c:	8f 3f       	cpi	r24, 0xFF	; 255
     32e:	09 f4       	brne	.+2      	; 0x332 <update_timers_1sec+0x8c>
     330:	c3 c1       	rjmp	.+902    	; 0x6b8 <__stack+0x259>
     332:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <btn2_hold_timer>
     336:	8f 5f       	subi	r24, 0xFF	; 255
     338:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <btn2_hold_timer>
     33c:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     340:	88 23       	and	r24, r24
     342:	29 f0       	breq	.+10     	; 0x34e <update_timers_1sec+0xa8>
     344:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <defrost_lock_cnt>
     348:	81 50       	subi	r24, 0x01	; 1
     34a:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <defrost_lock_cnt>
     34e:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     352:	8f 3f       	cpi	r24, 0xFF	; 255
     354:	29 f0       	breq	.+10     	; 0x360 <update_timers_1sec+0xba>
     356:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <test_hold_cnt>
     35a:	8f 5f       	subi	r24, 0xFF	; 255
     35c:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <test_hold_cnt>
     360:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     364:	80 ff       	sbrs	r24, 0
     366:	05 c0       	rjmp	.+10     	; 0x372 <update_timers_1sec+0xcc>
     368:	80 91 b9 00 	lds	r24, 0x00B9	; 0x8000b9 <test_elapsed>
     36c:	8f 5f       	subi	r24, 0xFF	; 255
     36e:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <test_elapsed>
     372:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     376:	86 70       	andi	r24, 0x06	; 6
     378:	82 30       	cpi	r24, 0x02	; 2
     37a:	39 f4       	brne	.+14     	; 0x38a <update_timers_1sec+0xe4>
     37c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     380:	84 60       	ori	r24, 0x04	; 4
     382:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     386:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     38a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     38e:	82 fd       	sbrc	r24, 2
     390:	1d c0       	rjmp	.+58     	; 0x3cc <update_timers_1sec+0x126>
     392:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     396:	80 ff       	sbrs	r24, 0
     398:	19 c0       	rjmp	.+50     	; 0x3cc <update_timers_1sec+0x126>
     39a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     39e:	82 fd       	sbrc	r24, 2
     3a0:	15 c0       	rjmp	.+42     	; 0x3cc <update_timers_1sec+0x126>
     3a2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     3a6:	82 fd       	sbrc	r24, 2
     3a8:	11 c0       	rjmp	.+34     	; 0x3cc <update_timers_1sec+0x126>
     3aa:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     3ae:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     3b2:	07 97       	sbiw	r24, 0x07	; 7
     3b4:	58 f0       	brcs	.+22     	; 0x3cc <update_timers_1sec+0x126>
     3b6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3ba:	84 60       	ori	r24, 0x04	; 4
     3bc:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     3c0:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     3c4:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
     3c8:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
     3cc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3d0:	82 fd       	sbrc	r24, 2
     3d2:	75 c1       	rjmp	.+746    	; 0x6be <__stack+0x25f>
     3d4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     3d8:	80 ff       	sbrs	r24, 0
     3da:	71 c1       	rjmp	.+738    	; 0x6be <__stack+0x25f>
     3dc:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     3e0:	82 fd       	sbrc	r24, 2
     3e2:	6d c1       	rjmp	.+730    	; 0x6be <__stack+0x25f>
     3e4:	82 e3       	ldi	r24, 0x32	; 50
     3e6:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     3ea:	84 e0       	ldi	r24, 0x04	; 4
     3ec:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     3f0:	88 e0       	ldi	r24, 0x08	; 8
     3f2:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
     3f6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     3fa:	82 ff       	sbrs	r24, 2
     3fc:	10 c0       	rjmp	.+32     	; 0x41e <__LOCK_REGION_LENGTH__+0x1e>
     3fe:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
     402:	80 ff       	sbrs	r24, 0
     404:	0c c0       	rjmp	.+24     	; 0x41e <__LOCK_REGION_LENGTH__+0x1e>
     406:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     40a:	89 31       	cpi	r24, 0x19	; 25
     40c:	40 f0       	brcs	.+16     	; 0x41e <__LOCK_REGION_LENGTH__+0x1e>
     40e:	82 e0       	ldi	r24, 0x02	; 2
     410:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flag_2>
     414:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     418:	88 60       	ori	r24, 0x08	; 8
     41a:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     41e:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     422:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     426:	89 2b       	or	r24, r25
     428:	69 f0       	breq	.+26     	; 0x444 <__LOCK_REGION_LENGTH__+0x44>
     42a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     42e:	80 ff       	sbrs	r24, 0
     430:	09 c0       	rjmp	.+18     	; 0x444 <__LOCK_REGION_LENGTH__+0x44>
     432:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
     436:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
     43a:	01 97       	sbiw	r24, 0x01	; 1
     43c:	90 93 e4 00 	sts	0x00E4, r25	; 0x8000e4 <timer_16_c+0x1>
     440:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <timer_16_c>
     444:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     448:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     44c:	89 2b       	or	r24, r25
     44e:	49 f0       	breq	.+18     	; 0x462 <__stack+0x3>
     450:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
     454:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
     458:	01 97       	sbiw	r24, 0x01	; 1
     45a:	90 93 e2 00 	sts	0x00E2, r25	; 0x8000e2 <timer_16_d+0x1>
     45e:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <timer_16_d>
     462:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     466:	80 fd       	sbrc	r24, 0
     468:	32 c1       	rjmp	.+612    	; 0x6ce <__stack+0x26f>
     46a:	8a e0       	ldi	r24, 0x0A	; 10
     46c:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     470:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     474:	81 11       	cpse	r24, r1
     476:	2f c1       	rjmp	.+606    	; 0x6d6 <__stack+0x277>
     478:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     47c:	80 64       	ori	r24, 0x40	; 64
     47e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     482:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     486:	81 fd       	sbrc	r24, 1
     488:	2a c1       	rjmp	.+596    	; 0x6de <__stack+0x27f>
     48a:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     48e:	84 35       	cpi	r24, 0x54	; 84
     490:	48 f0       	brcs	.+18     	; 0x4a4 <__stack+0x45>
     492:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     496:	90 91 da 00 	lds	r25, 0x00DA	; 0x8000da <uptime_lo>
     49a:	84 55       	subi	r24, 0x54	; 84
     49c:	90 36       	cpi	r25, 0x60	; 96
     49e:	a0 f4       	brcc	.+40     	; 0x4c8 <__stack+0x69>
     4a0:	81 30       	cpi	r24, 0x01	; 1
     4a2:	90 f4       	brcc	.+36     	; 0x4c8 <__stack+0x69>
     4a4:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     4a8:	82 fd       	sbrc	r24, 2
     4aa:	0e c0       	rjmp	.+28     	; 0x4c8 <__stack+0x69>
     4ac:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     4b0:	8f 5f       	subi	r24, 0xFF	; 255
     4b2:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <uptime_lo>
     4b6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <uptime_lo>
     4ba:	81 11       	cpse	r24, r1
     4bc:	05 c0       	rjmp	.+10     	; 0x4c8 <__stack+0x69>
     4be:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <uptime_hi>
     4c2:	8f 5f       	subi	r24, 0xFF	; 255
     4c4:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <uptime_hi>
     4c8:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     4cc:	80 ff       	sbrs	r24, 0
     4ce:	05 c0       	rjmp	.+10     	; 0x4da <__stack+0x7b>
     4d0:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
     4d4:	80 61       	ori	r24, 0x10	; 16
     4d6:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
     4da:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
     4de:	81 11       	cpse	r24, r1
     4e0:	0e c1       	rjmp	.+540    	; 0x6fe <__stack+0x29f>
     4e2:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     4e6:	8f 7d       	andi	r24, 0xDF	; 223
     4e8:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <flags_0202>
     4ec:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     4f0:	8e 31       	cpi	r24, 0x1E	; 30
     4f2:	48 f0       	brcs	.+18     	; 0x506 <__stack+0xa7>
     4f4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     4f8:	80 fd       	sbrc	r24, 0
     4fa:	05 c0       	rjmp	.+10     	; 0x506 <__stack+0xa7>
     4fc:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     500:	82 60       	ori	r24, 0x02	; 2
     502:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     506:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <sec_cnt>
     50a:	8c 33       	cpi	r24, 0x3C	; 60
     50c:	08 f4       	brcc	.+2      	; 0x510 <__stack+0xb1>
     50e:	a1 c1       	rjmp	.+834    	; 0x852 <__stack+0x3f3>
     510:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <sec_cnt>
     514:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     518:	8f 5f       	subi	r24, 0xFF	; 255
     51a:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <min_cnt>
     51e:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     522:	82 ff       	sbrs	r24, 2
     524:	09 c0       	rjmp	.+18     	; 0x538 <__stack+0xd9>
     526:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     52a:	8f 30       	cpi	r24, 0x0F	; 15
     52c:	28 f4       	brcc	.+10     	; 0x538 <__stack+0xd9>
     52e:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <start_delay_15>
     532:	8f 5f       	subi	r24, 0xFF	; 255
     534:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <start_delay_15>
     538:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     53c:	83 fd       	sbrc	r24, 3
     53e:	e3 c0       	rjmp	.+454    	; 0x706 <__stack+0x2a7>
     540:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
     544:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     548:	8c 33       	cpi	r24, 0x3C	; 60
     54a:	08 f0       	brcs	.+2      	; 0x54e <__stack+0xef>
     54c:	e2 c0       	rjmp	.+452    	; 0x712 <__stack+0x2b3>
     54e:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <defrost_accum_min>
     552:	8f 5f       	subi	r24, 0xFF	; 255
     554:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <defrost_accum_min>
     558:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     55c:	88 23       	and	r24, r24
     55e:	29 f0       	breq	.+10     	; 0x56a <__stack+0x10b>
     560:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
     564:	81 50       	subi	r24, 0x01	; 1
     566:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
     56a:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     56e:	88 23       	and	r24, r24
     570:	09 f4       	brne	.+2      	; 0x574 <__stack+0x115>
     572:	de c0       	rjmp	.+444    	; 0x730 <__stack+0x2d1>
     574:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     578:	80 fd       	sbrc	r24, 0
     57a:	da c0       	rjmp	.+436    	; 0x730 <__stack+0x2d1>
     57c:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     580:	81 50       	subi	r24, 0x01	; 1
     582:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     586:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     58a:	88 23       	and	r24, r24
     58c:	49 f0       	breq	.+18     	; 0x5a0 <__stack+0x141>
     58e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     592:	80 ff       	sbrs	r24, 0
     594:	05 c0       	rjmp	.+10     	; 0x5a0 <__stack+0x141>
     596:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
     59a:	81 50       	subi	r24, 0x01	; 1
     59c:	80 93 ee 00 	sts	0x00EE, r24	; 0x8000ee <door_close_cnt1>
     5a0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     5a4:	80 fd       	sbrc	r24, 0
     5a6:	d7 c0       	rjmp	.+430    	; 0x756 <__stack+0x2f7>
     5a8:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     5ac:	88 23       	and	r24, r24
     5ae:	29 f0       	breq	.+10     	; 0x5ba <__stack+0x15b>
     5b0:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <door_close_cnt4>
     5b4:	81 50       	subi	r24, 0x01	; 1
     5b6:	80 93 eb 00 	sts	0x00EB, r24	; 0x8000eb <door_close_cnt4>
     5ba:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     5be:	82 fd       	sbrc	r24, 2
     5c0:	16 c0       	rjmp	.+44     	; 0x5ee <__stack+0x18f>
     5c2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     5c6:	86 fd       	sbrc	r24, 6
     5c8:	12 c0       	rjmp	.+36     	; 0x5ee <__stack+0x18f>
     5ca:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     5ce:	88 23       	and	r24, r24
     5d0:	29 f0       	breq	.+10     	; 0x5dc <__stack+0x17d>
     5d2:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
     5d6:	81 50       	subi	r24, 0x01	; 1
     5d8:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <defrost_tmr1>
     5dc:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     5e0:	88 23       	and	r24, r24
     5e2:	29 f0       	breq	.+10     	; 0x5ee <__stack+0x18f>
     5e4:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
     5e8:	81 50       	subi	r24, 0x01	; 1
     5ea:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <defrost_tmr3>
     5ee:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     5f2:	80 ff       	sbrs	r24, 0
     5f4:	bb c0       	rjmp	.+374    	; 0x76c <__stack+0x30d>
     5f6:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     5fa:	80 33       	cpi	r24, 0x30	; 48
     5fc:	08 f0       	brcs	.+2      	; 0x600 <__stack+0x1a1>
     5fe:	b6 c0       	rjmp	.+364    	; 0x76c <__stack+0x30d>
     600:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     604:	82 fd       	sbrc	r24, 2
     606:	b2 c0       	rjmp	.+356    	; 0x76c <__stack+0x30d>
     608:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     60c:	88 23       	and	r24, r24
     60e:	29 f0       	breq	.+10     	; 0x61a <__stack+0x1bb>
     610:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
     614:	81 50       	subi	r24, 0x01	; 1
     616:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <defrost_tmr2>
     61a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     61e:	85 ff       	sbrs	r24, 5
     620:	a7 c0       	rjmp	.+334    	; 0x770 <__stack+0x311>
     622:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
     626:	85 38       	cpi	r24, 0x85	; 133
     628:	08 f0       	brcs	.+2      	; 0x62c <__stack+0x1cd>
     62a:	a2 c0       	rjmp	.+324    	; 0x770 <__stack+0x311>
     62c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     630:	82 fd       	sbrc	r24, 2
     632:	9e c0       	rjmp	.+316    	; 0x770 <__stack+0x311>
     634:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     638:	88 23       	and	r24, r24
     63a:	29 f0       	breq	.+10     	; 0x646 <__stack+0x1e7>
     63c:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
     640:	81 50       	subi	r24, 0x01	; 1
     642:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <defrost_tmr5>
     646:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     64a:	88 23       	and	r24, r24
     64c:	49 f0       	breq	.+18     	; 0x660 <__stack+0x201>
     64e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     652:	89 70       	andi	r24, 0x09	; 9
     654:	29 f0       	breq	.+10     	; 0x660 <__stack+0x201>
     656:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     65a:	81 50       	subi	r24, 0x01	; 1
     65c:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     660:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     664:	88 23       	and	r24, r24
     666:	49 f0       	breq	.+18     	; 0x67a <__stack+0x21b>
     668:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     66c:	89 70       	andi	r24, 0x09	; 9
     66e:	29 f0       	breq	.+10     	; 0x67a <__stack+0x21b>
     670:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     674:	81 50       	subi	r24, 0x01	; 1
     676:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     67a:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <alarm_blink_toggle>
     67e:	81 30       	cpi	r24, 0x01	; 1
     680:	09 f0       	breq	.+2      	; 0x684 <__stack+0x225>
     682:	78 c0       	rjmp	.+240    	; 0x774 <__stack+0x315>
     684:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
     688:	8a e1       	ldi	r24, 0x1A	; 26
     68a:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <alarm_blink_phase>
     68e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     692:	82 ff       	sbrs	r24, 2
     694:	74 c0       	rjmp	.+232    	; 0x77e <__stack+0x31f>
     696:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <alarm_blink_phase>
     69a:	84 e2       	ldi	r24, 0x24	; 36
     69c:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <alarm_blink_toggle>
     6a0:	6e c0       	rjmp	.+220    	; 0x77e <__stack+0x31f>
     6a2:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
     6a6:	81 50       	subi	r24, 0x01	; 1
     6a8:	15 ce       	rjmp	.-982    	; 0x2d4 <update_timers_1sec+0x2e>
     6aa:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
     6ae:	81 50       	subi	r24, 0x01	; 1
     6b0:	18 ce       	rjmp	.-976    	; 0x2e2 <update_timers_1sec+0x3c>
     6b2:	10 92 bc 00 	sts	0x00BC, r1	; 0x8000bc <btn1_hold_timer>
     6b6:	34 ce       	rjmp	.-920    	; 0x320 <update_timers_1sec+0x7a>
     6b8:	10 92 bb 00 	sts	0x00BB, r1	; 0x8000bb <btn2_hold_timer>
     6bc:	3f ce       	rjmp	.-898    	; 0x33c <update_timers_1sec+0x96>
     6be:	89 e1       	ldi	r24, 0x19	; 25
     6c0:	80 93 d0 00 	sts	0x00D0, r24	; 0x8000d0 <stage_timeout_val>
     6c4:	83 e0       	ldi	r24, 0x03	; 3
     6c6:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
     6ca:	84 e0       	ldi	r24, 0x04	; 4
     6cc:	92 ce       	rjmp	.-732    	; 0x3f2 <update_timers_1sec+0x14c>
     6ce:	86 e0       	ldi	r24, 0x06	; 6
     6d0:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
     6d4:	cd ce       	rjmp	.-614    	; 0x470 <__stack+0x11>
     6d6:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     6da:	8f 7b       	andi	r24, 0xBF	; 191
     6dc:	d0 ce       	rjmp	.-608    	; 0x47e <__stack+0x1f>
     6de:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     6e2:	8c 33       	cpi	r24, 0x3C	; 60
     6e4:	28 f4       	brcc	.+10     	; 0x6f0 <__stack+0x291>
     6e6:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     6ea:	8f 5f       	subi	r24, 0xFF	; 255
     6ec:	80 93 f0 00 	sts	0x00F0, r24	; 0x8000f0 <door_open_timer>
     6f0:	10 92 da 00 	sts	0x00DA, r1	; 0x8000da <uptime_lo>
     6f4:	10 92 d9 00 	sts	0x00D9, r1	; 0x8000d9 <uptime_hi>
     6f8:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     6fc:	e5 ce       	rjmp	.-566    	; 0x4c8 <__stack+0x69>
     6fe:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <flags_0202>
     702:	81 50       	subi	r24, 0x01	; 1
     704:	f1 ce       	rjmp	.-542    	; 0x4e8 <__stack+0x89>
     706:	80 91 ce 00 	lds	r24, 0x00CE	; 0x8000ce <heating_time_cnt>
     70a:	8f 5f       	subi	r24, 0xFF	; 255
     70c:	80 93 ce 00 	sts	0x00CE, r24	; 0x8000ce <heating_time_cnt>
     710:	19 cf       	rjmp	.-462    	; 0x544 <__stack+0xe5>
     712:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
     716:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     71a:	8f 3f       	cpi	r24, 0xFF	; 255
     71c:	31 f0       	breq	.+12     	; 0x72a <__stack+0x2cb>
     71e:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <defrost_counter>
     722:	8f 5f       	subi	r24, 0xFF	; 255
     724:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
     728:	17 cf       	rjmp	.-466    	; 0x558 <__stack+0xf9>
     72a:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
     72e:	14 cf       	rjmp	.-472    	; 0x558 <__stack+0xf9>
     730:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <door_close_cnt3>
     734:	81 11       	cpse	r24, r1
     736:	27 cf       	rjmp	.-434    	; 0x586 <__stack+0x127>
     738:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     73c:	87 ff       	sbrs	r24, 7
     73e:	23 cf       	rjmp	.-442    	; 0x586 <__stack+0x127>
     740:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
     744:	8f 77       	andi	r24, 0x7F	; 127
     746:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
     74a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
     74e:	80 61       	ori	r24, 0x10	; 16
     750:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
     754:	18 cf       	rjmp	.-464    	; 0x586 <__stack+0x127>
     756:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     75a:	88 23       	and	r24, r24
     75c:	09 f4       	brne	.+2      	; 0x760 <__stack+0x301>
     75e:	2d cf       	rjmp	.-422    	; 0x5ba <__stack+0x15b>
     760:	80 91 ed 00 	lds	r24, 0x00ED	; 0x8000ed <door_close_cnt2>
     764:	81 50       	subi	r24, 0x01	; 1
     766:	80 93 ed 00 	sts	0x00ED, r24	; 0x8000ed <door_close_cnt2>
     76a:	27 cf       	rjmp	.-434    	; 0x5ba <__stack+0x15b>
     76c:	8c e3       	ldi	r24, 0x3C	; 60
     76e:	53 cf       	rjmp	.-346    	; 0x616 <__stack+0x1b7>
     770:	85 e0       	ldi	r24, 0x05	; 5
     772:	67 cf       	rjmp	.-306    	; 0x642 <__stack+0x1e3>
     774:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
     778:	81 30       	cpi	r24, 0x01	; 1
     77a:	09 f4       	brne	.+2      	; 0x77e <__stack+0x31f>
     77c:	8c cf       	rjmp	.-232    	; 0x696 <__stack+0x237>
     77e:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     782:	88 30       	cpi	r24, 0x08	; 8
     784:	98 f1       	brcs	.+102    	; 0x7ec <__stack+0x38d>
     786:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     78a:	81 fd       	sbrc	r24, 1
     78c:	98 c0       	rjmp	.+304    	; 0x8be <__stack+0x45f>
     78e:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     792:	80 fd       	sbrc	r24, 0
     794:	94 c0       	rjmp	.+296    	; 0x8be <__stack+0x45f>
     796:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     79a:	81 fd       	sbrc	r24, 1
     79c:	90 c0       	rjmp	.+288    	; 0x8be <__stack+0x45f>
     79e:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <timer_16_b>
     7a2:	90 91 e6 00 	lds	r25, 0x00E6	; 0x8000e6 <timer_16_b+0x1>
     7a6:	01 96       	adiw	r24, 0x01	; 1
     7a8:	90 93 e6 00 	sts	0x00E6, r25	; 0x8000e6 <timer_16_b+0x1>
     7ac:	80 93 e5 00 	sts	0x00E5, r24	; 0x8000e5 <timer_16_b>
     7b0:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     7b4:	88 23       	and	r24, r24
     7b6:	49 f0       	breq	.+18     	; 0x7ca <__stack+0x36b>
     7b8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     7bc:	81 ff       	sbrs	r24, 1
     7be:	05 c0       	rjmp	.+10     	; 0x7ca <__stack+0x36b>
     7c0:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
     7c4:	81 50       	subi	r24, 0x01	; 1
     7c6:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
     7ca:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
     7ce:	87 ff       	sbrs	r24, 7
     7d0:	0d c0       	rjmp	.+26     	; 0x7ec <__stack+0x38d>
     7d2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     7d6:	81 fd       	sbrc	r24, 1
     7d8:	77 c0       	rjmp	.+238    	; 0x8c8 <__stack+0x469>
     7da:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <timer_16_comp>
     7de:	90 91 dc 00 	lds	r25, 0x00DC	; 0x8000dc <timer_16_comp+0x1>
     7e2:	01 96       	adiw	r24, 0x01	; 1
     7e4:	90 93 dc 00 	sts	0x00DC, r25	; 0x8000dc <timer_16_comp+0x1>
     7e8:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <timer_16_comp>
     7ec:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     7f0:	85 ff       	sbrs	r24, 5
     7f2:	09 c0       	rjmp	.+18     	; 0x806 <__stack+0x3a7>
     7f4:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     7f8:	8f 3f       	cpi	r24, 0xFF	; 255
     7fa:	29 f0       	breq	.+10     	; 0x806 <__stack+0x3a7>
     7fc:	80 91 cc 00 	lds	r24, 0x00CC	; 0x8000cc <comp_off_timer>
     800:	8f 5f       	subi	r24, 0xFF	; 255
     802:	80 93 cc 00 	sts	0x00CC, r24	; 0x8000cc <comp_off_timer>
     806:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     80a:	88 23       	and	r24, r24
     80c:	29 f0       	breq	.+10     	; 0x818 <__stack+0x3b9>
     80e:	80 91 d2 00 	lds	r24, 0x00D2	; 0x8000d2 <defrost_delay_cnt>
     812:	81 50       	subi	r24, 0x01	; 1
     814:	80 93 d2 00 	sts	0x00D2, r24	; 0x8000d2 <defrost_delay_cnt>
     818:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     81c:	88 23       	and	r24, r24
     81e:	29 f0       	breq	.+10     	; 0x82a <__stack+0x3cb>
     820:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
     824:	81 50       	subi	r24, 0x01	; 1
     826:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <high_temp_mute>
     82a:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
     82e:	8f 36       	cpi	r24, 0x6F	; 111
     830:	08 f0       	brcs	.+2      	; 0x834 <__stack+0x3d5>
     832:	4f c0       	rjmp	.+158    	; 0x8d2 <__stack+0x473>
     834:	10 92 f6 00 	sts	0x00F6, r1	; 0x8000f6 <temp_alarm_delay>
     838:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     83c:	80 ff       	sbrs	r24, 0
     83e:	09 c0       	rjmp	.+18     	; 0x852 <__stack+0x3f3>
     840:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     844:	81 11       	cpse	r24, r1
     846:	50 c0       	rjmp	.+160    	; 0x8e8 <__stack+0x489>
     848:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     84c:	88 60       	ori	r24, 0x08	; 8
     84e:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     852:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <min_cnt>
     856:	8c 33       	cpi	r24, 0x3C	; 60
     858:	88 f1       	brcs	.+98     	; 0x8bc <__stack+0x45d>
     85a:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <min_cnt>
     85e:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     862:	80 68       	ori	r24, 0x80	; 128
     864:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     868:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     86c:	8f 3f       	cpi	r24, 0xFF	; 255
     86e:	41 f0       	breq	.+16     	; 0x880 <__stack+0x421>
     870:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     874:	82 fd       	sbrc	r24, 2
     876:	04 c0       	rjmp	.+8      	; 0x880 <__stack+0x421>
     878:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     87c:	81 72       	andi	r24, 0x21	; 33
     87e:	d1 f1       	breq	.+116    	; 0x8f4 <__stack+0x495>
     880:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     884:	82 ff       	sbrs	r24, 2
     886:	08 c0       	rjmp	.+16     	; 0x898 <__stack+0x439>
     888:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
     88c:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
     890:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
     894:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
     898:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     89c:	8f 3f       	cpi	r24, 0xFF	; 255
     89e:	29 f0       	breq	.+10     	; 0x8aa <__stack+0x44b>
     8a0:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     8a4:	8f 5f       	subi	r24, 0xFF	; 255
     8a6:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <work_minutes>
     8aa:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     8ae:	8f 3f       	cpi	r24, 0xFF	; 255
     8b0:	29 f0       	breq	.+10     	; 0x8bc <__stack+0x45d>
     8b2:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
     8b6:	8f 5f       	subi	r24, 0xFF	; 255
     8b8:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <high_temp_cnt>
     8bc:	08 95       	ret
     8be:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
     8c2:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
     8c6:	74 cf       	rjmp	.-280    	; 0x7b0 <__stack+0x351>
     8c8:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <timer_16_comp+0x1>
     8cc:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <timer_16_comp>
     8d0:	8d cf       	rjmp	.-230    	; 0x7ec <__stack+0x38d>
     8d2:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     8d6:	8f 3f       	cpi	r24, 0xFF	; 255
     8d8:	09 f4       	brne	.+2      	; 0x8dc <__stack+0x47d>
     8da:	ae cf       	rjmp	.-164    	; 0x838 <__stack+0x3d9>
     8dc:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
     8e0:	8f 5f       	subi	r24, 0xFF	; 255
     8e2:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <temp_alarm_delay>
     8e6:	a8 cf       	rjmp	.-176    	; 0x838 <__stack+0x3d9>
     8e8:	80 91 2c 01 	lds	r24, 0x012C	; 0x80012c <test_timer>
     8ec:	81 50       	subi	r24, 0x01	; 1
     8ee:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     8f2:	af cf       	rjmp	.-162    	; 0x852 <__stack+0x3f3>
     8f4:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <comp_run_min>
     8f8:	8f 5f       	subi	r24, 0xFF	; 255
     8fa:	cc cf       	rjmp	.-104    	; 0x894 <__stack+0x435>

000008fc <handle_button_events>:
     8fc:	90 91 c7 00 	lds	r25, 0x00C7	; 0x8000c7 <mode_code_prev>
     900:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     904:	98 13       	cpse	r25, r24
     906:	35 c1       	rjmp	.+618    	; 0xb72 <handle_button_events+0x276>
     908:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     90c:	8f 3f       	cpi	r24, 0xFF	; 255
     90e:	29 f0       	breq	.+10     	; 0x91a <handle_button_events+0x1e>
     910:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     914:	8f 5f       	subi	r24, 0xFF	; 255
     916:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <btn_hold_tick>
     91a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     91e:	80 93 c7 00 	sts	0x00C7, r24	; 0x8000c7 <mode_code_prev>
     922:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     926:	82 30       	cpi	r24, 0x02	; 2
     928:	21 f1       	breq	.+72     	; 0x972 <handle_button_events+0x76>
     92a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     92e:	84 30       	cpi	r24, 0x04	; 4
     930:	01 f1       	breq	.+64     	; 0x972 <handle_button_events+0x76>
     932:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     936:	86 30       	cpi	r24, 0x06	; 6
     938:	e1 f0       	breq	.+56     	; 0x972 <handle_button_events+0x76>
     93a:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     93e:	88 30       	cpi	r24, 0x08	; 8
     940:	c1 f0       	breq	.+48     	; 0x972 <handle_button_events+0x76>
     942:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <btn_hold_tick>
     946:	81 32       	cpi	r24, 0x21	; 33
     948:	a0 f0       	brcs	.+40     	; 0x972 <handle_button_events+0x76>
     94a:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
     94e:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     952:	87 fd       	sbrc	r24, 7
     954:	0e c0       	rjmp	.+28     	; 0x972 <handle_button_events+0x76>
     956:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     95a:	80 68       	ori	r24, 0x80	; 128
     95c:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     960:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     964:	80 fd       	sbrc	r24, 0
     966:	05 c0       	rjmp	.+10     	; 0x972 <handle_button_events+0x76>
     968:	40 e0       	ldi	r20, 0x00	; 0
     96a:	60 e0       	ldi	r22, 0x00	; 0
     96c:	8f e0       	ldi	r24, 0x0F	; 15
     96e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     972:	80 91 c8 00 	lds	r24, 0x00C8	; 0x8000c8 <mode_code>
     976:	83 30       	cpi	r24, 0x03	; 3
     978:	09 f4       	brne	.+2      	; 0x97c <handle_button_events+0x80>
     97a:	49 c1       	rjmp	.+658    	; 0xc0e <handle_button_events+0x312>
     97c:	08 f0       	brcs	.+2      	; 0x980 <handle_button_events+0x84>
     97e:	10 c1       	rjmp	.+544    	; 0xba0 <handle_button_events+0x2a4>
     980:	88 23       	and	r24, r24
     982:	09 f4       	brne	.+2      	; 0x986 <handle_button_events+0x8a>
     984:	22 c1       	rjmp	.+580    	; 0xbca <handle_button_events+0x2ce>
     986:	81 30       	cpi	r24, 0x01	; 1
     988:	09 f4       	brne	.+2      	; 0x98c <handle_button_events+0x90>
     98a:	29 c1       	rjmp	.+594    	; 0xbde <handle_button_events+0x2e2>
     98c:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     990:	83 ff       	sbrs	r24, 3
     992:	20 c0       	rjmp	.+64     	; 0x9d4 <handle_button_events+0xd8>
     994:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     998:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     99c:	80 ff       	sbrs	r24, 0
     99e:	87 c1       	rjmp	.+782    	; 0xcae <handle_button_events+0x3b2>
     9a0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     9a4:	87 7f       	andi	r24, 0xF7	; 247
     9a6:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     9aa:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     9ae:	80 61       	ori	r24, 0x10	; 16
     9b0:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     9b4:	8e e1       	ldi	r24, 0x1E	; 30
     9b6:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     9ba:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     9be:	84 30       	cpi	r24, 0x04	; 4
     9c0:	09 f0       	breq	.+2      	; 0x9c4 <handle_button_events+0xc8>
     9c2:	61 c1       	rjmp	.+706    	; 0xc86 <handle_button_events+0x38a>
     9c4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     9c8:	92 e0       	ldi	r25, 0x02	; 2
     9ca:	89 27       	eor	r24, r25
     9cc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     9d0:	90 93 ba 00 	sts	0x00BA, r25	; 0x8000ba <test_submode>
     9d4:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     9d8:	84 ff       	sbrs	r24, 4
     9da:	33 c0       	rjmp	.+102    	; 0xa42 <handle_button_events+0x146>
     9dc:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     9e0:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     9e4:	80 ff       	sbrs	r24, 0
     9e6:	b2 c1       	rjmp	.+868    	; 0xd4c <handle_button_events+0x450>
     9e8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     9ec:	8f 7e       	andi	r24, 0xEF	; 239
     9ee:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     9f2:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     9f6:	80 68       	ori	r24, 0x80	; 128
     9f8:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     9fc:	8e e1       	ldi	r24, 0x1E	; 30
     9fe:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     a02:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     a06:	84 30       	cpi	r24, 0x04	; 4
     a08:	09 f0       	breq	.+2      	; 0xa0c <handle_button_events+0x110>
     a0a:	8c c1       	rjmp	.+792    	; 0xd24 <handle_button_events+0x428>
     a0c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     a10:	90 e2       	ldi	r25, 0x20	; 32
     a12:	89 27       	eor	r24, r25
     a14:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     a18:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     a1c:	83 ff       	sbrs	r24, 3
     a1e:	78 c1       	rjmp	.+752    	; 0xd10 <handle_button_events+0x414>
     a20:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     a24:	8f 7e       	andi	r24, 0xEF	; 239
     a26:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     a2a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     a2e:	84 ff       	sbrs	r24, 4
     a30:	74 c1       	rjmp	.+744    	; 0xd1a <handle_button_events+0x41e>
     a32:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     a36:	8d 7f       	andi	r24, 0xFD	; 253
     a38:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     a3c:	83 e0       	ldi	r24, 0x03	; 3
     a3e:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <test_submode>
     a42:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a46:	82 ff       	sbrs	r24, 2
     a48:	1c c0       	rjmp	.+56     	; 0xa82 <handle_button_events+0x186>
     a4a:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     a4e:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a52:	8b 7f       	andi	r24, 0xFB	; 251
     a54:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     a58:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     a5c:	80 ff       	sbrs	r24, 0
     a5e:	b8 c1       	rjmp	.+880    	; 0xdd0 <handle_button_events+0x4d4>
     a60:	8e e1       	ldi	r24, 0x1E	; 30
     a62:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     a66:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     a6a:	84 30       	cpi	r24, 0x04	; 4
     a6c:	09 f0       	breq	.+2      	; 0xa70 <handle_button_events+0x174>
     a6e:	9c c1       	rjmp	.+824    	; 0xda8 <handle_button_events+0x4ac>
     a70:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     a74:	91 e0       	ldi	r25, 0x01	; 1
     a76:	89 27       	eor	r24, r25
     a78:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     a7c:	85 e0       	ldi	r24, 0x05	; 5
     a7e:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <test_submode>
     a82:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a86:	81 ff       	sbrs	r24, 1
     a88:	1b c0       	rjmp	.+54     	; 0xac0 <handle_button_events+0x1c4>
     a8a:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     a8e:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     a92:	8d 7f       	andi	r24, 0xFD	; 253
     a94:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     a98:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     a9c:	80 ff       	sbrs	r24, 0
     a9e:	c8 c1       	rjmp	.+912    	; 0xe30 <handle_button_events+0x534>
     aa0:	8e e1       	ldi	r24, 0x1E	; 30
     aa2:	80 93 2c 01 	sts	0x012C, r24	; 0x80012c <test_timer>
     aa6:	90 91 2b 01 	lds	r25, 0x012B	; 0x80012b <test_step>
     aaa:	94 30       	cpi	r25, 0x04	; 4
     aac:	09 f0       	breq	.+2      	; 0xab0 <handle_button_events+0x1b4>
     aae:	ac c1       	rjmp	.+856    	; 0xe08 <handle_button_events+0x50c>
     ab0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     ab4:	28 e0       	ldi	r18, 0x08	; 8
     ab6:	82 27       	eor	r24, r18
     ab8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
     abc:	90 93 ba 00 	sts	0x00BA, r25	; 0x8000ba <test_submode>
     ac0:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     ac4:	80 ff       	sbrs	r24, 0
     ac6:	2b c0       	rjmp	.+86     	; 0xb1e <handle_button_events+0x222>
     ac8:	22 e0       	ldi	r18, 0x02	; 2
     aca:	20 93 2d 01 	sts	0x012D, r18	; 0x80012d <reset_state_flag>
     ace:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     ad2:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <btn_edge_flags>
     ad6:	9e 7f       	andi	r25, 0xFE	; 254
     ad8:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <btn_edge_flags>
     adc:	90 91 b0 00 	lds	r25, 0x00B0	; 0x8000b0 <periodic_flags>
     ae0:	94 60       	ori	r25, 0x04	; 4
     ae2:	90 93 b0 00 	sts	0x00B0, r25	; 0x8000b0 <periodic_flags>
     ae6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     aea:	80 fd       	sbrc	r24, 0
     aec:	11 c0       	rjmp	.+34     	; 0xb10 <handle_button_events+0x214>
     aee:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     af2:	82 27       	eor	r24, r18
     af4:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     af8:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
     afc:	80 fd       	sbrc	r24, 0
     afe:	08 c0       	rjmp	.+16     	; 0xb10 <handle_button_events+0x214>
     b00:	10 92 50 01 	sts	0x0150, r1	; 0x800150 <btn_hold_cnt+0x4>
     b04:	10 92 51 01 	sts	0x0151, r1	; 0x800151 <btn_hold_cnt+0x5>
     b08:	10 92 52 01 	sts	0x0152, r1	; 0x800152 <btn_hold_cnt+0x6>
     b0c:	10 92 53 01 	sts	0x0153, r1	; 0x800153 <btn_hold_cnt+0x7>
     b10:	60 91 3e 01 	lds	r22, 0x013E	; 0x80013e <state_flags>
     b14:	66 95       	lsr	r22
     b16:	61 70       	andi	r22, 0x01	; 1
     b18:	87 e3       	ldi	r24, 0x37	; 55
     b1a:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     b1e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b22:	82 72       	andi	r24, 0x22	; 34
     b24:	80 32       	cpi	r24, 0x20	; 32
     b26:	91 f4       	brne	.+36     	; 0xb4c <handle_button_events+0x250>
     b28:	82 e0       	ldi	r24, 0x02	; 2
     b2a:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
     b2e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b32:	8f 7d       	andi	r24, 0xDF	; 223
     b34:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     b38:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b3c:	8a 61       	ori	r24, 0x1A	; 26
     b3e:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     b42:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     b46:	8d 7f       	andi	r24, 0xFD	; 253
     b48:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     b4c:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     b50:	81 ff       	sbrs	r24, 1
     b52:	8a c1       	rjmp	.+788    	; 0xe68 <handle_button_events+0x56c>
     b54:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     b58:	84 60       	ori	r24, 0x04	; 4
     b5a:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     b5e:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
     b62:	81 11       	cpse	r24, r1
     b64:	85 c1       	rjmp	.+778    	; 0xe70 <handle_button_events+0x574>
     b66:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     b6a:	8e 7f       	andi	r24, 0xFE	; 254
     b6c:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
     b70:	08 95       	ret
     b72:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
     b76:	8f 7d       	andi	r24, 0xDF	; 223
     b78:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
     b7c:	10 92 2a 01 	sts	0x012A, r1	; 0x80012a <btn_hold_tick>
     b80:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     b84:	8f 71       	andi	r24, 0x1F	; 31
     b86:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     b8a:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     b8e:	8c 77       	andi	r24, 0x7C	; 124
     b90:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     b94:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     b98:	8f 7b       	andi	r24, 0xBF	; 191
     b9a:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     b9e:	bd ce       	rjmp	.-646    	; 0x91a <handle_button_events+0x1e>
     ba0:	87 30       	cpi	r24, 0x07	; 7
     ba2:	09 f4       	brne	.+2      	; 0xba6 <handle_button_events+0x2aa>
     ba4:	48 c0       	rjmp	.+144    	; 0xc36 <handle_button_events+0x33a>
     ba6:	89 30       	cpi	r24, 0x09	; 9
     ba8:	09 f4       	brne	.+2      	; 0xbac <handle_button_events+0x2b0>
     baa:	56 c0       	rjmp	.+172    	; 0xc58 <handle_button_events+0x35c>
     bac:	85 30       	cpi	r24, 0x05	; 5
     bae:	09 f0       	breq	.+2      	; 0xbb2 <handle_button_events+0x2b6>
     bb0:	ed ce       	rjmp	.-550    	; 0x98c <handle_button_events+0x90>
     bb2:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     bb6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     bba:	86 fd       	sbrc	r24, 6
     bbc:	e7 ce       	rjmp	.-562    	; 0x98c <handle_button_events+0x90>
     bbe:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     bc2:	80 66       	ori	r24, 0x60	; 96
     bc4:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
     bc8:	e1 ce       	rjmp	.-574    	; 0x98c <handle_button_events+0x90>
     bca:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     bce:	87 fd       	sbrc	r24, 7
     bd0:	dd ce       	rjmp	.-582    	; 0x98c <handle_button_events+0x90>
     bd2:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     bd6:	84 68       	ori	r24, 0x84	; 132
     bd8:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     bdc:	d7 ce       	rjmp	.-594    	; 0x98c <handle_button_events+0x90>
     bde:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     be2:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     be6:	86 ff       	sbrs	r24, 6
     be8:	0a c0       	rjmp	.+20     	; 0xbfe <handle_button_events+0x302>
     bea:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     bee:	80 64       	ori	r24, 0x40	; 64
     bf0:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     bf4:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     bf8:	8f 7b       	andi	r24, 0xBF	; 191
     bfa:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     bfe:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     c02:	85 fd       	sbrc	r24, 5
     c04:	c3 ce       	rjmp	.-634    	; 0x98c <handle_button_events+0x90>
     c06:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     c0a:	81 62       	ori	r24, 0x21	; 33
     c0c:	e5 cf       	rjmp	.-54     	; 0xbd8 <handle_button_events+0x2dc>
     c0e:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     c12:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <cfg_val_19>
     c16:	81 e0       	ldi	r24, 0x01	; 1
     c18:	91 11       	cpse	r25, r1
     c1a:	80 e0       	ldi	r24, 0x00	; 0
     c1c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
     c20:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     c24:	80 62       	ori	r24, 0x20	; 32
     c26:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     c2a:	60 91 2f 01 	lds	r22, 0x012F	; 0x80012f <cfg_val_19>
     c2e:	89 e1       	ldi	r24, 0x19	; 25
     c30:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     c34:	ab ce       	rjmp	.-682    	; 0x98c <handle_button_events+0x90>
     c36:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     c3a:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     c3e:	80 fd       	sbrc	r24, 0
     c40:	a5 ce       	rjmp	.-694    	; 0x98c <handle_button_events+0x90>
     c42:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     c46:	88 60       	ori	r24, 0x08	; 8
     c48:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     c4c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     c50:	81 60       	ori	r24, 0x01	; 1
     c52:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     c56:	9a ce       	rjmp	.-716    	; 0x98c <handle_button_events+0x90>
     c58:	10 92 b3 00 	sts	0x00B3, r1	; 0x8000b3 <start_delay_15>
     c5c:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     c60:	61 e0       	ldi	r22, 0x01	; 1
     c62:	98 2f       	mov	r25, r24
     c64:	92 70       	andi	r25, 0x02	; 2
     c66:	81 fd       	sbrc	r24, 1
     c68:	60 e0       	ldi	r22, 0x00	; 0
     c6a:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     c6e:	8d 7f       	andi	r24, 0xFD	; 253
     c70:	91 11       	cpse	r25, r1
     c72:	07 c0       	rjmp	.+14     	; 0xc82 <handle_button_events+0x386>
     c74:	92 e0       	ldi	r25, 0x02	; 2
     c76:	89 2b       	or	r24, r25
     c78:	81 60       	ori	r24, 0x01	; 1
     c7a:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
     c7e:	8b e4       	ldi	r24, 0x4B	; 75
     c80:	d7 cf       	rjmp	.-82     	; 0xc30 <handle_button_events+0x334>
     c82:	90 e0       	ldi	r25, 0x00	; 0
     c84:	f8 cf       	rjmp	.-16     	; 0xc76 <handle_button_events+0x37a>
     c86:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     c8a:	84 30       	cpi	r24, 0x04	; 4
     c8c:	08 f0       	brcs	.+2      	; 0xc90 <handle_button_events+0x394>
     c8e:	a2 ce       	rjmp	.-700    	; 0x9d4 <handle_button_events+0xd8>
     c90:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     c94:	84 ff       	sbrs	r24, 4
     c96:	9e ce       	rjmp	.-708    	; 0x9d4 <handle_button_events+0xd8>
     c98:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     c9c:	81 30       	cpi	r24, 0x01	; 1
     c9e:	09 f4       	brne	.+2      	; 0xca2 <handle_button_events+0x3a6>
     ca0:	99 ce       	rjmp	.-718    	; 0x9d4 <handle_button_events+0xd8>
     ca2:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     ca6:	8f 5f       	subi	r24, 0xFF	; 255
     ca8:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     cac:	93 ce       	rjmp	.-730    	; 0x9d4 <handle_button_events+0xd8>
     cae:	40 e0       	ldi	r20, 0x00	; 0
     cb0:	60 e0       	ldi	r22, 0x00	; 0
     cb2:	8f e0       	ldi	r24, 0x0F	; 15
     cb4:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     cb8:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     cbc:	87 7f       	andi	r24, 0xF7	; 247
     cbe:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     cc2:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     cc6:	80 61       	ori	r24, 0x10	; 16
     cc8:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     ccc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     cd0:	80 ff       	sbrs	r24, 0
     cd2:	13 c0       	rjmp	.+38     	; 0xcfa <handle_button_events+0x3fe>
     cd4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     cd8:	8e 7f       	andi	r24, 0xFE	; 254
     cda:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     cde:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     ce2:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     ce6:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     cea:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     cee:	60 91 39 01 	lds	r22, 0x0139	; 0x800139 <ff_temp_val>
     cf2:	85 e0       	ldi	r24, 0x05	; 5
     cf4:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     cf8:	6d ce       	rjmp	.-806    	; 0x9d4 <handle_button_events+0xd8>
     cfa:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     cfe:	83 30       	cpi	r24, 0x03	; 3
     d00:	20 f4       	brcc	.+8      	; 0xd0a <handle_button_events+0x40e>
     d02:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     d06:	8f 5f       	subi	r24, 0xFF	; 255
     d08:	ec cf       	rjmp	.-40     	; 0xce2 <handle_button_events+0x3e6>
     d0a:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <ff_temp_set>
     d0e:	eb cf       	rjmp	.-42     	; 0xce6 <handle_button_events+0x3ea>
     d10:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     d14:	90 e1       	ldi	r25, 0x10	; 16
     d16:	89 27       	eor	r24, r25
     d18:	86 ce       	rjmp	.-756    	; 0xa26 <handle_button_events+0x12a>
     d1a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     d1e:	92 e0       	ldi	r25, 0x02	; 2
     d20:	89 27       	eor	r24, r25
     d22:	8a ce       	rjmp	.-748    	; 0xa38 <handle_button_events+0x13c>
     d24:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d28:	84 30       	cpi	r24, 0x04	; 4
     d2a:	08 f0       	brcs	.+2      	; 0xd2e <handle_button_events+0x432>
     d2c:	8a ce       	rjmp	.-748    	; 0xa42 <handle_button_events+0x146>
     d2e:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     d32:	84 ff       	sbrs	r24, 4
     d34:	86 ce       	rjmp	.-756    	; 0xa42 <handle_button_events+0x146>
     d36:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d3a:	81 30       	cpi	r24, 0x01	; 1
     d3c:	09 f4       	brne	.+2      	; 0xd40 <handle_button_events+0x444>
     d3e:	81 ce       	rjmp	.-766    	; 0xa42 <handle_button_events+0x146>
     d40:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     d44:	8f 5f       	subi	r24, 0xFF	; 255
     d46:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     d4a:	7b ce       	rjmp	.-778    	; 0xa42 <handle_button_events+0x146>
     d4c:	80 91 ca 00 	lds	r24, 0x00CA	; 0x8000ca <btn_edge_flags>
     d50:	8f 7e       	andi	r24, 0xEF	; 239
     d52:	80 93 ca 00 	sts	0x00CA, r24	; 0x8000ca <btn_edge_flags>
     d56:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     d5a:	80 68       	ori	r24, 0x80	; 128
     d5c:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     d60:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     d64:	85 ff       	sbrs	r24, 5
     d66:	0f c0       	rjmp	.+30     	; 0xd86 <handle_button_events+0x48a>
     d68:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     d6c:	8f 7d       	andi	r24, 0xDF	; 223
     d6e:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     d72:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
     d76:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     d7a:	60 91 38 01 	lds	r22, 0x0138	; 0x800138 <frz_temp_set>
     d7e:	81 e4       	ldi	r24, 0x41	; 65
     d80:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
     d84:	5e ce       	rjmp	.-836    	; 0xa42 <handle_button_events+0x146>
     d86:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     d8a:	83 30       	cpi	r24, 0x03	; 3
     d8c:	50 f4       	brcc	.+20     	; 0xda2 <handle_button_events+0x4a6>
     d8e:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     d92:	8f 5f       	subi	r24, 0xFF	; 255
     d94:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     d98:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     d9c:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     da0:	ec cf       	rjmp	.-40     	; 0xd7a <handle_button_events+0x47e>
     da2:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <frz_temp_val>
     da6:	f8 cf       	rjmp	.-16     	; 0xd98 <handle_button_events+0x49c>
     da8:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     dac:	84 30       	cpi	r24, 0x04	; 4
     dae:	08 f0       	brcs	.+2      	; 0xdb2 <handle_button_events+0x4b6>
     db0:	68 ce       	rjmp	.-816    	; 0xa82 <handle_button_events+0x186>
     db2:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
     db6:	84 ff       	sbrs	r24, 4
     db8:	64 ce       	rjmp	.-824    	; 0xa82 <handle_button_events+0x186>
     dba:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     dbe:	81 30       	cpi	r24, 0x01	; 1
     dc0:	09 f4       	brne	.+2      	; 0xdc4 <handle_button_events+0x4c8>
     dc2:	5f ce       	rjmp	.-834    	; 0xa82 <handle_button_events+0x186>
     dc4:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     dc8:	8f 5f       	subi	r24, 0xFF	; 255
     dca:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     dce:	59 ce       	rjmp	.-846    	; 0xa82 <handle_button_events+0x186>
     dd0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     dd4:	90 e2       	ldi	r25, 0x20	; 32
     dd6:	89 27       	eor	r24, r25
     dd8:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     ddc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     de0:	85 ff       	sbrs	r24, 5
     de2:	4f ce       	rjmp	.-866    	; 0xa82 <handle_button_events+0x186>
     de4:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
     de8:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     dec:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
     df0:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
     df4:	84 e0       	ldi	r24, 0x04	; 4
     df6:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
     dfa:	88 e7       	ldi	r24, 0x78	; 120
     dfc:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <defrost_tmr3>
     e00:	85 e0       	ldi	r24, 0x05	; 5
     e02:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <defrost_tmr5>
     e06:	3d ce       	rjmp	.-902    	; 0xa82 <handle_button_events+0x186>
     e08:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e0c:	84 30       	cpi	r24, 0x04	; 4
     e0e:	08 f0       	brcs	.+2      	; 0xe12 <handle_button_events+0x516>
     e10:	57 ce       	rjmp	.-850    	; 0xac0 <handle_button_events+0x1c4>
     e12:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
     e16:	84 ff       	sbrs	r24, 4
     e18:	53 ce       	rjmp	.-858    	; 0xac0 <handle_button_events+0x1c4>
     e1a:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e1e:	81 30       	cpi	r24, 0x01	; 1
     e20:	09 f4       	brne	.+2      	; 0xe24 <handle_button_events+0x528>
     e22:	4e ce       	rjmp	.-868    	; 0xac0 <handle_button_events+0x1c4>
     e24:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
     e28:	8f 5f       	subi	r24, 0xFF	; 255
     e2a:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
     e2e:	48 ce       	rjmp	.-880    	; 0xac0 <handle_button_events+0x1c4>
     e30:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e34:	91 e0       	ldi	r25, 0x01	; 1
     e36:	89 27       	eor	r24, r25
     e38:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     e3c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e40:	80 ff       	sbrs	r24, 0
     e42:	3e ce       	rjmp	.-900    	; 0xac0 <handle_button_events+0x1c4>
     e44:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
     e48:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     e4c:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <ff_temp_set>
     e50:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
     e54:	84 e0       	ldi	r24, 0x04	; 4
     e56:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
     e5a:	80 ef       	ldi	r24, 0xF0	; 240
     e5c:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <defrost_tmr1>
     e60:	8c e3       	ldi	r24, 0x3C	; 60
     e62:	80 93 d7 00 	sts	0x00D7, r24	; 0x8000d7 <defrost_tmr2>
     e66:	2c ce       	rjmp	.-936    	; 0xac0 <handle_button_events+0x1c4>
     e68:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
     e6c:	8b 7f       	andi	r24, 0xFB	; 251
     e6e:	75 ce       	rjmp	.-790    	; 0xb5a <handle_button_events+0x25e>
     e70:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
     e74:	81 60       	ori	r24, 0x01	; 1
     e76:	7a ce       	rjmp	.-780    	; 0xb6c <handle_button_events+0x270>

00000e78 <check_door_switches>:
     e78:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
     e7c:	82 33       	cpi	r24, 0x32	; 50
     e7e:	30 f5       	brcc	.+76     	; 0xecc <check_door_switches+0x54>
     e80:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e84:	88 60       	ori	r24, 0x08	; 8
     e86:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     e8a:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
     e8e:	82 33       	cpi	r24, 0x32	; 50
     e90:	08 f5       	brcc	.+66     	; 0xed4 <check_door_switches+0x5c>
     e92:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     e96:	80 61       	ori	r24, 0x10	; 16
     e98:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     e9c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ea0:	88 71       	andi	r24, 0x18	; 24
     ea2:	e1 f4       	brne	.+56     	; 0xedc <check_door_switches+0x64>
     ea4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ea8:	8d 7f       	andi	r24, 0xFD	; 253
     eaa:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     eae:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
     eb2:	10 92 ef 00 	sts	0x00EF, r1	; 0x8000ef <door_closed_flag>
     eb6:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     eba:	8f 7b       	andi	r24, 0xBF	; 191
     ebc:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     ec0:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     ec4:	8f 7b       	andi	r24, 0xBF	; 191
     ec6:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <btn_latch_flags>
     eca:	08 95       	ret
     ecc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ed0:	87 7f       	andi	r24, 0xF7	; 247
     ed2:	d9 cf       	rjmp	.-78     	; 0xe86 <check_door_switches+0xe>
     ed4:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ed8:	8f 7e       	andi	r24, 0xEF	; 239
     eda:	de cf       	rjmp	.-68     	; 0xe98 <check_door_switches+0x20>
     edc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
     ee0:	82 60       	ori	r24, 0x02	; 2
     ee2:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
     ee6:	80 91 32 01 	lds	r24, 0x0132	; 0x800132 <work_minutes>
     eea:	88 30       	cpi	r24, 0x08	; 8
     eec:	28 f0       	brcs	.+10     	; 0xef8 <check_door_switches+0x80>
     eee:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     ef2:	81 60       	ori	r24, 0x01	; 1
     ef4:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     ef8:	80 91 f0 00 	lds	r24, 0x00F0	; 0x8000f0 <door_open_timer>
     efc:	8c 33       	cpi	r24, 0x3C	; 60
     efe:	80 f0       	brcs	.+32     	; 0xf20 <check_door_switches+0xa8>
     f00:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <btn_latch_flags>
     f04:	86 fd       	sbrc	r24, 6
     f06:	0c c0       	rjmp	.+24     	; 0xf20 <check_door_switches+0xa8>
     f08:	4c e3       	ldi	r20, 0x3C	; 60
     f0a:	62 e3       	ldi	r22, 0x32	; 50
     f0c:	82 e3       	ldi	r24, 0x32	; 50
     f0e:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
     f12:	10 92 f0 00 	sts	0x00F0, r1	; 0x8000f0 <door_open_timer>
     f16:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
     f1a:	80 64       	ori	r24, 0x40	; 64
     f1c:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
     f20:	08 95       	ret

00000f22 <__vector_4>:
     f22:	1f 92       	push	r1
     f24:	0f 92       	push	r0
     f26:	0f b6       	in	r0, 0x3f	; 63
     f28:	0f 92       	push	r0
     f2a:	11 24       	eor	r1, r1
     f2c:	2f 93       	push	r18
     f2e:	3f 93       	push	r19
     f30:	4f 93       	push	r20
     f32:	5f 93       	push	r21
     f34:	6f 93       	push	r22
     f36:	7f 93       	push	r23
     f38:	8f 93       	push	r24
     f3a:	9f 93       	push	r25
     f3c:	af 93       	push	r26
     f3e:	bf 93       	push	r27
     f40:	ef 93       	push	r30
     f42:	ff 93       	push	r31
     f44:	84 b5       	in	r24, 0x24	; 36
     f46:	81 54       	subi	r24, 0x41	; 65
     f48:	84 bd       	out	0x24, r24	; 36
     f4a:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
     f4e:	8f 5f       	subi	r24, 0xFF	; 255
     f50:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <wdt_clear_flag>
     f54:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
     f58:	88 23       	and	r24, r24
     f5a:	19 f0       	breq	.+6      	; 0xf62 <__vector_4+0x40>
     f5c:	a8 95       	wdr
     f5e:	10 92 28 01 	sts	0x0128, r1	; 0x800128 <wdt_timeout_cnt>
     f62:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
     f66:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
     f6a:	89 2b       	or	r24, r25
     f6c:	49 f0       	breq	.+18     	; 0xf80 <__vector_4+0x5e>
     f6e:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <delay_cnt16>
     f72:	90 91 ea 00 	lds	r25, 0x00EA	; 0x8000ea <delay_cnt16+0x1>
     f76:	01 97       	sbiw	r24, 0x01	; 1
     f78:	90 93 ea 00 	sts	0x00EA, r25	; 0x8000ea <delay_cnt16+0x1>
     f7c:	80 93 e9 00 	sts	0x00E9, r24	; 0x8000e9 <delay_cnt16>
     f80:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
     f84:	81 60       	ori	r24, 0x01	; 1
     f86:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
     f8a:	80 91 c6 00 	lds	r24, 0x00C6	; 0x8000c6 <btn_sm_state>
     f8e:	8f 3e       	cpi	r24, 0xEF	; 239
     f90:	09 f4       	brne	.+2      	; 0xf94 <__vector_4+0x72>
     f92:	2c c1       	rjmp	.+600    	; 0x11ec <__vector_4+0x2ca>
     f94:	80 f4       	brcc	.+32     	; 0xfb6 <__vector_4+0x94>
     f96:	8f 3b       	cpi	r24, 0xBF	; 191
     f98:	59 f1       	breq	.+86     	; 0xff0 <__vector_4+0xce>
     f9a:	8f 3d       	cpi	r24, 0xDF	; 223
     f9c:	09 f4       	brne	.+2      	; 0xfa0 <__vector_4+0x7e>
     f9e:	1d c1       	rjmp	.+570    	; 0x11da <__vector_4+0x2b8>
     fa0:	8f 37       	cpi	r24, 0x7F	; 127
     fa2:	81 f4       	brne	.+32     	; 0xfc4 <__vector_4+0xa2>
     fa4:	87 e0       	ldi	r24, 0x07	; 7
     fa6:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     faa:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <btn_scan_hi>
     fae:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     fb2:	8f eb       	ldi	r24, 0xBF	; 191
     fb4:	25 c0       	rjmp	.+74     	; 0x1000 <__vector_4+0xde>
     fb6:	8b 3f       	cpi	r24, 0xFB	; 251
     fb8:	09 f4       	brne	.+2      	; 0xfbc <__vector_4+0x9a>
     fba:	2a c1       	rjmp	.+596    	; 0x1210 <__vector_4+0x2ee>
     fbc:	58 f4       	brcc	.+22     	; 0xfd4 <__vector_4+0xb2>
     fbe:	87 3f       	cpi	r24, 0xF7	; 247
     fc0:	09 f4       	brne	.+2      	; 0xfc4 <__vector_4+0xa2>
     fc2:	1d c1       	rjmp	.+570    	; 0x11fe <__vector_4+0x2dc>
     fc4:	8f eb       	ldi	r24, 0xBF	; 191
     fc6:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
     fca:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
     fce:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     fd2:	18 c0       	rjmp	.+48     	; 0x1004 <__vector_4+0xe2>
     fd4:	8d 3f       	cpi	r24, 0xFD	; 253
     fd6:	09 f4       	brne	.+2      	; 0xfda <__vector_4+0xb8>
     fd8:	24 c1       	rjmp	.+584    	; 0x1222 <__vector_4+0x300>
     fda:	8e 3f       	cpi	r24, 0xFE	; 254
     fdc:	99 f7       	brne	.-26     	; 0xfc4 <__vector_4+0xa2>
     fde:	86 e0       	ldi	r24, 0x06	; 6
     fe0:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     fe4:	80 91 c4 00 	lds	r24, 0x00C4	; 0x8000c4 <btn_scan_lo>
     fe8:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     fec:	8f e7       	ldi	r24, 0x7F	; 127
     fee:	08 c0       	rjmp	.+16     	; 0x1000 <__vector_4+0xde>
     ff0:	80 e0       	ldi	r24, 0x00	; 0
     ff2:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
     ff6:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <btn_state>
     ffa:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
     ffe:	8f ed       	ldi	r24, 0xDF	; 223
    1000:	80 93 c6 00 	sts	0x00C6, r24	; 0x8000c6 <btn_sm_state>
    1004:	20 91 c6 00 	lds	r18, 0x00C6	; 0x8000c6 <btn_sm_state>
    1008:	40 91 c5 00 	lds	r20, 0x00C5	; 0x8000c5 <btn_adc_mux>
    100c:	ae 98       	cbi	0x15, 6	; 21
    100e:	90 e0       	ldi	r25, 0x00	; 0
    1010:	80 e0       	ldi	r24, 0x00	; 0
    1012:	50 e0       	ldi	r21, 0x00	; 0
    1014:	ba 01       	movw	r22, r20
    1016:	08 2e       	mov	r0, r24
    1018:	02 c0       	rjmp	.+4      	; 0x101e <__vector_4+0xfc>
    101a:	75 95       	asr	r23
    101c:	67 95       	ror	r22
    101e:	0a 94       	dec	r0
    1020:	e2 f7       	brpl	.-8      	; 0x101a <__vector_4+0xf8>
    1022:	60 ff       	sbrs	r22, 0
    1024:	07 c1       	rjmp	.+526    	; 0x1234 <__vector_4+0x312>
    1026:	a9 9a       	sbi	0x15, 1	; 21
    1028:	a8 9a       	sbi	0x15, 0	; 21
    102a:	a8 98       	cbi	0x15, 0	; 21
    102c:	01 96       	adiw	r24, 0x01	; 1
    102e:	88 30       	cpi	r24, 0x08	; 8
    1030:	91 05       	cpc	r25, r1
    1032:	81 f7       	brne	.-32     	; 0x1014 <__vector_4+0xf2>
    1034:	90 e0       	ldi	r25, 0x00	; 0
    1036:	80 e0       	ldi	r24, 0x00	; 0
    1038:	30 e0       	ldi	r19, 0x00	; 0
    103a:	a9 01       	movw	r20, r18
    103c:	08 2e       	mov	r0, r24
    103e:	02 c0       	rjmp	.+4      	; 0x1044 <__vector_4+0x122>
    1040:	55 95       	asr	r21
    1042:	47 95       	ror	r20
    1044:	0a 94       	dec	r0
    1046:	e2 f7       	brpl	.-8      	; 0x1040 <__vector_4+0x11e>
    1048:	40 ff       	sbrs	r20, 0
    104a:	f6 c0       	rjmp	.+492    	; 0x1238 <__vector_4+0x316>
    104c:	a9 9a       	sbi	0x15, 1	; 21
    104e:	a8 9a       	sbi	0x15, 0	; 21
    1050:	a8 98       	cbi	0x15, 0	; 21
    1052:	01 96       	adiw	r24, 0x01	; 1
    1054:	88 30       	cpi	r24, 0x08	; 8
    1056:	91 05       	cpc	r25, r1
    1058:	81 f7       	brne	.-32     	; 0x103a <__vector_4+0x118>
    105a:	ae 9a       	sbi	0x15, 6	; 21
    105c:	a9 98       	cbi	0x15, 1	; 21
    105e:	a8 98       	cbi	0x15, 0	; 21
    1060:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1064:	80 ff       	sbrs	r24, 0
    1066:	ea c0       	rjmp	.+468    	; 0x123c <__vector_4+0x31a>
    1068:	95 98       	cbi	0x12, 5	; 18
    106a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    106e:	83 ff       	sbrs	r24, 3
    1070:	e7 c0       	rjmp	.+462    	; 0x1240 <__vector_4+0x31e>
    1072:	96 98       	cbi	0x12, 6	; 18
    1074:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1078:	84 ff       	sbrs	r24, 4
    107a:	e4 c0       	rjmp	.+456    	; 0x1244 <__vector_4+0x322>
    107c:	c2 98       	cbi	0x18, 2	; 24
    107e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1082:	81 ff       	sbrs	r24, 1
    1084:	e1 c0       	rjmp	.+450    	; 0x1248 <__vector_4+0x326>
    1086:	c4 98       	cbi	0x18, 4	; 24
    1088:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    108c:	82 ff       	sbrs	r24, 2
    108e:	de c0       	rjmp	.+444    	; 0x124c <__vector_4+0x32a>
    1090:	c1 98       	cbi	0x18, 1	; 24
    1092:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1096:	85 ff       	sbrs	r24, 5
    1098:	db c0       	rjmp	.+438    	; 0x1250 <__vector_4+0x32e>
    109a:	c0 98       	cbi	0x18, 0	; 24
    109c:	36 99       	sbic	0x06, 6	; 6
    109e:	39 c0       	rjmp	.+114    	; 0x1112 <__vector_4+0x1f0>
    10a0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    10a4:	84 30       	cpi	r24, 0x04	; 4
    10a6:	08 f0       	brcs	.+2      	; 0x10aa <__vector_4+0x188>
    10a8:	d5 c0       	rjmp	.+426    	; 0x1254 <__vector_4+0x332>
    10aa:	85 b1       	in	r24, 0x05	; 5
    10ac:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <adc_ch_prev>
    10b0:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    10b4:	86 fd       	sbrc	r24, 6
    10b6:	2d c0       	rjmp	.+90     	; 0x1112 <__vector_4+0x1f0>
    10b8:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <adc_ch_prev>
    10bc:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
    10c0:	f0 e0       	ldi	r31, 0x00	; 0
    10c2:	ee 0f       	add	r30, r30
    10c4:	ff 1f       	adc	r31, r31
    10c6:	eb 5f       	subi	r30, 0xFB	; 251
    10c8:	fe 4f       	sbci	r31, 0xFE	; 254
    10ca:	20 81       	ld	r18, Z
    10cc:	31 81       	ldd	r19, Z+1	; 0x01
    10ce:	82 0f       	add	r24, r18
    10d0:	93 2f       	mov	r25, r19
    10d2:	91 1d       	adc	r25, r1
    10d4:	91 83       	std	Z+1, r25	; 0x01
    10d6:	80 83       	st	Z, r24
    10d8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    10dc:	8f 5f       	subi	r24, 0xFF	; 255
    10de:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <adc_ch_idx>
    10e2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <adc_ch_idx>
    10e6:	84 30       	cpi	r24, 0x04	; 4
    10e8:	60 f0       	brcs	.+24     	; 0x1102 <__vector_4+0x1e0>
    10ea:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <adc_ch_idx>
    10ee:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    10f2:	8f 5f       	subi	r24, 0xFF	; 255
    10f4:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <adc_scan_state>
    10f8:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    10fc:	80 64       	ori	r24, 0x40	; 64
    10fe:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1102:	e0 91 11 01 	lds	r30, 0x0111	; 0x800111 <adc_ch_idx>
    1106:	f0 e0       	ldi	r31, 0x00	; 0
    1108:	e0 5a       	subi	r30, 0xA0	; 160
    110a:	ff 4f       	sbci	r31, 0xFF	; 255
    110c:	80 81       	ld	r24, Z
    110e:	87 b9       	out	0x07, r24	; 7
    1110:	36 9a       	sbi	0x06, 6	; 6
    1112:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1116:	81 ff       	sbrs	r24, 1
    1118:	0b c0       	rjmp	.+22     	; 0x1130 <__vector_4+0x20e>
    111a:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
    111e:	81 11       	cpse	r24, r1
    1120:	9c c0       	rjmp	.+312    	; 0x125a <__vector_4+0x338>
    1122:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
    1126:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    112a:	8d 7f       	andi	r24, 0xFD	; 253
    112c:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1130:	80 91 af 00 	lds	r24, 0x00AF	; 0x8000af <scan_enable_flag>
    1134:	80 fd       	sbrc	r24, 0
    1136:	9a c0       	rjmp	.+308    	; 0x126c <__vector_4+0x34a>
    1138:	84 99       	sbic	0x10, 4	; 16
    113a:	95 c0       	rjmp	.+298    	; 0x1266 <__vector_4+0x344>
    113c:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
    1140:	8f 3f       	cpi	r24, 0xFF	; 255
    1142:	29 f0       	breq	.+10     	; 0x114e <__vector_4+0x22c>
    1144:	80 91 f4 00 	lds	r24, 0x00F4	; 0x8000f4 <door1_debounce>
    1148:	8f 5f       	subi	r24, 0xFF	; 255
    114a:	80 93 f4 00 	sts	0x00F4, r24	; 0x8000f4 <door1_debounce>
    114e:	83 99       	sbic	0x10, 3	; 16
    1150:	8f c0       	rjmp	.+286    	; 0x1270 <__vector_4+0x34e>
    1152:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
    1156:	8f 3f       	cpi	r24, 0xFF	; 255
    1158:	29 f0       	breq	.+10     	; 0x1164 <__vector_4+0x242>
    115a:	80 91 f3 00 	lds	r24, 0x00F3	; 0x8000f3 <door2_debounce>
    115e:	8f 5f       	subi	r24, 0xFF	; 255
    1160:	80 93 f3 00 	sts	0x00F3, r24	; 0x8000f3 <door2_debounce>
    1164:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <tick_10>
    1168:	8f 5f       	subi	r24, 0xFF	; 255
    116a:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <tick_10>
    116e:	8a 30       	cpi	r24, 0x0A	; 10
    1170:	18 f1       	brcs	.+70     	; 0x11b8 <__vector_4+0x296>
    1172:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <tick_10>
    1176:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    117a:	88 23       	and	r24, r24
    117c:	29 f0       	breq	.+10     	; 0x1188 <__vector_4+0x266>
    117e:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    1182:	81 50       	subi	r24, 0x01	; 1
    1184:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <beep_on_cnt>
    1188:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    118c:	88 23       	and	r24, r24
    118e:	29 f0       	breq	.+10     	; 0x119a <__vector_4+0x278>
    1190:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    1194:	81 50       	subi	r24, 0x01	; 1
    1196:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <beep_off_cnt>
    119a:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    119e:	8f 5f       	subi	r24, 0xFF	; 255
    11a0:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <tick_100>
    11a4:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    11a8:	82 33       	cpi	r24, 0x32	; 50
    11aa:	09 f0       	breq	.+2      	; 0x11ae <__vector_4+0x28c>
    11ac:	64 c0       	rjmp	.+200    	; 0x1276 <__vector_4+0x354>
    11ae:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    11b2:	82 60       	ori	r24, 0x02	; 2
    11b4:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    11b8:	ff 91       	pop	r31
    11ba:	ef 91       	pop	r30
    11bc:	bf 91       	pop	r27
    11be:	af 91       	pop	r26
    11c0:	9f 91       	pop	r25
    11c2:	8f 91       	pop	r24
    11c4:	7f 91       	pop	r23
    11c6:	6f 91       	pop	r22
    11c8:	5f 91       	pop	r21
    11ca:	4f 91       	pop	r20
    11cc:	3f 91       	pop	r19
    11ce:	2f 91       	pop	r18
    11d0:	0f 90       	pop	r0
    11d2:	0f be       	out	0x3f, r0	; 63
    11d4:	0f 90       	pop	r0
    11d6:	1f 90       	pop	r1
    11d8:	18 95       	reti
    11da:	81 e0       	ldi	r24, 0x01	; 1
    11dc:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
    11e0:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <btn_state+0x1>
    11e4:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    11e8:	8f ee       	ldi	r24, 0xEF	; 239
    11ea:	0a cf       	rjmp	.-492    	; 0x1000 <__vector_4+0xde>
    11ec:	82 e0       	ldi	r24, 0x02	; 2
    11ee:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
    11f2:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <btn_state+0x2>
    11f6:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    11fa:	87 ef       	ldi	r24, 0xF7	; 247
    11fc:	01 cf       	rjmp	.-510    	; 0x1000 <__vector_4+0xde>
    11fe:	83 e0       	ldi	r24, 0x03	; 3
    1200:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
    1204:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <btn_state+0x3>
    1208:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    120c:	8b ef       	ldi	r24, 0xFB	; 251
    120e:	f8 ce       	rjmp	.-528    	; 0x1000 <__vector_4+0xde>
    1210:	84 e0       	ldi	r24, 0x04	; 4
    1212:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
    1216:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <btn_state+0x4>
    121a:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    121e:	8d ef       	ldi	r24, 0xFD	; 253
    1220:	ef ce       	rjmp	.-546    	; 0x1000 <__vector_4+0xde>
    1222:	85 e0       	ldi	r24, 0x05	; 5
    1224:	0e 94 ed 00 	call	0x1da	; 0x1da <button_scan_poll>
    1228:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <btn_state+0x5>
    122c:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <btn_adc_mux>
    1230:	8e ef       	ldi	r24, 0xFE	; 254
    1232:	e6 ce       	rjmp	.-564    	; 0x1000 <__vector_4+0xde>
    1234:	a9 98       	cbi	0x15, 1	; 21
    1236:	f8 ce       	rjmp	.-528    	; 0x1028 <__vector_4+0x106>
    1238:	a9 98       	cbi	0x15, 1	; 21
    123a:	09 cf       	rjmp	.-494    	; 0x104e <__vector_4+0x12c>
    123c:	95 9a       	sbi	0x12, 5	; 18
    123e:	15 cf       	rjmp	.-470    	; 0x106a <__vector_4+0x148>
    1240:	96 9a       	sbi	0x12, 6	; 18
    1242:	18 cf       	rjmp	.-464    	; 0x1074 <__vector_4+0x152>
    1244:	c2 9a       	sbi	0x18, 2	; 24
    1246:	1b cf       	rjmp	.-458    	; 0x107e <__vector_4+0x15c>
    1248:	c4 9a       	sbi	0x18, 4	; 24
    124a:	1e cf       	rjmp	.-452    	; 0x1088 <__vector_4+0x166>
    124c:	c1 9a       	sbi	0x18, 1	; 24
    124e:	21 cf       	rjmp	.-446    	; 0x1092 <__vector_4+0x170>
    1250:	c0 9a       	sbi	0x18, 0	; 24
    1252:	24 cf       	rjmp	.-440    	; 0x109c <__vector_4+0x17a>
    1254:	85 b1       	in	r24, 0x05	; 5
    1256:	80 95       	com	r24
    1258:	29 cf       	rjmp	.-430    	; 0x10ac <__vector_4+0x18a>
    125a:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <countdown_flag>
    125e:	81 50       	subi	r24, 0x01	; 1
    1260:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
    1264:	65 cf       	rjmp	.-310    	; 0x1130 <__vector_4+0x20e>
    1266:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
    126a:	71 cf       	rjmp	.-286    	; 0x114e <__vector_4+0x22c>
    126c:	10 92 f4 00 	sts	0x00F4, r1	; 0x8000f4 <door1_debounce>
    1270:	10 92 f3 00 	sts	0x00F3, r1	; 0x8000f3 <door2_debounce>
    1274:	77 cf       	rjmp	.-274    	; 0x1164 <__vector_4+0x242>
    1276:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    127a:	84 36       	cpi	r24, 0x64	; 100
    127c:	08 f4       	brcc	.+2      	; 0x1280 <__vector_4+0x35e>
    127e:	9c cf       	rjmp	.-200    	; 0x11b8 <__vector_4+0x296>
    1280:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <tick_100>
    1284:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1288:	81 60       	ori	r24, 0x01	; 1
    128a:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    128e:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1292:	8d 7f       	andi	r24, 0xFD	; 253
    1294:	8f cf       	rjmp	.-226    	; 0x11b4 <__vector_4+0x292>

00001296 <__vector_11>:
    1296:	1f 92       	push	r1
    1298:	0f 92       	push	r0
    129a:	0f b6       	in	r0, 0x3f	; 63
    129c:	0f 92       	push	r0
    129e:	11 24       	eor	r1, r1
    12a0:	2f 93       	push	r18
    12a2:	3f 93       	push	r19
    12a4:	8f 93       	push	r24
    12a6:	9f 93       	push	r25
    12a8:	ef 93       	push	r30
    12aa:	ff 93       	push	r31
    12ac:	9c b1       	in	r25, 0x0c	; 12
    12ae:	90 93 a7 00 	sts	0x00A7, r25	; 0x8000a7 <uart_rx_byte>
    12b2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    12b6:	80 fd       	sbrc	r24, 0
    12b8:	4e c0       	rjmp	.+156    	; 0x1356 <__vector_11+0xc0>
    12ba:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    12be:	81 fd       	sbrc	r24, 1
    12c0:	08 c0       	rjmp	.+16     	; 0x12d2 <__vector_11+0x3c>
    12c2:	80 ef       	ldi	r24, 0xF0	; 240
    12c4:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <countdown_flag>
    12c8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    12cc:	82 60       	ori	r24, 0x02	; 2
    12ce:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    12d2:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    12d6:	80 31       	cpi	r24, 0x10	; 16
    12d8:	30 f4       	brcc	.+12     	; 0x12e6 <__vector_11+0x50>
    12da:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    12de:	f0 e0       	ldi	r31, 0x00	; 0
    12e0:	e2 57       	subi	r30, 0x72	; 114
    12e2:	ff 4f       	sbci	r31, 0xFF	; 255
    12e4:	90 83       	st	Z, r25
    12e6:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
    12ea:	8f 5f       	subi	r24, 0xFF	; 255
    12ec:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <proto_cnt_c>
    12f0:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <proto_cnt_c>
    12f4:	85 30       	cpi	r24, 0x05	; 5
    12f6:	48 f0       	brcs	.+18     	; 0x130a <__vector_11+0x74>
    12f8:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    12fc:	83 ff       	sbrs	r24, 3
    12fe:	36 c0       	rjmp	.+108    	; 0x136c <__vector_11+0xd6>
    1300:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1304:	87 7f       	andi	r24, 0xF7	; 247
    1306:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    130a:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <proto_cnt_a>
    130e:	30 91 a3 00 	lds	r19, 0x00A3	; 0x8000a3 <proto_cnt_b>
    1312:	20 91 a2 00 	lds	r18, 0x00A2	; 0x8000a2 <proto_cnt_c>
    1316:	90 91 a1 00 	lds	r25, 0x00A1	; 0x8000a1 <proto_cnt_d>
    131a:	83 0f       	add	r24, r19
    131c:	82 0f       	add	r24, r18
    131e:	89 0f       	add	r24, r25
    1320:	8f 3f       	cpi	r24, 0xFF	; 255
    1322:	91 f4       	brne	.+36     	; 0x1348 <__vector_11+0xb2>
    1324:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1328:	8d 7c       	andi	r24, 0xCD	; 205
    132a:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    132e:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1332:	81 60       	ori	r24, 0x01	; 1
    1334:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1338:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    133c:	83 fd       	sbrc	r24, 3
    133e:	09 c0       	rjmp	.+18     	; 0x1352 <__vector_11+0xbc>
    1340:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    1344:	87 ff       	sbrs	r24, 7
    1346:	05 c0       	rjmp	.+10     	; 0x1352 <__vector_11+0xbc>
    1348:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    134c:	8e 7f       	andi	r24, 0xFE	; 254
    134e:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1352:	10 92 ad 00 	sts	0x00AD, r1	; 0x8000ad <countdown_val>
    1356:	ff 91       	pop	r31
    1358:	ef 91       	pop	r30
    135a:	9f 91       	pop	r25
    135c:	8f 91       	pop	r24
    135e:	3f 91       	pop	r19
    1360:	2f 91       	pop	r18
    1362:	0f 90       	pop	r0
    1364:	0f be       	out	0x3f, r0	; 63
    1366:	0f 90       	pop	r0
    1368:	1f 90       	pop	r1
    136a:	18 95       	reti
    136c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1370:	88 60       	ori	r24, 0x08	; 8
    1372:	c9 cf       	rjmp	.-110    	; 0x1306 <__vector_11+0x70>

00001374 <__vector_12>:
    1374:	1f 92       	push	r1
    1376:	0f 92       	push	r0
    1378:	0f b6       	in	r0, 0x3f	; 63
    137a:	0f 92       	push	r0
    137c:	11 24       	eor	r1, r1
    137e:	8f 93       	push	r24
    1380:	9f 93       	push	r25
    1382:	ef 93       	push	r30
    1384:	ff 93       	push	r31
    1386:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    138a:	86 ff       	sbrs	r24, 6
    138c:	11 c0       	rjmp	.+34     	; 0x13b0 <__vector_12+0x3c>
    138e:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    1392:	8c b9       	out	0x0c, r24	; 12
    1394:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1398:	8f 7b       	andi	r24, 0xBF	; 191
    139a:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    139e:	ff 91       	pop	r31
    13a0:	ef 91       	pop	r30
    13a2:	9f 91       	pop	r25
    13a4:	8f 91       	pop	r24
    13a6:	0f 90       	pop	r0
    13a8:	0f be       	out	0x3f, r0	; 63
    13aa:	0f 90       	pop	r0
    13ac:	1f 90       	pop	r1
    13ae:	18 95       	reti
    13b0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    13b4:	82 ff       	sbrs	r24, 2
    13b6:	0a c0       	rjmp	.+20     	; 0x13cc <__vector_12+0x58>
    13b8:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
    13bc:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    13c0:	8c b9       	out	0x0c, r24	; 12
    13c2:	55 98       	cbi	0x0a, 5	; 10
    13c4:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    13c8:	8b 7f       	andi	r24, 0xFB	; 251
    13ca:	e7 cf       	rjmp	.-50     	; 0x139a <__vector_12+0x26>
    13cc:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    13d0:	88 30       	cpi	r24, 0x08	; 8
    13d2:	10 f0       	brcs	.+4      	; 0x13d8 <__vector_12+0x64>
    13d4:	55 98       	cbi	0x0a, 5	; 10
    13d6:	e3 cf       	rjmp	.-58     	; 0x139e <__vector_12+0x2a>
    13d8:	e0 91 a0 00 	lds	r30, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    13dc:	f0 e0       	ldi	r31, 0x00	; 0
    13de:	ea 57       	subi	r30, 0x7A	; 122
    13e0:	ff 4f       	sbci	r31, 0xFF	; 255
    13e2:	90 81       	ld	r25, Z
    13e4:	90 93 a6 00 	sts	0x00A6, r25	; 0x8000a6 <proto_rx_byte>
    13e8:	9c b9       	out	0x0c, r25	; 12
    13ea:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <spi_byte_cnt>
    13ee:	8f 5f       	subi	r24, 0xFF	; 255
    13f0:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    13f4:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <proto_last_byte>
    13f8:	89 1b       	sub	r24, r25
    13fa:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    13fe:	cf cf       	rjmp	.-98     	; 0x139e <__vector_12+0x2a>

00001400 <main>:
    1400:	e0 ef       	ldi	r30, 0xF0	; 240
    1402:	ff e3       	ldi	r31, 0x3F	; 63
    1404:	e4 91       	lpm	r30, Z
    1406:	e1 bf       	out	0x31, r30	; 49
    1408:	80 e5       	ldi	r24, 0x50	; 80
    140a:	9f ef       	ldi	r25, 0xFF	; 255
    140c:	01 97       	sbiw	r24, 0x01	; 1
    140e:	09 f0       	breq	.+2      	; 0x1412 <main+0x12>
    1410:	37 c1       	rjmp	.+622    	; 0x1680 <main+0x280>
    1412:	8f e0       	ldi	r24, 0x0F	; 15
    1414:	81 bd       	out	0x21, r24	; 33
    1416:	84 e0       	ldi	r24, 0x04	; 4
    1418:	85 bd       	out	0x25, r24	; 37
    141a:	8f eb       	ldi	r24, 0xBF	; 191
    141c:	84 bd       	out	0x24, r24	; 36
    141e:	89 b7       	in	r24, 0x39	; 57
    1420:	80 64       	ori	r24, 0x40	; 64
    1422:	89 bf       	out	0x39, r24	; 57
    1424:	86 e8       	ldi	r24, 0x86	; 134
    1426:	86 b9       	out	0x06, r24	; 6
    1428:	91 e6       	ldi	r25, 0x61	; 97
    142a:	97 b9       	out	0x07, r25	; 7
    142c:	36 9a       	sbi	0x06, 6	; 6
    142e:	1a ba       	out	0x1a, r1	; 26
    1430:	1b ba       	out	0x1b, r1	; 27
    1432:	9f e3       	ldi	r25, 0x3F	; 63
    1434:	97 bb       	out	0x17, r25	; 23
    1436:	97 ef       	ldi	r25, 0xF7	; 247
    1438:	98 bb       	out	0x18, r25	; 24
    143a:	c3 9a       	sbi	0x18, 3	; 24
    143c:	c1 9a       	sbi	0x18, 1	; 24
    143e:	93 ec       	ldi	r25, 0xC3	; 195
    1440:	94 bb       	out	0x14, r25	; 20
    1442:	9c eb       	ldi	r25, 0xBC	; 188
    1444:	95 bb       	out	0x15, r25	; 21
    1446:	af 98       	cbi	0x15, 7	; 21
    1448:	92 e6       	ldi	r25, 0x62	; 98
    144a:	91 bb       	out	0x11, r25	; 17
    144c:	93 e6       	ldi	r25, 0x63	; 99
    144e:	92 bb       	out	0x12, r25	; 18
    1450:	93 e3       	ldi	r25, 0x33	; 51
    1452:	99 b9       	out	0x09, r25	; 9
    1454:	92 e0       	ldi	r25, 0x02	; 2
    1456:	9b b9       	out	0x0b, r25	; 11
    1458:	98 e9       	ldi	r25, 0x98	; 152
    145a:	9a b9       	out	0x0a, r25	; 10
    145c:	80 bd       	out	0x20, r24	; 32
    145e:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <reset_state_flag>
    1462:	10 92 3f 01 	sts	0x013F, r1	; 0x80013f <alarm_flags>
    1466:	10 92 3d 01 	sts	0x013D, r1	; 0x80013d <defrost_flags>
    146a:	8f e7       	ldi	r24, 0x7F	; 127
    146c:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1470:	8a 3a       	cpi	r24, 0xAA	; 170
    1472:	01 f1       	breq	.+64     	; 0x14b4 <main+0xb4>
    1474:	60 e0       	ldi	r22, 0x00	; 0
    1476:	8b e4       	ldi	r24, 0x4B	; 75
    1478:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    147c:	60 e0       	ldi	r22, 0x00	; 0
    147e:	89 e1       	ldi	r24, 0x19	; 25
    1480:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1484:	6a ea       	ldi	r22, 0xAA	; 170
    1486:	8f e7       	ldi	r24, 0x7F	; 127
    1488:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    148c:	60 e0       	ldi	r22, 0x00	; 0
    148e:	85 e0       	ldi	r24, 0x05	; 5
    1490:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1494:	62 e0       	ldi	r22, 0x02	; 2
    1496:	81 e4       	ldi	r24, 0x41	; 65
    1498:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    149c:	6d e0       	ldi	r22, 0x0D	; 13
    149e:	8f e0       	ldi	r24, 0x0F	; 15
    14a0:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    14a4:	60 e0       	ldi	r22, 0x00	; 0
    14a6:	8d e2       	ldi	r24, 0x2D	; 45
    14a8:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    14ac:	60 e0       	ldi	r22, 0x00	; 0
    14ae:	87 e3       	ldi	r24, 0x37	; 55
    14b0:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    14b4:	8b e4       	ldi	r24, 0x4B	; 75
    14b6:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    14ba:	80 ff       	sbrs	r24, 0
    14bc:	e3 c0       	rjmp	.+454    	; 0x1684 <main+0x284>
    14be:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    14c2:	86 60       	ori	r24, 0x06	; 6
    14c4:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    14c8:	89 e1       	ldi	r24, 0x19	; 25
    14ca:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    14ce:	81 30       	cpi	r24, 0x01	; 1
    14d0:	09 f0       	breq	.+2      	; 0x14d4 <main+0xd4>
    14d2:	dc c0       	rjmp	.+440    	; 0x168c <main+0x28c>
    14d4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    14d8:	81 60       	ori	r24, 0x01	; 1
    14da:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    14de:	85 e0       	ldi	r24, 0x05	; 5
    14e0:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    14e4:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    14e8:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    14ec:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    14f0:	81 e4       	ldi	r24, 0x41	; 65
    14f2:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    14f6:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    14fa:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    14fe:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    1502:	8f e0       	ldi	r24, 0x0F	; 15
    1504:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1508:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    150c:	8d e2       	ldi	r24, 0x2D	; 45
    150e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1512:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    1516:	87 e3       	ldi	r24, 0x37	; 55
    1518:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    151c:	80 ff       	sbrs	r24, 0
    151e:	ba c0       	rjmp	.+372    	; 0x1694 <main+0x294>
    1520:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1524:	82 60       	ori	r24, 0x02	; 2
    1526:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    152a:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <work_minutes>
    152e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1532:	80 ff       	sbrs	r24, 0
    1534:	b3 c0       	rjmp	.+358    	; 0x169c <main+0x29c>
    1536:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    153a:	82 fd       	sbrc	r24, 2
    153c:	af c0       	rjmp	.+350    	; 0x169c <main+0x29c>
    153e:	85 e0       	ldi	r24, 0x05	; 5
    1540:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    1544:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <timing_param_2>
    1548:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    154c:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    1550:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    1554:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    1558:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    155c:	87 7f       	andi	r24, 0xF7	; 247
    155e:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1562:	90 e0       	ldi	r25, 0x00	; 0
    1564:	80 e0       	ldi	r24, 0x00	; 0
    1566:	fc 01       	movw	r30, r24
    1568:	e5 57       	subi	r30, 0x75	; 117
    156a:	ff 4f       	sbci	r31, 0xFF	; 255
    156c:	e4 91       	lpm	r30, Z
    156e:	dc 01       	movw	r26, r24
    1570:	a4 5e       	subi	r26, 0xE4	; 228
    1572:	be 4f       	sbci	r27, 0xFE	; 254
    1574:	ec 93       	st	X, r30
    1576:	01 96       	adiw	r24, 0x01	; 1
    1578:	88 30       	cpi	r24, 0x08	; 8
    157a:	91 05       	cpc	r25, r1
    157c:	a1 f7       	brne	.-24     	; 0x1566 <main+0x166>
    157e:	e3 e9       	ldi	r30, 0x93	; 147
    1580:	f0 e0       	ldi	r31, 0x00	; 0
    1582:	e4 91       	lpm	r30, Z
    1584:	e0 93 13 01 	sts	0x0113, r30	; 0x800113 <alarm_blink_phase>
    1588:	10 92 12 01 	sts	0x0112, r1	; 0x800112 <alarm_blink_toggle>
    158c:	78 94       	sei
    158e:	f4 e0       	ldi	r31, 0x04	; 4
    1590:	3f 2e       	mov	r3, r31
    1592:	a4 e0       	ldi	r26, 0x04	; 4
    1594:	4a 2e       	mov	r4, r26
    1596:	bc e3       	ldi	r27, 0x3C	; 60
    1598:	5b 2e       	mov	r5, r27
    159a:	c6 e0       	ldi	r28, 0x06	; 6
    159c:	ac 2e       	mov	r10, r28
    159e:	dc e3       	ldi	r29, 0x3C	; 60
    15a0:	ed 2e       	mov	r14, r29
    15a2:	f1 2c       	mov	r15, r1
    15a4:	00 ee       	ldi	r16, 0xE0	; 224
    15a6:	11 e0       	ldi	r17, 0x01	; 1
    15a8:	8c ed       	ldi	r24, 0xDC	; 220
    15aa:	c8 2e       	mov	r12, r24
    15ac:	85 e0       	ldi	r24, 0x05	; 5
    15ae:	d8 2e       	mov	r13, r24
    15b0:	e4 e1       	ldi	r30, 0x14	; 20
    15b2:	6e 2e       	mov	r6, r30
    15b4:	cf e1       	ldi	r28, 0x1F	; 31
    15b6:	4e e1       	ldi	r20, 0x1E	; 30
    15b8:	b4 2e       	mov	r11, r20
    15ba:	5d e1       	ldi	r21, 0x1D	; 29
    15bc:	95 2e       	mov	r9, r21
    15be:	6c e1       	ldi	r22, 0x1C	; 28
    15c0:	76 2e       	mov	r7, r22
    15c2:	7e ef       	ldi	r23, 0xFE	; 254
    15c4:	87 2e       	mov	r8, r23
    15c6:	df ef       	ldi	r29, 0xFF	; 255
    15c8:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    15cc:	88 23       	and	r24, r24
    15ce:	31 f1       	breq	.+76     	; 0x161c <main+0x21c>
    15d0:	90 e0       	ldi	r25, 0x00	; 0
    15d2:	80 e0       	ldi	r24, 0x00	; 0
    15d4:	fc 01       	movw	r30, r24
    15d6:	ee 0f       	add	r30, r30
    15d8:	ff 1f       	adc	r31, r31
    15da:	ee 0f       	add	r30, r30
    15dc:	ff 1f       	adc	r31, r31
    15de:	e4 5b       	subi	r30, 0xB4	; 180
    15e0:	fe 4f       	sbci	r31, 0xFE	; 254
    15e2:	10 82       	st	Z, r1
    15e4:	11 82       	std	Z+1, r1	; 0x01
    15e6:	12 82       	std	Z+2, r1	; 0x02
    15e8:	13 82       	std	Z+3, r1	; 0x03
    15ea:	01 96       	adiw	r24, 0x01	; 1
    15ec:	86 30       	cpi	r24, 0x06	; 6
    15ee:	91 05       	cpc	r25, r1
    15f0:	89 f7       	brne	.-30     	; 0x15d4 <main+0x1d4>
    15f2:	10 92 48 01 	sts	0x0148, r1	; 0x800148 <btn_aux_cnt>
    15f6:	10 92 49 01 	sts	0x0149, r1	; 0x800149 <btn_aux_cnt+0x1>
    15fa:	10 92 4a 01 	sts	0x014A, r1	; 0x80014a <btn_aux_cnt+0x2>
    15fe:	10 92 4b 01 	sts	0x014B, r1	; 0x80014b <btn_aux_cnt+0x3>
    1602:	10 92 44 01 	sts	0x0144, r1	; 0x800144 <btn_aux2_cnt>
    1606:	10 92 45 01 	sts	0x0145, r1	; 0x800145 <btn_aux2_cnt+0x1>
    160a:	10 92 46 01 	sts	0x0146, r1	; 0x800146 <btn_aux2_cnt+0x2>
    160e:	10 92 47 01 	sts	0x0147, r1	; 0x800147 <btn_aux2_cnt+0x3>
    1612:	80 91 2d 01 	lds	r24, 0x012D	; 0x80012d <reset_state_flag>
    1616:	81 50       	subi	r24, 0x01	; 1
    1618:	80 93 2d 01 	sts	0x012D, r24	; 0x80012d <reset_state_flag>
    161c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1620:	80 fd       	sbrc	r24, 0
    1622:	7b c1       	rjmp	.+758    	; 0x191a <main+0x51a>
    1624:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1628:	86 fd       	sbrc	r24, 6
    162a:	7e c0       	rjmp	.+252    	; 0x1728 <main+0x328>
    162c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1630:	84 fd       	sbrc	r24, 4
    1632:	c5 c3       	rjmp	.+1930   	; 0x1dbe <main+0x9be>
    1634:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1638:	81 11       	cpse	r24, r1
    163a:	a2 c3       	rjmp	.+1860   	; 0x1d80 <main+0x980>
    163c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1640:	87 fd       	sbrc	r24, 7
    1642:	9e c3       	rjmp	.+1852   	; 0x1d80 <main+0x980>
    1644:	e0 91 fa 00 	lds	r30, 0x00FA	; 0x8000fa <sec_cnt>
    1648:	e4 31       	cpi	r30, 0x14	; 20
    164a:	08 f0       	brcs	.+2      	; 0x164e <main+0x24e>
    164c:	51 c0       	rjmp	.+162    	; 0x16f0 <main+0x2f0>
    164e:	f0 e0       	ldi	r31, 0x00	; 0
    1650:	e4 5d       	subi	r30, 0xD4	; 212
    1652:	f4 4f       	sbci	r31, 0xF4	; 244
    1654:	0c 94 10 18 	jmp	0x3020	; 0x3020 <__tablejump2__>
    1658:	76 0b       	sbc	r23, r22
    165a:	78 0b       	sbc	r23, r24
    165c:	53 0b       	sbc	r21, r19
    165e:	78 0b       	sbc	r23, r24
    1660:	76 0b       	sbc	r23, r22
    1662:	59 0b       	sbc	r21, r25
    1664:	78 0b       	sbc	r23, r24
    1666:	76 0b       	sbc	r23, r22
    1668:	6a 0b       	sbc	r22, r26
    166a:	78 0b       	sbc	r23, r24
    166c:	76 0b       	sbc	r23, r22
    166e:	6e 0b       	sbc	r22, r30
    1670:	78 0b       	sbc	r23, r24
    1672:	76 0b       	sbc	r23, r22
    1674:	8d 0e       	add	r8, r29
    1676:	78 0b       	sbc	r23, r24
    1678:	78 0b       	sbc	r23, r24
    167a:	78 0b       	sbc	r23, r24
    167c:	78 0b       	sbc	r23, r24
    167e:	91 0e       	add	r9, r17
    1680:	a8 95       	wdr
    1682:	c4 ce       	rjmp	.-632    	; 0x140c <main+0xc>
    1684:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1688:	89 7f       	andi	r24, 0xF9	; 249
    168a:	1c cf       	rjmp	.-456    	; 0x14c4 <main+0xc4>
    168c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1690:	8e 7f       	andi	r24, 0xFE	; 254
    1692:	23 cf       	rjmp	.-442    	; 0x14da <main+0xda>
    1694:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1698:	8d 7f       	andi	r24, 0xFD	; 253
    169a:	45 cf       	rjmp	.-374    	; 0x1526 <main+0x126>
    169c:	83 e0       	ldi	r24, 0x03	; 3
    169e:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <timing_param_1>
    16a2:	82 e0       	ldi	r24, 0x02	; 2
    16a4:	4f cf       	rjmp	.-354    	; 0x1544 <main+0x144>
    16a6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16aa:	80 62       	ori	r24, 0x20	; 32
    16ac:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    16b0:	1f c0       	rjmp	.+62     	; 0x16f0 <main+0x2f0>
    16b2:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    16b6:	83 ff       	sbrs	r24, 3
    16b8:	09 c0       	rjmp	.+18     	; 0x16cc <main+0x2cc>
    16ba:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16be:	8f 7e       	andi	r24, 0xEF	; 239
    16c0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    16c4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16c8:	82 60       	ori	r24, 0x02	; 2
    16ca:	f0 cf       	rjmp	.-32     	; 0x16ac <main+0x2ac>
    16cc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16d0:	80 61       	ori	r24, 0x10	; 16
    16d2:	f6 cf       	rjmp	.-20     	; 0x16c0 <main+0x2c0>
    16d4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16d8:	88 60       	ori	r24, 0x08	; 8
    16da:	e8 cf       	rjmp	.-48     	; 0x16ac <main+0x2ac>
    16dc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    16e0:	84 ff       	sbrs	r24, 4
    16e2:	b2 c6       	rjmp	.+3428   	; 0x2448 <main+0x1048>
    16e4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    16e8:	8b 7f       	andi	r24, 0xFB	; 251
    16ea:	e0 cf       	rjmp	.-64     	; 0x16ac <main+0x2ac>
    16ec:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    16f0:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    16f4:	87 ff       	sbrs	r24, 7
    16f6:	18 c0       	rjmp	.+48     	; 0x1728 <main+0x328>
    16f8:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    16fc:	8f 77       	andi	r24, 0x7F	; 127
    16fe:	80 93 41 01 	sts	0x0141, r24	; 0x800141 <cmd_flags>
    1702:	60 91 2e 01 	lds	r22, 0x012E	; 0x80012e <defrost_counter>
    1706:	8f e0       	ldi	r24, 0x0F	; 15
    1708:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    170c:	60 91 30 01 	lds	r22, 0x0130	; 0x800130 <defrost_retry_cnt>
    1710:	8d e2       	ldi	r24, 0x2D	; 45
    1712:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1716:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    171a:	88 31       	cpi	r24, 0x18	; 24
    171c:	28 f4       	brcc	.+10     	; 0x1728 <main+0x328>
    171e:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <save_cycle_cnt>
    1722:	8f 5f       	subi	r24, 0xFF	; 255
    1724:	80 93 31 01 	sts	0x0131, r24	; 0x800131 <save_cycle_cnt>
    1728:	0e 94 3c 07 	call	0xe78	; 0xe78 <check_door_switches>
    172c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1730:	83 ff       	sbrs	r24, 3
    1732:	3c c0       	rjmp	.+120    	; 0x17ac <main+0x3ac>
    1734:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1738:	8b 3f       	cpi	r24, 0xFB	; 251
    173a:	08 f0       	brcs	.+2      	; 0x173e <main+0x33e>
    173c:	b4 c7       	rjmp	.+3944   	; 0x26a6 <main+0x12a6>
    173e:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    1742:	85 30       	cpi	r24, 0x05	; 5
    1744:	08 f4       	brcc	.+2      	; 0x1748 <main+0x348>
    1746:	af c7       	rjmp	.+3934   	; 0x26a6 <main+0x12a6>
    1748:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    174c:	8e 7f       	andi	r24, 0xFE	; 254
    174e:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1752:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    1756:	8b 3f       	cpi	r24, 0xFB	; 251
    1758:	08 f0       	brcs	.+2      	; 0x175c <main+0x35c>
    175a:	a9 c7       	rjmp	.+3922   	; 0x26ae <main+0x12ae>
    175c:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    1760:	85 30       	cpi	r24, 0x05	; 5
    1762:	08 f4       	brcc	.+2      	; 0x1766 <main+0x366>
    1764:	a4 c7       	rjmp	.+3912   	; 0x26ae <main+0x12ae>
    1766:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    176a:	8b 7f       	andi	r24, 0xFB	; 251
    176c:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    1770:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    1774:	8b 3f       	cpi	r24, 0xFB	; 251
    1776:	08 f0       	brcs	.+2      	; 0x177a <main+0x37a>
    1778:	9e c7       	rjmp	.+3900   	; 0x26b6 <main+0x12b6>
    177a:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    177e:	85 30       	cpi	r24, 0x05	; 5
    1780:	08 f4       	brcc	.+2      	; 0x1784 <main+0x384>
    1782:	99 c7       	rjmp	.+3890   	; 0x26b6 <main+0x12b6>
    1784:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1788:	87 7f       	andi	r24, 0xF7	; 247
    178a:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    178e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1792:	8b 3f       	cpi	r24, 0xFB	; 251
    1794:	08 f0       	brcs	.+2      	; 0x1798 <main+0x398>
    1796:	93 c7       	rjmp	.+3878   	; 0x26be <main+0x12be>
    1798:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    179c:	85 30       	cpi	r24, 0x05	; 5
    179e:	08 f4       	brcc	.+2      	; 0x17a2 <main+0x3a2>
    17a0:	8e c7       	rjmp	.+3868   	; 0x26be <main+0x12be>
    17a2:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    17a6:	8f 7e       	andi	r24, 0xEF	; 239
    17a8:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    17ac:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    17b0:	8f 36       	cpi	r24, 0x6F	; 111
    17b2:	08 f4       	brcc	.+2      	; 0x17b6 <main+0x3b6>
    17b4:	88 c7       	rjmp	.+3856   	; 0x26c6 <main+0x12c6>
    17b6:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <high_temp_cnt>
    17ba:	88 31       	cpi	r24, 0x18	; 24
    17bc:	68 f0       	brcs	.+26     	; 0x17d8 <main+0x3d8>
    17be:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <high_temp_mute>
    17c2:	81 11       	cpse	r24, r1
    17c4:	09 c0       	rjmp	.+18     	; 0x17d8 <main+0x3d8>
    17c6:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <temp_alarm_delay>
    17ca:	8c 33       	cpi	r24, 0x3C	; 60
    17cc:	28 f0       	brcs	.+10     	; 0x17d8 <main+0x3d8>
    17ce:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    17d2:	80 64       	ori	r24, 0x40	; 64
    17d4:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    17d8:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    17dc:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <alarm_mask_copy>
    17e0:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    17e4:	88 23       	and	r24, r24
    17e6:	39 f1       	breq	.+78     	; 0x1836 <main+0x436>
    17e8:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    17ec:	84 ff       	sbrs	r24, 4
    17ee:	23 c0       	rjmp	.+70     	; 0x1836 <main+0x436>
    17f0:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    17f4:	82 fd       	sbrc	r24, 2
    17f6:	74 c7       	rjmp	.+3816   	; 0x26e0 <main+0x12e0>
    17f8:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    17fc:	8f 5f       	subi	r24, 0xFF	; 255
    17fe:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_blink_idx>
    1802:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1806:	88 30       	cpi	r24, 0x08	; 8
    1808:	10 f0       	brcs	.+4      	; 0x180e <main+0x40e>
    180a:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_blink_idx>
    180e:	e0 91 f5 00 	lds	r30, 0x00F5	; 0x8000f5 <alarm_blink_idx>
    1812:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <alarm_mask_copy>
    1816:	f0 e0       	ldi	r31, 0x00	; 0
    1818:	ec 59       	subi	r30, 0x9C	; 156
    181a:	ff 4f       	sbci	r31, 0xFF	; 255
    181c:	90 81       	ld	r25, Z
    181e:	89 23       	and	r24, r25
    1820:	29 f0       	breq	.+10     	; 0x182c <main+0x42c>
    1822:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    1826:	84 60       	ori	r24, 0x04	; 4
    1828:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    182c:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1830:	8f 7e       	andi	r24, 0xEF	; 239
    1832:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    1836:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    183a:	84 30       	cpi	r24, 0x04	; 4
    183c:	08 f0       	brcs	.+2      	; 0x1840 <main+0x440>
    183e:	56 c7       	rjmp	.+3756   	; 0x26ec <main+0x12ec>
    1840:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1844:	8f 77       	andi	r24, 0x7F	; 127
    1846:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    184a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    184e:	83 ff       	sbrs	r24, 3
    1850:	64 c0       	rjmp	.+200    	; 0x191a <main+0x51a>
    1852:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1856:	81 fd       	sbrc	r24, 1
    1858:	60 c0       	rjmp	.+192    	; 0x191a <main+0x51a>
    185a:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    185e:	82 60       	ori	r24, 0x02	; 2
    1860:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    1864:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1868:	8f 39       	cpi	r24, 0x9F	; 159
    186a:	c0 f0       	brcs	.+48     	; 0x189c <main+0x49c>
    186c:	60 e0       	ldi	r22, 0x00	; 0
    186e:	89 e1       	ldi	r24, 0x19	; 25
    1870:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1874:	60 e0       	ldi	r22, 0x00	; 0
    1876:	8b e4       	ldi	r24, 0x4B	; 75
    1878:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    187c:	60 e0       	ldi	r22, 0x00	; 0
    187e:	85 e0       	ldi	r24, 0x05	; 5
    1880:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1884:	62 e0       	ldi	r22, 0x02	; 2
    1886:	81 e4       	ldi	r24, 0x41	; 65
    1888:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    188c:	6d e0       	ldi	r22, 0x0D	; 13
    188e:	8f e0       	ldi	r24, 0x0F	; 15
    1890:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    1894:	60 e0       	ldi	r22, 0x00	; 0
    1896:	87 e3       	ldi	r24, 0x37	; 55
    1898:	0e 94 d2 00 	call	0x1a4	; 0x1a4 <eeprom_write>
    189c:	8b e4       	ldi	r24, 0x4B	; 75
    189e:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    18a2:	80 ff       	sbrs	r24, 0
    18a4:	2b c7       	rjmp	.+3670   	; 0x26fc <main+0x12fc>
    18a6:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    18aa:	86 60       	ori	r24, 0x06	; 6
    18ac:	80 93 3b 01 	sts	0x013B, r24	; 0x80013b <sensor_status>
    18b0:	89 e1       	ldi	r24, 0x19	; 25
    18b2:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    18b6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <cfg_val_19>
    18ba:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <cfg_val_19>
    18be:	81 30       	cpi	r24, 0x01	; 1
    18c0:	09 f0       	breq	.+2      	; 0x18c4 <main+0x4c4>
    18c2:	20 c7       	rjmp	.+3648   	; 0x2704 <main+0x1304>
    18c4:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    18c8:	81 60       	ori	r24, 0x01	; 1
    18ca:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    18ce:	85 e0       	ldi	r24, 0x05	; 5
    18d0:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    18d4:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <ff_temp_val>
    18d8:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    18dc:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    18e0:	81 e4       	ldi	r24, 0x41	; 65
    18e2:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    18e6:	80 93 37 01 	sts	0x0137, r24	; 0x800137 <frz_temp_val>
    18ea:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    18ee:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    18f2:	8f e0       	ldi	r24, 0x0F	; 15
    18f4:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    18f8:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <defrost_counter>
    18fc:	8d e2       	ldi	r24, 0x2D	; 45
    18fe:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    1902:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    1906:	87 e3       	ldi	r24, 0x37	; 55
    1908:	0e 94 ca 00 	call	0x194	; 0x194 <eeprom_read>
    190c:	80 ff       	sbrs	r24, 0
    190e:	fe c6       	rjmp	.+3580   	; 0x270c <main+0x130c>
    1910:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1914:	82 60       	ori	r24, 0x02	; 2
    1916:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    191a:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    191e:	80 fd       	sbrc	r24, 0
    1920:	48 c0       	rjmp	.+144    	; 0x19b2 <main+0x5b2>
    1922:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1926:	83 ff       	sbrs	r24, 3
    1928:	fd c6       	rjmp	.+3578   	; 0x2724 <main+0x1324>
    192a:	80 92 1c 01 	sts	0x011C, r8	; 0x80011c <disp_seg>
    192e:	d0 93 1d 01 	sts	0x011D, r29	; 0x80011d <disp_seg+0x1>
    1932:	d0 93 1e 01 	sts	0x011E, r29	; 0x80011e <disp_seg+0x2>
    1936:	d0 93 1f 01 	sts	0x011F, r29	; 0x80011f <disp_seg+0x3>
    193a:	d0 93 20 01 	sts	0x0120, r29	; 0x800120 <disp_seg+0x4>
    193e:	d0 93 21 01 	sts	0x0121, r29	; 0x800121 <disp_seg+0x5>
    1942:	d0 93 22 01 	sts	0x0122, r29	; 0x800122 <disp_seg+0x6>
    1946:	d0 93 23 01 	sts	0x0123, r29	; 0x800123 <disp_seg+0x7>
    194a:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    194e:	81 30       	cpi	r24, 0x01	; 1
    1950:	81 f5       	brne	.+96     	; 0x19b2 <main+0x5b2>
    1952:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1956:	83 fd       	sbrc	r24, 3
    1958:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    195c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1960:	82 fd       	sbrc	r24, 2
    1962:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    1966:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    196a:	80 fd       	sbrc	r24, 0
    196c:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    1970:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1974:	84 fd       	sbrc	r24, 4
    1976:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    197a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    197e:	87 fd       	sbrc	r24, 7
    1980:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    1984:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1988:	86 fd       	sbrc	r24, 6
    198a:	04 c0       	rjmp	.+8      	; 0x1994 <main+0x594>
    198c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1990:	86 ff       	sbrs	r24, 6
    1992:	c0 c6       	rjmp	.+3456   	; 0x2714 <main+0x1314>
    1994:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    1998:	8d 7f       	andi	r24, 0xFD	; 253
    199a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    199e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    19a2:	88 23       	and	r24, r24
    19a4:	09 f4       	brne	.+2      	; 0x19a8 <main+0x5a8>
    19a6:	ba c6       	rjmp	.+3444   	; 0x271c <main+0x131c>
    19a8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    19ac:	8d 7f       	andi	r24, 0xFD	; 253
    19ae:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    19b2:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    19b6:	80 93 c4 00 	sts	0x00C4, r24	; 0x8000c4 <btn_scan_lo>
    19ba:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    19be:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <btn_scan_hi>
    19c2:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    19c6:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <btn_state>
    19ca:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    19ce:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <btn_state+0x1>
    19d2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    19d6:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <btn_state+0x2>
    19da:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    19de:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <btn_state+0x3>
    19e2:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    19e6:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <btn_state+0x4>
    19ea:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    19ee:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <btn_state+0x5>
    19f2:	88 e0       	ldi	r24, 0x08	; 8
    19f4:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    19f8:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    19fc:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1a00:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1a04:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1a08:	89 2b       	or	r24, r25
    1a0a:	8a 2b       	or	r24, r26
    1a0c:	8b 2b       	or	r24, r27
    1a0e:	c9 f4       	brne	.+50     	; 0x1a42 <main+0x642>
    1a10:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1a14:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1a18:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1a1c:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1a20:	89 2b       	or	r24, r25
    1a22:	8a 2b       	or	r24, r26
    1a24:	8b 2b       	or	r24, r27
    1a26:	69 f4       	brne	.+26     	; 0x1a42 <main+0x642>
    1a28:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1a2c:	80 fd       	sbrc	r24, 0
    1a2e:	09 c0       	rjmp	.+18     	; 0x1a42 <main+0x642>
    1a30:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1a34:	82 ff       	sbrs	r24, 2
    1a36:	05 c0       	rjmp	.+10     	; 0x1a42 <main+0x642>
    1a38:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1a3c:	8b 7f       	andi	r24, 0xFB	; 251
    1a3e:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <periodic_flags>
    1a42:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    1a46:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1a4a:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    1a4e:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    1a52:	8b 3f       	cpi	r24, 0xFB	; 251
    1a54:	91 05       	cpc	r25, r1
    1a56:	a1 05       	cpc	r26, r1
    1a58:	b1 05       	cpc	r27, r1
    1a5a:	10 f4       	brcc	.+4      	; 0x1a60 <main+0x660>
    1a5c:	0c 94 ba 15 	jmp	0x2b74	; 0x2b74 <main+0x1774>
    1a60:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1a64:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1a68:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1a6c:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1a70:	89 2b       	or	r24, r25
    1a72:	8a 2b       	or	r24, r26
    1a74:	8b 2b       	or	r24, r27
    1a76:	11 f0       	breq	.+4      	; 0x1a7c <main+0x67c>
    1a78:	0c 94 ba 15 	jmp	0x2b74	; 0x2b74 <main+0x1774>
    1a7c:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1a80:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1a84:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1a88:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1a8c:	89 2b       	or	r24, r25
    1a8e:	8a 2b       	or	r24, r26
    1a90:	8b 2b       	or	r24, r27
    1a92:	11 f0       	breq	.+4      	; 0x1a98 <main+0x698>
    1a94:	0c 94 ba 15 	jmp	0x2b74	; 0x2b74 <main+0x1774>
    1a98:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1a9c:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1aa0:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1aa4:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1aa8:	89 2b       	or	r24, r25
    1aaa:	8a 2b       	or	r24, r26
    1aac:	8b 2b       	or	r24, r27
    1aae:	11 f0       	breq	.+4      	; 0x1ab4 <main+0x6b4>
    1ab0:	0c 94 ba 15 	jmp	0x2b74	; 0x2b74 <main+0x1774>
    1ab4:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    1ab8:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <service_flags>
    1abc:	89 2b       	or	r24, r25
    1abe:	80 fd       	sbrc	r24, 0
    1ac0:	03 c0       	rjmp	.+6      	; 0x1ac8 <main+0x6c8>
    1ac2:	89 e0       	ldi	r24, 0x09	; 9
    1ac4:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1ac8:	80 91 5c 01 	lds	r24, 0x015C	; 0x80015c <btn_hold_cnt+0x10>
    1acc:	90 91 5d 01 	lds	r25, 0x015D	; 0x80015d <btn_hold_cnt+0x11>
    1ad0:	a0 91 5e 01 	lds	r26, 0x015E	; 0x80015e <btn_hold_cnt+0x12>
    1ad4:	b0 91 5f 01 	lds	r27, 0x015F	; 0x80015f <btn_hold_cnt+0x13>
    1ad8:	8b 3f       	cpi	r24, 0xFB	; 251
    1ada:	91 05       	cpc	r25, r1
    1adc:	a1 05       	cpc	r26, r1
    1ade:	b1 05       	cpc	r27, r1
    1ae0:	80 f1       	brcs	.+96     	; 0x1b42 <main+0x742>
    1ae2:	80 91 60 01 	lds	r24, 0x0160	; 0x800160 <btn_hold_cnt+0x14>
    1ae6:	90 91 61 01 	lds	r25, 0x0161	; 0x800161 <btn_hold_cnt+0x15>
    1aea:	a0 91 62 01 	lds	r26, 0x0162	; 0x800162 <btn_hold_cnt+0x16>
    1aee:	b0 91 63 01 	lds	r27, 0x0163	; 0x800163 <btn_hold_cnt+0x17>
    1af2:	8b 3f       	cpi	r24, 0xFB	; 251
    1af4:	91 05       	cpc	r25, r1
    1af6:	a1 05       	cpc	r26, r1
    1af8:	b1 05       	cpc	r27, r1
    1afa:	18 f1       	brcs	.+70     	; 0x1b42 <main+0x742>
    1afc:	80 91 48 01 	lds	r24, 0x0148	; 0x800148 <btn_aux_cnt>
    1b00:	90 91 49 01 	lds	r25, 0x0149	; 0x800149 <btn_aux_cnt+0x1>
    1b04:	a0 91 4a 01 	lds	r26, 0x014A	; 0x80014a <btn_aux_cnt+0x2>
    1b08:	b0 91 4b 01 	lds	r27, 0x014B	; 0x80014b <btn_aux_cnt+0x3>
    1b0c:	89 2b       	or	r24, r25
    1b0e:	8a 2b       	or	r24, r26
    1b10:	8b 2b       	or	r24, r27
    1b12:	b9 f4       	brne	.+46     	; 0x1b42 <main+0x742>
    1b14:	80 91 44 01 	lds	r24, 0x0144	; 0x800144 <btn_aux2_cnt>
    1b18:	90 91 45 01 	lds	r25, 0x0145	; 0x800145 <btn_aux2_cnt+0x1>
    1b1c:	a0 91 46 01 	lds	r26, 0x0146	; 0x800146 <btn_aux2_cnt+0x2>
    1b20:	b0 91 47 01 	lds	r27, 0x0147	; 0x800147 <btn_aux2_cnt+0x3>
    1b24:	89 2b       	or	r24, r25
    1b26:	8a 2b       	or	r24, r26
    1b28:	8b 2b       	or	r24, r27
    1b2a:	59 f4       	brne	.+22     	; 0x1b42 <main+0x742>
    1b2c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1b30:	80 fd       	sbrc	r24, 0
    1b32:	07 c0       	rjmp	.+14     	; 0x1b42 <main+0x742>
    1b34:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    1b38:	82 fd       	sbrc	r24, 2
    1b3a:	03 c0       	rjmp	.+6      	; 0x1b42 <main+0x742>
    1b3c:	81 e0       	ldi	r24, 0x01	; 1
    1b3e:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1b42:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    1b46:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    1b4a:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    1b4e:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    1b52:	8d 32       	cpi	r24, 0x2D	; 45
    1b54:	91 40       	sbci	r25, 0x01	; 1
    1b56:	a1 05       	cpc	r26, r1
    1b58:	b1 05       	cpc	r27, r1
    1b5a:	60 f1       	brcs	.+88     	; 0x1bb4 <main+0x7b4>
    1b5c:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    1b60:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    1b64:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    1b68:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    1b6c:	8d 32       	cpi	r24, 0x2D	; 45
    1b6e:	91 40       	sbci	r25, 0x01	; 1
    1b70:	a1 05       	cpc	r26, r1
    1b72:	b1 05       	cpc	r27, r1
    1b74:	f8 f0       	brcs	.+62     	; 0x1bb4 <main+0x7b4>
    1b76:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    1b7a:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    1b7e:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    1b82:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    1b86:	89 2b       	or	r24, r25
    1b88:	8a 2b       	or	r24, r26
    1b8a:	8b 2b       	or	r24, r27
    1b8c:	99 f4       	brne	.+38     	; 0x1bb4 <main+0x7b4>
    1b8e:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    1b92:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    1b96:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    1b9a:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    1b9e:	89 2b       	or	r24, r25
    1ba0:	8a 2b       	or	r24, r26
    1ba2:	8b 2b       	or	r24, r27
    1ba4:	39 f4       	brne	.+14     	; 0x1bb4 <main+0x7b4>
    1ba6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1baa:	83 70       	andi	r24, 0x03	; 3
    1bac:	19 f4       	brne	.+6      	; 0x1bb4 <main+0x7b4>
    1bae:	85 e0       	ldi	r24, 0x05	; 5
    1bb0:	80 93 c8 00 	sts	0x00C8, r24	; 0x8000c8 <mode_code>
    1bb4:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1bb8:	80 ff       	sbrs	r24, 0
    1bba:	07 c0       	rjmp	.+14     	; 0x1bca <main+0x7ca>
    1bbc:	0e 94 53 01 	call	0x2a6	; 0x2a6 <update_timers_1sec>
    1bc0:	80 91 43 01 	lds	r24, 0x0143	; 0x800143 <event_flags>
    1bc4:	8e 7f       	andi	r24, 0xFE	; 254
    1bc6:	80 93 43 01 	sts	0x0143, r24	; 0x800143 <event_flags>
    1bca:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1bce:	86 ff       	sbrs	r24, 6
    1bd0:	44 c0       	rjmp	.+136    	; 0x1c5a <main+0x85a>
    1bd2:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <adc_scan_state>
    1bd6:	8f 3f       	cpi	r24, 0xFF	; 255
    1bd8:	b1 f5       	brne	.+108    	; 0x1c46 <main+0x846>
    1bda:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <adc_scan_state>
    1bde:	10 92 0d 01 	sts	0x010D, r1	; 0x80010d <alarm_mask_copy>
    1be2:	90 e0       	ldi	r25, 0x00	; 0
    1be4:	80 e0       	ldi	r24, 0x00	; 0
    1be6:	fc 01       	movw	r30, r24
    1be8:	ee 0f       	add	r30, r30
    1bea:	ff 1f       	adc	r31, r31
    1bec:	eb 5f       	subi	r30, 0xFB	; 251
    1bee:	fe 4f       	sbci	r31, 0xFE	; 254
    1bf0:	20 81       	ld	r18, Z
    1bf2:	31 81       	ldd	r19, Z+1	; 0x01
    1bf4:	30 93 0e 01 	sts	0x010E, r19	; 0x80010e <adc_temp_val>
    1bf8:	11 82       	std	Z+1, r1	; 0x01
    1bfa:	10 82       	st	Z, r1
    1bfc:	20 91 42 01 	lds	r18, 0x0142	; 0x800142 <task_flags>
    1c00:	23 ff       	sbrs	r18, 3
    1c02:	02 c0       	rjmp	.+4      	; 0x1c08 <main+0x808>
    1c04:	0c 94 43 16 	jmp	0x2c86	; 0x2c86 <main+0x1886>
    1c08:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    1c0c:	fc 01       	movw	r30, r24
    1c0e:	ef 5f       	subi	r30, 0xFF	; 255
    1c10:	fe 4f       	sbci	r31, 0xFE	; 254
    1c12:	20 83       	st	Z, r18
    1c14:	01 96       	adiw	r24, 0x01	; 1
    1c16:	84 30       	cpi	r24, 0x04	; 4
    1c18:	91 05       	cpc	r25, r1
    1c1a:	29 f7       	brne	.-54     	; 0x1be6 <main+0x7e6>
    1c1c:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1c20:	88 60       	ori	r24, 0x08	; 8
    1c22:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1c26:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <sensor_filtered>
    1c2a:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <sensor4_raw>
    1c2e:	80 91 02 01 	lds	r24, 0x0102	; 0x800102 <sensor_filtered+0x1>
    1c32:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <sensor1_raw>
    1c36:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <sensor_filtered+0x2>
    1c3a:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <sensor3_raw>
    1c3e:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <sensor_filtered+0x3>
    1c42:	80 93 35 01 	sts	0x0135, r24	; 0x800135 <sensor2_raw>
    1c46:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1c4a:	80 62       	ori	r24, 0x20	; 32
    1c4c:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1c50:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1c54:	8f 7b       	andi	r24, 0xBF	; 191
    1c56:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1c5a:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1c5e:	85 ff       	sbrs	r24, 5
    1c60:	07 c0       	rjmp	.+14     	; 0x1c70 <main+0x870>
    1c62:	0e 94 7e 04 	call	0x8fc	; 0x8fc <handle_button_events>
    1c66:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1c6a:	8f 7d       	andi	r24, 0xDF	; 223
    1c6c:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1c70:	83 b7       	in	r24, 0x33	; 51
    1c72:	8a 36       	cpi	r24, 0x6A	; 106
    1c74:	79 f4       	brne	.+30     	; 0x1c94 <main+0x894>
    1c76:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <beep_on_cnt>
    1c7a:	81 11       	cpse	r24, r1
    1c7c:	0b c0       	rjmp	.+22     	; 0x1c94 <main+0x894>
    1c7e:	88 e6       	ldi	r24, 0x68	; 104
    1c80:	83 bf       	out	0x33, r24	; 51
    1c82:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1c86:	88 23       	and	r24, r24
    1c88:	29 f0       	breq	.+10     	; 0x1c94 <main+0x894>
    1c8a:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1c8e:	81 50       	subi	r24, 0x01	; 1
    1c90:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <beep_repeats>
    1c94:	83 b7       	in	r24, 0x33	; 51
    1c96:	88 36       	cpi	r24, 0x68	; 104
    1c98:	81 f4       	brne	.+32     	; 0x1cba <main+0x8ba>
    1c9a:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <beep_off_cnt>
    1c9e:	81 11       	cpse	r24, r1
    1ca0:	0c c0       	rjmp	.+24     	; 0x1cba <main+0x8ba>
    1ca2:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <beep_repeats>
    1ca6:	88 23       	and	r24, r24
    1ca8:	41 f0       	breq	.+16     	; 0x1cba <main+0x8ba>
    1caa:	40 91 a8 00 	lds	r20, 0x00A8	; 0x8000a8 <beep_repeats>
    1cae:	60 91 a9 00 	lds	r22, 0x00A9	; 0x8000a9 <beep_off_saved>
    1cb2:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <beep_on_saved>
    1cb6:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    1cba:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <wdt_timeout_cnt>
    1cbe:	8f 5f       	subi	r24, 0xFF	; 255
    1cc0:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <wdt_timeout_cnt>
    1cc4:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <wdt_clear_flag>
    1cc8:	88 23       	and	r24, r24
    1cca:	19 f0       	breq	.+6      	; 0x1cd2 <main+0x8d2>
    1ccc:	a8 95       	wdr
    1cce:	10 92 27 01 	sts	0x0127, r1	; 0x800127 <wdt_clear_flag>
    1cd2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1cd6:	80 ff       	sbrs	r24, 0
    1cd8:	02 c0       	rjmp	.+4      	; 0x1cde <main+0x8de>
    1cda:	0c 94 6e 16 	jmp	0x2cdc	; 0x2cdc <main+0x18dc>
    1cde:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    1ce2:	8e 7f       	andi	r24, 0xFE	; 254
    1ce4:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    1ce8:	8f e3       	ldi	r24, 0x3F	; 63
    1cea:	87 bb       	out	0x17, r24	; 23
    1cec:	82 e6       	ldi	r24, 0x62	; 98
    1cee:	81 bb       	out	0x11, r24	; 17
    1cf0:	8f e0       	ldi	r24, 0x0F	; 15
    1cf2:	81 bd       	out	0x21, r24	; 33
    1cf4:	35 bc       	out	0x25, r3	; 37
    1cf6:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1cfa:	83 fd       	sbrc	r24, 3
    1cfc:	02 c0       	rjmp	.+4      	; 0x1d02 <main+0x902>
    1cfe:	0c 94 f2 16 	jmp	0x2de4	; 0x2de4 <main+0x19e4>
    1d02:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1d06:	87 7f       	andi	r24, 0xF7	; 247
    1d08:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    1d0c:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    1d10:	80 fd       	sbrc	r24, 0
    1d12:	02 c0       	rjmp	.+4      	; 0x1d18 <main+0x918>
    1d14:	0c 94 e6 16 	jmp	0x2dcc	; 0x2dcc <main+0x19cc>
    1d18:	ff cf       	rjmp	.-2      	; 0x1d18 <main+0x918>
    1d1a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d1e:	81 60       	ori	r24, 0x01	; 1
    1d20:	c5 cc       	rjmp	.-1654   	; 0x16ac <main+0x2ac>
    1d22:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    1d26:	8f 39       	cpi	r24, 0x9F	; 159
    1d28:	c0 f0       	brcs	.+48     	; 0x1d5a <main+0x95a>
    1d2a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d2e:	81 60       	ori	r24, 0x01	; 1
    1d30:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d34:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1d38:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1d3c:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1d40:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1d44:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d48:	80 61       	ori	r24, 0x10	; 16
    1d4a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1d4e:	80 91 42 01 	lds	r24, 0x0142	; 0x800142 <task_flags>
    1d52:	80 61       	ori	r24, 0x10	; 16
    1d54:	80 93 42 01 	sts	0x0142, r24	; 0x800142 <task_flags>
    1d58:	cb cc       	rjmp	.-1642   	; 0x16f0 <main+0x2f0>
    1d5a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d5e:	8e 7f       	andi	r24, 0xFE	; 254
    1d60:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d64:	a0 92 ec 00 	sts	0x00EC, r10	; 0x8000ec <door_close_cnt3>
    1d68:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    1d6c:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    1d70:	10 93 e2 00 	sts	0x00E2, r17	; 0x8000e2 <timer_16_d+0x1>
    1d74:	00 93 e1 00 	sts	0x00E1, r16	; 0x8000e1 <timer_16_d>
    1d78:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1d7c:	8f 7e       	andi	r24, 0xEF	; 239
    1d7e:	e5 cf       	rjmp	.-54     	; 0x1d4a <main+0x94a>
    1d80:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1d84:	87 fd       	sbrc	r24, 7
    1d86:	b4 cc       	rjmp	.-1688   	; 0x16f0 <main+0x2f0>
    1d88:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1d8c:	8e 7f       	andi	r24, 0xFE	; 254
    1d8e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1d92:	8f e0       	ldi	r24, 0x0F	; 15
    1d94:	80 93 ec 00 	sts	0x00EC, r24	; 0x8000ec <door_close_cnt3>
    1d98:	d0 92 e4 00 	sts	0x00E4, r13	; 0x8000e4 <timer_16_c+0x1>
    1d9c:	c0 92 e3 00 	sts	0x00E3, r12	; 0x8000e3 <timer_16_c>
    1da0:	d0 92 e2 00 	sts	0x00E2, r13	; 0x8000e2 <timer_16_d+0x1>
    1da4:	c0 92 e1 00 	sts	0x00E1, r12	; 0x8000e1 <timer_16_d>
    1da8:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1dac:	8f 7e       	andi	r24, 0xEF	; 239
    1dae:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    1db2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1db6:	80 68       	ori	r24, 0x80	; 128
    1db8:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1dbc:	99 cc       	rjmp	.-1742   	; 0x16f0 <main+0x2f0>
    1dbe:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1dc2:	82 fd       	sbrc	r24, 2
    1dc4:	ee c1       	rjmp	.+988    	; 0x21a2 <main+0xda2>
    1dc6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    1dca:	89 70       	andi	r24, 0x09	; 9
    1dcc:	09 f0       	breq	.+2      	; 0x1dd0 <main+0x9d0>
    1dce:	68 c3       	rjmp	.+1744   	; 0x24a0 <main+0x10a0>
    1dd0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1dd4:	80 fd       	sbrc	r24, 0
    1dd6:	3d c1       	rjmp	.+634    	; 0x2052 <main+0xc52>
    1dd8:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1ddc:	85 30       	cpi	r24, 0x05	; 5
    1dde:	08 f0       	brcs	.+2      	; 0x1de2 <main+0x9e2>
    1de0:	84 e0       	ldi	r24, 0x04	; 4
    1de2:	90 e0       	ldi	r25, 0x00	; 0
    1de4:	fc 01       	movw	r30, r24
    1de6:	e5 58       	subi	r30, 0x85	; 133
    1de8:	ff 4f       	sbci	r31, 0xFF	; 255
    1dea:	20 81       	ld	r18, Z
    1dec:	20 93 19 01 	sts	0x0119, r18	; 0x800119 <frz_damper_lo>
    1df0:	8a 58       	subi	r24, 0x8A	; 138
    1df2:	9f 4f       	sbci	r25, 0xFF	; 255
    1df4:	fc 01       	movw	r30, r24
    1df6:	80 81       	ld	r24, Z
    1df8:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    1dfc:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1e00:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    1e04:	98 17       	cp	r25, r24
    1e06:	50 f4       	brcc	.+20     	; 0x1e1c <main+0xa1c>
    1e08:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1e0c:	88 60       	ori	r24, 0x08	; 8
    1e0e:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1e12:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1e16:	80 62       	ori	r24, 0x20	; 32
    1e18:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1e1c:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1e20:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    1e24:	89 17       	cp	r24, r25
    1e26:	70 f4       	brcc	.+28     	; 0x1e44 <main+0xa44>
    1e28:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1e2c:	83 ff       	sbrs	r24, 3
    1e2e:	0a c0       	rjmp	.+20     	; 0x1e44 <main+0xa44>
    1e30:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1e34:	87 7f       	andi	r24, 0xF7	; 247
    1e36:	80 93 3e 01 	sts	0x013E, r24	; 0x80013e <state_flags>
    1e3a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1e3e:	8f 7d       	andi	r24, 0xDF	; 223
    1e40:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1e44:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    1e48:	83 fd       	sbrc	r24, 3
    1e4a:	0d c0       	rjmp	.+26     	; 0x1e66 <main+0xa66>
    1e4c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1e50:	85 ff       	sbrs	r24, 5
    1e52:	09 c0       	rjmp	.+18     	; 0x1e66 <main+0xa66>
    1e54:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1e58:	80 ff       	sbrs	r24, 0
    1e5a:	fd c0       	rjmp	.+506    	; 0x2056 <main+0xc56>
    1e5c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1e60:	8f 7d       	andi	r24, 0xDF	; 223
    1e62:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1e66:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e6a:	80 fd       	sbrc	r24, 0
    1e6c:	f8 c0       	rjmp	.+496    	; 0x205e <main+0xc5e>
    1e6e:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    1e72:	85 30       	cpi	r24, 0x05	; 5
    1e74:	08 f0       	brcs	.+2      	; 0x1e78 <main+0xa78>
    1e76:	84 e0       	ldi	r24, 0x04	; 4
    1e78:	90 e0       	ldi	r25, 0x00	; 0
    1e7a:	fc 01       	movw	r30, r24
    1e7c:	ef 58       	subi	r30, 0x8F	; 143
    1e7e:	ff 4f       	sbci	r31, 0xFF	; 255
    1e80:	20 81       	ld	r18, Z
    1e82:	20 93 17 01 	sts	0x0117, r18	; 0x800117 <frz_fan_lo>
    1e86:	84 59       	subi	r24, 0x94	; 148
    1e88:	9f 4f       	sbci	r25, 0xFF	; 255
    1e8a:	fc 01       	movw	r30, r24
    1e8c:	80 81       	ld	r24, Z
    1e8e:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    1e92:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1e96:	82 fd       	sbrc	r24, 2
    1e98:	e4 c0       	rjmp	.+456    	; 0x2062 <main+0xc62>
    1e9a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    1e9e:	80 ff       	sbrs	r24, 0
    1ea0:	e0 c0       	rjmp	.+448    	; 0x2062 <main+0xc62>
    1ea2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1ea6:	85 fd       	sbrc	r24, 5
    1ea8:	dc c0       	rjmp	.+440    	; 0x2062 <main+0xc62>
    1eaa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1eae:	80 ff       	sbrs	r24, 0
    1eb0:	11 c0       	rjmp	.+34     	; 0x1ed4 <main+0xad4>
    1eb2:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1eb6:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    1eba:	98 17       	cp	r25, r24
    1ebc:	58 f0       	brcs	.+22     	; 0x1ed4 <main+0xad4>
    1ebe:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    1ec2:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    1ec6:	89 2b       	or	r24, r25
    1ec8:	29 f4       	brne	.+10     	; 0x1ed4 <main+0xad4>
    1eca:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1ece:	82 60       	ori	r24, 0x02	; 2
    1ed0:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1ed4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ed8:	80 ff       	sbrs	r24, 0
    1eda:	06 c0       	rjmp	.+12     	; 0x1ee8 <main+0xae8>
    1edc:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    1ee0:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    1ee4:	89 17       	cp	r24, r25
    1ee6:	70 f0       	brcs	.+28     	; 0x1f04 <main+0xb04>
    1ee8:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1eec:	8d 7f       	andi	r24, 0xFD	; 253
    1eee:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    1ef2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ef6:	8f 7e       	andi	r24, 0xEF	; 239
    1ef8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1efc:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    1f00:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    1f04:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    1f08:	81 ff       	sbrs	r24, 1
    1f0a:	09 c0       	rjmp	.+18     	; 0x1f1e <main+0xb1e>
    1f0c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1f10:	83 fd       	sbrc	r24, 3
    1f12:	cd c0       	rjmp	.+410    	; 0x20ae <main+0xcae>
    1f14:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f18:	80 61       	ori	r24, 0x10	; 16
    1f1a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f1e:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1f22:	80 ff       	sbrs	r24, 0
    1f24:	37 c0       	rjmp	.+110    	; 0x1f94 <main+0xb94>
    1f26:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1f2a:	81 fd       	sbrc	r24, 1
    1f2c:	33 c0       	rjmp	.+102    	; 0x1f94 <main+0xb94>
    1f2e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f32:	83 71       	andi	r24, 0x13	; 19
    1f34:	80 31       	cpi	r24, 0x10	; 16
    1f36:	a9 f4       	brne	.+42     	; 0x1f62 <main+0xb62>
    1f38:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1f3c:	87 fd       	sbrc	r24, 7
    1f3e:	bb c0       	rjmp	.+374    	; 0x20b6 <main+0xcb6>
    1f40:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1f44:	80 68       	ori	r24, 0x80	; 128
    1f46:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_flags>
    1f4a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f4e:	82 60       	ori	r24, 0x02	; 2
    1f50:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1f54:	8f e0       	ldi	r24, 0x0F	; 15
    1f56:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1f5a:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    1f5e:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    1f62:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_flags>
    1f66:	87 fd       	sbrc	r24, 7
    1f68:	15 c0       	rjmp	.+42     	; 0x1f94 <main+0xb94>
    1f6a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1f6e:	81 fd       	sbrc	r24, 1
    1f70:	11 c0       	rjmp	.+34     	; 0x1f94 <main+0xb94>
    1f72:	80 91 41 01 	lds	r24, 0x0141	; 0x800141 <cmd_flags>
    1f76:	80 fd       	sbrc	r24, 0
    1f78:	0d c0       	rjmp	.+26     	; 0x1f94 <main+0xb94>
    1f7a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1f7e:	81 fd       	sbrc	r24, 1
    1f80:	09 c0       	rjmp	.+18     	; 0x1f94 <main+0xb94>
    1f82:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1f86:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1f8a:	01 96       	adiw	r24, 0x01	; 1
    1f8c:	90 93 de 00 	sts	0x00DE, r25	; 0x8000de <comp_timer_16+0x1>
    1f90:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <comp_timer_16>
    1f94:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1f98:	88 23       	and	r24, r24
    1f9a:	b9 f0       	breq	.+46     	; 0x1fca <main+0xbca>
    1f9c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fa0:	82 71       	andi	r24, 0x12	; 18
    1fa2:	80 31       	cpi	r24, 0x10	; 16
    1fa4:	91 f4       	brne	.+36     	; 0x1fca <main+0xbca>
    1fa6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1faa:	81 fd       	sbrc	r24, 1
    1fac:	0e c0       	rjmp	.+28     	; 0x1fca <main+0xbca>
    1fae:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fb2:	80 fd       	sbrc	r24, 0
    1fb4:	0a c0       	rjmp	.+20     	; 0x1fca <main+0xbca>
    1fb6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fba:	82 60       	ori	r24, 0x02	; 2
    1fbc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    1fc0:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    1fc4:	81 50       	subi	r24, 0x01	; 1
    1fc6:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    1fca:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    1fce:	80 fd       	sbrc	r24, 0
    1fd0:	3f c2       	rjmp	.+1150   	; 0x2450 <main+0x1050>
    1fd2:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    1fd6:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    1fda:	80 3e       	cpi	r24, 0xE0	; 224
    1fdc:	91 05       	cpc	r25, r1
    1fde:	c8 f0       	brcs	.+50     	; 0x2012 <main+0xc12>
    1fe0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1fe4:	82 71       	andi	r24, 0x12	; 18
    1fe6:	80 31       	cpi	r24, 0x10	; 16
    1fe8:	a1 f4       	brne	.+40     	; 0x2012 <main+0xc12>
    1fea:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    1fee:	81 fd       	sbrc	r24, 1
    1ff0:	10 c0       	rjmp	.+32     	; 0x2012 <main+0xc12>
    1ff2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ff6:	80 fd       	sbrc	r24, 0
    1ff8:	0c c0       	rjmp	.+24     	; 0x2012 <main+0xc12>
    1ffa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    1ffe:	82 60       	ori	r24, 0x02	; 2
    2000:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2004:	8f e0       	ldi	r24, 0x0F	; 15
    2006:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    200a:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    200e:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2012:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2016:	84 ff       	sbrs	r24, 4
    2018:	12 c0       	rjmp	.+36     	; 0x203e <main+0xc3e>
    201a:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <comp_timer_lo>
    201e:	88 23       	and	r24, r24
    2020:	71 f0       	breq	.+28     	; 0x203e <main+0xc3e>
    2022:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2026:	81 fd       	sbrc	r24, 1
    2028:	0a c0       	rjmp	.+20     	; 0x203e <main+0xc3e>
    202a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    202e:	83 70       	andi	r24, 0x03	; 3
    2030:	83 30       	cpi	r24, 0x03	; 3
    2032:	29 f4       	brne	.+10     	; 0x203e <main+0xc3e>
    2034:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2038:	8d 7f       	andi	r24, 0xFD	; 253
    203a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    203e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2042:	81 ff       	sbrs	r24, 1
    2044:	40 c0       	rjmp	.+128    	; 0x20c6 <main+0xcc6>
    2046:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    204a:	8e 7f       	andi	r24, 0xFE	; 254
    204c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2050:	3a c0       	rjmp	.+116    	; 0x20c6 <main+0xcc6>
    2052:	84 e0       	ldi	r24, 0x04	; 4
    2054:	c3 ce       	rjmp	.-634    	; 0x1ddc <main+0x9dc>
    2056:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    205a:	80 62       	ori	r24, 0x20	; 32
    205c:	02 cf       	rjmp	.-508    	; 0x1e62 <main+0xa62>
    205e:	84 e0       	ldi	r24, 0x04	; 4
    2060:	08 cf       	rjmp	.-496    	; 0x1e72 <main+0xa72>
    2062:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2066:	80 ff       	sbrs	r24, 0
    2068:	07 c0       	rjmp	.+14     	; 0x2078 <main+0xc78>
    206a:	90 91 16 01 	lds	r25, 0x0116	; 0x800116 <frz_fan_hi>
    206e:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    2072:	98 17       	cp	r25, r24
    2074:	08 f0       	brcs	.+2      	; 0x2078 <main+0xc78>
    2076:	38 cf       	rjmp	.-400    	; 0x1ee8 <main+0xae8>
    2078:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    207c:	84 ff       	sbrs	r24, 4
    207e:	0c c0       	rjmp	.+24     	; 0x2098 <main+0xc98>
    2080:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    2084:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2088:	89 2b       	or	r24, r25
    208a:	31 f0       	breq	.+12     	; 0x2098 <main+0xc98>
    208c:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2090:	8d 7f       	andi	r24, 0xFD	; 253
    2092:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2096:	36 cf       	rjmp	.-404    	; 0x1f04 <main+0xb04>
    2098:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    209c:	82 60       	ori	r24, 0x02	; 2
    209e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    20a2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    20a6:	8f 7e       	andi	r24, 0xEF	; 239
    20a8:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    20ac:	2b cf       	rjmp	.-426    	; 0x1f04 <main+0xb04>
    20ae:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    20b2:	8f 7e       	andi	r24, 0xEF	; 239
    20b4:	32 cf       	rjmp	.-412    	; 0x1f1a <main+0xb1a>
    20b6:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    20ba:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    20be:	88 37       	cpi	r24, 0x78	; 120
    20c0:	91 05       	cpc	r25, r1
    20c2:	08 f0       	brcs	.+2      	; 0x20c6 <main+0xcc6>
    20c4:	4e cf       	rjmp	.-356    	; 0x1f62 <main+0xb62>
    20c6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    20ca:	80 ff       	sbrs	r24, 0
    20cc:	1d c0       	rjmp	.+58     	; 0x2108 <main+0xd08>
    20ce:	10 92 e8 00 	sts	0x00E8, r1	; 0x8000e8 <timer_16_a+0x1>
    20d2:	10 92 e7 00 	sts	0x00E7, r1	; 0x8000e7 <timer_16_a>
    20d6:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <defrost_tmr1>
    20da:	88 23       	and	r24, r24
    20dc:	61 f0       	breq	.+24     	; 0x20f6 <main+0xcf6>
    20de:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    20e2:	80 33       	cpi	r24, 0x30	; 48
    20e4:	88 f4       	brcc	.+34     	; 0x2108 <main+0xd08>
    20e6:	80 91 d7 00 	lds	r24, 0x00D7	; 0x8000d7 <defrost_tmr2>
    20ea:	81 11       	cpse	r24, r1
    20ec:	0d c0       	rjmp	.+26     	; 0x2108 <main+0xd08>
    20ee:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    20f2:	89 70       	andi	r24, 0x09	; 9
    20f4:	49 f4       	brne	.+18     	; 0x2108 <main+0xd08>
    20f6:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    20fa:	8e 7f       	andi	r24, 0xFE	; 254
    20fc:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2100:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2104:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <ff_temp_set>
    2108:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    210c:	85 ff       	sbrs	r24, 5
    210e:	1d c0       	rjmp	.+58     	; 0x214a <main+0xd4a>
    2110:	10 92 e6 00 	sts	0x00E6, r1	; 0x8000e6 <timer_16_b+0x1>
    2114:	10 92 e5 00 	sts	0x00E5, r1	; 0x8000e5 <timer_16_b>
    2118:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <defrost_tmr3>
    211c:	88 23       	and	r24, r24
    211e:	61 f0       	breq	.+24     	; 0x2138 <main+0xd38>
    2120:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <sensor3_raw>
    2124:	85 38       	cpi	r24, 0x85	; 133
    2126:	88 f4       	brcc	.+34     	; 0x214a <main+0xd4a>
    2128:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <defrost_tmr5>
    212c:	81 11       	cpse	r24, r1
    212e:	0d c0       	rjmp	.+26     	; 0x214a <main+0xd4a>
    2130:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2134:	89 70       	andi	r24, 0x09	; 9
    2136:	49 f4       	brne	.+18     	; 0x214a <main+0xd4a>
    2138:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    213c:	8f 7d       	andi	r24, 0xDF	; 223
    213e:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2142:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    2146:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <frz_temp_set>
    214a:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    214e:	8c 70       	andi	r24, 0x0C	; 12
    2150:	41 f5       	brne	.+80     	; 0x21a2 <main+0xda2>
    2152:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2156:	85 fd       	sbrc	r24, 5
    2158:	24 c0       	rjmp	.+72     	; 0x21a2 <main+0xda2>
    215a:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <defrost_counter>
    215e:	80 91 d0 00 	lds	r24, 0x00D0	; 0x8000d0 <stage_timeout_val>
    2162:	98 17       	cp	r25, r24
    2164:	f0 f0       	brcs	.+60     	; 0x21a2 <main+0xda2>
    2166:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    216a:	80 ff       	sbrs	r24, 0
    216c:	1a c0       	rjmp	.+52     	; 0x21a2 <main+0xda2>
    216e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2172:	81 72       	andi	r24, 0x21	; 33
    2174:	b1 f4       	brne	.+44     	; 0x21a2 <main+0xda2>
    2176:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    217a:	86 fd       	sbrc	r24, 6
    217c:	12 c0       	rjmp	.+36     	; 0x21a2 <main+0xda2>
    217e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2182:	84 60       	ori	r24, 0x04	; 4
    2184:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2188:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    218c:	81 7f       	andi	r24, 0xF1	; 241
    218e:	82 60       	ori	r24, 0x02	; 2
    2190:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2194:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2198:	82 ff       	sbrs	r24, 2
    219a:	01 c2       	rjmp	.+1026   	; 0x259e <main+0x119e>
    219c:	85 e0       	ldi	r24, 0x05	; 5
    219e:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <defrost_work_state>
    21a2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    21a6:	82 ff       	sbrs	r24, 2
    21a8:	23 c1       	rjmp	.+582    	; 0x23f0 <main+0xff0>
    21aa:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    21ae:	8c 7f       	andi	r24, 0xFC	; 252
    21b0:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    21b4:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    21b8:	e5 30       	cpi	r30, 0x05	; 5
    21ba:	08 f0       	brcs	.+2      	; 0x21be <main+0xdbe>
    21bc:	e4 e0       	ldi	r30, 0x04	; 4
    21be:	f0 e0       	ldi	r31, 0x00	; 0
    21c0:	e0 58       	subi	r30, 0x80	; 128
    21c2:	ff 4f       	sbci	r31, 0xFF	; 255
    21c4:	80 81       	ld	r24, Z
    21c6:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    21ca:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    21ce:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    21d2:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21d6:	e5 30       	cpi	r30, 0x05	; 5
    21d8:	08 f0       	brcs	.+2      	; 0x21dc <main+0xddc>
    21da:	e4 e0       	ldi	r30, 0x04	; 4
    21dc:	f0 e0       	ldi	r31, 0x00	; 0
    21de:	ef 58       	subi	r30, 0x8F	; 143
    21e0:	ff 4f       	sbci	r31, 0xFF	; 255
    21e2:	80 81       	ld	r24, Z
    21e4:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    21e8:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    21ec:	e5 30       	cpi	r30, 0x05	; 5
    21ee:	08 f0       	brcs	.+2      	; 0x21f2 <main+0xdf2>
    21f0:	e4 e0       	ldi	r30, 0x04	; 4
    21f2:	f0 e0       	ldi	r31, 0x00	; 0
    21f4:	e4 59       	subi	r30, 0x94	; 148
    21f6:	ff 4f       	sbci	r31, 0xFF	; 255
    21f8:	80 81       	ld	r24, Z
    21fa:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    21fe:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2202:	e5 30       	cpi	r30, 0x05	; 5
    2204:	08 f0       	brcs	.+2      	; 0x2208 <main+0xe08>
    2206:	e4 e0       	ldi	r30, 0x04	; 4
    2208:	f0 e0       	ldi	r31, 0x00	; 0
    220a:	e5 58       	subi	r30, 0x85	; 133
    220c:	ff 4f       	sbci	r31, 0xFF	; 255
    220e:	80 81       	ld	r24, Z
    2210:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    2214:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2218:	e5 30       	cpi	r30, 0x05	; 5
    221a:	08 f0       	brcs	.+2      	; 0x221e <main+0xe1e>
    221c:	e4 e0       	ldi	r30, 0x04	; 4
    221e:	f0 e0       	ldi	r31, 0x00	; 0
    2220:	ea 58       	subi	r30, 0x8A	; 138
    2222:	ff 4f       	sbci	r31, 0xFF	; 255
    2224:	80 81       	ld	r24, Z
    2226:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    222a:	90 91 36 01 	lds	r25, 0x0136	; 0x800136 <sensor1_raw>
    222e:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    2232:	89 17       	cp	r24, r25
    2234:	08 f0       	brcs	.+2      	; 0x2238 <main+0xe38>
    2236:	b6 c1       	rjmp	.+876    	; 0x25a4 <main+0x11a4>
    2238:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    223c:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <timer_16_d+0x1>
    2240:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <timer_16_d>
    2244:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2248:	81 7f       	andi	r24, 0xF1	; 241
    224a:	82 60       	ori	r24, 0x02	; 2
    224c:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2250:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2254:	86 70       	andi	r24, 0x06	; 6
    2256:	82 30       	cpi	r24, 0x02	; 2
    2258:	21 f5       	brne	.+72     	; 0x22a2 <main+0xea2>
    225a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    225e:	83 fd       	sbrc	r24, 3
    2260:	b3 c1       	rjmp	.+870    	; 0x25c8 <main+0x11c8>
    2262:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2266:	85 60       	ori	r24, 0x05	; 5
    2268:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    226c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2270:	8f 7e       	andi	r24, 0xEF	; 239
    2272:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2276:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    227a:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <frz_damper_lo>
    227e:	98 17       	cp	r25, r24
    2280:	28 f4       	brcc	.+10     	; 0x228c <main+0xe8c>
    2282:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2286:	80 62       	ori	r24, 0x20	; 32
    2288:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    228c:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    2290:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <frz_damper_hi>
    2294:	89 17       	cp	r24, r25
    2296:	28 f4       	brcc	.+10     	; 0x22a2 <main+0xea2>
    2298:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    229c:	8f 7d       	andi	r24, 0xDF	; 223
    229e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22a2:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    22a6:	8c 7f       	andi	r24, 0xFC	; 252
    22a8:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    22ac:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    22b0:	8f 39       	cpi	r24, 0x9F	; 159
    22b2:	20 f0       	brcs	.+8      	; 0x22bc <main+0xebc>
    22b4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    22b8:	84 ff       	sbrs	r24, 4
    22ba:	18 c0       	rjmp	.+48     	; 0x22ec <main+0xeec>
    22bc:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    22c0:	88 23       	and	r24, r24
    22c2:	a1 f0       	breq	.+40     	; 0x22ec <main+0xeec>
    22c4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22c8:	82 ff       	sbrs	r24, 2
    22ca:	10 c0       	rjmp	.+32     	; 0x22ec <main+0xeec>
    22cc:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22d0:	81 7f       	andi	r24, 0xF1	; 241
    22d2:	84 60       	ori	r24, 0x04	; 4
    22d4:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    22d8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22dc:	8a 7f       	andi	r24, 0xFA	; 250
    22de:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22e2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    22e6:	88 60       	ori	r24, 0x08	; 8
    22e8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    22ec:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    22f0:	82 ff       	sbrs	r24, 2
    22f2:	1e c0       	rjmp	.+60     	; 0x2330 <main+0xf30>
    22f4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    22f8:	84 fd       	sbrc	r24, 4
    22fa:	1a c0       	rjmp	.+52     	; 0x2330 <main+0xf30>
    22fc:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2300:	82 fd       	sbrc	r24, 2
    2302:	04 c0       	rjmp	.+8      	; 0x230c <main+0xf0c>
    2304:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2308:	80 fd       	sbrc	r24, 0
    230a:	12 c0       	rjmp	.+36     	; 0x2330 <main+0xf30>
    230c:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    2310:	84 30       	cpi	r24, 0x04	; 4
    2312:	08 f0       	brcs	.+2      	; 0x2316 <main+0xf16>
    2314:	62 c1       	rjmp	.+708    	; 0x25da <main+0x11da>
    2316:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    231a:	8f 39       	cpi	r24, 0x9F	; 159
    231c:	48 f4       	brcc	.+18     	; 0x2330 <main+0xf30>
    231e:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    2322:	81 11       	cpse	r24, r1
    2324:	05 c0       	rjmp	.+10     	; 0x2330 <main+0xf30>
    2326:	80 91 30 01 	lds	r24, 0x0130	; 0x800130 <defrost_retry_cnt>
    232a:	8f 5f       	subi	r24, 0xFF	; 255
    232c:	80 93 30 01 	sts	0x0130, r24	; 0x800130 <defrost_retry_cnt>
    2330:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2334:	81 7f       	andi	r24, 0xF1	; 241
    2336:	88 60       	ori	r24, 0x08	; 8
    2338:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    233c:	a0 92 14 01 	sts	0x0114, r10	; 0x800114 <defrost_work_state>
    2340:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2344:	82 7c       	andi	r24, 0xC2	; 194
    2346:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    234a:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    234e:	82 fd       	sbrc	r24, 2
    2350:	51 c1       	rjmp	.+674    	; 0x25f4 <main+0x11f4>
    2352:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2356:	81 60       	ori	r24, 0x01	; 1
    2358:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    235c:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    2360:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <frz_fan_lo>
    2364:	98 17       	cp	r25, r24
    2366:	c0 f0       	brcs	.+48     	; 0x2398 <main+0xf98>
    2368:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    236c:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2370:	89 2b       	or	r24, r25
    2372:	91 f4       	brne	.+36     	; 0x2398 <main+0xf98>
    2374:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2378:	8c 70       	andi	r24, 0x0C	; 12
    237a:	71 f0       	breq	.+28     	; 0x2398 <main+0xf98>
    237c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2380:	83 fd       	sbrc	r24, 3
    2382:	3c c1       	rjmp	.+632    	; 0x25fc <main+0x11fc>
    2384:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2388:	80 61       	ori	r24, 0x10	; 16
    238a:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    238e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2392:	80 62       	ori	r24, 0x20	; 32
    2394:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2398:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    239c:	80 91 16 01 	lds	r24, 0x0116	; 0x800116 <frz_fan_hi>
    23a0:	89 17       	cp	r24, r25
    23a2:	68 f0       	brcs	.+26     	; 0x23be <main+0xfbe>
    23a4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    23a8:	8c 70       	andi	r24, 0x0C	; 12
    23aa:	49 f0       	breq	.+18     	; 0x23be <main+0xfbe>
    23ac:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    23b0:	8f 7c       	andi	r24, 0xCF	; 207
    23b2:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    23b6:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    23ba:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    23be:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    23c2:	8c 7f       	andi	r24, 0xFC	; 252
    23c4:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    23c8:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    23cc:	88 23       	and	r24, r24
    23ce:	09 f4       	brne	.+2      	; 0x23d2 <main+0xfd2>
    23d0:	19 c1       	rjmp	.+562    	; 0x2604 <main+0x1204>
    23d2:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    23d6:	83 ff       	sbrs	r24, 3
    23d8:	0b c0       	rjmp	.+22     	; 0x23f0 <main+0xff0>
    23da:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    23de:	81 7f       	andi	r24, 0xF1	; 241
    23e0:	88 60       	ori	r24, 0x08	; 8
    23e2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    23e6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    23ea:	82 7f       	andi	r24, 0xF2	; 242
    23ec:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    23f0:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    23f4:	83 30       	cpi	r24, 0x03	; 3
    23f6:	09 f0       	breq	.+2      	; 0x23fa <main+0xffa>
    23f8:	4e c1       	rjmp	.+668    	; 0x2696 <main+0x1296>
    23fa:	80 91 37 01 	lds	r24, 0x0137	; 0x800137 <frz_temp_val>
    23fe:	83 30       	cpi	r24, 0x03	; 3
    2400:	09 f0       	breq	.+2      	; 0x2404 <main+0x1004>
    2402:	49 c1       	rjmp	.+658    	; 0x2696 <main+0x1296>
    2404:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2408:	89 70       	andi	r24, 0x09	; 9
    240a:	09 f0       	breq	.+2      	; 0x240e <main+0x100e>
    240c:	44 c1       	rjmp	.+648    	; 0x2696 <main+0x1296>
    240e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2412:	80 62       	ori	r24, 0x20	; 32
    2414:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2418:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    241c:	81 ff       	sbrs	r24, 1
    241e:	3f c1       	rjmp	.+638    	; 0x269e <main+0x129e>
    2420:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    2424:	80 64       	ori	r24, 0x40	; 64
    2426:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    242a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    242e:	80 ff       	sbrs	r24, 0
    2430:	59 c9       	rjmp	.-3406   	; 0x16e4 <main+0x2e4>
    2432:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2436:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    243a:	89 2b       	or	r24, r25
    243c:	29 f0       	breq	.+10     	; 0x2448 <main+0x1048>
    243e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2442:	8b 34       	cpi	r24, 0x4B	; 75
    2444:	08 f0       	brcs	.+2      	; 0x2448 <main+0x1048>
    2446:	4e c9       	rjmp	.-3428   	; 0x16e4 <main+0x2e4>
    2448:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    244c:	84 60       	ori	r24, 0x04	; 4
    244e:	2e c9       	rjmp	.-3492   	; 0x16ac <main+0x2ac>
    2450:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <comp_timer_16>
    2454:	90 91 de 00 	lds	r25, 0x00DE	; 0x8000de <comp_timer_16+0x1>
    2458:	88 37       	cpi	r24, 0x78	; 120
    245a:	91 05       	cpc	r25, r1
    245c:	08 f4       	brcc	.+2      	; 0x2460 <main+0x1060>
    245e:	d9 cd       	rjmp	.-1102   	; 0x2012 <main+0xc12>
    2460:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2464:	82 71       	andi	r24, 0x12	; 18
    2466:	80 31       	cpi	r24, 0x10	; 16
    2468:	09 f0       	breq	.+2      	; 0x246c <main+0x106c>
    246a:	d3 cd       	rjmp	.-1114   	; 0x2012 <main+0xc12>
    246c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2470:	81 fd       	sbrc	r24, 1
    2472:	cf cd       	rjmp	.-1122   	; 0x2012 <main+0xc12>
    2474:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2478:	80 fd       	sbrc	r24, 0
    247a:	cb cd       	rjmp	.-1130   	; 0x2012 <main+0xc12>
    247c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2480:	82 60       	ori	r24, 0x02	; 2
    2482:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2486:	8f e0       	ldi	r24, 0x0F	; 15
    2488:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <comp_timer_lo>
    248c:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <comp_timer_16+0x1>
    2490:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <comp_timer_16>
    2494:	80 91 40 01 	lds	r24, 0x0140	; 0x800140 <mode_flags>
    2498:	8e 7f       	andi	r24, 0xFE	; 254
    249a:	80 93 40 01 	sts	0x0140, r24	; 0x800140 <mode_flags>
    249e:	b9 cd       	rjmp	.-1166   	; 0x2012 <main+0xc12>
    24a0:	e0 91 39 01 	lds	r30, 0x0139	; 0x800139 <ff_temp_val>
    24a4:	e5 30       	cpi	r30, 0x05	; 5
    24a6:	08 f0       	brcs	.+2      	; 0x24aa <main+0x10aa>
    24a8:	e4 e0       	ldi	r30, 0x04	; 4
    24aa:	f0 e0       	ldi	r31, 0x00	; 0
    24ac:	e0 58       	subi	r30, 0x80	; 128
    24ae:	ff 4f       	sbci	r31, 0xFF	; 255
    24b0:	80 81       	ld	r24, Z
    24b2:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <ff_thr_lo>
    24b6:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <ff_thr_lo>
    24ba:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <ff_thr_hi>
    24be:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    24c2:	e5 30       	cpi	r30, 0x05	; 5
    24c4:	08 f0       	brcs	.+2      	; 0x24c8 <main+0x10c8>
    24c6:	e4 e0       	ldi	r30, 0x04	; 4
    24c8:	f0 e0       	ldi	r31, 0x00	; 0
    24ca:	ef 58       	subi	r30, 0x8F	; 143
    24cc:	ff 4f       	sbci	r31, 0xFF	; 255
    24ce:	80 81       	ld	r24, Z
    24d0:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <frz_fan_lo>
    24d4:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    24d8:	e5 30       	cpi	r30, 0x05	; 5
    24da:	08 f0       	brcs	.+2      	; 0x24de <main+0x10de>
    24dc:	e4 e0       	ldi	r30, 0x04	; 4
    24de:	f0 e0       	ldi	r31, 0x00	; 0
    24e0:	e4 59       	subi	r30, 0x94	; 148
    24e2:	ff 4f       	sbci	r31, 0xFF	; 255
    24e4:	80 81       	ld	r24, Z
    24e6:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <frz_fan_hi>
    24ea:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    24ee:	e5 30       	cpi	r30, 0x05	; 5
    24f0:	08 f0       	brcs	.+2      	; 0x24f4 <main+0x10f4>
    24f2:	e4 e0       	ldi	r30, 0x04	; 4
    24f4:	f0 e0       	ldi	r31, 0x00	; 0
    24f6:	e5 58       	subi	r30, 0x85	; 133
    24f8:	ff 4f       	sbci	r31, 0xFF	; 255
    24fa:	80 81       	ld	r24, Z
    24fc:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <frz_damper_lo>
    2500:	e0 91 38 01 	lds	r30, 0x0138	; 0x800138 <frz_temp_set>
    2504:	e5 30       	cpi	r30, 0x05	; 5
    2506:	08 f0       	brcs	.+2      	; 0x250a <main+0x110a>
    2508:	e4 e0       	ldi	r30, 0x04	; 4
    250a:	f0 e0       	ldi	r31, 0x00	; 0
    250c:	ea 58       	subi	r30, 0x8A	; 138
    250e:	ff 4f       	sbci	r31, 0xFF	; 255
    2510:	80 81       	ld	r24, Z
    2512:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <frz_damper_hi>
    2516:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    251a:	86 7d       	andi	r24, 0xD6	; 214
    251c:	81 60       	ori	r24, 0x01	; 1
    251e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2522:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <alarm_blink_phase>
    2526:	88 23       	and	r24, r24
    2528:	89 f0       	breq	.+34     	; 0x254c <main+0x114c>
    252a:	80 91 ee 00 	lds	r24, 0x00EE	; 0x8000ee <door_close_cnt1>
    252e:	81 11       	cpse	r24, r1
    2530:	0d c0       	rjmp	.+26     	; 0x254c <main+0x114c>
    2532:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2536:	8a 7e       	andi	r24, 0xEA	; 234
    2538:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    253c:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    2540:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    2544:	f0 92 e2 00 	sts	0x00E2, r15	; 0x8000e2 <timer_16_d+0x1>
    2548:	e0 92 e1 00 	sts	0x00E1, r14	; 0x8000e1 <timer_16_d>
    254c:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2550:	80 ff       	sbrs	r24, 0
    2552:	1d c0       	rjmp	.+58     	; 0x258e <main+0x118e>
    2554:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <timer_16_c>
    2558:	90 91 e4 00 	lds	r25, 0x00E4	; 0x8000e4 <timer_16_c+0x1>
    255c:	89 2b       	or	r24, r25
    255e:	21 f0       	breq	.+8      	; 0x2568 <main+0x1168>
    2560:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    2564:	8b 34       	cpi	r24, 0x4B	; 75
    2566:	98 f4       	brcc	.+38     	; 0x258e <main+0x118e>
    2568:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    256c:	84 60       	ori	r24, 0x04	; 4
    256e:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    2572:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2576:	80 ff       	sbrs	r24, 0
    2578:	0e c0       	rjmp	.+28     	; 0x2596 <main+0x1196>
    257a:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <timer_16_d>
    257e:	90 91 e2 00 	lds	r25, 0x00E2	; 0x8000e2 <timer_16_d+0x1>
    2582:	89 2b       	or	r24, r25
    2584:	41 f4       	brne	.+16     	; 0x2596 <main+0x1196>
    2586:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    258a:	80 61       	ori	r24, 0x10	; 16
    258c:	5f cd       	rjmp	.-1346   	; 0x204c <main+0xc4c>
    258e:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2592:	8b 7f       	andi	r24, 0xFB	; 251
    2594:	ec cf       	rjmp	.-40     	; 0x256e <main+0x116e>
    2596:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    259a:	8f 7e       	andi	r24, 0xEF	; 239
    259c:	57 cd       	rjmp	.-1362   	; 0x204c <main+0xc4c>
    259e:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <defrost_work_state>
    25a2:	ff cd       	rjmp	.-1026   	; 0x21a2 <main+0xda2>
    25a4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    25a8:	81 7f       	andi	r24, 0xF1	; 241
    25aa:	84 60       	ori	r24, 0x04	; 4
    25ac:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    25b0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25b4:	8a 7c       	andi	r24, 0xCA	; 202
    25b6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    25ba:	10 93 e4 00 	sts	0x00E4, r17	; 0x8000e4 <timer_16_c+0x1>
    25be:	00 93 e3 00 	sts	0x00E3, r16	; 0x8000e3 <timer_16_c>
    25c2:	60 92 14 01 	sts	0x0114, r6	; 0x800114 <defrost_work_state>
    25c6:	44 ce       	rjmp	.-888    	; 0x2250 <main+0xe50>
    25c8:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25cc:	81 60       	ori	r24, 0x01	; 1
    25ce:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    25d2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    25d6:	8b 7e       	andi	r24, 0xEB	; 235
    25d8:	4c ce       	rjmp	.-872    	; 0x2272 <main+0xe72>
    25da:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <sensor4_raw>
    25de:	8f 39       	cpi	r24, 0x9F	; 159
    25e0:	08 f4       	brcc	.+2      	; 0x25e4 <main+0x11e4>
    25e2:	a6 ce       	rjmp	.-692    	; 0x2330 <main+0xf30>
    25e4:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <defrost_work_state>
    25e8:	88 23       	and	r24, r24
    25ea:	09 f4       	brne	.+2      	; 0x25ee <main+0x11ee>
    25ec:	a1 ce       	rjmp	.-702    	; 0x2330 <main+0xf30>
    25ee:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <defrost_retry_cnt>
    25f2:	9e ce       	rjmp	.-708    	; 0x2330 <main+0xf30>
    25f4:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    25f8:	8e 7f       	andi	r24, 0xFE	; 254
    25fa:	ae ce       	rjmp	.-676    	; 0x2358 <main+0xf58>
    25fc:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2600:	8f 7e       	andi	r24, 0xEF	; 239
    2602:	c3 ce       	rjmp	.-634    	; 0x238a <main+0xf8a>
    2604:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2608:	83 ff       	sbrs	r24, 3
    260a:	f2 ce       	rjmp	.-540    	; 0x23f0 <main+0xff0>
    260c:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2610:	87 7f       	andi	r24, 0xF7	; 247
    2612:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    2616:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    261a:	83 7f       	andi	r24, 0xF3	; 243
    261c:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <defrost_flags>
    2620:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2624:	8f 7d       	andi	r24, 0xDF	; 223
    2626:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    262a:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <defrost_counter>
    262e:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <defrost_accum_min>
    2632:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <heating_time_cnt>
    2636:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <sensor3_raw>
    263a:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <frz_exit_thr>
    263e:	98 17       	cp	r25, r24
    2640:	e0 f0       	brcs	.+56     	; 0x267a <main+0x127a>
    2642:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <sensor2_raw>
    2646:	8a 38       	cpi	r24, 0x8A	; 138
    2648:	c0 f0       	brcs	.+48     	; 0x267a <main+0x127a>
    264a:	10 92 d1 00 	sts	0x00D1, r1	; 0x8000d1 <precool_time_val>
    264e:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <comp_run_min>
    2652:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <output_state>
    2656:	8f 7c       	andi	r24, 0xCF	; 207
    2658:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <output_state>
    265c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2660:	82 fd       	sbrc	r24, 2
    2662:	15 c0       	rjmp	.+42     	; 0x268e <main+0x128e>
    2664:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2668:	81 60       	ori	r24, 0x01	; 1
    266a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <sensor_valid_flags>
    266e:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2672:	8b 7f       	andi	r24, 0xFB	; 251
    2674:	80 93 f2 00 	sts	0x00F2, r24	; 0x8000f2 <mode_state>
    2678:	bb ce       	rjmp	.-650    	; 0x23f0 <main+0xff0>
    267a:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <timing_param_2>
    267e:	82 50       	subi	r24, 0x02	; 2
    2680:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <comp_run_min>
    2684:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <timing_param_1>
    2688:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <precool_time_val>
    268c:	e2 cf       	rjmp	.-60     	; 0x2652 <main+0x1252>
    268e:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <sensor_valid_flags>
    2692:	8e 7f       	andi	r24, 0xFE	; 254
    2694:	ea cf       	rjmp	.-44     	; 0x266a <main+0x126a>
    2696:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    269a:	8f 7d       	andi	r24, 0xDF	; 223
    269c:	bb ce       	rjmp	.-650    	; 0x2414 <main+0x1014>
    269e:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <defrost_flags>
    26a2:	8f 7b       	andi	r24, 0xBF	; 191
    26a4:	c0 ce       	rjmp	.-640    	; 0x2426 <main+0x1026>
    26a6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26aa:	81 60       	ori	r24, 0x01	; 1
    26ac:	50 c8       	rjmp	.-3936   	; 0x174e <main+0x34e>
    26ae:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26b2:	84 60       	ori	r24, 0x04	; 4
    26b4:	5b c8       	rjmp	.-3914   	; 0x176c <main+0x36c>
    26b6:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26ba:	88 60       	ori	r24, 0x08	; 8
    26bc:	66 c8       	rjmp	.-3892   	; 0x178a <main+0x38a>
    26be:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26c2:	80 61       	ori	r24, 0x10	; 16
    26c4:	71 c8       	rjmp	.-3870   	; 0x17a8 <main+0x3a8>
    26c6:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <sensor1_raw>
    26ca:	83 36       	cpi	r24, 0x63	; 99
    26cc:	08 f0       	brcs	.+2      	; 0x26d0 <main+0x12d0>
    26ce:	84 c8       	rjmp	.-3832   	; 0x17d8 <main+0x3d8>
    26d0:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26d4:	8f 7b       	andi	r24, 0xBF	; 191
    26d6:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    26da:	50 92 f7 00 	sts	0x00F7, r5	; 0x8000f7 <high_temp_mute>
    26de:	7c c8       	rjmp	.-3848   	; 0x17d8 <main+0x3d8>
    26e0:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    26e4:	8b 7f       	andi	r24, 0xFB	; 251
    26e6:	80 93 f1 00 	sts	0x00F1, r24	; 0x8000f1 <status_flags_2>
    26ea:	a5 c8       	rjmp	.-3766   	; 0x1836 <main+0x436>
    26ec:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    26f0:	80 68       	ori	r24, 0x80	; 128
    26f2:	80 93 3f 01 	sts	0x013F, r24	; 0x80013f <alarm_flags>
    26f6:	40 92 30 01 	sts	0x0130, r4	; 0x800130 <defrost_retry_cnt>
    26fa:	a7 c8       	rjmp	.-3762   	; 0x184a <main+0x44a>
    26fc:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    2700:	89 7f       	andi	r24, 0xF9	; 249
    2702:	d4 c8       	rjmp	.-3672   	; 0x18ac <main+0x4ac>
    2704:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2708:	8e 7f       	andi	r24, 0xFE	; 254
    270a:	df c8       	rjmp	.-3650   	; 0x18ca <main+0x4ca>
    270c:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2710:	8d 7f       	andi	r24, 0xFD	; 253
    2712:	01 c9       	rjmp	.-3582   	; 0x1916 <main+0x516>
    2714:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2718:	82 60       	ori	r24, 0x02	; 2
    271a:	3f c9       	rjmp	.-3458   	; 0x199a <main+0x59a>
    271c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2720:	82 60       	ori	r24, 0x02	; 2
    2722:	45 c9       	rjmp	.-3446   	; 0x19ae <main+0x5ae>
    2724:	c0 93 1c 01 	sts	0x011C, r28	; 0x80011c <disp_seg>
    2728:	c0 93 1d 01 	sts	0x011D, r28	; 0x80011d <disp_seg+0x1>
    272c:	c0 93 1e 01 	sts	0x011E, r28	; 0x80011e <disp_seg+0x2>
    2730:	c0 93 1f 01 	sts	0x011F, r28	; 0x80011f <disp_seg+0x3>
    2734:	c0 93 20 01 	sts	0x0120, r28	; 0x800120 <disp_seg+0x4>
    2738:	c0 93 21 01 	sts	0x0121, r28	; 0x800121 <disp_seg+0x5>
    273c:	c0 93 22 01 	sts	0x0122, r28	; 0x800122 <disp_seg+0x6>
    2740:	c0 93 23 01 	sts	0x0123, r28	; 0x800123 <disp_seg+0x7>
    2744:	b0 92 1e 01 	sts	0x011E, r11	; 0x80011e <disp_seg+0x2>
    2748:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    274c:	82 30       	cpi	r24, 0x02	; 2
    274e:	49 f1       	breq	.+82     	; 0x27a2 <main+0x13a2>
    2750:	83 30       	cpi	r24, 0x03	; 3
    2752:	59 f1       	breq	.+86     	; 0x27aa <main+0x13aa>
    2754:	81 30       	cpi	r24, 0x01	; 1
    2756:	69 f5       	brne	.+90     	; 0x27b2 <main+0x13b2>
    2758:	8f e0       	ldi	r24, 0x0F	; 15
    275a:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    275e:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2762:	81 fd       	sbrc	r24, 1
    2764:	90 92 1f 01 	sts	0x011F, r9	; 0x80011f <disp_seg+0x3>
    2768:	80 91 3b 01 	lds	r24, 0x013B	; 0x80013b <sensor_status>
    276c:	82 fd       	sbrc	r24, 2
    276e:	b0 92 1c 01 	sts	0x011C, r11	; 0x80011c <disp_seg>
    2772:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2776:	80 fd       	sbrc	r24, 0
    2778:	70 92 1e 01 	sts	0x011E, r7	; 0x80011e <disp_seg+0x2>
    277c:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <frz_temp_set>
    2780:	81 30       	cpi	r24, 0x01	; 1
    2782:	d9 f0       	breq	.+54     	; 0x27ba <main+0x13ba>
    2784:	82 30       	cpi	r24, 0x02	; 2
    2786:	49 f1       	breq	.+82     	; 0x27da <main+0x13da>
    2788:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    278c:	81 11       	cpse	r24, r1
    278e:	f6 c0       	rjmp	.+492    	; 0x297c <main+0x157c>
    2790:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2794:	8f 7e       	andi	r24, 0xEF	; 239
    2796:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    279a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    279e:	80 61       	ori	r24, 0x10	; 16
    27a0:	14 c0       	rjmp	.+40     	; 0x27ca <main+0x13ca>
    27a2:	8f e0       	ldi	r24, 0x0F	; 15
    27a4:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    27a8:	da cf       	rjmp	.-76     	; 0x275e <main+0x135e>
    27aa:	8f e0       	ldi	r24, 0x0F	; 15
    27ac:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    27b0:	d6 cf       	rjmp	.-84     	; 0x275e <main+0x135e>
    27b2:	8f e0       	ldi	r24, 0x0F	; 15
    27b4:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    27b8:	d2 cf       	rjmp	.-92     	; 0x275e <main+0x135e>
    27ba:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    27be:	80 61       	ori	r24, 0x10	; 16
    27c0:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    27c4:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    27c8:	8f 7e       	andi	r24, 0xEF	; 239
    27ca:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    27ce:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    27d2:	80 61       	ori	r24, 0x10	; 16
    27d4:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    27d8:	12 c0       	rjmp	.+36     	; 0x27fe <main+0x13fe>
    27da:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    27de:	80 61       	ori	r24, 0x10	; 16
    27e0:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    27e4:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    27e8:	80 61       	ori	r24, 0x10	; 16
    27ea:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    27ee:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    27f2:	80 61       	ori	r24, 0x10	; 16
    27f4:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    27f8:	8f e0       	ldi	r24, 0x0F	; 15
    27fa:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    27fe:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    2802:	81 30       	cpi	r24, 0x01	; 1
    2804:	09 f0       	breq	.+2      	; 0x2808 <main+0x1408>
    2806:	cc c0       	rjmp	.+408    	; 0x29a0 <main+0x15a0>
    2808:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    280c:	83 ff       	sbrs	r24, 3
    280e:	05 c0       	rjmp	.+10     	; 0x281a <main+0x141a>
    2810:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2814:	80 6e       	ori	r24, 0xE0	; 224
    2816:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    281a:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    281e:	82 ff       	sbrs	r24, 2
    2820:	05 c0       	rjmp	.+10     	; 0x282c <main+0x142c>
    2822:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2826:	80 6e       	ori	r24, 0xE0	; 224
    2828:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    282c:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2830:	80 ff       	sbrs	r24, 0
    2832:	05 c0       	rjmp	.+10     	; 0x283e <main+0x143e>
    2834:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2838:	80 6e       	ori	r24, 0xE0	; 224
    283a:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    283e:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2842:	84 ff       	sbrs	r24, 4
    2844:	05 c0       	rjmp	.+10     	; 0x2850 <main+0x1450>
    2846:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    284a:	80 6e       	ori	r24, 0xE0	; 224
    284c:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2850:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2854:	87 ff       	sbrs	r24, 7
    2856:	05 c0       	rjmp	.+10     	; 0x2862 <main+0x1462>
    2858:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    285c:	80 6e       	ori	r24, 0xE0	; 224
    285e:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2862:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    2866:	86 fd       	sbrc	r24, 6
    2868:	04 c0       	rjmp	.+8      	; 0x2872 <main+0x1472>
    286a:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    286e:	86 ff       	sbrs	r24, 6
    2870:	bd c0       	rjmp	.+378    	; 0x29ec <main+0x15ec>
    2872:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2876:	8d 7f       	andi	r24, 0xFD	; 253
    2878:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    287c:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <ff_temp_val>
    2880:	88 23       	and	r24, r24
    2882:	21 f0       	breq	.+8      	; 0x288c <main+0x148c>
    2884:	80 91 3e 01 	lds	r24, 0x013E	; 0x80013e <state_flags>
    2888:	82 ff       	sbrs	r24, 2
    288a:	05 c0       	rjmp	.+10     	; 0x2896 <main+0x1496>
    288c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2890:	81 72       	andi	r24, 0x21	; 33
    2892:	09 f4       	brne	.+2      	; 0x2896 <main+0x1496>
    2894:	af c0       	rjmp	.+350    	; 0x29f4 <main+0x15f4>
    2896:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    289a:	82 60       	ori	r24, 0x02	; 2
    289c:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    28a0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    28a4:	85 ff       	sbrs	r24, 5
    28a6:	aa c0       	rjmp	.+340    	; 0x29fc <main+0x15fc>
    28a8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    28ac:	8b 7f       	andi	r24, 0xFB	; 251
    28ae:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    28b2:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    28b6:	88 60       	ori	r24, 0x08	; 8
    28b8:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    28bc:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    28c0:	88 60       	ori	r24, 0x08	; 8
    28c2:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    28c6:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    28ca:	88 60       	ori	r24, 0x08	; 8
    28cc:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    28d0:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    28d4:	88 60       	ori	r24, 0x08	; 8
    28d6:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    28da:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    28de:	80 ff       	sbrs	r24, 0
    28e0:	91 c0       	rjmp	.+290    	; 0x2a04 <main+0x1604>
    28e2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    28e6:	8b 7f       	andi	r24, 0xFB	; 251
    28e8:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    28ec:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    28f0:	88 60       	ori	r24, 0x08	; 8
    28f2:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    28f6:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    28fa:	88 60       	ori	r24, 0x08	; 8
    28fc:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2900:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2904:	88 60       	ori	r24, 0x08	; 8
    2906:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    290a:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    290e:	88 60       	ori	r24, 0x08	; 8
    2910:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2914:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2918:	81 72       	andi	r24, 0x21	; 33
    291a:	81 32       	cpi	r24, 0x21	; 33
    291c:	09 f0       	breq	.+2      	; 0x2920 <main+0x1520>
    291e:	76 c0       	rjmp	.+236    	; 0x2a0c <main+0x160c>
    2920:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2924:	82 30       	cpi	r24, 0x02	; 2
    2926:	09 f0       	breq	.+2      	; 0x292a <main+0x152a>
    2928:	71 c0       	rjmp	.+226    	; 0x2a0c <main+0x160c>
    292a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    292e:	83 7f       	andi	r24, 0xF3	; 243
    2930:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2934:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2938:	88 60       	ori	r24, 0x08	; 8
    293a:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    293e:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2942:	88 60       	ori	r24, 0x08	; 8
    2944:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2948:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    294c:	83 7f       	andi	r24, 0xF3	; 243
    294e:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2952:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2956:	87 7f       	andi	r24, 0xF7	; 247
    2958:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    295c:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2960:	87 7f       	andi	r24, 0xF7	; 247
    2962:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2966:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    296a:	88 60       	ori	r24, 0x08	; 8
    296c:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2970:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2974:	88 60       	ori	r24, 0x08	; 8
    2976:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    297a:	1b c8       	rjmp	.-4042   	; 0x19b2 <main+0x5b2>
    297c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2980:	80 61       	ori	r24, 0x10	; 16
    2982:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2986:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    298a:	80 61       	ori	r24, 0x10	; 16
    298c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2990:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2994:	8f 7e       	andi	r24, 0xEF	; 239
    2996:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    299a:	90 92 1d 01 	sts	0x011D, r9	; 0x80011d <disp_seg+0x1>
    299e:	2f cf       	rjmp	.-418    	; 0x27fe <main+0x13fe>
    29a0:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <buzzer_timer>
    29a4:	81 11       	cpse	r24, r1
    29a6:	6a cf       	rjmp	.-300    	; 0x287c <main+0x147c>
    29a8:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    29ac:	8f 71       	andi	r24, 0x1F	; 31
    29ae:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    29b2:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    29b6:	8f 71       	andi	r24, 0x1F	; 31
    29b8:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    29bc:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    29c0:	8f 71       	andi	r24, 0x1F	; 31
    29c2:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    29c6:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    29ca:	8f 71       	andi	r24, 0x1F	; 31
    29cc:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    29d0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    29d4:	8f 71       	andi	r24, 0x1F	; 31
    29d6:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    29da:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    29de:	8f 71       	andi	r24, 0x1F	; 31
    29e0:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    29e4:	80 91 3f 01 	lds	r24, 0x013F	; 0x80013f <alarm_flags>
    29e8:	81 11       	cpse	r24, r1
    29ea:	43 cf       	rjmp	.-378    	; 0x2872 <main+0x1472>
    29ec:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    29f0:	82 60       	ori	r24, 0x02	; 2
    29f2:	42 cf       	rjmp	.-380    	; 0x2878 <main+0x1478>
    29f4:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    29f8:	8d 7f       	andi	r24, 0xFD	; 253
    29fa:	50 cf       	rjmp	.-352    	; 0x289c <main+0x149c>
    29fc:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2a00:	8c 60       	ori	r24, 0x0C	; 12
    2a02:	5a cf       	rjmp	.-332    	; 0x28b8 <main+0x14b8>
    2a04:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2a08:	84 60       	ori	r24, 0x04	; 4
    2a0a:	6e cf       	rjmp	.-292    	; 0x28e8 <main+0x14e8>
    2a0c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2a10:	85 ff       	sbrs	r24, 5
    2a12:	26 c0       	rjmp	.+76     	; 0x2a60 <main+0x1660>
    2a14:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2a18:	82 30       	cpi	r24, 0x02	; 2
    2a1a:	11 f5       	brne	.+68     	; 0x2a60 <main+0x1660>
    2a1c:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2a20:	83 7f       	andi	r24, 0xF3	; 243
    2a22:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2a26:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2a2a:	88 60       	ori	r24, 0x08	; 8
    2a2c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2a30:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2a34:	88 60       	ori	r24, 0x08	; 8
    2a36:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2a3a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2a3e:	87 7f       	andi	r24, 0xF7	; 247
    2a40:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2a44:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2a48:	84 60       	ori	r24, 0x04	; 4
    2a4a:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2a4e:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2a52:	88 60       	ori	r24, 0x08	; 8
    2a54:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2a58:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2a5c:	88 60       	ori	r24, 0x08	; 8
    2a5e:	81 cf       	rjmp	.-254    	; 0x2962 <main+0x1562>
    2a60:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2a64:	80 ff       	sbrs	r24, 0
    2a66:	1c c0       	rjmp	.+56     	; 0x2aa0 <main+0x16a0>
    2a68:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2a6c:	82 30       	cpi	r24, 0x02	; 2
    2a6e:	c1 f4       	brne	.+48     	; 0x2aa0 <main+0x16a0>
    2a70:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2a74:	8c 60       	ori	r24, 0x0C	; 12
    2a76:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2a7a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2a7e:	88 60       	ori	r24, 0x08	; 8
    2a80:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2a84:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2a88:	88 60       	ori	r24, 0x08	; 8
    2a8a:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2a8e:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2a92:	8b 7f       	andi	r24, 0xFB	; 251
    2a94:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2a98:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2a9c:	88 60       	ori	r24, 0x08	; 8
    2a9e:	57 cf       	rjmp	.-338    	; 0x294e <main+0x154e>
    2aa0:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2aa4:	81 72       	andi	r24, 0x21	; 33
    2aa6:	81 32       	cpi	r24, 0x21	; 33
    2aa8:	59 f5       	brne	.+86     	; 0x2b00 <main+0x1700>
    2aaa:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2aae:	81 30       	cpi	r24, 0x01	; 1
    2ab0:	39 f5       	brne	.+78     	; 0x2b00 <main+0x1700>
    2ab2:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2ab6:	83 7f       	andi	r24, 0xF3	; 243
    2ab8:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2abc:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2ac0:	87 7f       	andi	r24, 0xF7	; 247
    2ac2:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2ac6:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2aca:	87 7f       	andi	r24, 0xF7	; 247
    2acc:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2ad0:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2ad4:	83 7f       	andi	r24, 0xF3	; 243
    2ad6:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2ada:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <disp_seg+0x4>
    2ade:	87 7f       	andi	r24, 0xF7	; 247
    2ae0:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2ae4:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <disp_seg+0x5>
    2ae8:	87 7f       	andi	r24, 0xF7	; 247
    2aea:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2aee:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2af2:	87 7f       	andi	r24, 0xF7	; 247
    2af4:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2af8:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <disp_seg+0x7>
    2afc:	87 7f       	andi	r24, 0xF7	; 247
    2afe:	3b cf       	rjmp	.-394    	; 0x2976 <main+0x1576>
    2b00:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2b04:	85 ff       	sbrs	r24, 5
    2b06:	12 c0       	rjmp	.+36     	; 0x2b2c <main+0x172c>
    2b08:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2b0c:	81 30       	cpi	r24, 0x01	; 1
    2b0e:	71 f4       	brne	.+28     	; 0x2b2c <main+0x172c>
    2b10:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2b14:	83 7f       	andi	r24, 0xF3	; 243
    2b16:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2b1a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2b1e:	87 7f       	andi	r24, 0xF7	; 247
    2b20:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2b24:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2b28:	87 7f       	andi	r24, 0xF7	; 247
    2b2a:	85 cf       	rjmp	.-246    	; 0x2a36 <main+0x1636>
    2b2c:	80 91 f2 00 	lds	r24, 0x00F2	; 0x8000f2 <mode_state>
    2b30:	80 fd       	sbrc	r24, 0
    2b32:	02 c0       	rjmp	.+4      	; 0x2b38 <main+0x1738>
    2b34:	0c 94 d9 0c 	jmp	0x19b2	; 0x19b2 <main+0x5b2>
    2b38:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <defrost_tmr4>
    2b3c:	81 30       	cpi	r24, 0x01	; 1
    2b3e:	11 f0       	breq	.+4      	; 0x2b44 <main+0x1744>
    2b40:	0c 94 d9 0c 	jmp	0x19b2	; 0x19b2 <main+0x5b2>
    2b44:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <disp_seg>
    2b48:	8c 60       	ori	r24, 0x0C	; 12
    2b4a:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2b4e:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2b52:	88 60       	ori	r24, 0x08	; 8
    2b54:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2b58:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <disp_seg+0x3>
    2b5c:	88 60       	ori	r24, 0x08	; 8
    2b5e:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2b62:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2b66:	8b 7f       	andi	r24, 0xFB	; 251
    2b68:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2b6c:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <disp_seg+0x1>
    2b70:	88 60       	ori	r24, 0x08	; 8
    2b72:	b1 cf       	rjmp	.-158    	; 0x2ad6 <main+0x16d6>
    2b74:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2b78:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2b7c:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2b80:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    2b84:	8b 3f       	cpi	r24, 0xFB	; 251
    2b86:	91 05       	cpc	r25, r1
    2b88:	a1 05       	cpc	r26, r1
    2b8a:	b1 05       	cpc	r27, r1
    2b8c:	98 f1       	brcs	.+102    	; 0x2bf4 <main+0x17f4>
    2b8e:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    2b92:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2b96:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2b9a:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2b9e:	89 2b       	or	r24, r25
    2ba0:	8a 2b       	or	r24, r26
    2ba2:	8b 2b       	or	r24, r27
    2ba4:	39 f5       	brne	.+78     	; 0x2bf4 <main+0x17f4>
    2ba6:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2baa:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2bae:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2bb2:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2bb6:	89 2b       	or	r24, r25
    2bb8:	8a 2b       	or	r24, r26
    2bba:	8b 2b       	or	r24, r27
    2bbc:	d9 f4       	brne	.+54     	; 0x2bf4 <main+0x17f4>
    2bbe:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    2bc2:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    2bc6:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    2bca:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    2bce:	89 2b       	or	r24, r25
    2bd0:	8a 2b       	or	r24, r26
    2bd2:	8b 2b       	or	r24, r27
    2bd4:	79 f4       	brne	.+30     	; 0x2bf4 <main+0x17f4>
    2bd6:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2bda:	85 ff       	sbrs	r24, 5
    2bdc:	02 c0       	rjmp	.+4      	; 0x2be2 <main+0x17e2>
    2bde:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2be2:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2be6:	80 ff       	sbrs	r24, 0
    2be8:	02 c0       	rjmp	.+4      	; 0x2bee <main+0x17ee>
    2bea:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2bee:	83 e0       	ldi	r24, 0x03	; 3
    2bf0:	0c 94 62 0d 	jmp	0x1ac4	; 0x1ac4 <main+0x6c4>
    2bf4:	80 91 54 01 	lds	r24, 0x0154	; 0x800154 <btn_hold_cnt+0x8>
    2bf8:	90 91 55 01 	lds	r25, 0x0155	; 0x800155 <btn_hold_cnt+0x9>
    2bfc:	a0 91 56 01 	lds	r26, 0x0156	; 0x800156 <btn_hold_cnt+0xa>
    2c00:	b0 91 57 01 	lds	r27, 0x0157	; 0x800157 <btn_hold_cnt+0xb>
    2c04:	8b 3f       	cpi	r24, 0xFB	; 251
    2c06:	91 05       	cpc	r25, r1
    2c08:	a1 05       	cpc	r26, r1
    2c0a:	b1 05       	cpc	r27, r1
    2c0c:	10 f4       	brcc	.+4      	; 0x2c12 <main+0x1812>
    2c0e:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c12:	80 91 58 01 	lds	r24, 0x0158	; 0x800158 <btn_hold_cnt+0xc>
    2c16:	90 91 59 01 	lds	r25, 0x0159	; 0x800159 <btn_hold_cnt+0xd>
    2c1a:	a0 91 5a 01 	lds	r26, 0x015A	; 0x80015a <btn_hold_cnt+0xe>
    2c1e:	b0 91 5b 01 	lds	r27, 0x015B	; 0x80015b <btn_hold_cnt+0xf>
    2c22:	8b 3f       	cpi	r24, 0xFB	; 251
    2c24:	91 05       	cpc	r25, r1
    2c26:	a1 05       	cpc	r26, r1
    2c28:	b1 05       	cpc	r27, r1
    2c2a:	10 f4       	brcc	.+4      	; 0x2c30 <main+0x1830>
    2c2c:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c30:	80 91 4c 01 	lds	r24, 0x014C	; 0x80014c <btn_hold_cnt>
    2c34:	90 91 4d 01 	lds	r25, 0x014D	; 0x80014d <btn_hold_cnt+0x1>
    2c38:	a0 91 4e 01 	lds	r26, 0x014E	; 0x80014e <btn_hold_cnt+0x2>
    2c3c:	b0 91 4f 01 	lds	r27, 0x014F	; 0x80014f <btn_hold_cnt+0x3>
    2c40:	89 2b       	or	r24, r25
    2c42:	8a 2b       	or	r24, r26
    2c44:	8b 2b       	or	r24, r27
    2c46:	11 f0       	breq	.+4      	; 0x2c4c <main+0x184c>
    2c48:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c4c:	80 91 50 01 	lds	r24, 0x0150	; 0x800150 <btn_hold_cnt+0x4>
    2c50:	90 91 51 01 	lds	r25, 0x0151	; 0x800151 <btn_hold_cnt+0x5>
    2c54:	a0 91 52 01 	lds	r26, 0x0152	; 0x800152 <btn_hold_cnt+0x6>
    2c58:	b0 91 53 01 	lds	r27, 0x0153	; 0x800153 <btn_hold_cnt+0x7>
    2c5c:	89 2b       	or	r24, r25
    2c5e:	8a 2b       	or	r24, r26
    2c60:	8b 2b       	or	r24, r27
    2c62:	11 f0       	breq	.+4      	; 0x2c68 <main+0x1868>
    2c64:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c68:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2c6c:	80 ff       	sbrs	r24, 0
    2c6e:	02 c0       	rjmp	.+4      	; 0x2c74 <main+0x1874>
    2c70:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c74:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <periodic_flags>
    2c78:	82 ff       	sbrs	r24, 2
    2c7a:	02 c0       	rjmp	.+4      	; 0x2c80 <main+0x1880>
    2c7c:	0c 94 64 0d 	jmp	0x1ac8	; 0x1ac8 <main+0x6c8>
    2c80:	81 e0       	ldi	r24, 0x01	; 1
    2c82:	0c 94 62 0d 	jmp	0x1ac4	; 0x1ac4 <main+0x6c4>
    2c86:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2c8a:	2f 3f       	cpi	r18, 0xFF	; 255
    2c8c:	81 f0       	breq	.+32     	; 0x2cae <main+0x18ae>
    2c8e:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2c92:	fc 01       	movw	r30, r24
    2c94:	ef 5f       	subi	r30, 0xFF	; 255
    2c96:	fe 4f       	sbci	r31, 0xFE	; 254
    2c98:	40 81       	ld	r20, Z
    2c9a:	30 e0       	ldi	r19, 0x00	; 0
    2c9c:	2f 5f       	subi	r18, 0xFF	; 255
    2c9e:	3f 4f       	sbci	r19, 0xFF	; 255
    2ca0:	42 17       	cp	r20, r18
    2ca2:	13 06       	cpc	r1, r19
    2ca4:	21 f0       	breq	.+8      	; 0x2cae <main+0x18ae>
    2ca6:	18 f0       	brcs	.+6      	; 0x2cae <main+0x18ae>
    2ca8:	20 81       	ld	r18, Z
    2caa:	21 50       	subi	r18, 0x01	; 1
    2cac:	20 83       	st	Z, r18
    2cae:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2cb2:	22 23       	and	r18, r18
    2cb4:	11 f4       	brne	.+4      	; 0x2cba <main+0x18ba>
    2cb6:	0c 94 0a 0e 	jmp	0x1c14	; 0x1c14 <main+0x814>
    2cba:	fc 01       	movw	r30, r24
    2cbc:	ef 5f       	subi	r30, 0xFF	; 255
    2cbe:	fe 4f       	sbci	r31, 0xFE	; 254
    2cc0:	40 81       	ld	r20, Z
    2cc2:	20 91 0e 01 	lds	r18, 0x010E	; 0x80010e <adc_temp_val>
    2cc6:	21 50       	subi	r18, 0x01	; 1
    2cc8:	33 0b       	sbc	r19, r19
    2cca:	42 17       	cp	r20, r18
    2ccc:	13 06       	cpc	r1, r19
    2cce:	10 f0       	brcs	.+4      	; 0x2cd4 <main+0x18d4>
    2cd0:	0c 94 0a 0e 	jmp	0x1c14	; 0x1c14 <main+0x814>
    2cd4:	20 81       	ld	r18, Z
    2cd6:	2f 5f       	subi	r18, 0xFF	; 255
    2cd8:	0c 94 09 0e 	jmp	0x1c12	; 0x1c12 <main+0x812>
    2cdc:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <proto_state>
    2ce0:	83 30       	cpi	r24, 0x03	; 3
    2ce2:	09 f4       	brne	.+2      	; 0x2ce6 <main+0x18e6>
    2ce4:	44 c0       	rjmp	.+136    	; 0x2d6e <main+0x196e>
    2ce6:	40 f4       	brcc	.+16     	; 0x2cf8 <main+0x18f8>
    2ce8:	81 30       	cpi	r24, 0x01	; 1
    2cea:	29 f1       	breq	.+74     	; 0x2d36 <main+0x1936>
    2cec:	82 30       	cpi	r24, 0x02	; 2
    2cee:	e9 f1       	breq	.+122    	; 0x2d6a <main+0x196a>
    2cf0:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2cf4:	8e 7f       	andi	r24, 0xFE	; 254
    2cf6:	34 c0       	rjmp	.+104    	; 0x2d60 <main+0x1960>
    2cf8:	84 30       	cpi	r24, 0x04	; 4
    2cfa:	09 f4       	brne	.+2      	; 0x2cfe <main+0x18fe>
    2cfc:	48 c0       	rjmp	.+144    	; 0x2d8e <main+0x198e>
    2cfe:	85 30       	cpi	r24, 0x05	; 5
    2d00:	b9 f7       	brne	.-18     	; 0x2cf0 <main+0x18f0>
    2d02:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2d06:	8a 32       	cpi	r24, 0x2A	; 42
    2d08:	68 f4       	brcc	.+26     	; 0x2d24 <main+0x1924>
    2d0a:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2d0e:	88 30       	cpi	r24, 0x08	; 8
    2d10:	08 f0       	brcs	.+2      	; 0x2d14 <main+0x1914>
    2d12:	49 c0       	rjmp	.+146    	; 0x2da6 <main+0x19a6>
    2d14:	e0 91 a3 00 	lds	r30, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2d18:	f0 e0       	ldi	r31, 0x00	; 0
    2d1a:	ea 57       	subi	r30, 0x7A	; 122
    2d1c:	ff 4f       	sbci	r31, 0xFF	; 255
    2d1e:	80 81       	ld	r24, Z
    2d20:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2d24:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2d28:	80 fd       	sbrc	r24, 0
    2d2a:	3f c0       	rjmp	.+126    	; 0x2daa <main+0x19aa>
    2d2c:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2d30:	8b 78       	andi	r24, 0x8B	; 139
    2d32:	0c 94 72 0e 	jmp	0x1ce4	; 0x1ce4 <main+0x8e4>
    2d36:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <proto_cnt_b>
    2d3a:	86 30       	cpi	r24, 0x06	; 6
    2d3c:	10 f0       	brcs	.+4      	; 0x2d42 <main+0x1942>
    2d3e:	0c 94 6f 0e 	jmp	0x1cde	; 0x1cde <main+0x8de>
    2d42:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <countdown_val>
    2d46:	80 31       	cpi	r24, 0x10	; 16
    2d48:	70 f4       	brcc	.+28     	; 0x2d66 <main+0x1966>
    2d4a:	e0 91 ad 00 	lds	r30, 0x00AD	; 0x8000ad <countdown_val>
    2d4e:	f0 e0       	ldi	r31, 0x00	; 0
    2d50:	e2 57       	subi	r30, 0x72	; 114
    2d52:	ff 4f       	sbci	r31, 0xFF	; 255
    2d54:	80 81       	ld	r24, Z
    2d56:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2d5a:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2d5e:	80 64       	ori	r24, 0x40	; 64
    2d60:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2d64:	df cf       	rjmp	.-66     	; 0x2d24 <main+0x1924>
    2d66:	80 e0       	ldi	r24, 0x00	; 0
    2d68:	f6 cf       	rjmp	.-20     	; 0x2d56 <main+0x1956>
    2d6a:	8a ea       	ldi	r24, 0xAA	; 170
    2d6c:	f4 cf       	rjmp	.-24     	; 0x2d56 <main+0x1956>
    2d6e:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_buf>
    2d72:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <proto_rx_byte>
    2d76:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2d7a:	80 95       	com	r24
    2d7c:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2d80:	81 e0       	ldi	r24, 0x01	; 1
    2d82:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <spi_byte_cnt>
    2d86:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2d8a:	80 65       	ori	r24, 0x50	; 80
    2d8c:	e9 cf       	rjmp	.-46     	; 0x2d60 <main+0x1960>
    2d8e:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <tick_100>
    2d92:	8f 77       	andi	r24, 0x7F	; 127
    2d94:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <proto_tick_snap>
    2d98:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2d9c:	88 23       	and	r24, r24
    2d9e:	b9 f3       	breq	.-18     	; 0x2d8e <main+0x198e>
    2da0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <proto_tick_snap>
    2da4:	d8 cf       	rjmp	.-80     	; 0x2d56 <main+0x1956>
    2da6:	80 e0       	ldi	r24, 0x00	; 0
    2da8:	bb cf       	rjmp	.-138    	; 0x2d20 <main+0x1920>
    2daa:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2dae:	80 73       	andi	r24, 0x30	; 48
    2db0:	51 f4       	brne	.+20     	; 0x2dc6 <main+0x19c6>
    2db2:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <timer_flags>
    2db6:	84 60       	ori	r24, 0x04	; 4
    2db8:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <timer_flags>
    2dbc:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <proto_rx_byte>
    2dc0:	80 95       	com	r24
    2dc2:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <proto_last_byte>
    2dc6:	55 9a       	sbi	0x0a, 5	; 10
    2dc8:	0c 94 74 0e 	jmp	0x1ce8	; 0x1ce8 <main+0x8e8>
    2dcc:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2dd0:	81 60       	ori	r24, 0x01	; 1
    2dd2:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2dd6:	b0 92 2c 01 	sts	0x012C, r11	; 0x80012c <test_timer>
    2dda:	10 92 29 01 	sts	0x0129, r1	; 0x800129 <output_state>
    2dde:	81 e0       	ldi	r24, 0x01	; 1
    2de0:	80 93 2b 01 	sts	0x012B, r24	; 0x80012b <test_step>
    2de4:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2de8:	80 fd       	sbrc	r24, 0
    2dea:	02 c0       	rjmp	.+4      	; 0x2df0 <main+0x19f0>
    2dec:	0c 94 e4 0a 	jmp	0x15c8	; 0x15c8 <main+0x1c8>
    2df0:	80 91 3c 01 	lds	r24, 0x013C	; 0x80013c <service_flags>
    2df4:	8f 7b       	andi	r24, 0xBF	; 191
    2df6:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <service_flags>
    2dfa:	80 91 2b 01 	lds	r24, 0x012B	; 0x80012b <test_step>
    2dfe:	82 30       	cpi	r24, 0x02	; 2
    2e00:	09 f4       	brne	.+2      	; 0x2e04 <main+0x1a04>
    2e02:	3f c0       	rjmp	.+126    	; 0x2e82 <main+0x1a82>
    2e04:	30 f5       	brcc	.+76     	; 0x2e52 <main+0x1a52>
    2e06:	81 30       	cpi	r24, 0x01	; 1
    2e08:	11 f0       	breq	.+4      	; 0x2e0e <main+0x1a0e>
    2e0a:	0c 94 da 0a 	jmp	0x15b4	; 0x15b4 <main+0x1b4>
    2e0e:	30 e0       	ldi	r19, 0x00	; 0
    2e10:	20 e0       	ldi	r18, 0x00	; 0
    2e12:	80 91 f1 00 	lds	r24, 0x00F1	; 0x8000f1 <status_flags_2>
    2e16:	86 95       	lsr	r24
    2e18:	81 70       	andi	r24, 0x01	; 1
    2e1a:	81 95       	neg	r24
    2e1c:	f9 01       	movw	r30, r18
    2e1e:	e4 5e       	subi	r30, 0xE4	; 228
    2e20:	fe 4f       	sbci	r31, 0xFE	; 254
    2e22:	80 83       	st	Z, r24
    2e24:	2f 5f       	subi	r18, 0xFF	; 255
    2e26:	3f 4f       	sbci	r19, 0xFF	; 255
    2e28:	28 30       	cpi	r18, 0x08	; 8
    2e2a:	31 05       	cpc	r19, r1
    2e2c:	91 f7       	brne	.-28     	; 0x2e12 <main+0x1a12>
    2e2e:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2e32:	84 ff       	sbrs	r24, 4
    2e34:	02 c0       	rjmp	.+4      	; 0x2e3a <main+0x1a3a>
    2e36:	0c 94 d8 0a 	jmp	0x15b0	; 0x15b0 <main+0x1b0>
    2e3a:	40 e0       	ldi	r20, 0x00	; 0
    2e3c:	60 e0       	ldi	r22, 0x00	; 0
    2e3e:	8f ef       	ldi	r24, 0xFF	; 255
    2e40:	0e 94 de 00 	call	0x1bc	; 0x1bc <buzzer_beep>
    2e44:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <test_init_flags>
    2e48:	80 61       	ori	r24, 0x10	; 16
    2e4a:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <test_init_flags>
    2e4e:	0c 94 d8 0a 	jmp	0x15b0	; 0x15b0 <main+0x1b0>
    2e52:	83 30       	cpi	r24, 0x03	; 3
    2e54:	89 f1       	breq	.+98     	; 0x2eb8 <main+0x1ab8>
    2e56:	84 30       	cpi	r24, 0x04	; 4
    2e58:	11 f0       	breq	.+4      	; 0x2e5e <main+0x1a5e>
    2e5a:	0c 94 da 0a 	jmp	0x15b4	; 0x15b4 <main+0x1b4>
    2e5e:	8f ef       	ldi	r24, 0xFF	; 255
    2e60:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2e64:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2e68:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e6c:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2e70:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2e74:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2e78:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2e7c:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2e80:	17 c0       	rjmp	.+46     	; 0x2eb0 <main+0x1ab0>
    2e82:	8f ef       	ldi	r24, 0xFF	; 255
    2e84:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <disp_seg>
    2e88:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2e8c:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    2e90:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2e94:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <disp_seg+0x4>
    2e98:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <disp_seg+0x5>
    2e9c:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2ea0:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <disp_seg+0x7>
    2ea4:	87 ef       	ldi	r24, 0xF7	; 247
    2ea6:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <disp_seg+0x3>
    2eaa:	8b ef       	ldi	r24, 0xFB	; 251
    2eac:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <disp_seg+0x1>
    2eb0:	0e 94 3c 07 	call	0xe78	; 0xe78 <check_door_switches>
    2eb4:	0c 94 d8 0a 	jmp	0x15b0	; 0x15b0 <main+0x1b0>
    2eb8:	0e 94 3c 07 	call	0xe78	; 0xe78 <check_door_switches>
    2ebc:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <test_submode>
    2ec0:	85 30       	cpi	r24, 0x05	; 5
    2ec2:	09 f4       	brne	.+2      	; 0x2ec6 <main+0x1ac6>
    2ec4:	4b c0       	rjmp	.+150    	; 0x2f5c <main+0x1b5c>
    2ec6:	08 f0       	brcs	.+2      	; 0x2eca <main+0x1aca>
    2ec8:	41 c0       	rjmp	.+130    	; 0x2f4c <main+0x1b4c>
    2eca:	83 30       	cpi	r24, 0x03	; 3
    2ecc:	09 f4       	brne	.+2      	; 0x2ed0 <main+0x1ad0>
    2ece:	4b c0       	rjmp	.+150    	; 0x2f66 <main+0x1b66>
    2ed0:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <adc_temp_val>
    2ed4:	8e 31       	cpi	r24, 0x1E	; 30
    2ed6:	08 f0       	brcs	.+2      	; 0x2eda <main+0x1ada>
    2ed8:	58 c0       	rjmp	.+176    	; 0x2f8a <main+0x1b8a>
    2eda:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <disp_seg+0x2>
    2ede:	98 60       	ori	r25, 0x08	; 8
    2ee0:	90 93 1e 01 	sts	0x011E, r25	; 0x80011e <disp_seg+0x2>
    2ee4:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2ee8:	9c 60       	ori	r25, 0x0C	; 12
    2eea:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2eee:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2ef2:	98 60       	ori	r25, 0x08	; 8
    2ef4:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2ef8:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2efc:	98 60       	ori	r25, 0x08	; 8
    2efe:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2f02:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2f06:	80 ff       	sbrs	r24, 0
    2f08:	34 c0       	rjmp	.+104    	; 0x2f72 <main+0x1b72>
    2f0a:	98 60       	ori	r25, 0x08	; 8
    2f0c:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2f10:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2f14:	81 ff       	sbrs	r24, 1
    2f16:	2f c0       	rjmp	.+94     	; 0x2f76 <main+0x1b76>
    2f18:	98 60       	ori	r25, 0x08	; 8
    2f1a:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2f1e:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2f22:	82 ff       	sbrs	r24, 2
    2f24:	2a c0       	rjmp	.+84     	; 0x2f7a <main+0x1b7a>
    2f26:	94 60       	ori	r25, 0x04	; 4
    2f28:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2f2c:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2f30:	83 ff       	sbrs	r24, 3
    2f32:	25 c0       	rjmp	.+74     	; 0x2f7e <main+0x1b7e>
    2f34:	98 60       	ori	r25, 0x08	; 8
    2f36:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2f3a:	84 ff       	sbrs	r24, 4
    2f3c:	22 c0       	rjmp	.+68     	; 0x2f82 <main+0x1b82>
    2f3e:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2f42:	88 60       	ori	r24, 0x08	; 8
    2f44:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <disp_seg+0x6>
    2f48:	0c 94 d8 0a 	jmp	0x15b0	; 0x15b0 <main+0x1b0>
    2f4c:	87 30       	cpi	r24, 0x07	; 7
    2f4e:	71 f0       	breq	.+28     	; 0x2f6c <main+0x1b6c>
    2f50:	89 30       	cpi	r24, 0x09	; 9
    2f52:	09 f0       	breq	.+2      	; 0x2f56 <main+0x1b56>
    2f54:	bd cf       	rjmp	.-134    	; 0x2ed0 <main+0x1ad0>
    2f56:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <test_sensor+0x2>
    2f5a:	02 c0       	rjmp	.+4      	; 0x2f60 <main+0x1b60>
    2f5c:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <test_sensor+0x1>
    2f60:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <adc_temp_val>
    2f64:	b5 cf       	rjmp	.-150    	; 0x2ed0 <main+0x1ad0>
    2f66:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <test_sensor>
    2f6a:	fa cf       	rjmp	.-12     	; 0x2f60 <main+0x1b60>
    2f6c:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <test_sensor+0x3>
    2f70:	f7 cf       	rjmp	.-18     	; 0x2f60 <main+0x1b60>
    2f72:	97 7f       	andi	r25, 0xF7	; 247
    2f74:	cb cf       	rjmp	.-106    	; 0x2f0c <main+0x1b0c>
    2f76:	97 7f       	andi	r25, 0xF7	; 247
    2f78:	d0 cf       	rjmp	.-96     	; 0x2f1a <main+0x1b1a>
    2f7a:	9b 7f       	andi	r25, 0xFB	; 251
    2f7c:	d5 cf       	rjmp	.-86     	; 0x2f28 <main+0x1b28>
    2f7e:	97 7f       	andi	r25, 0xF7	; 247
    2f80:	da cf       	rjmp	.-76     	; 0x2f36 <main+0x1b36>
    2f82:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <disp_seg+0x6>
    2f86:	87 7f       	andi	r24, 0xF7	; 247
    2f88:	dd cf       	rjmp	.-70     	; 0x2f44 <main+0x1b44>
    2f8a:	8e 51       	subi	r24, 0x1E	; 30
    2f8c:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <disp_seg+0x6>
    2f90:	98 60       	ori	r25, 0x08	; 8
    2f92:	90 93 22 01 	sts	0x0122, r25	; 0x800122 <disp_seg+0x6>
    2f96:	90 91 20 01 	lds	r25, 0x0120	; 0x800120 <disp_seg+0x4>
    2f9a:	98 60       	ori	r25, 0x08	; 8
    2f9c:	90 93 20 01 	sts	0x0120, r25	; 0x800120 <disp_seg+0x4>
    2fa0:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2fa4:	94 60       	ori	r25, 0x04	; 4
    2fa6:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2faa:	90 91 21 01 	lds	r25, 0x0121	; 0x800121 <disp_seg+0x5>
    2fae:	98 60       	ori	r25, 0x08	; 8
    2fb0:	90 93 21 01 	sts	0x0121, r25	; 0x800121 <disp_seg+0x5>
    2fb4:	90 91 23 01 	lds	r25, 0x0123	; 0x800123 <disp_seg+0x7>
    2fb8:	98 60       	ori	r25, 0x08	; 8
    2fba:	90 93 23 01 	sts	0x0123, r25	; 0x800123 <disp_seg+0x7>
    2fbe:	90 91 1f 01 	lds	r25, 0x011F	; 0x80011f <disp_seg+0x3>
    2fc2:	80 ff       	sbrs	r24, 0
    2fc4:	21 c0       	rjmp	.+66     	; 0x3008 <main+0x1c08>
    2fc6:	97 7f       	andi	r25, 0xF7	; 247
    2fc8:	90 93 1f 01 	sts	0x011F, r25	; 0x80011f <disp_seg+0x3>
    2fcc:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <disp_seg+0x1>
    2fd0:	81 ff       	sbrs	r24, 1
    2fd2:	1c c0       	rjmp	.+56     	; 0x300c <main+0x1c0c>
    2fd4:	97 7f       	andi	r25, 0xF7	; 247
    2fd6:	90 93 1d 01 	sts	0x011D, r25	; 0x80011d <disp_seg+0x1>
    2fda:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2fde:	82 ff       	sbrs	r24, 2
    2fe0:	17 c0       	rjmp	.+46     	; 0x3010 <main+0x1c10>
    2fe2:	9b 7f       	andi	r25, 0xFB	; 251
    2fe4:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2fe8:	90 91 1c 01 	lds	r25, 0x011C	; 0x80011c <disp_seg>
    2fec:	83 ff       	sbrs	r24, 3
    2fee:	12 c0       	rjmp	.+36     	; 0x3014 <main+0x1c14>
    2ff0:	97 7f       	andi	r25, 0xF7	; 247
    2ff2:	90 93 1c 01 	sts	0x011C, r25	; 0x80011c <disp_seg>
    2ff6:	84 ff       	sbrs	r24, 4
    2ff8:	0f c0       	rjmp	.+30     	; 0x3018 <main+0x1c18>
    2ffa:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    2ffe:	87 7f       	andi	r24, 0xF7	; 247
    3000:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <disp_seg+0x2>
    3004:	0c 94 d8 0a 	jmp	0x15b0	; 0x15b0 <main+0x1b0>
    3008:	98 60       	ori	r25, 0x08	; 8
    300a:	de cf       	rjmp	.-68     	; 0x2fc8 <main+0x1bc8>
    300c:	98 60       	ori	r25, 0x08	; 8
    300e:	e3 cf       	rjmp	.-58     	; 0x2fd6 <main+0x1bd6>
    3010:	94 60       	ori	r25, 0x04	; 4
    3012:	e8 cf       	rjmp	.-48     	; 0x2fe4 <main+0x1be4>
    3014:	98 60       	ori	r25, 0x08	; 8
    3016:	ed cf       	rjmp	.-38     	; 0x2ff2 <main+0x1bf2>
    3018:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <disp_seg+0x2>
    301c:	88 60       	ori	r24, 0x08	; 8
    301e:	f0 cf       	rjmp	.-32     	; 0x3000 <main+0x1c00>

00003020 <__tablejump2__>:
    3020:	ee 0f       	add	r30, r30
    3022:	ff 1f       	adc	r31, r31
    3024:	05 90       	lpm	r0, Z+
    3026:	f4 91       	lpm	r31, Z
    3028:	e0 2d       	mov	r30, r0
    302a:	09 94       	ijmp

0000302c <_exit>:
    302c:	f8 94       	cli

0000302e <__stop_program>:
    302e:	ff cf       	rjmp	.-2      	; 0x302e <__stop_program>
