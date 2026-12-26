
d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	jmp	0x156	; 0x156 <__ctors_end>
       4:	jmp	0x190	; 0x190 <__bad_interrupt>
       8:	jmp	0x190	; 0x190 <__bad_interrupt>
       c:	jmp	0x190	; 0x190 <__bad_interrupt>
      10:	jmp	0x35c	; 0x35c <__vector_4>
      14:	jmp	0x190	; 0x190 <__bad_interrupt>
      18:	jmp	0x190	; 0x190 <__bad_interrupt>
      1c:	jmp	0x190	; 0x190 <__bad_interrupt>
      20:	jmp	0x190	; 0x190 <__bad_interrupt>
      24:	jmp	0x190	; 0x190 <__bad_interrupt>
      28:	jmp	0x190	; 0x190 <__bad_interrupt>
      2c:	jmp	0x6cc	; 0x6cc <__vector_11>
      30:	jmp	0x7aa	; 0x7aa <__vector_12>
      34:	jmp	0x190	; 0x190 <__bad_interrupt>
      38:	jmp	0x190	; 0x190 <__bad_interrupt>
      3c:	jmp	0x190	; 0x190 <__bad_interrupt>
      40:	jmp	0x190	; 0x190 <__bad_interrupt>
      44:	jmp	0x190	; 0x190 <__bad_interrupt>
      48:	jmp	0x190	; 0x190 <__bad_interrupt>
      4c:	jmp	0x190	; 0x190 <__bad_interrupt>
      50:	jmp	0x190	; 0x190 <__bad_interrupt>

00000054 <rom_init_image>:
	...
      78:	................
      88:	............IB>:
      98:	.HA=9...........
      a8:	..........abc`'*
      b8:	,.0358;=@CFILORU
      c8:	X\_beilorvy|....
      d8:	................
      e8:	................
      f8:	 @.*............
     108:	................
     118:	..... ..........
     128:	................
     138:	................
     148:	...........)..

00000156 <__ctors_end>:
     156:	eor	r1, r1
     158:	out	0x3f, r1	; 63
     15a:	ldi	r28, 0x5F	; 95
     15c:	ldi	r29, 0x04	; 4
     15e:	out	0x3e, r29	; 62
     160:	out	0x3d, r28	; 61

00000162 <__do_copy_data>:
     162:	ldi	r17, 0x00	; 0
     164:	ldi	r26, 0x60	; 96
     166:	ldi	r27, 0x00	; 0
     168:	ldi	r30, 0xF2	; 242
     16a:	ldi	r31, 0x26	; 38
     16c:	rjmp	.+4      	; 0x172 <__do_copy_data+0x10>
     16e:	lpm	r0, Z+
     170:	st	X+, r0
     172:	cpi	r26, 0x70	; 112
     174:	cpc	r27, r17
     176:	brne	.-10     	; 0x16e <__do_copy_data+0xc>

00000178 <__do_clear_bss>:
     178:	ldi	r18, 0x01	; 1
     17a:	ldi	r26, 0x70	; 112
     17c:	ldi	r27, 0x00	; 0
     17e:	rjmp	.+2      	; 0x182 <.do_clear_bss_start>

00000180 <.do_clear_bss_loop>:
     180:	st	X+, r1

00000182 <.do_clear_bss_start>:
     182:	cpi	r26, 0x4B	; 75
     184:	cpc	r27, r18
     186:	brne	.-8      	; 0x180 <.do_clear_bss_loop>
     188:	call	0x836	; 0x836 <main>
     18c:	jmp	0x26ee	; 0x26ee <_exit>

00000190 <__bad_interrupt>:
     190:	jmp	0	; 0x0 <__vectors>

00000194 <eeprom_read>:
     194:	sbic	0x1c, 1	; 28
     196:	rjmp	.-4      	; 0x194 <eeprom_read>
     198:	ldi	r25, 0x00	; 0
     19a:	out	0x1f, r25	; 31
     19c:	out	0x1e, r24	; 30
     19e:	sbi	0x1c, 0	; 28
     1a0:	in	r24, 0x1d	; 29
     1a2:	ret

000001a4 <eeprom_write>:
     1a4:	sbic	0x1c, 1	; 28
     1a6:	rjmp	.-4      	; 0x1a4 <eeprom_write>
     1a8:	ldi	r25, 0x00	; 0
     1aa:	out	0x1f, r25	; 31
     1ac:	out	0x1e, r24	; 30
     1ae:	out	0x1d, r22	; 29
     1b0:	in	r24, 0x3f	; 63
     1b2:	cli
     1b4:	sbi	0x1c, 2	; 28
     1b6:	sbi	0x1c, 1	; 28
     1b8:	out	0x3f, r24	; 63
     1ba:	ret

000001bc <buzzer_beep>:
     1bc:	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     1c0:	sts	0x0095, r22	; 0x800095 <beep_off_cnt>
     1c4:	sts	0x0094, r24	; 0x800094 <beep_on_saved>
     1c8:	sts	0x0093, r22	; 0x800093 <beep_off_saved>
     1cc:	sts	0x0092, r20	; 0x800092 <beep_repeats>
     1d0:	ldi	r24, 0x6A	; 106
     1d2:	out	0x33, r24	; 51
     1d4:	ldi	r24, 0xBF	; 191
     1d6:	out	0x3c, r24	; 60
     1d8:	ret

000001da <button_scan_poll>:
     1da:	push	r16
     1dc:	push	r17
     1de:	push	r28
     1e0:	push	r29
     1e2:	in	r16, 0x19	; 25
     1e4:	andi	r16, 0x10	; 16
     1e6:	cpi	r24, 0x06	; 6
     1e8:	brcs	.+2      	; 0x1ec <button_scan_poll+0x12>
     1ea:	rjmp	.+162    	; 0x28e <button_scan_poll+0xb4>
     1ec:	ldi	r25, 0x04	; 4
     1ee:	mul	r24, r25
     1f0:	movw	r28, r0
     1f2:	eor	r1, r1
     1f4:	subi	r28, 0xCD	; 205
     1f6:	sbci	r29, 0xFE	; 254
     1f8:	and	r16, r16
     1fa:	breq	.+58     	; 0x236 <button_scan_poll+0x5c>
     1fc:	lds	r25, 0x0125	; 0x800125 <state_flags>
     200:	sbrc	r25, 1
     202:	rjmp	.+8      	; 0x20c <button_scan_poll+0x32>
     204:	lds	r25, 0x0122	; 0x800122 <sensor_status>
     208:	sbrs	r25, 3
     20a:	rjmp	.+42     	; 0x236 <button_scan_poll+0x5c>
     20c:	ld	r20, Y
     20e:	ldd	r21, Y+1	; 0x01
     210:	ldd	r22, Y+2	; 0x02
     212:	ldd	r23, Y+3	; 0x03
     214:	cpi	r20, 0xFF	; 255
     216:	sbci	r21, 0xFF	; 255
     218:	sbci	r22, 0xFF	; 255
     21a:	sbci	r23, 0xFF	; 255
     21c:	breq	.+24     	; 0x236 <button_scan_poll+0x5c>
     21e:	ld	r20, Y
     220:	ldd	r21, Y+1	; 0x01
     222:	ldd	r22, Y+2	; 0x02
     224:	ldd	r23, Y+3	; 0x03
     226:	subi	r20, 0xFF	; 255
     228:	sbci	r21, 0xFF	; 255
     22a:	sbci	r22, 0xFF	; 255
     22c:	sbci	r23, 0xFF	; 255
     22e:	st	Y, r20
     230:	std	Y+1, r21	; 0x01
     232:	std	Y+2, r22	; 0x02
     234:	std	Y+3, r23	; 0x03
     236:	ld	r20, Y
     238:	ldd	r21, Y+1	; 0x01
     23a:	ldd	r22, Y+2	; 0x02
     23c:	ldd	r23, Y+3	; 0x03
     23e:	cpi	r20, 0x10	; 16
     240:	cpc	r21, r1
     242:	cpc	r22, r1
     244:	cpc	r23, r1
     246:	brne	.+48     	; 0x278 <button_scan_poll+0x9e>
     248:	mov	r17, r24
     24a:	sts	0x009D, r1	; 0x80009d <start_delay_15>
     24e:	ldi	r20, 0x00	; 0
     250:	ldi	r22, 0x00	; 0
     252:	ldi	r24, 0x0F	; 15
     254:	call	0x1bc	; 0x1bc <buzzer_beep>
     258:	ldi	r24, 0x01	; 1
     25a:	ldi	r25, 0x00	; 0
     25c:	rjmp	.+2      	; 0x260 <button_scan_poll+0x86>
     25e:	add	r24, r24
     260:	dec	r17
     262:	brpl	.-6      	; 0x25e <button_scan_poll+0x84>
     264:	lds	r25, 0x00B2	; 0x8000b2 <btn_edge_flags>
     268:	or	r25, r24
     26a:	sts	0x00B2, r25	; 0x8000b2 <btn_edge_flags>
     26e:	lds	r25, 0x00B1	; 0x8000b1 <btn_latch_flags>
     272:	or	r24, r25
     274:	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     278:	cpse	r16, r1
     27a:	rjmp	.+8      	; 0x284 <button_scan_poll+0xaa>
     27c:	st	Y, r1
     27e:	std	Y+1, r1	; 0x01
     280:	std	Y+2, r1	; 0x02
     282:	std	Y+3, r1	; 0x03
     284:	pop	r29
     286:	pop	r28
     288:	pop	r17
     28a:	pop	r16
     28c:	ret
     28e:	ldi	r28, 0x2B	; 43
     290:	ldi	r29, 0x01	; 1
     292:	cpi	r24, 0x06	; 6
     294:	breq	.+2      	; 0x298 <button_scan_poll+0xbe>
     296:	rjmp	.-160    	; 0x1f8 <button_scan_poll+0x1e>
     298:	ldi	r28, 0x2F	; 47
     29a:	ldi	r29, 0x01	; 1
     29c:	rjmp	.-166    	; 0x1f8 <button_scan_poll+0x1e>

0000029e <check_door_switches>:
     29e:	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     2a2:	cpi	r24, 0x32	; 50
     2a4:	brcc	.+86     	; 0x2fc <check_door_switches+0x5e>
     2a6:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     2aa:	ori	r24, 0x08	; 8
     2ac:	sts	0x00DA, r24	; 0x8000da <door_flags>
     2b0:	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     2b4:	cpi	r24, 0x32	; 50
     2b6:	brcc	.+76     	; 0x304 <check_door_switches+0x66>
     2b8:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     2bc:	ori	r24, 0x10	; 16
     2be:	sts	0x00DA, r24	; 0x8000da <door_flags>
     2c2:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     2c6:	andi	r24, 0x18	; 24
     2c8:	brne	.+66     	; 0x30c <check_door_switches+0x6e>
     2ca:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     2ce:	ori	r24, 0x01	; 1
     2d0:	sts	0x00DA, r24	; 0x8000da <door_flags>
     2d4:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     2d8:	andi	r24, 0xFD	; 253
     2da:	sts	0x00DA, r24	; 0x8000da <door_flags>
     2de:	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     2e2:	sts	0x00D7, r1	; 0x8000d7 <door_closed_flag>
     2e6:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     2ea:	andi	r24, 0xBF	; 191
     2ec:	sts	0x0128, r24	; 0x800128 <cmd_flags>
     2f0:	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     2f4:	andi	r24, 0xBF	; 191
     2f6:	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     2fa:	ret
     2fc:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     300:	andi	r24, 0xF7	; 247
     302:	rjmp	.-88     	; 0x2ac <check_door_switches+0xe>
     304:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     308:	andi	r24, 0xEF	; 239
     30a:	rjmp	.-78     	; 0x2be <check_door_switches+0x20>
     30c:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     310:	andi	r24, 0xFE	; 254
     312:	sts	0x00DA, r24	; 0x8000da <door_flags>
     316:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     31a:	ori	r24, 0x02	; 2
     31c:	sts	0x00DA, r24	; 0x8000da <door_flags>
     320:	lds	r24, 0x0119	; 0x800119 <work_minutes>
     324:	cpi	r24, 0x08	; 8
     326:	brcs	.+10     	; 0x332 <check_door_switches+0x94>
     328:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     32c:	ori	r24, 0x01	; 1
     32e:	sts	0x0128, r24	; 0x800128 <cmd_flags>
     332:	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     336:	cpi	r24, 0x3C	; 60
     338:	brcs	.+32     	; 0x35a <check_door_switches+0xbc>
     33a:	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     33e:	sbrc	r24, 6
     340:	rjmp	.+24     	; 0x35a <check_door_switches+0xbc>
     342:	ldi	r20, 0x3C	; 60
     344:	ldi	r22, 0x32	; 50
     346:	ldi	r24, 0x32	; 50
     348:	call	0x1bc	; 0x1bc <buzzer_beep>
     34c:	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     350:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     354:	ori	r24, 0x40	; 64
     356:	sts	0x0128, r24	; 0x800128 <cmd_flags>
     35a:	ret

0000035c <__vector_4>:
     35c:	push	r1
     35e:	push	r0
     360:	in	r0, 0x3f	; 63
     362:	push	r0
     364:	eor	r1, r1
     366:	push	r18
     368:	push	r19
     36a:	push	r20
     36c:	push	r21
     36e:	push	r22
     370:	push	r23
     372:	push	r24
     374:	push	r25
     376:	push	r26
     378:	push	r27
     37a:	push	r30
     37c:	push	r31
     37e:	in	r24, 0x24	; 36
     380:	subi	r24, 0x41	; 65
     382:	out	0x24, r24	; 36
     384:	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
     388:	subi	r24, 0xFF	; 255
     38a:	sts	0x010F, r24	; 0x80010f <wdt_clear_flag>
     38e:	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
     392:	and	r24, r24
     394:	breq	.+6      	; 0x39c <__vector_4+0x40>
     396:	wdr
     398:	sts	0x0110, r1	; 0x800110 <wdt_timeout_cnt>
     39c:	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     3a0:	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     3a4:	or	r24, r25
     3a6:	breq	.+18     	; 0x3ba <__vector_4+0x5e>
     3a8:	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     3ac:	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     3b0:	sbiw	r24, 0x01	; 1
     3b2:	sts	0x00D2, r25	; 0x8000d2 <delay_cnt16+0x1>
     3b6:	sts	0x00D1, r24	; 0x8000d1 <delay_cnt16>
     3ba:	lds	r24, 0x009A	; 0x80009a <periodic_flags>
     3be:	ori	r24, 0x01	; 1
     3c0:	sts	0x009A, r24	; 0x80009a <periodic_flags>
     3c4:	lds	r24, 0x00B0	; 0x8000b0 <btn_sm_state>
     3c8:	cpi	r24, 0xEF	; 239
     3ca:	brne	.+2      	; 0x3ce <__vector_4+0x72>
     3cc:	rjmp	.+596    	; 0x622 <__stack+0x1c3>
     3ce:	brcc	.+32     	; 0x3f0 <__vector_4+0x94>
     3d0:	cpi	r24, 0xBF	; 191
     3d2:	breq	.+86     	; 0x42a <__LOCK_REGION_LENGTH__+0x2a>
     3d4:	cpi	r24, 0xDF	; 223
     3d6:	brne	.+2      	; 0x3da <__vector_4+0x7e>
     3d8:	rjmp	.+566    	; 0x610 <__stack+0x1b1>
     3da:	cpi	r24, 0x7F	; 127
     3dc:	brne	.+32     	; 0x3fe <__vector_4+0xa2>
     3de:	ldi	r24, 0x07	; 7
     3e0:	call	0x1da	; 0x1da <button_scan_poll>
     3e4:	lds	r24, 0x00AD	; 0x8000ad <btn_scan_hi>
     3e8:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     3ec:	ldi	r24, 0xBF	; 191
     3ee:	rjmp	.+74     	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     3f0:	cpi	r24, 0xFB	; 251
     3f2:	brne	.+2      	; 0x3f6 <__vector_4+0x9a>
     3f4:	rjmp	.+592    	; 0x646 <__stack+0x1e7>
     3f6:	brcc	.+22     	; 0x40e <__LOCK_REGION_LENGTH__+0xe>
     3f8:	cpi	r24, 0xF7	; 247
     3fa:	brne	.+2      	; 0x3fe <__vector_4+0xa2>
     3fc:	rjmp	.+566    	; 0x634 <__stack+0x1d5>
     3fe:	ldi	r24, 0xBF	; 191
     400:	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     404:	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     408:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     40c:	rjmp	.+48     	; 0x43e <__LOCK_REGION_LENGTH__+0x3e>
     40e:	cpi	r24, 0xFD	; 253
     410:	brne	.+2      	; 0x414 <__LOCK_REGION_LENGTH__+0x14>
     412:	rjmp	.+580    	; 0x658 <__stack+0x1f9>
     414:	cpi	r24, 0xFE	; 254
     416:	brne	.-26     	; 0x3fe <__vector_4+0xa2>
     418:	ldi	r24, 0x06	; 6
     41a:	call	0x1da	; 0x1da <button_scan_poll>
     41e:	lds	r24, 0x00AE	; 0x8000ae <btn_scan_lo>
     422:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     426:	ldi	r24, 0x7F	; 127
     428:	rjmp	.+16     	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     42a:	ldi	r24, 0x00	; 0
     42c:	call	0x1da	; 0x1da <button_scan_poll>
     430:	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     434:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     438:	ldi	r24, 0xDF	; 223
     43a:	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     43e:	lds	r18, 0x00B0	; 0x8000b0 <btn_sm_state>
     442:	lds	r20, 0x00AF	; 0x8000af <btn_adc_mux>
     446:	cbi	0x15, 6	; 21
     448:	ldi	r25, 0x00	; 0
     44a:	ldi	r24, 0x00	; 0
     44c:	ldi	r21, 0x00	; 0
     44e:	movw	r22, r20
     450:	mov	r0, r24
     452:	rjmp	.+4      	; 0x458 <__LOCK_REGION_LENGTH__+0x58>
     454:	asr	r23
     456:	ror	r22
     458:	dec	r0
     45a:	brpl	.-8      	; 0x454 <__LOCK_REGION_LENGTH__+0x54>
     45c:	sbrs	r22, 0
     45e:	rjmp	.+522    	; 0x66a <__stack+0x20b>
     460:	sbi	0x15, 1	; 21
     462:	sbi	0x15, 0	; 21
     464:	cbi	0x15, 0	; 21
     466:	adiw	r24, 0x01	; 1
     468:	cpi	r24, 0x08	; 8
     46a:	cpc	r25, r1
     46c:	brne	.-32     	; 0x44e <__LOCK_REGION_LENGTH__+0x4e>
     46e:	ldi	r25, 0x00	; 0
     470:	ldi	r24, 0x00	; 0
     472:	ldi	r19, 0x00	; 0
     474:	movw	r20, r18
     476:	mov	r0, r24
     478:	rjmp	.+4      	; 0x47e <__stack+0x1f>
     47a:	asr	r21
     47c:	ror	r20
     47e:	dec	r0
     480:	brpl	.-8      	; 0x47a <__stack+0x1b>
     482:	sbrs	r20, 0
     484:	rjmp	.+488    	; 0x66e <__stack+0x20f>
     486:	sbi	0x15, 1	; 21
     488:	sbi	0x15, 0	; 21
     48a:	cbi	0x15, 0	; 21
     48c:	adiw	r24, 0x01	; 1
     48e:	cpi	r24, 0x08	; 8
     490:	cpc	r25, r1
     492:	brne	.-32     	; 0x474 <__stack+0x15>
     494:	sbi	0x15, 6	; 21
     496:	lds	r24, 0x0111	; 0x800111 <output_state>
     49a:	sbrs	r24, 0
     49c:	rjmp	.+468    	; 0x672 <__stack+0x213>
     49e:	cbi	0x12, 5	; 18
     4a0:	lds	r24, 0x0111	; 0x800111 <output_state>
     4a4:	sbrs	r24, 3
     4a6:	rjmp	.+462    	; 0x676 <__stack+0x217>
     4a8:	cbi	0x12, 6	; 18
     4aa:	lds	r24, 0x0111	; 0x800111 <output_state>
     4ae:	sbrs	r24, 4
     4b0:	rjmp	.+456    	; 0x67a <__stack+0x21b>
     4b2:	cbi	0x18, 2	; 24
     4b4:	lds	r24, 0x0111	; 0x800111 <output_state>
     4b8:	sbrs	r24, 1
     4ba:	rjmp	.+450    	; 0x67e <__stack+0x21f>
     4bc:	cbi	0x18, 4	; 24
     4be:	lds	r24, 0x0111	; 0x800111 <output_state>
     4c2:	sbrs	r24, 2
     4c4:	rjmp	.+444    	; 0x682 <__stack+0x223>
     4c6:	cbi	0x18, 1	; 24
     4c8:	lds	r24, 0x0111	; 0x800111 <output_state>
     4cc:	sbrs	r24, 5
     4ce:	rjmp	.+438    	; 0x686 <__stack+0x227>
     4d0:	cbi	0x18, 0	; 24
     4d2:	sbic	0x06, 6	; 6
     4d4:	rjmp	.+114    	; 0x548 <__stack+0xe9>
     4d6:	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     4da:	cpi	r24, 0x04	; 4
     4dc:	brcs	.+2      	; 0x4e0 <__stack+0x81>
     4de:	rjmp	.+426    	; 0x68a <__stack+0x22b>
     4e0:	in	r24, 0x05	; 5
     4e2:	sts	0x00F8, r24	; 0x8000f8 <adc_ch_prev>
     4e6:	lds	r24, 0x0129	; 0x800129 <task_flags>
     4ea:	sbrc	r24, 6
     4ec:	rjmp	.+90     	; 0x548 <__stack+0xe9>
     4ee:	lds	r24, 0x00F8	; 0x8000f8 <adc_ch_prev>
     4f2:	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     4f6:	ldi	r31, 0x00	; 0
     4f8:	add	r30, r30
     4fa:	adc	r31, r31
     4fc:	subi	r30, 0x13	; 19
     4fe:	sbci	r31, 0xFF	; 255
     500:	ld	r18, Z
     502:	ldd	r19, Z+1	; 0x01
     504:	add	r24, r18
     506:	mov	r25, r19
     508:	adc	r25, r1
     50a:	std	Z+1, r25	; 0x01
     50c:	st	Z, r24
     50e:	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     512:	subi	r24, 0xFF	; 255
     514:	sts	0x00F9, r24	; 0x8000f9 <adc_ch_idx>
     518:	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     51c:	cpi	r24, 0x04	; 4
     51e:	brcs	.+24     	; 0x538 <__stack+0xd9>
     520:	sts	0x00F9, r1	; 0x8000f9 <adc_ch_idx>
     524:	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
     528:	subi	r24, 0xFF	; 255
     52a:	sts	0x00F7, r24	; 0x8000f7 <adc_scan_state>
     52e:	lds	r24, 0x0129	; 0x800129 <task_flags>
     532:	ori	r24, 0x40	; 64
     534:	sts	0x0129, r24	; 0x800129 <task_flags>
     538:	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     53c:	ldi	r31, 0x00	; 0
     53e:	subi	r30, 0xA0	; 160
     540:	sbci	r31, 0xFF	; 255
     542:	ld	r24, Z
     544:	out	0x07, r24	; 7
     546:	sbi	0x06, 6	; 6
     548:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     54c:	sbrs	r24, 1
     54e:	rjmp	.+22     	; 0x566 <__stack+0x107>
     550:	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     554:	cpse	r24, r1
     556:	rjmp	.+312    	; 0x690 <__stack+0x231>
     558:	sts	0x0097, r1	; 0x800097 <countdown_val>
     55c:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     560:	andi	r24, 0xFD	; 253
     562:	sts	0x009E, r24	; 0x80009e <timer_flags>
     566:	lds	r24, 0x0099	; 0x800099 <scan_enable_flag>
     56a:	sbrc	r24, 0
     56c:	rjmp	.+308    	; 0x6a2 <__stack+0x243>
     56e:	sbic	0x10, 4	; 16
     570:	rjmp	.+298    	; 0x69c <__stack+0x23d>
     572:	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     576:	cpi	r24, 0xFF	; 255
     578:	breq	.+10     	; 0x584 <__stack+0x125>
     57a:	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     57e:	subi	r24, 0xFF	; 255
     580:	sts	0x00DC, r24	; 0x8000dc <door1_debounce>
     584:	sbic	0x10, 3	; 16
     586:	rjmp	.+286    	; 0x6a6 <__stack+0x247>
     588:	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     58c:	cpi	r24, 0xFF	; 255
     58e:	breq	.+10     	; 0x59a <__stack+0x13b>
     590:	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     594:	subi	r24, 0xFF	; 255
     596:	sts	0x00DB, r24	; 0x8000db <door2_debounce>
     59a:	lds	r24, 0x00E4	; 0x8000e4 <tick_10>
     59e:	subi	r24, 0xFF	; 255
     5a0:	sts	0x00E4, r24	; 0x8000e4 <tick_10>
     5a4:	cpi	r24, 0x0A	; 10
     5a6:	brcs	.+70     	; 0x5ee <__stack+0x18f>
     5a8:	sts	0x00E4, r1	; 0x8000e4 <tick_10>
     5ac:	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     5b0:	and	r24, r24
     5b2:	breq	.+10     	; 0x5be <__stack+0x15f>
     5b4:	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     5b8:	subi	r24, 0x01	; 1
     5ba:	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     5be:	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     5c2:	and	r24, r24
     5c4:	breq	.+10     	; 0x5d0 <__stack+0x171>
     5c6:	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     5ca:	subi	r24, 0x01	; 1
     5cc:	sts	0x0095, r24	; 0x800095 <beep_off_cnt>
     5d0:	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     5d4:	subi	r24, 0xFF	; 255
     5d6:	sts	0x00E3, r24	; 0x8000e3 <tick_100>
     5da:	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     5de:	cpi	r24, 0x32	; 50
     5e0:	breq	.+2      	; 0x5e4 <__stack+0x185>
     5e2:	rjmp	.+200    	; 0x6ac <__stack+0x24d>
     5e4:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     5e8:	ori	r24, 0x02	; 2
     5ea:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     5ee:	pop	r31
     5f0:	pop	r30
     5f2:	pop	r27
     5f4:	pop	r26
     5f6:	pop	r25
     5f8:	pop	r24
     5fa:	pop	r23
     5fc:	pop	r22
     5fe:	pop	r21
     600:	pop	r20
     602:	pop	r19
     604:	pop	r18
     606:	pop	r0
     608:	out	0x3f, r0	; 63
     60a:	pop	r0
     60c:	pop	r1
     60e:	reti
     610:	ldi	r24, 0x01	; 1
     612:	call	0x1da	; 0x1da <button_scan_poll>
     616:	lds	r24, 0x00A8	; 0x8000a8 <btn_state+0x1>
     61a:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     61e:	ldi	r24, 0xEF	; 239
     620:	rjmp	.-488    	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     622:	ldi	r24, 0x02	; 2
     624:	call	0x1da	; 0x1da <button_scan_poll>
     628:	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
     62c:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     630:	ldi	r24, 0xF7	; 247
     632:	rjmp	.-506    	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     634:	ldi	r24, 0x03	; 3
     636:	call	0x1da	; 0x1da <button_scan_poll>
     63a:	lds	r24, 0x00AA	; 0x8000aa <btn_state+0x3>
     63e:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     642:	ldi	r24, 0xFB	; 251
     644:	rjmp	.-524    	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     646:	ldi	r24, 0x04	; 4
     648:	call	0x1da	; 0x1da <button_scan_poll>
     64c:	lds	r24, 0x00AB	; 0x8000ab <btn_state+0x4>
     650:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     654:	ldi	r24, 0xFD	; 253
     656:	rjmp	.-542    	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     658:	ldi	r24, 0x05	; 5
     65a:	call	0x1da	; 0x1da <button_scan_poll>
     65e:	lds	r24, 0x00AC	; 0x8000ac <btn_state+0x5>
     662:	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     666:	ldi	r24, 0xFE	; 254
     668:	rjmp	.-560    	; 0x43a <__LOCK_REGION_LENGTH__+0x3a>
     66a:	cbi	0x15, 1	; 21
     66c:	rjmp	.-524    	; 0x462 <__stack+0x3>
     66e:	cbi	0x15, 1	; 21
     670:	rjmp	.-490    	; 0x488 <__stack+0x29>
     672:	sbi	0x12, 5	; 18
     674:	rjmp	.-470    	; 0x4a0 <__stack+0x41>
     676:	sbi	0x12, 6	; 18
     678:	rjmp	.-464    	; 0x4aa <__stack+0x4b>
     67a:	sbi	0x18, 2	; 24
     67c:	rjmp	.-458    	; 0x4b4 <__stack+0x55>
     67e:	sbi	0x18, 4	; 24
     680:	rjmp	.-452    	; 0x4be <__stack+0x5f>
     682:	sbi	0x18, 1	; 24
     684:	rjmp	.-446    	; 0x4c8 <__stack+0x69>
     686:	sbi	0x18, 0	; 24
     688:	rjmp	.-440    	; 0x4d2 <__stack+0x73>
     68a:	in	r24, 0x05	; 5
     68c:	com	r24
     68e:	rjmp	.-430    	; 0x4e2 <__stack+0x83>
     690:	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     694:	subi	r24, 0x01	; 1
     696:	sts	0x0098, r24	; 0x800098 <countdown_flag>
     69a:	rjmp	.-310    	; 0x566 <__stack+0x107>
     69c:	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     6a0:	rjmp	.-286    	; 0x584 <__stack+0x125>
     6a2:	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     6a6:	sts	0x00DB, r1	; 0x8000db <door2_debounce>
     6aa:	rjmp	.-274    	; 0x59a <__stack+0x13b>
     6ac:	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     6b0:	cpi	r24, 0x64	; 100
     6b2:	brcc	.+2      	; 0x6b6 <__stack+0x257>
     6b4:	rjmp	.-200    	; 0x5ee <__stack+0x18f>
     6b6:	sts	0x00E3, r1	; 0x8000e3 <tick_100>
     6ba:	lds	r24, 0x012A	; 0x80012a <event_flags>
     6be:	ori	r24, 0x01	; 1
     6c0:	sts	0x012A, r24	; 0x80012a <event_flags>
     6c4:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     6c8:	andi	r24, 0xFD	; 253
     6ca:	rjmp	.-226    	; 0x5ea <__stack+0x18b>

000006cc <__vector_11>:
     6cc:	push	r1
     6ce:	push	r0
     6d0:	in	r0, 0x3f	; 63
     6d2:	push	r0
     6d4:	eor	r1, r1
     6d6:	push	r18
     6d8:	push	r19
     6da:	push	r24
     6dc:	push	r25
     6de:	push	r30
     6e0:	push	r31
     6e2:	in	r25, 0x0c	; 12
     6e4:	sts	0x0091, r25	; 0x800091 <uart_rx_byte>
     6e8:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6ec:	sbrc	r24, 0
     6ee:	rjmp	.+156    	; 0x78c <__vector_11+0xc0>
     6f0:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6f4:	sbrc	r24, 1
     6f6:	rjmp	.+16     	; 0x708 <__vector_11+0x3c>
     6f8:	ldi	r24, 0xF0	; 240
     6fa:	sts	0x0098, r24	; 0x800098 <countdown_flag>
     6fe:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     702:	ori	r24, 0x02	; 2
     704:	sts	0x009E, r24	; 0x80009e <timer_flags>
     708:	lds	r24, 0x0097	; 0x800097 <countdown_val>
     70c:	cpi	r24, 0x10	; 16
     70e:	brcc	.+12     	; 0x71c <__vector_11+0x50>
     710:	lds	r30, 0x0097	; 0x800097 <countdown_val>
     714:	ldi	r31, 0x00	; 0
     716:	subi	r30, 0x88	; 136
     718:	sbci	r31, 0xFF	; 255
     71a:	st	Z, r25
     71c:	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     720:	subi	r24, 0xFF	; 255
     722:	sts	0x008C, r24	; 0x80008c <proto_cnt_c>
     726:	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     72a:	cpi	r24, 0x05	; 5
     72c:	brcs	.+18     	; 0x740 <__vector_11+0x74>
     72e:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     732:	sbrs	r24, 3
     734:	rjmp	.+108    	; 0x7a2 <__vector_11+0xd6>
     736:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     73a:	andi	r24, 0xF7	; 247
     73c:	sts	0x009E, r24	; 0x80009e <timer_flags>
     740:	lds	r24, 0x008E	; 0x80008e <proto_cnt_a>
     744:	lds	r19, 0x008D	; 0x80008d <proto_cnt_b>
     748:	lds	r18, 0x008C	; 0x80008c <proto_cnt_c>
     74c:	lds	r25, 0x008B	; 0x80008b <proto_cnt_d>
     750:	add	r24, r19
     752:	add	r24, r18
     754:	add	r24, r25
     756:	cpi	r24, 0xFF	; 255
     758:	brne	.+36     	; 0x77e <__vector_11+0xb2>
     75a:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     75e:	andi	r24, 0xCD	; 205
     760:	sts	0x009E, r24	; 0x80009e <timer_flags>
     764:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     768:	ori	r24, 0x01	; 1
     76a:	sts	0x009E, r24	; 0x80009e <timer_flags>
     76e:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     772:	sbrc	r24, 3
     774:	rjmp	.+18     	; 0x788 <__vector_11+0xbc>
     776:	lds	r24, 0x008F	; 0x80008f <proto_state>
     77a:	sbrs	r24, 7
     77c:	rjmp	.+10     	; 0x788 <__vector_11+0xbc>
     77e:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     782:	andi	r24, 0xFE	; 254
     784:	sts	0x009E, r24	; 0x80009e <timer_flags>
     788:	sts	0x0097, r1	; 0x800097 <countdown_val>
     78c:	pop	r31
     78e:	pop	r30
     790:	pop	r25
     792:	pop	r24
     794:	pop	r19
     796:	pop	r18
     798:	pop	r0
     79a:	out	0x3f, r0	; 63
     79c:	pop	r0
     79e:	pop	r1
     7a0:	reti
     7a2:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7a6:	ori	r24, 0x08	; 8
     7a8:	rjmp	.-110    	; 0x73c <__vector_11+0x70>

000007aa <__vector_12>:
     7aa:	push	r1
     7ac:	push	r0
     7ae:	in	r0, 0x3f	; 63
     7b0:	push	r0
     7b2:	eor	r1, r1
     7b4:	push	r24
     7b6:	push	r25
     7b8:	push	r30
     7ba:	push	r31
     7bc:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7c0:	sbrs	r24, 6
     7c2:	rjmp	.+34     	; 0x7e6 <__vector_12+0x3c>
     7c4:	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
     7c8:	out	0x0c, r24	; 12
     7ca:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7ce:	andi	r24, 0xBF	; 191
     7d0:	sts	0x009E, r24	; 0x80009e <timer_flags>
     7d4:	pop	r31
     7d6:	pop	r30
     7d8:	pop	r25
     7da:	pop	r24
     7dc:	pop	r0
     7de:	out	0x3f, r0	; 63
     7e0:	pop	r0
     7e2:	pop	r1
     7e4:	reti
     7e6:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7ea:	sbrs	r24, 2
     7ec:	rjmp	.+20     	; 0x802 <__vector_12+0x58>
     7ee:	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     7f2:	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
     7f6:	out	0x0c, r24	; 12
     7f8:	cbi	0x0a, 5	; 10
     7fa:	lds	r24, 0x009E	; 0x80009e <timer_flags>
     7fe:	andi	r24, 0xFB	; 251
     800:	rjmp	.-50     	; 0x7d0 <__vector_12+0x26>
     802:	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     806:	cpi	r24, 0x08	; 8
     808:	brcs	.+4      	; 0x80e <__vector_12+0x64>
     80a:	cbi	0x0a, 5	; 10
     80c:	rjmp	.-58     	; 0x7d4 <__vector_12+0x2a>
     80e:	lds	r30, 0x008A	; 0x80008a <spi_byte_cnt>
     812:	ldi	r31, 0x00	; 0
     814:	subi	r30, 0x90	; 144
     816:	sbci	r31, 0xFF	; 255
     818:	ld	r25, Z
     81a:	sts	0x0090, r25	; 0x800090 <proto_rx_byte>
     81e:	out	0x0c, r25	; 12
     820:	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     824:	subi	r24, 0xFF	; 255
     826:	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
     82a:	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     82e:	sub	r24, r25
     830:	sts	0x0089, r24	; 0x800089 <proto_last_byte>
     834:	rjmp	.-98     	; 0x7d4 <__vector_12+0x2a>

00000836 <main>:
     836:	ldi	r30, 0xF0	; 240
     838:	ldi	r31, 0x3F	; 63
     83a:	lpm	r30, Z
     83c:	out	0x31, r30	; 49
     83e:	ldi	r24, 0x50	; 80
     840:	ldi	r25, 0xFF	; 255
     842:	sbiw	r24, 0x01	; 1
     844:	breq	.+2      	; 0x848 <main+0x12>
     846:	rjmp	.+540    	; 0xa64 <main+0x22e>
     848:	ldi	r24, 0x0F	; 15
     84a:	out	0x21, r24	; 33
     84c:	ldi	r24, 0x04	; 4
     84e:	out	0x25, r24	; 37
     850:	ldi	r24, 0xBF	; 191
     852:	out	0x24, r24	; 36
     854:	in	r24, 0x39	; 57
     856:	ori	r24, 0x40	; 64
     858:	out	0x39, r24	; 57
     85a:	ldi	r24, 0x61	; 97
     85c:	out	0x07, r24	; 7
     85e:	ldi	r24, 0x86	; 134
     860:	out	0x06, r24	; 6
     862:	out	0x1a, r1	; 26
     864:	out	0x1b, r1	; 27
     866:	ldi	r25, 0x3F	; 63
     868:	out	0x17, r25	; 23
     86a:	ldi	r25, 0xF7	; 247
     86c:	out	0x18, r25	; 24
     86e:	sbi	0x18, 3	; 24
     870:	sbi	0x18, 1	; 24
     872:	ldi	r25, 0xC3	; 195
     874:	out	0x14, r25	; 20
     876:	ldi	r25, 0xBC	; 188
     878:	out	0x15, r25	; 21
     87a:	cbi	0x15, 7	; 21
     87c:	ldi	r25, 0x62	; 98
     87e:	out	0x11, r25	; 17
     880:	ldi	r25, 0x63	; 99
     882:	out	0x12, r25	; 18
     884:	ldi	r25, 0x33	; 51
     886:	out	0x09, r25	; 9
     888:	ldi	r25, 0x02	; 2
     88a:	out	0x0b, r25	; 11
     88c:	ldi	r25, 0x98	; 152
     88e:	out	0x0a, r25	; 10
     890:	out	0x20, r24	; 32
     892:	sts	0x0114, r1	; 0x800114 <reset_state_flag>
     896:	sts	0x0126, r1	; 0x800126 <alarm_flags>
     89a:	sts	0x0124, r1	; 0x800124 <defrost_flags>
     89e:	ldi	r24, 0xAA	; 170
     8a0:	call	0x194	; 0x194 <eeprom_read>
     8a4:	cpi	r24, 0xAA	; 170
     8a6:	breq	.+56     	; 0x8e0 <main+0xaa>
     8a8:	ldi	r22, 0x02	; 2
     8aa:	ldi	r24, 0x00	; 0
     8ac:	call	0x1a4	; 0x1a4 <eeprom_write>
     8b0:	ldi	r22, 0x02	; 2
     8b2:	ldi	r24, 0x01	; 1
     8b4:	call	0x1a4	; 0x1a4 <eeprom_write>
     8b8:	ldi	r22, 0x00	; 0
     8ba:	ldi	r24, 0x02	; 2
     8bc:	call	0x1a4	; 0x1a4 <eeprom_write>
     8c0:	ldi	r22, 0x00	; 0
     8c2:	ldi	r24, 0x03	; 3
     8c4:	call	0x1a4	; 0x1a4 <eeprom_write>
     8c8:	ldi	r22, 0x19	; 25
     8ca:	ldi	r24, 0x04	; 4
     8cc:	call	0x1a4	; 0x1a4 <eeprom_write>
     8d0:	ldi	r22, 0x00	; 0
     8d2:	ldi	r24, 0x05	; 5
     8d4:	call	0x1a4	; 0x1a4 <eeprom_write>
     8d8:	ldi	r22, 0xAA	; 170
     8da:	ldi	r24, 0xAA	; 170
     8dc:	call	0x1a4	; 0x1a4 <eeprom_write>
     8e0:	ldi	r24, 0x00	; 0
     8e2:	call	0x194	; 0x194 <eeprom_read>
     8e6:	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     8ea:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     8ee:	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     8f2:	ldi	r24, 0x01	; 1
     8f4:	call	0x194	; 0x194 <eeprom_read>
     8f8:	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     8fc:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     900:	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     904:	ldi	r24, 0x02	; 2
     906:	call	0x194	; 0x194 <eeprom_read>
     90a:	sts	0x0115, r24	; 0x800115 <defrost_counter>
     90e:	ldi	r24, 0x04	; 4
     910:	call	0x194	; 0x194 <eeprom_read>
     914:	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     918:	ldi	r24, 0x03	; 3
     91a:	call	0x194	; 0x194 <eeprom_read>
     91e:	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     922:	lds	r24, 0x0122	; 0x800122 <sensor_status>
     926:	ori	r24, 0x06	; 6
     928:	sts	0x0122, r24	; 0x800122 <sensor_status>
     92c:	sts	0x0119, r1	; 0x800119 <work_minutes>
     930:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     934:	sbrs	r24, 0
     936:	rjmp	.+304    	; 0xa68 <main+0x232>
     938:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     93c:	sbrc	r24, 2
     93e:	rjmp	.+296    	; 0xa68 <main+0x232>
     940:	ldi	r24, 0x05	; 5
     942:	sts	0x010E, r24	; 0x80010e <timing_param_1>
     946:	sts	0x010D, r24	; 0x80010d <timing_param_2>
     94a:	lds	r24, 0x010E	; 0x80010e <timing_param_1>
     94e:	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
     952:	lds	r24, 0x010D	; 0x80010d <timing_param_2>
     956:	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
     95a:	lds	r24, 0x0125	; 0x800125 <state_flags>
     95e:	andi	r24, 0xF7	; 247
     960:	sts	0x0125, r24	; 0x800125 <state_flags>
     964:	ldi	r25, 0x00	; 0
     966:	ldi	r24, 0x00	; 0
     968:	movw	r30, r24
     96a:	subi	r30, 0x75	; 117
     96c:	sbci	r31, 0xFF	; 255
     96e:	lpm	r30, Z
     970:	movw	r26, r24
     972:	subi	r26, 0xFC	; 252
     974:	sbci	r27, 0xFE	; 254
     976:	st	X, r30
     978:	adiw	r24, 0x01	; 1
     97a:	cpi	r24, 0x08	; 8
     97c:	cpc	r25, r1
     97e:	brne	.-24     	; 0x968 <main+0x132>
     980:	ldi	r30, 0x93	; 147
     982:	ldi	r31, 0x00	; 0
     984:	lpm	r30, Z
     986:	sts	0x00FB, r30	; 0x8000fb <alarm_blink_phase>
     98a:	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
     98e:	sei
     990:	ldi	r31, 0x3C	; 60
     992:	mov	r14, r31
     994:	ldi	r26, 0x06	; 6
     996:	mov	r12, r26
     998:	ldi	r28, 0x3C	; 60
     99a:	ldi	r29, 0x00	; 0
     99c:	ldi	r16, 0xE0	; 224
     99e:	ldi	r17, 0x01	; 1
     9a0:	ldi	r27, 0x14	; 20
     9a2:	mov	r11, r27
     9a4:	ldi	r24, 0x05	; 5
     9a6:	mov	r13, r24
     9a8:	ldi	r22, 0xE0	; 224
     9aa:	mov	r9, r22
     9ac:	ldi	r23, 0x0F	; 15
     9ae:	mov	r15, r23
     9b0:	ldi	r30, 0xDC	; 220
     9b2:	mov	r10, r30
     9b4:	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     9b8:	and	r24, r24
     9ba:	breq	.+76     	; 0xa08 <main+0x1d2>
     9bc:	ldi	r25, 0x00	; 0
     9be:	ldi	r24, 0x00	; 0
     9c0:	movw	r30, r24
     9c2:	add	r30, r30
     9c4:	adc	r31, r31
     9c6:	add	r30, r30
     9c8:	adc	r31, r31
     9ca:	subi	r30, 0xCD	; 205
     9cc:	sbci	r31, 0xFE	; 254
     9ce:	st	Z, r1
     9d0:	std	Z+1, r1	; 0x01
     9d2:	std	Z+2, r1	; 0x02
     9d4:	std	Z+3, r1	; 0x03
     9d6:	adiw	r24, 0x01	; 1
     9d8:	cpi	r24, 0x06	; 6
     9da:	cpc	r25, r1
     9dc:	brne	.-30     	; 0x9c0 <main+0x18a>
     9de:	sts	0x012F, r1	; 0x80012f <btn_aux_cnt>
     9e2:	sts	0x0130, r1	; 0x800130 <btn_aux_cnt+0x1>
     9e6:	sts	0x0131, r1	; 0x800131 <btn_aux_cnt+0x2>
     9ea:	sts	0x0132, r1	; 0x800132 <btn_aux_cnt+0x3>
     9ee:	sts	0x012B, r1	; 0x80012b <btn_aux2_cnt>
     9f2:	sts	0x012C, r1	; 0x80012c <btn_aux2_cnt+0x1>
     9f6:	sts	0x012D, r1	; 0x80012d <btn_aux2_cnt+0x2>
     9fa:	sts	0x012E, r1	; 0x80012e <btn_aux2_cnt+0x3>
     9fe:	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     a02:	subi	r24, 0x01	; 1
     a04:	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     a08:	lds	r24, 0x0123	; 0x800123 <service_flags>
     a0c:	sbrc	r24, 0
     a0e:	rjmp	.+690    	; 0xcc2 <main+0x48c>
     a10:	lds	r24, 0x0125	; 0x800125 <state_flags>
     a14:	sbrc	r24, 6
     a16:	rjmp	.+246    	; 0xb0e <main+0x2d8>
     a18:	lds	r24, 0x0129	; 0x800129 <task_flags>
     a1c:	sbrc	r24, 4
     a1e:	rjmp	.+2364   	; 0x135c <main+0xb26>
     a20:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a24:	cpse	r24, r1
     a26:	rjmp	.+2304   	; 0x1328 <main+0xaf2>
     a28:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     a2c:	sbrc	r24, 7
     a2e:	rjmp	.+2296   	; 0x1328 <main+0xaf2>
     a30:	lds	r30, 0x00E2	; 0x8000e2 <sec_cnt>
     a34:	cpi	r30, 0x10	; 16
     a36:	brcs	.+2      	; 0xa3a <main+0x204>
     a38:	rjmp	.+156    	; 0xad6 <main+0x2a0>
     a3a:	ldi	r31, 0x00	; 0
     a3c:	subi	r30, 0xDE	; 222
     a3e:	sbci	r31, 0xFA	; 250
     a40:	jmp	0x26e2	; 0x26e2 <__tablejump2__>
     a44:	cpc	r22, r0
     a46:	cpc	r22, r11
     a48:	cpc	r19, r9
     a4a:	cpc	r22, r11
     a4c:	cpc	r22, r0
     a4e:	cpc	r19, r15
     a50:	cpc	r21, r0
     a52:	cpc	r22, r0
     a54:	cpc	r21, r0
     a56:	cpc	r22, r0
     a58:	cpc	r21, r4
     a5a:	cpc	r22, r0
     a5c:	cpc	r21, r8
     a5e:	cpc	r22, r0
     a60:	cpc	r22, r0
     a62:	sbc	r25, r0
     a64:	wdr
     a66:	rjmp	.-550    	; 0x842 <main+0xc>
     a68:	ldi	r24, 0x03	; 3
     a6a:	sts	0x010E, r24	; 0x80010e <timing_param_1>
     a6e:	ldi	r24, 0x02	; 2
     a70:	rjmp	.-300    	; 0x946 <main+0x110>
     a72:	lds	r24, 0x0111	; 0x800111 <output_state>
     a76:	ori	r24, 0x20	; 32
     a78:	sts	0x0111, r24	; 0x800111 <output_state>
     a7c:	rjmp	.+70     	; 0xac4 <main+0x28e>
     a7e:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     a82:	sbrc	r24, 3
     a84:	rjmp	.+18     	; 0xa98 <main+0x262>
     a86:	lds	r24, 0x0111	; 0x800111 <output_state>
     a8a:	ori	r24, 0x10	; 16
     a8c:	sts	0x0111, r24	; 0x800111 <output_state>
     a90:	lds	r24, 0x0111	; 0x800111 <output_state>
     a94:	ori	r24, 0x02	; 2
     a96:	rjmp	.-32     	; 0xa78 <main+0x242>
     a98:	lds	r24, 0x0111	; 0x800111 <output_state>
     a9c:	andi	r24, 0xEF	; 239
     a9e:	rjmp	.-20     	; 0xa8c <main+0x256>
     aa0:	lds	r24, 0x0111	; 0x800111 <output_state>
     aa4:	ori	r24, 0x08	; 8
     aa6:	rjmp	.-48     	; 0xa78 <main+0x242>
     aa8:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     aac:	sbrc	r24, 4
     aae:	rjmp	.+8      	; 0xab8 <main+0x282>
     ab0:	lds	r24, 0x0111	; 0x800111 <output_state>
     ab4:	ori	r24, 0x04	; 4
     ab6:	rjmp	.-64     	; 0xa78 <main+0x242>
     ab8:	lds	r24, 0x0111	; 0x800111 <output_state>
     abc:	andi	r24, 0xFB	; 251
     abe:	rjmp	.-72     	; 0xa78 <main+0x242>
     ac0:	sts	0x0111, r1	; 0x800111 <output_state>
     ac4:	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     ac8:	cpi	r24, 0x0F	; 15
     aca:	brcs	.+10     	; 0xad6 <main+0x2a0>
     acc:	lds	r24, 0x0129	; 0x800129 <task_flags>
     ad0:	ori	r24, 0x10	; 16
     ad2:	sts	0x0129, r24	; 0x800129 <task_flags>
     ad6:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     ada:	sbrs	r24, 7
     adc:	rjmp	.+48     	; 0xb0e <main+0x2d8>
     ade:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     ae2:	andi	r24, 0x7F	; 127
     ae4:	sts	0x0128, r24	; 0x800128 <cmd_flags>
     ae8:	lds	r22, 0x0115	; 0x800115 <defrost_counter>
     aec:	ldi	r24, 0x02	; 2
     aee:	call	0x1a4	; 0x1a4 <eeprom_write>
     af2:	lds	r22, 0x0117	; 0x800117 <defrost_retry_cnt>
     af6:	ldi	r24, 0x03	; 3
     af8:	call	0x1a4	; 0x1a4 <eeprom_write>
     afc:	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     b00:	cpi	r24, 0x18	; 24
     b02:	brcc	.+10     	; 0xb0e <main+0x2d8>
     b04:	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     b08:	subi	r24, 0xFF	; 255
     b0a:	sts	0x0118, r24	; 0x800118 <save_cycle_cnt>
     b0e:	call	0x29e	; 0x29e <check_door_switches>
     b12:	lds	r24, 0x0129	; 0x800129 <task_flags>
     b16:	sbrs	r24, 3
     b18:	rjmp	.+136    	; 0xba2 <main+0x36c>
     b1a:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     b1e:	cpi	r24, 0xFB	; 251
     b20:	brcs	.+4      	; 0xb26 <main+0x2f0>
     b22:	jmp	0x1b84	; 0x1b84 <main+0x134e>
     b26:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     b2a:	cpi	r24, 0x05	; 5
     b2c:	brcc	.+4      	; 0xb32 <main+0x2fc>
     b2e:	jmp	0x1b84	; 0x1b84 <main+0x134e>
     b32:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     b36:	andi	r24, 0xFE	; 254
     b38:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     b3c:	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     b40:	cpi	r24, 0xFB	; 251
     b42:	brcs	.+4      	; 0xb48 <main+0x312>
     b44:	jmp	0x1b8e	; 0x1b8e <main+0x1358>
     b48:	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     b4c:	cpi	r24, 0x05	; 5
     b4e:	brcc	.+4      	; 0xb54 <main+0x31e>
     b50:	jmp	0x1b8e	; 0x1b8e <main+0x1358>
     b54:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     b58:	andi	r24, 0xFB	; 251
     b5a:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     b5e:	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     b62:	cpi	r24, 0xFB	; 251
     b64:	brcs	.+4      	; 0xb6a <main+0x334>
     b66:	jmp	0x1b98	; 0x1b98 <main+0x1362>
     b6a:	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     b6e:	cpi	r24, 0x05	; 5
     b70:	brcc	.+4      	; 0xb76 <main+0x340>
     b72:	jmp	0x1b98	; 0x1b98 <main+0x1362>
     b76:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     b7a:	andi	r24, 0xF7	; 247
     b7c:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     b80:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     b84:	cpi	r24, 0xFB	; 251
     b86:	brcs	.+4      	; 0xb8c <main+0x356>
     b88:	jmp	0x1ba2	; 0x1ba2 <main+0x136c>
     b8c:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     b90:	cpi	r24, 0x05	; 5
     b92:	brcc	.+4      	; 0xb98 <main+0x362>
     b94:	jmp	0x1ba2	; 0x1ba2 <main+0x136c>
     b98:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     b9c:	andi	r24, 0xEF	; 239
     b9e:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     ba2:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     ba6:	cpi	r24, 0x6F	; 111
     ba8:	brcc	.+4      	; 0xbae <main+0x378>
     baa:	jmp	0x1bac	; 0x1bac <main+0x1376>
     bae:	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
     bb2:	cpi	r24, 0x18	; 24
     bb4:	brcs	.+26     	; 0xbd0 <main+0x39a>
     bb6:	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
     bba:	cpse	r24, r1
     bbc:	rjmp	.+18     	; 0xbd0 <main+0x39a>
     bbe:	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
     bc2:	cpi	r24, 0x3C	; 60
     bc4:	brcs	.+10     	; 0xbd0 <main+0x39a>
     bc6:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     bca:	ori	r24, 0x40	; 64
     bcc:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     bd0:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     bd4:	sts	0x00F5, r24	; 0x8000f5 <alarm_mask_copy>
     bd8:	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     bdc:	and	r24, r24
     bde:	breq	.+78     	; 0xc2e <main+0x3f8>
     be0:	lds	r24, 0x012A	; 0x80012a <event_flags>
     be4:	sbrs	r24, 4
     be6:	rjmp	.+70     	; 0xc2e <main+0x3f8>
     be8:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     bec:	sbrc	r24, 2
     bee:	rjmp	.+4058   	; 0x1bca <main+0x1394>
     bf0:	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     bf4:	subi	r24, 0xFF	; 255
     bf6:	sts	0x00DD, r24	; 0x8000dd <alarm_blink_idx>
     bfa:	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     bfe:	cpi	r24, 0x08	; 8
     c00:	brcs	.+4      	; 0xc06 <main+0x3d0>
     c02:	sts	0x00DD, r1	; 0x8000dd <alarm_blink_idx>
     c06:	lds	r30, 0x00DD	; 0x8000dd <alarm_blink_idx>
     c0a:	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     c0e:	ldi	r31, 0x00	; 0
     c10:	subi	r30, 0x9C	; 156
     c12:	sbci	r31, 0xFF	; 255
     c14:	ld	r25, Z
     c16:	and	r24, r25
     c18:	breq	.+10     	; 0xc24 <main+0x3ee>
     c1a:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     c1e:	ori	r24, 0x04	; 4
     c20:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     c24:	lds	r24, 0x012A	; 0x80012a <event_flags>
     c28:	andi	r24, 0xEF	; 239
     c2a:	sts	0x012A, r24	; 0x80012a <event_flags>
     c2e:	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
     c32:	cpi	r24, 0x04	; 4
     c34:	brcs	.+2      	; 0xc38 <main+0x402>
     c36:	rjmp	.+3998   	; 0x1bd6 <main+0x13a0>
     c38:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c3c:	andi	r24, 0x7F	; 127
     c3e:	sts	0x0126, r24	; 0x800126 <alarm_flags>
     c42:	lds	r24, 0x0129	; 0x800129 <task_flags>
     c46:	sbrs	r24, 3
     c48:	rjmp	.+120    	; 0xcc2 <main+0x48c>
     c4a:	lds	r24, 0x0127	; 0x800127 <mode_flags>
     c4e:	sbrc	r24, 1
     c50:	rjmp	.+112    	; 0xcc2 <main+0x48c>
     c52:	lds	r24, 0x0127	; 0x800127 <mode_flags>
     c56:	ori	r24, 0x02	; 2
     c58:	sts	0x0127, r24	; 0x800127 <mode_flags>
     c5c:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     c60:	cpi	r24, 0x9F	; 159
     c62:	brcs	.+18     	; 0xc76 <main+0x440>
     c64:	mov	r8, r1
     c66:	ldi	r22, 0x00	; 0
     c68:	mov	r24, r8
     c6a:	call	0x1a4	; 0x1a4 <eeprom_write>
     c6e:	inc	r8
     c70:	ldi	r24, 0x06	; 6
     c72:	cpse	r8, r24
     c74:	rjmp	.-16     	; 0xc66 <main+0x430>
     c76:	ldi	r24, 0x04	; 4
     c78:	call	0x194	; 0x194 <eeprom_read>
     c7c:	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     c80:	ldi	r24, 0x00	; 0
     c82:	call	0x194	; 0x194 <eeprom_read>
     c86:	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     c8a:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     c8e:	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     c92:	ldi	r24, 0x01	; 1
     c94:	call	0x194	; 0x194 <eeprom_read>
     c98:	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     c9c:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     ca0:	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     ca4:	ldi	r24, 0x02	; 2
     ca6:	call	0x194	; 0x194 <eeprom_read>
     caa:	sts	0x0115, r24	; 0x800115 <defrost_counter>
     cae:	ldi	r24, 0x03	; 3
     cb0:	call	0x194	; 0x194 <eeprom_read>
     cb4:	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     cb8:	lds	r24, 0x0125	; 0x800125 <state_flags>
     cbc:	andi	r24, 0xFD	; 253
     cbe:	sts	0x0125, r24	; 0x800125 <state_flags>
     cc2:	lds	r24, 0x0123	; 0x800123 <service_flags>
     cc6:	sbrc	r24, 0
     cc8:	rjmp	.+526    	; 0xed8 <main+0x6a2>
     cca:	lds	r24, 0x0122	; 0x800122 <sensor_status>
     cce:	sbrc	r24, 3
     cd0:	rjmp	.+3968   	; 0x1c52 <main+0x141c>
     cd2:	ldi	r24, 0x1F	; 31
     cd4:	sts	0x0104, r24	; 0x800104 <disp_seg>
     cd8:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     cdc:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     ce0:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     ce4:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     ce8:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     cec:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     cf0:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     cf4:	sts	0x0106, r15	; 0x800106 <disp_seg+0x2>
     cf8:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     cfc:	cpi	r24, 0x02	; 2
     cfe:	brne	.+2      	; 0xd02 <main+0x4cc>
     d00:	rjmp	.+3814   	; 0x1be8 <main+0x13b2>
     d02:	cpi	r24, 0x03	; 3
     d04:	brne	.+2      	; 0xd08 <main+0x4d2>
     d06:	rjmp	.+3814   	; 0x1bee <main+0x13b8>
     d08:	cpi	r24, 0x01	; 1
     d0a:	breq	.+2      	; 0xd0e <main+0x4d8>
     d0c:	rjmp	.+3816   	; 0x1bf6 <main+0x13c0>
     d0e:	ldi	r24, 0xDD	; 221
     d10:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     d14:	lds	r24, 0x0125	; 0x800125 <state_flags>
     d18:	sbrs	r24, 1
     d1a:	rjmp	.+6      	; 0xd22 <main+0x4ec>
     d1c:	ldi	r24, 0x1D	; 29
     d1e:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     d22:	lds	r24, 0x0122	; 0x800122 <sensor_status>
     d26:	sbrs	r24, 2
     d28:	rjmp	.+6      	; 0xd30 <main+0x4fa>
     d2a:	ldi	r24, 0x1E	; 30
     d2c:	sts	0x0104, r24	; 0x800104 <disp_seg>
     d30:	lds	r24, 0x0125	; 0x800125 <state_flags>
     d34:	sbrs	r24, 0
     d36:	rjmp	.+6      	; 0xd3e <main+0x508>
     d38:	ldi	r24, 0x1C	; 28
     d3a:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     d3e:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     d42:	cpi	r24, 0x02	; 2
     d44:	brne	.+2      	; 0xd48 <main+0x512>
     d46:	rjmp	.+3766   	; 0x1bfe <main+0x13c8>
     d48:	cpi	r24, 0x03	; 3
     d4a:	brne	.+2      	; 0xd4e <main+0x518>
     d4c:	rjmp	.+3778   	; 0x1c10 <main+0x13da>
     d4e:	cpi	r24, 0x01	; 1
     d50:	breq	.+2      	; 0xd54 <main+0x51e>
     d52:	rjmp	.+3810   	; 0x1c36 <main+0x1400>
     d54:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     d58:	ori	r24, 0x10	; 16
     d5a:	sts	0x0104, r24	; 0x800104 <disp_seg>
     d5e:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     d62:	andi	r24, 0xEF	; 239
     d64:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     d68:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     d6c:	ori	r24, 0x10	; 16
     d6e:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     d72:	sts	0x0105, r15	; 0x800105 <disp_seg+0x1>
     d76:	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     d7a:	cpi	r24, 0x01	; 1
     d7c:	breq	.+2      	; 0xd80 <main+0x54a>
     d7e:	rjmp	.+3934   	; 0x1cde <main+0x14a8>
     d80:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     d84:	sbrs	r24, 3
     d86:	rjmp	.+10     	; 0xd92 <main+0x55c>
     d88:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     d8c:	ori	r24, 0xE0	; 224
     d8e:	sts	0x0104, r24	; 0x800104 <disp_seg>
     d92:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     d96:	sbrs	r24, 2
     d98:	rjmp	.+10     	; 0xda4 <main+0x56e>
     d9a:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     d9e:	ori	r24, 0xE0	; 224
     da0:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     da4:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     da8:	sbrs	r24, 0
     daa:	rjmp	.+10     	; 0xdb6 <main+0x580>
     dac:	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     db0:	ori	r24, 0xE0	; 224
     db2:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     db6:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     dba:	sbrs	r24, 4
     dbc:	rjmp	.+10     	; 0xdc8 <main+0x592>
     dbe:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     dc2:	ori	r24, 0xE0	; 224
     dc4:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     dc8:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     dcc:	sbrs	r24, 7
     dce:	rjmp	.+10     	; 0xdda <main+0x5a4>
     dd0:	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     dd4:	ori	r24, 0xE0	; 224
     dd6:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     dda:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     dde:	and	r24, r24
     de0:	breq	.+18     	; 0xdf4 <main+0x5be>
     de2:	lds	r24, 0x0125	; 0x800125 <state_flags>
     de6:	sbrc	r24, 2
     de8:	rjmp	.+10     	; 0xdf4 <main+0x5be>
     dea:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     dee:	andi	r24, 0x21	; 33
     df0:	brne	.+2      	; 0xdf4 <main+0x5be>
     df2:	rjmp	.+3878   	; 0x1d1a <main+0x14e4>
     df4:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     df8:	ori	r24, 0x02	; 2
     dfa:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     dfe:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e02:	sbrs	r24, 5
     e04:	rjmp	.+3868   	; 0x1d22 <main+0x14ec>
     e06:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     e0a:	andi	r24, 0xFB	; 251
     e0c:	sts	0x0104, r24	; 0x800104 <disp_seg>
     e10:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     e14:	ori	r24, 0x08	; 8
     e16:	sts	0x0104, r24	; 0x800104 <disp_seg>
     e1a:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     e1e:	ori	r24, 0x08	; 8
     e20:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     e24:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     e28:	ori	r24, 0x08	; 8
     e2a:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     e2e:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     e32:	ori	r24, 0x08	; 8
     e34:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     e38:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e3c:	sbrc	r24, 0
     e3e:	rjmp	.+3818   	; 0x1d2a <main+0x14f4>
     e40:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     e44:	ori	r24, 0x04	; 4
     e46:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     e4a:	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     e4e:	ori	r24, 0x08	; 8
     e50:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     e54:	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     e58:	ori	r24, 0x08	; 8
     e5a:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     e5e:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     e62:	ori	r24, 0x08	; 8
     e64:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     e68:	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     e6c:	ori	r24, 0x08	; 8
     e6e:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     e72:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e76:	andi	r24, 0x21	; 33
     e78:	cpi	r24, 0x21	; 33
     e7a:	breq	.+2      	; 0xe7e <main+0x648>
     e7c:	rjmp	.+3764   	; 0x1d32 <main+0x14fc>
     e7e:	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     e82:	cpi	r24, 0x02	; 2
     e84:	breq	.+2      	; 0xe88 <main+0x652>
     e86:	rjmp	.+3754   	; 0x1d32 <main+0x14fc>
     e88:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     e8c:	andi	r24, 0xF3	; 243
     e8e:	sts	0x0104, r24	; 0x800104 <disp_seg>
     e92:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     e96:	ori	r24, 0x08	; 8
     e98:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     e9c:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     ea0:	ori	r24, 0x08	; 8
     ea2:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     ea6:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     eaa:	andi	r24, 0xF3	; 243
     eac:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     eb0:	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     eb4:	andi	r24, 0xF7	; 247
     eb6:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     eba:	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     ebe:	andi	r24, 0xF7	; 247
     ec0:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     ec4:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     ec8:	ori	r24, 0x08	; 8
     eca:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     ece:	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     ed2:	ori	r24, 0x08	; 8
     ed4:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     ed8:	lds	r24, 0x0104	; 0x800104 <disp_seg>
     edc:	sts	0x00AE, r24	; 0x8000ae <btn_scan_lo>
     ee0:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     ee4:	sts	0x00AD, r24	; 0x8000ad <btn_scan_hi>
     ee8:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     eec:	sts	0x00A7, r24	; 0x8000a7 <btn_state>
     ef0:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     ef4:	sts	0x00A8, r24	; 0x8000a8 <btn_state+0x1>
     ef8:	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     efc:	sts	0x00A9, r24	; 0x8000a9 <btn_state+0x2>
     f00:	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     f04:	sts	0x00AA, r24	; 0x8000aa <btn_state+0x3>
     f08:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     f0c:	sts	0x00AB, r24	; 0x8000ab <btn_state+0x4>
     f10:	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     f14:	sts	0x00AC, r24	; 0x8000ac <btn_state+0x5>
     f18:	lds	r24, 0x012A	; 0x80012a <event_flags>
     f1c:	sbrc	r24, 0
     f1e:	rjmp	.+4      	; 0xf24 <main+0x6ee>
     f20:	jmp	0x1f96	; 0x1f96 <main+0x1760>
     f24:	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     f28:	subi	r24, 0xFF	; 255
     f2a:	sts	0x00E2, r24	; 0x8000e2 <sec_cnt>
     f2e:	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     f32:	and	r24, r24
     f34:	breq	.+10     	; 0xf40 <main+0x70a>
     f36:	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     f3a:	subi	r24, 0x01	; 1
     f3c:	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     f40:	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     f44:	cpse	r24, r1
     f46:	rjmp	.+3622   	; 0x1d6e <main+0x1538>
     f48:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     f4c:	andi	r24, 0x21	; 33
     f4e:	breq	.+6      	; 0xf56 <main+0x720>
     f50:	ldi	r24, 0x02	; 2
     f52:	sts	0x00BD, r24	; 0x8000bd <defrost_tmr4>
     f56:	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     f5a:	cpse	r24, r1
     f5c:	rjmp	.+3608   	; 0x1d76 <main+0x1540>
     f5e:	ldi	r24, 0x01	; 1
     f60:	sts	0x009B, r24	; 0x80009b <buzzer_timer>
     f64:	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     f68:	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     f6c:	or	r24, r25
     f6e:	breq	.+18     	; 0xf82 <main+0x74c>
     f70:	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     f74:	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     f78:	sbiw	r24, 0x01	; 1
     f7a:	sts	0x00D0, r25	; 0x8000d0 <timer_16_a+0x1>
     f7e:	sts	0x00CF, r24	; 0x8000cf <timer_16_a>
     f82:	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     f86:	sbrs	r24, 0
     f88:	rjmp	.+3572   	; 0x1d7e <main+0x1548>
     f8a:	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     f8e:	cpi	r24, 0xFF	; 255
     f90:	brne	.+2      	; 0xf94 <main+0x75e>
     f92:	rjmp	.+3562   	; 0x1d7e <main+0x1548>
     f94:	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     f98:	subi	r24, 0xFF	; 255
     f9a:	sts	0x00A6, r24	; 0x8000a6 <btn1_hold_timer>
     f9e:	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     fa2:	sbrs	r24, 1
     fa4:	rjmp	.+3550   	; 0x1d84 <main+0x154e>
     fa6:	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     faa:	cpi	r24, 0xFF	; 255
     fac:	brne	.+2      	; 0xfb0 <main+0x77a>
     fae:	rjmp	.+3540   	; 0x1d84 <main+0x154e>
     fb0:	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     fb4:	subi	r24, 0xFF	; 255
     fb6:	sts	0x00A5, r24	; 0x8000a5 <btn2_hold_timer>
     fba:	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     fbe:	and	r24, r24
     fc0:	breq	.+10     	; 0xfcc <main+0x796>
     fc2:	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     fc6:	subi	r24, 0x01	; 1
     fc8:	sts	0x00BB, r24	; 0x8000bb <defrost_lock_cnt>
     fcc:	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     fd0:	cpi	r24, 0xFF	; 255
     fd2:	breq	.+10     	; 0xfde <main+0x7a8>
     fd4:	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     fd8:	subi	r24, 0xFF	; 255
     fda:	sts	0x00A2, r24	; 0x8000a2 <test_hold_cnt>
     fde:	lds	r24, 0x0123	; 0x800123 <service_flags>
     fe2:	sbrs	r24, 0
     fe4:	rjmp	.+10     	; 0xff0 <main+0x7ba>
     fe6:	lds	r24, 0x00A3	; 0x8000a3 <test_elapsed>
     fea:	subi	r24, 0xFF	; 255
     fec:	sts	0x00A3, r24	; 0x8000a3 <test_elapsed>
     ff0:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     ff4:	andi	r24, 0x06	; 6
     ff6:	cpi	r24, 0x02	; 2
     ff8:	brne	.+14     	; 0x1008 <main+0x7d2>
     ffa:	lds	r24, 0x00DA	; 0x8000da <door_flags>
     ffe:	ori	r24, 0x04	; 4
    1000:	sts	0x00DA, r24	; 0x8000da <door_flags>
    1004:	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1008:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    100c:	sbrc	r24, 2
    100e:	rjmp	.+58     	; 0x104a <main+0x814>
    1010:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1014:	sbrs	r24, 0
    1016:	rjmp	.+50     	; 0x104a <main+0x814>
    1018:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    101c:	sbrc	r24, 2
    101e:	rjmp	.+42     	; 0x104a <main+0x814>
    1020:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1024:	sbrc	r24, 2
    1026:	rjmp	.+34     	; 0x104a <main+0x814>
    1028:	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    102c:	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    1030:	sbiw	r24, 0x07	; 7
    1032:	brcs	.+22     	; 0x104a <main+0x814>
    1034:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1038:	ori	r24, 0x04	; 4
    103a:	sts	0x00DA, r24	; 0x8000da <door_flags>
    103e:	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1042:	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    1046:	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    104a:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    104e:	sbrc	r24, 2
    1050:	rjmp	.+3384   	; 0x1d8a <main+0x1554>
    1052:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1056:	sbrs	r24, 0
    1058:	rjmp	.+3376   	; 0x1d8a <main+0x1554>
    105a:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    105e:	sbrc	r24, 2
    1060:	rjmp	.+3368   	; 0x1d8a <main+0x1554>
    1062:	ldi	r24, 0x32	; 50
    1064:	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
    1068:	ldi	r24, 0x04	; 4
    106a:	sts	0x010E, r24	; 0x80010e <timing_param_1>
    106e:	ldi	r24, 0x08	; 8
    1070:	sts	0x010D, r24	; 0x80010d <timing_param_2>
    1074:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1078:	sbrs	r24, 2
    107a:	rjmp	.+32     	; 0x109c <main+0x866>
    107c:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1080:	sbrs	r24, 0
    1082:	rjmp	.+24     	; 0x109c <main+0x866>
    1084:	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1088:	cpi	r24, 0x19	; 25
    108a:	brcs	.+16     	; 0x109c <main+0x866>
    108c:	ldi	r24, 0x02	; 2
    108e:	sts	0x010C, r24	; 0x80010c <defrost_flag_2>
    1092:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1096:	ori	r24, 0x08	; 8
    1098:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    109c:	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
    10a0:	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
    10a4:	or	r24, r25
    10a6:	breq	.+26     	; 0x10c2 <main+0x88c>
    10a8:	lds	r24, 0x0111	; 0x800111 <output_state>
    10ac:	sbrs	r24, 0
    10ae:	rjmp	.+18     	; 0x10c2 <main+0x88c>
    10b0:	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
    10b4:	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
    10b8:	sbiw	r24, 0x01	; 1
    10ba:	sts	0x00CC, r25	; 0x8000cc <timer_16_c+0x1>
    10be:	sts	0x00CB, r24	; 0x8000cb <timer_16_c>
    10c2:	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    10c6:	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    10ca:	or	r24, r25
    10cc:	breq	.+18     	; 0x10e0 <main+0x8aa>
    10ce:	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    10d2:	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    10d6:	sbiw	r24, 0x01	; 1
    10d8:	sts	0x00CA, r25	; 0x8000ca <timer_16_d+0x1>
    10dc:	sts	0x00C9, r24	; 0x8000c9 <timer_16_d>
    10e0:	lds	r24, 0x0111	; 0x800111 <output_state>
    10e4:	sbrc	r24, 0
    10e6:	rjmp	.+3250   	; 0x1d9a <main+0x1564>
    10e8:	ldi	r24, 0x0A	; 10
    10ea:	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
    10ee:	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    10f2:	cpse	r24, r1
    10f4:	rjmp	.+3242   	; 0x1da0 <main+0x156a>
    10f6:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    10fa:	ori	r24, 0x40	; 64
    10fc:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1100:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1104:	sbrc	r24, 1
    1106:	rjmp	.+3232   	; 0x1da8 <main+0x1572>
    1108:	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    110c:	cpi	r24, 0x54	; 84
    110e:	brcs	.+18     	; 0x1122 <main+0x8ec>
    1110:	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    1114:	lds	r25, 0x00C2	; 0x8000c2 <uptime_lo>
    1118:	subi	r24, 0x54	; 84
    111a:	cpi	r25, 0x60	; 96
    111c:	brcc	.+40     	; 0x1146 <main+0x910>
    111e:	cpi	r24, 0x01	; 1
    1120:	brcc	.+36     	; 0x1146 <main+0x910>
    1122:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1126:	sbrc	r24, 2
    1128:	rjmp	.+28     	; 0x1146 <main+0x910>
    112a:	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
    112e:	subi	r24, 0xFF	; 255
    1130:	sts	0x00C2, r24	; 0x8000c2 <uptime_lo>
    1134:	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
    1138:	cpse	r24, r1
    113a:	rjmp	.+10     	; 0x1146 <main+0x910>
    113c:	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    1140:	subi	r24, 0xFF	; 255
    1142:	sts	0x00C1, r24	; 0x8000c1 <uptime_hi>
    1146:	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    114a:	sbrs	r24, 0
    114c:	rjmp	.+10     	; 0x1158 <main+0x922>
    114e:	lds	r24, 0x012A	; 0x80012a <event_flags>
    1152:	ori	r24, 0x10	; 16
    1154:	sts	0x012A, r24	; 0x80012a <event_flags>
    1158:	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    115c:	cpse	r24, r1
    115e:	rjmp	.+3176   	; 0x1dc8 <main+0x1592>
    1160:	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    1164:	andi	r24, 0xDF	; 223
    1166:	sts	0x00A0, r24	; 0x8000a0 <flags_0202>
    116a:	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    116e:	cpi	r24, 0x1E	; 30
    1170:	brcs	.+18     	; 0x1184 <main+0x94e>
    1172:	lds	r24, 0x0123	; 0x800123 <service_flags>
    1176:	sbrc	r24, 0
    1178:	rjmp	.+10     	; 0x1184 <main+0x94e>
    117a:	lds	r24, 0x0123	; 0x800123 <service_flags>
    117e:	ori	r24, 0x02	; 2
    1180:	sts	0x0123, r24	; 0x800123 <service_flags>
    1184:	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    1188:	cpi	r24, 0x3C	; 60
    118a:	brcc	.+2      	; 0x118e <main+0x958>
    118c:	rjmp	.+3474   	; 0x1f20 <main+0x16ea>
    118e:	sts	0x00E2, r1	; 0x8000e2 <sec_cnt>
    1192:	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1196:	subi	r24, 0xFF	; 255
    1198:	sts	0x00E1, r24	; 0x8000e1 <min_cnt>
    119c:	lds	r24, 0x0122	; 0x800122 <sensor_status>
    11a0:	sbrs	r24, 2
    11a2:	rjmp	.+18     	; 0x11b6 <main+0x980>
    11a4:	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    11a8:	cpi	r24, 0x0F	; 15
    11aa:	brcc	.+10     	; 0x11b6 <main+0x980>
    11ac:	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    11b0:	subi	r24, 0xFF	; 255
    11b2:	sts	0x009D, r24	; 0x80009d <start_delay_15>
    11b6:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    11ba:	sbrc	r24, 3
    11bc:	rjmp	.+3090   	; 0x1dd0 <main+0x159a>
    11be:	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    11c2:	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    11c6:	cpi	r24, 0x3C	; 60
    11c8:	brcs	.+2      	; 0x11cc <main+0x996>
    11ca:	rjmp	.+3088   	; 0x1ddc <main+0x15a6>
    11cc:	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    11d0:	subi	r24, 0xFF	; 255
    11d2:	sts	0x00B7, r24	; 0x8000b7 <defrost_accum_min>
    11d6:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    11da:	and	r24, r24
    11dc:	breq	.+10     	; 0x11e8 <main+0x9b2>
    11de:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    11e2:	subi	r24, 0x01	; 1
    11e4:	sts	0x00FC, r24	; 0x8000fc <defrost_work_state>
    11e8:	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    11ec:	and	r24, r24
    11ee:	brne	.+2      	; 0x11f2 <main+0x9bc>
    11f0:	rjmp	.+3080   	; 0x1dfa <main+0x15c4>
    11f2:	lds	r24, 0x0111	; 0x800111 <output_state>
    11f6:	sbrc	r24, 0
    11f8:	rjmp	.+3072   	; 0x1dfa <main+0x15c4>
    11fa:	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    11fe:	subi	r24, 0x01	; 1
    1200:	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
    1204:	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1208:	and	r24, r24
    120a:	breq	.+18     	; 0x121e <main+0x9e8>
    120c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1210:	sbrs	r24, 0
    1212:	rjmp	.+10     	; 0x121e <main+0x9e8>
    1214:	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1218:	subi	r24, 0x01	; 1
    121a:	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
    121e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1222:	sbrc	r24, 0
    1224:	rjmp	.+3066   	; 0x1e20 <main+0x15ea>
    1226:	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    122a:	and	r24, r24
    122c:	breq	.+10     	; 0x1238 <main+0xa02>
    122e:	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    1232:	subi	r24, 0x01	; 1
    1234:	sts	0x00D3, r24	; 0x8000d3 <door_close_cnt4>
    1238:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    123c:	sbrc	r24, 2
    123e:	rjmp	.+44     	; 0x126c <main+0xa36>
    1240:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1244:	sbrc	r24, 6
    1246:	rjmp	.+36     	; 0x126c <main+0xa36>
    1248:	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    124c:	and	r24, r24
    124e:	breq	.+10     	; 0x125a <main+0xa24>
    1250:	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    1254:	subi	r24, 0x01	; 1
    1256:	sts	0x00C0, r24	; 0x8000c0 <defrost_tmr1>
    125a:	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    125e:	and	r24, r24
    1260:	breq	.+10     	; 0x126c <main+0xa36>
    1262:	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    1266:	subi	r24, 0x01	; 1
    1268:	sts	0x00BE, r24	; 0x8000be <defrost_tmr3>
    126c:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1270:	sbrs	r24, 0
    1272:	rjmp	.+3010   	; 0x1e36 <main+0x1600>
    1274:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1278:	cpi	r24, 0x30	; 48
    127a:	brcs	.+2      	; 0x127e <main+0xa48>
    127c:	rjmp	.+3000   	; 0x1e36 <main+0x1600>
    127e:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1282:	sbrc	r24, 2
    1284:	rjmp	.+2992   	; 0x1e36 <main+0x1600>
    1286:	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    128a:	and	r24, r24
    128c:	breq	.+10     	; 0x1298 <main+0xa62>
    128e:	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1292:	subi	r24, 0x01	; 1
    1294:	sts	0x00BF, r24	; 0x8000bf <defrost_tmr2>
    1298:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    129c:	sbrs	r24, 5
    129e:	rjmp	.+2972   	; 0x1e3c <main+0x1606>
    12a0:	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
    12a4:	cpi	r24, 0x85	; 133
    12a6:	brcs	.+2      	; 0x12aa <main+0xa74>
    12a8:	rjmp	.+2962   	; 0x1e3c <main+0x1606>
    12aa:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    12ae:	sbrc	r24, 2
    12b0:	rjmp	.+2954   	; 0x1e3c <main+0x1606>
    12b2:	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    12b6:	and	r24, r24
    12b8:	breq	.+10     	; 0x12c4 <main+0xa8e>
    12ba:	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    12be:	subi	r24, 0x01	; 1
    12c0:	sts	0x00BC, r24	; 0x8000bc <defrost_tmr5>
    12c4:	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    12c8:	and	r24, r24
    12ca:	breq	.+18     	; 0x12de <main+0xaa8>
    12cc:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    12d0:	andi	r24, 0x09	; 9
    12d2:	breq	.+10     	; 0x12de <main+0xaa8>
    12d4:	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    12d8:	subi	r24, 0x01	; 1
    12da:	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    12de:	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    12e2:	and	r24, r24
    12e4:	breq	.+18     	; 0x12f8 <main+0xac2>
    12e6:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    12ea:	andi	r24, 0x09	; 9
    12ec:	breq	.+10     	; 0x12f8 <main+0xac2>
    12ee:	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    12f2:	subi	r24, 0x01	; 1
    12f4:	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    12f8:	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    12fc:	cpi	r24, 0x01	; 1
    12fe:	breq	.+2      	; 0x1302 <main+0xacc>
    1300:	rjmp	.+2880   	; 0x1e42 <main+0x160c>
    1302:	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
    1306:	ldi	r24, 0x1A	; 26
    1308:	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    130c:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1310:	sbrs	r24, 2
    1312:	rjmp	.+2872   	; 0x1e4c <main+0x1616>
    1314:	sts	0x00FB, r1	; 0x8000fb <alarm_blink_phase>
    1318:	ldi	r24, 0x24	; 36
    131a:	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    131e:	rjmp	.+2860   	; 0x1e4c <main+0x1616>
    1320:	lds	r24, 0x0111	; 0x800111 <output_state>
    1324:	ori	r24, 0x01	; 1
    1326:	rjmp	.-2224   	; 0xa78 <main+0x242>
    1328:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    132c:	sbrc	r24, 7
    132e:	rjmp	.-2138   	; 0xad6 <main+0x2a0>
    1330:	lds	r24, 0x0111	; 0x800111 <output_state>
    1334:	andi	r24, 0xFE	; 254
    1336:	sts	0x0111, r24	; 0x800111 <output_state>
    133a:	sts	0x00D4, r15	; 0x8000d4 <door_close_cnt3>
    133e:	sts	0x00D6, r10	; 0x8000d6 <door_close_cnt1>
    1342:	sts	0x00D5, r13	; 0x8000d5 <door_close_cnt2>
    1346:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    134a:	andi	r24, 0xEF	; 239
    134c:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1350:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1354:	ori	r24, 0x80	; 128
    1356:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    135a:	rjmp	.-2182   	; 0xad6 <main+0x2a0>
    135c:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1360:	sbrc	r24, 2
    1362:	rjmp	.+856    	; 0x16bc <main+0xe86>
    1364:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1368:	andi	r24, 0x09	; 9
    136a:	breq	.+2      	; 0x136e <main+0xb38>
    136c:	rjmp	.+1586   	; 0x19a0 <main+0x116a>
    136e:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1372:	sbrc	r24, 0
    1374:	rjmp	.+504    	; 0x156e <main+0xd38>
    1376:	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    137a:	subi	r25, 0x16	; 22
    137c:	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1380:	subi	r24, 0x11	; 17
    1382:	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    1386:	cp	r18, r25
    1388:	brcc	.+20     	; 0x139e <main+0xb68>
    138a:	lds	r25, 0x0125	; 0x800125 <state_flags>
    138e:	ori	r25, 0x08	; 8
    1390:	sts	0x0125, r25	; 0x800125 <state_flags>
    1394:	lds	r25, 0x0111	; 0x800111 <output_state>
    1398:	ori	r25, 0x20	; 32
    139a:	sts	0x0111, r25	; 0x800111 <output_state>
    139e:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    13a2:	cp	r24, r25
    13a4:	brcc	.+28     	; 0x13c2 <main+0xb8c>
    13a6:	lds	r24, 0x0125	; 0x800125 <state_flags>
    13aa:	sbrs	r24, 3
    13ac:	rjmp	.+20     	; 0x13c2 <main+0xb8c>
    13ae:	lds	r24, 0x0125	; 0x800125 <state_flags>
    13b2:	andi	r24, 0xF7	; 247
    13b4:	sts	0x0125, r24	; 0x800125 <state_flags>
    13b8:	lds	r24, 0x0111	; 0x800111 <output_state>
    13bc:	andi	r24, 0xDF	; 223
    13be:	sts	0x0111, r24	; 0x800111 <output_state>
    13c2:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    13c6:	sbrc	r24, 0
    13c8:	rjmp	.+426    	; 0x1574 <main+0xd3e>
    13ca:	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    13ce:	subi	r25, 0x0C	; 12
    13d0:	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    13d4:	subi	r24, 0x07	; 7
    13d6:	lds	r18, 0x00DA	; 0x8000da <door_flags>
    13da:	sbrc	r18, 2
    13dc:	rjmp	.+50     	; 0x1410 <main+0xbda>
    13de:	lds	r18, 0x009C	; 0x80009c <sensor_valid_flags>
    13e2:	sbrs	r18, 0
    13e4:	rjmp	.+42     	; 0x1410 <main+0xbda>
    13e6:	lds	r18, 0x0124	; 0x800124 <defrost_flags>
    13ea:	sbrc	r18, 5
    13ec:	rjmp	.+34     	; 0x1410 <main+0xbda>
    13ee:	lds	r18, 0x0111	; 0x800111 <output_state>
    13f2:	sbrs	r18, 0
    13f4:	rjmp	.+26     	; 0x1410 <main+0xbda>
    13f6:	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    13fa:	cp	r18, r25
    13fc:	brcs	.+18     	; 0x1410 <main+0xbda>
    13fe:	lds	r25, 0x0126	; 0x800126 <alarm_flags>
    1402:	cpse	r25, r1
    1404:	rjmp	.+10     	; 0x1410 <main+0xbda>
    1406:	lds	r25, 0x0124	; 0x800124 <defrost_flags>
    140a:	ori	r25, 0x02	; 2
    140c:	sts	0x0124, r25	; 0x800124 <defrost_flags>
    1410:	lds	r25, 0x0111	; 0x800111 <output_state>
    1414:	sbrs	r25, 0
    1416:	rjmp	.+354    	; 0x157a <main+0xd44>
    1418:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    141c:	cp	r24, r25
    141e:	brcs	.+2      	; 0x1422 <main+0xbec>
    1420:	rjmp	.+344    	; 0x157a <main+0xd44>
    1422:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1426:	andi	r24, 0xFD	; 253
    1428:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    142c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1430:	andi	r24, 0xEF	; 239
    1432:	sts	0x0111, r24	; 0x800111 <output_state>
    1436:	sts	0x00C6, r29	; 0x8000c6 <comp_timer_16+0x1>
    143a:	sts	0x00C5, r28	; 0x8000c5 <comp_timer_16>
    143e:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1442:	sbrs	r24, 0
    1444:	rjmp	.+108    	; 0x14b2 <main+0xc7c>
    1446:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    144a:	sbrc	r24, 1
    144c:	rjmp	.+100    	; 0x14b2 <main+0xc7c>
    144e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1452:	andi	r24, 0x13	; 19
    1454:	cpi	r24, 0x10	; 16
    1456:	brne	.+40     	; 0x1480 <main+0xc4a>
    1458:	lds	r24, 0x009F	; 0x80009f <comp_flags>
    145c:	sbrc	r24, 7
    145e:	rjmp	.+370    	; 0x15d2 <main+0xd9c>
    1460:	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1464:	ori	r24, 0x80	; 128
    1466:	sts	0x009F, r24	; 0x80009f <comp_flags>
    146a:	lds	r24, 0x0111	; 0x800111 <output_state>
    146e:	ori	r24, 0x02	; 2
    1470:	sts	0x0111, r24	; 0x800111 <output_state>
    1474:	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    1478:	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    147c:	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1480:	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1484:	sbrc	r24, 7
    1486:	rjmp	.+42     	; 0x14b2 <main+0xc7c>
    1488:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    148c:	sbrc	r24, 1
    148e:	rjmp	.+34     	; 0x14b2 <main+0xc7c>
    1490:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1494:	sbrc	r24, 0
    1496:	rjmp	.+26     	; 0x14b2 <main+0xc7c>
    1498:	lds	r24, 0x0111	; 0x800111 <output_state>
    149c:	sbrc	r24, 1
    149e:	rjmp	.+18     	; 0x14b2 <main+0xc7c>
    14a0:	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    14a4:	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    14a8:	adiw	r24, 0x01	; 1
    14aa:	sts	0x00C6, r25	; 0x8000c6 <comp_timer_16+0x1>
    14ae:	sts	0x00C5, r24	; 0x8000c5 <comp_timer_16>
    14b2:	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    14b6:	and	r24, r24
    14b8:	breq	.+46     	; 0x14e8 <main+0xcb2>
    14ba:	lds	r24, 0x0111	; 0x800111 <output_state>
    14be:	andi	r24, 0x12	; 18
    14c0:	cpi	r24, 0x10	; 16
    14c2:	brne	.+36     	; 0x14e8 <main+0xcb2>
    14c4:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    14c8:	sbrc	r24, 1
    14ca:	rjmp	.+28     	; 0x14e8 <main+0xcb2>
    14cc:	lds	r24, 0x0111	; 0x800111 <output_state>
    14d0:	sbrc	r24, 0
    14d2:	rjmp	.+20     	; 0x14e8 <main+0xcb2>
    14d4:	lds	r24, 0x0111	; 0x800111 <output_state>
    14d8:	ori	r24, 0x02	; 2
    14da:	sts	0x0111, r24	; 0x800111 <output_state>
    14de:	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    14e2:	subi	r24, 0x01	; 1
    14e4:	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    14e8:	lds	r24, 0x0127	; 0x800127 <mode_flags>
    14ec:	sbrc	r24, 0
    14ee:	rjmp	.+1122   	; 0x1952 <main+0x111c>
    14f0:	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    14f4:	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    14f8:	cpi	r24, 0xE0	; 224
    14fa:	cpc	r25, r1
    14fc:	brcs	.+48     	; 0x152e <main+0xcf8>
    14fe:	lds	r24, 0x0111	; 0x800111 <output_state>
    1502:	andi	r24, 0x12	; 18
    1504:	cpi	r24, 0x10	; 16
    1506:	brne	.+38     	; 0x152e <main+0xcf8>
    1508:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    150c:	sbrc	r24, 1
    150e:	rjmp	.+30     	; 0x152e <main+0xcf8>
    1510:	lds	r24, 0x0111	; 0x800111 <output_state>
    1514:	sbrc	r24, 0
    1516:	rjmp	.+22     	; 0x152e <main+0xcf8>
    1518:	lds	r24, 0x0111	; 0x800111 <output_state>
    151c:	ori	r24, 0x02	; 2
    151e:	sts	0x0111, r24	; 0x800111 <output_state>
    1522:	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    1526:	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    152a:	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    152e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1532:	sbrs	r24, 4
    1534:	rjmp	.+36     	; 0x155a <main+0xd24>
    1536:	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    153a:	and	r24, r24
    153c:	breq	.+28     	; 0x155a <main+0xd24>
    153e:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1542:	sbrc	r24, 1
    1544:	rjmp	.+20     	; 0x155a <main+0xd24>
    1546:	lds	r24, 0x0111	; 0x800111 <output_state>
    154a:	andi	r24, 0x03	; 3
    154c:	cpi	r24, 0x03	; 3
    154e:	brne	.+10     	; 0x155a <main+0xd24>
    1550:	lds	r24, 0x0111	; 0x800111 <output_state>
    1554:	andi	r24, 0xFD	; 253
    1556:	sts	0x0111, r24	; 0x800111 <output_state>
    155a:	lds	r24, 0x0111	; 0x800111 <output_state>
    155e:	sbrs	r24, 1
    1560:	rjmp	.+128    	; 0x15e2 <main+0xdac>
    1562:	lds	r24, 0x0111	; 0x800111 <output_state>
    1566:	andi	r24, 0xFE	; 254
    1568:	sts	0x0111, r24	; 0x800111 <output_state>
    156c:	rjmp	.+116    	; 0x15e2 <main+0xdac>
    156e:	ldi	r24, 0xF3	; 243
    1570:	ldi	r25, 0xEE	; 238
    1572:	rjmp	.-498    	; 0x1382 <main+0xb4c>
    1574:	ldi	r24, 0xFD	; 253
    1576:	ldi	r25, 0xF8	; 248
    1578:	rjmp	.-420    	; 0x13d6 <main+0xba0>
    157a:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    157e:	sbrc	r24, 4
    1580:	rjmp	.+48     	; 0x15b2 <main+0xd7c>
    1582:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1586:	ori	r24, 0x02	; 2
    1588:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    158c:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1590:	andi	r24, 0xEF	; 239
    1592:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1596:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    159a:	sbrs	r24, 1
    159c:	rjmp	.-352    	; 0x143e <main+0xc08>
    159e:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    15a2:	sbrc	r24, 3
    15a4:	rjmp	.+36     	; 0x15ca <main+0xd94>
    15a6:	lds	r24, 0x0111	; 0x800111 <output_state>
    15aa:	ori	r24, 0x10	; 16
    15ac:	sts	0x0111, r24	; 0x800111 <output_state>
    15b0:	rjmp	.-372    	; 0x143e <main+0xc08>
    15b2:	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    15b6:	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    15ba:	or	r24, r25
    15bc:	breq	.-60     	; 0x1582 <main+0xd4c>
    15be:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    15c2:	andi	r24, 0xFD	; 253
    15c4:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    15c8:	rjmp	.-52     	; 0x1596 <main+0xd60>
    15ca:	lds	r24, 0x0111	; 0x800111 <output_state>
    15ce:	andi	r24, 0xEF	; 239
    15d0:	rjmp	.-38     	; 0x15ac <main+0xd76>
    15d2:	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    15d6:	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    15da:	cpi	r24, 0x78	; 120
    15dc:	cpc	r25, r1
    15de:	brcs	.+2      	; 0x15e2 <main+0xdac>
    15e0:	rjmp	.-354    	; 0x1480 <main+0xc4a>
    15e2:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    15e6:	sbrs	r24, 0
    15e8:	rjmp	.+58     	; 0x1624 <main+0xdee>
    15ea:	sts	0x00D0, r1	; 0x8000d0 <timer_16_a+0x1>
    15ee:	sts	0x00CF, r1	; 0x8000cf <timer_16_a>
    15f2:	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    15f6:	and	r24, r24
    15f8:	breq	.+24     	; 0x1612 <main+0xddc>
    15fa:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    15fe:	cpi	r24, 0x30	; 48
    1600:	brcc	.+34     	; 0x1624 <main+0xdee>
    1602:	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1606:	cpse	r24, r1
    1608:	rjmp	.+26     	; 0x1624 <main+0xdee>
    160a:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    160e:	andi	r24, 0x09	; 9
    1610:	brne	.+18     	; 0x1624 <main+0xdee>
    1612:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1616:	andi	r24, 0xFE	; 254
    1618:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    161c:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1620:	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    1624:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1628:	sbrs	r24, 0
    162a:	rjmp	.+58     	; 0x1666 <main+0xe30>
    162c:	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    1630:	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    1634:	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    1638:	and	r24, r24
    163a:	breq	.+24     	; 0x1654 <main+0xe1e>
    163c:	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    1640:	cpi	r24, 0x30	; 48
    1642:	brcc	.+34     	; 0x1666 <main+0xe30>
    1644:	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1648:	cpse	r24, r1
    164a:	rjmp	.+26     	; 0x1666 <main+0xe30>
    164c:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1650:	andi	r24, 0x09	; 9
    1652:	brne	.+18     	; 0x1666 <main+0xe30>
    1654:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1658:	andi	r24, 0xEF	; 239
    165a:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    165e:	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1662:	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    1666:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    166a:	andi	r24, 0x0C	; 12
    166c:	brne	.+78     	; 0x16bc <main+0xe86>
    166e:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1672:	sbrc	r24, 5
    1674:	rjmp	.+70     	; 0x16bc <main+0xe86>
    1676:	lds	r25, 0x0115	; 0x800115 <defrost_counter>
    167a:	lds	r24, 0x00B8	; 0x8000b8 <stage_timeout_val>
    167e:	cp	r25, r24
    1680:	brcs	.+58     	; 0x16bc <main+0xe86>
    1682:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1686:	sbrs	r24, 0
    1688:	rjmp	.+50     	; 0x16bc <main+0xe86>
    168a:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    168e:	andi	r24, 0x21	; 33
    1690:	brne	.+42     	; 0x16bc <main+0xe86>
    1692:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1696:	sbrc	r24, 6
    1698:	rjmp	.+34     	; 0x16bc <main+0xe86>
    169a:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    169e:	ori	r24, 0x04	; 4
    16a0:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    16a4:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    16a8:	andi	r24, 0xF1	; 241
    16aa:	ori	r24, 0x02	; 2
    16ac:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    16b0:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    16b4:	sbrs	r24, 2
    16b6:	rjmp	.+956    	; 0x1a74 <main+0x123e>
    16b8:	sts	0x00FC, r13	; 0x8000fc <defrost_work_state>
    16bc:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16c0:	sbrs	r24, 2
    16c2:	rjmp	.+540    	; 0x18e0 <main+0x10aa>
    16c4:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    16c8:	andi	r24, 0xFC	; 252
    16ca:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    16ce:	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    16d2:	andi	r30, 0x03	; 3
    16d4:	ldi	r31, 0x00	; 0
    16d6:	subi	r30, 0x94	; 148
    16d8:	sbci	r31, 0xFF	; 255
    16da:	ld	r24, Z
    16dc:	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    16e0:	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    16e4:	andi	r30, 0x03	; 3
    16e6:	ldi	r31, 0x00	; 0
    16e8:	subi	r30, 0x94	; 148
    16ea:	sbci	r31, 0xFF	; 255
    16ec:	ld	r24, Z
    16ee:	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    16f2:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    16f6:	subi	r24, 0x0C	; 12
    16f8:	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    16fc:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1700:	subi	r24, 0x07	; 7
    1702:	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    1706:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    170a:	subi	r24, 0x16	; 22
    170c:	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    1710:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1714:	subi	r24, 0x11	; 17
    1716:	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    171a:	lds	r25, 0x011D	; 0x80011d <sensor1_raw>
    171e:	lds	r24, 0x0103	; 0x800103 <ff_thr_lo>
    1722:	cp	r24, r25
    1724:	brcs	.+2      	; 0x1728 <main+0xef2>
    1726:	rjmp	.+850    	; 0x1a7a <main+0x1244>
    1728:	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    172c:	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    1730:	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    1734:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1738:	andi	r24, 0xF1	; 241
    173a:	ori	r24, 0x02	; 2
    173c:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1740:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1744:	andi	r24, 0x06	; 6
    1746:	cpi	r24, 0x02	; 2
    1748:	brne	.+72     	; 0x1792 <main+0xf5c>
    174a:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    174e:	sbrc	r24, 3
    1750:	rjmp	.+844    	; 0x1a9e <main+0x1268>
    1752:	lds	r24, 0x0111	; 0x800111 <output_state>
    1756:	ori	r24, 0x05	; 5
    1758:	sts	0x0111, r24	; 0x800111 <output_state>
    175c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1760:	andi	r24, 0xEF	; 239
    1762:	sts	0x0111, r24	; 0x800111 <output_state>
    1766:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    176a:	lds	r24, 0x0101	; 0x800101 <frz_damper_lo>
    176e:	cp	r25, r24
    1770:	brcc	.+10     	; 0x177c <main+0xf46>
    1772:	lds	r24, 0x0111	; 0x800111 <output_state>
    1776:	ori	r24, 0x20	; 32
    1778:	sts	0x0111, r24	; 0x800111 <output_state>
    177c:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1780:	lds	r24, 0x0100	; 0x800100 <frz_damper_hi>
    1784:	cp	r24, r25
    1786:	brcc	.+10     	; 0x1792 <main+0xf5c>
    1788:	lds	r24, 0x0111	; 0x800111 <output_state>
    178c:	andi	r24, 0xDF	; 223
    178e:	sts	0x0111, r24	; 0x800111 <output_state>
    1792:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1796:	andi	r24, 0xFC	; 252
    1798:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    179c:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    17a0:	cpi	r24, 0x9F	; 159
    17a2:	brcs	.+8      	; 0x17ac <main+0xf76>
    17a4:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    17a8:	sbrs	r24, 4
    17aa:	rjmp	.+48     	; 0x17dc <main+0xfa6>
    17ac:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    17b0:	and	r24, r24
    17b2:	breq	.+40     	; 0x17dc <main+0xfa6>
    17b4:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17b8:	sbrs	r24, 2
    17ba:	rjmp	.+32     	; 0x17dc <main+0xfa6>
    17bc:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17c0:	andi	r24, 0xF1	; 241
    17c2:	ori	r24, 0x04	; 4
    17c4:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    17c8:	lds	r24, 0x0111	; 0x800111 <output_state>
    17cc:	andi	r24, 0xFA	; 250
    17ce:	sts	0x0111, r24	; 0x800111 <output_state>
    17d2:	lds	r24, 0x0111	; 0x800111 <output_state>
    17d6:	ori	r24, 0x08	; 8
    17d8:	sts	0x0111, r24	; 0x800111 <output_state>
    17dc:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17e0:	sbrs	r24, 2
    17e2:	rjmp	.+60     	; 0x1820 <main+0xfea>
    17e4:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    17e8:	sbrc	r24, 4
    17ea:	rjmp	.+52     	; 0x1820 <main+0xfea>
    17ec:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    17f0:	sbrc	r24, 2
    17f2:	rjmp	.+8      	; 0x17fc <main+0xfc6>
    17f4:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    17f8:	sbrc	r24, 0
    17fa:	rjmp	.+36     	; 0x1820 <main+0xfea>
    17fc:	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    1800:	cpi	r24, 0x04	; 4
    1802:	brcs	.+2      	; 0x1806 <main+0xfd0>
    1804:	rjmp	.+682    	; 0x1ab0 <main+0x127a>
    1806:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    180a:	cpi	r24, 0x9F	; 159
    180c:	brcc	.+18     	; 0x1820 <main+0xfea>
    180e:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1812:	cpse	r24, r1
    1814:	rjmp	.+10     	; 0x1820 <main+0xfea>
    1816:	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    181a:	subi	r24, 0xFF	; 255
    181c:	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    1820:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1824:	andi	r24, 0xF1	; 241
    1826:	ori	r24, 0x08	; 8
    1828:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    182c:	sts	0x00FC, r12	; 0x8000fc <defrost_work_state>
    1830:	lds	r24, 0x0111	; 0x800111 <output_state>
    1834:	andi	r24, 0xC2	; 194
    1836:	sts	0x0111, r24	; 0x800111 <output_state>
    183a:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    183e:	sbrc	r24, 2
    1840:	rjmp	.+648    	; 0x1aca <main+0x1294>
    1842:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1846:	ori	r24, 0x01	; 1
    1848:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    184c:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1850:	lds	r24, 0x00FE	; 0x8000fe <frz_fan_hi>
    1854:	cp	r25, r24
    1856:	brcc	.+48     	; 0x1888 <main+0x1052>
    1858:	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    185c:	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    1860:	or	r24, r25
    1862:	brne	.+36     	; 0x1888 <main+0x1052>
    1864:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1868:	andi	r24, 0x0C	; 12
    186a:	breq	.+28     	; 0x1888 <main+0x1052>
    186c:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1870:	sbrc	r24, 3
    1872:	rjmp	.+606    	; 0x1ad2 <main+0x129c>
    1874:	lds	r24, 0x0111	; 0x800111 <output_state>
    1878:	ori	r24, 0x10	; 16
    187a:	sts	0x0111, r24	; 0x800111 <output_state>
    187e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1882:	ori	r24, 0x20	; 32
    1884:	sts	0x0111, r24	; 0x800111 <output_state>
    1888:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    188c:	lds	r24, 0x00FF	; 0x8000ff <frz_fan_lo>
    1890:	cp	r25, r24
    1892:	brcs	.+26     	; 0x18ae <main+0x1078>
    1894:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1898:	andi	r24, 0x0C	; 12
    189a:	breq	.+18     	; 0x18ae <main+0x1078>
    189c:	lds	r24, 0x0111	; 0x800111 <output_state>
    18a0:	andi	r24, 0xCF	; 207
    18a2:	sts	0x0111, r24	; 0x800111 <output_state>
    18a6:	sts	0x00CA, r29	; 0x8000ca <timer_16_d+0x1>
    18aa:	sts	0x00C9, r28	; 0x8000c9 <timer_16_d>
    18ae:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    18b2:	andi	r24, 0xFC	; 252
    18b4:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    18b8:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    18bc:	and	r24, r24
    18be:	brne	.+2      	; 0x18c2 <main+0x108c>
    18c0:	rjmp	.+536    	; 0x1ada <main+0x12a4>
    18c2:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    18c6:	sbrs	r24, 3
    18c8:	rjmp	.+22     	; 0x18e0 <main+0x10aa>
    18ca:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    18ce:	andi	r24, 0xF1	; 241
    18d0:	ori	r24, 0x08	; 8
    18d2:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    18d6:	lds	r24, 0x0111	; 0x800111 <output_state>
    18da:	andi	r24, 0xF2	; 242
    18dc:	sts	0x0111, r24	; 0x800111 <output_state>
    18e0:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    18e4:	cpi	r24, 0x03	; 3
    18e6:	breq	.+2      	; 0x18ea <main+0x10b4>
    18e8:	rjmp	.+642    	; 0x1b6c <main+0x1336>
    18ea:	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    18ee:	cpi	r24, 0x03	; 3
    18f0:	breq	.+2      	; 0x18f4 <main+0x10be>
    18f2:	rjmp	.+632    	; 0x1b6c <main+0x1336>
    18f4:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    18f8:	andi	r24, 0x09	; 9
    18fa:	breq	.+2      	; 0x18fe <main+0x10c8>
    18fc:	rjmp	.+622    	; 0x1b6c <main+0x1336>
    18fe:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1902:	ori	r24, 0x20	; 32
    1904:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1908:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    190c:	sbrs	r24, 1
    190e:	rjmp	.+612    	; 0x1b74 <main+0x133e>
    1910:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1914:	ori	r24, 0x40	; 64
    1916:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    191a:	lds	r24, 0x0119	; 0x800119 <work_minutes>
    191e:	cpi	r24, 0x08	; 8
    1920:	brcc	.+2      	; 0x1924 <main+0x10ee>
    1922:	rjmp	.-3662   	; 0xad6 <main+0x2a0>
    1924:	lds	r24, 0x0111	; 0x800111 <output_state>
    1928:	sbrs	r24, 0
    192a:	rjmp	.+592    	; 0x1b7c <main+0x1346>
    192c:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1930:	sbrc	r24, 1
    1932:	rjmp	.+584    	; 0x1b7c <main+0x1346>
    1934:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1938:	cpi	r24, 0x4B	; 75
    193a:	brcc	.+2      	; 0x193e <main+0x1108>
    193c:	rjmp	.+574    	; 0x1b7c <main+0x1346>
    193e:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1942:	sbrc	r24, 4
    1944:	rjmp	.+566    	; 0x1b7c <main+0x1346>
    1946:	lds	r24, 0x0111	; 0x800111 <output_state>
    194a:	ori	r24, 0x04	; 4
    194c:	sts	0x0111, r24	; 0x800111 <output_state>
    1950:	rjmp	.-3708   	; 0xad6 <main+0x2a0>
    1952:	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1956:	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    195a:	cpi	r24, 0x78	; 120
    195c:	cpc	r25, r1
    195e:	brcc	.+2      	; 0x1962 <main+0x112c>
    1960:	rjmp	.-1076   	; 0x152e <main+0xcf8>
    1962:	lds	r24, 0x0111	; 0x800111 <output_state>
    1966:	andi	r24, 0x12	; 18
    1968:	cpi	r24, 0x10	; 16
    196a:	breq	.+2      	; 0x196e <main+0x1138>
    196c:	rjmp	.-1088   	; 0x152e <main+0xcf8>
    196e:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1972:	sbrc	r24, 1
    1974:	rjmp	.-1096   	; 0x152e <main+0xcf8>
    1976:	lds	r24, 0x0111	; 0x800111 <output_state>
    197a:	sbrc	r24, 0
    197c:	rjmp	.-1104   	; 0x152e <main+0xcf8>
    197e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1982:	ori	r24, 0x02	; 2
    1984:	sts	0x0111, r24	; 0x800111 <output_state>
    1988:	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    198c:	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    1990:	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1994:	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1998:	andi	r24, 0xFE	; 254
    199a:	sts	0x0127, r24	; 0x800127 <mode_flags>
    199e:	rjmp	.-1138   	; 0x152e <main+0xcf8>
    19a0:	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    19a4:	andi	r30, 0x03	; 3
    19a6:	ldi	r31, 0x00	; 0
    19a8:	subi	r30, 0x94	; 148
    19aa:	sbci	r31, 0xFF	; 255
    19ac:	ld	r24, Z
    19ae:	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    19b2:	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    19b6:	andi	r30, 0x03	; 3
    19b8:	ldi	r31, 0x00	; 0
    19ba:	subi	r30, 0x94	; 148
    19bc:	sbci	r31, 0xFF	; 255
    19be:	ld	r24, Z
    19c0:	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    19c4:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    19c8:	subi	r24, 0x0C	; 12
    19ca:	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    19ce:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    19d2:	subi	r24, 0x07	; 7
    19d4:	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    19d8:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    19dc:	subi	r24, 0x16	; 22
    19de:	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    19e2:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    19e6:	subi	r24, 0x11	; 17
    19e8:	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    19ec:	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    19f0:	and	r24, r24
    19f2:	breq	.+20     	; 0x1a08 <main+0x11d2>
    19f4:	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    19f8:	cpse	r24, r1
    19fa:	rjmp	.+12     	; 0x1a08 <main+0x11d2>
    19fc:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a00:	andi	r24, 0xD6	; 214
    1a02:	ori	r24, 0x01	; 1
    1a04:	sts	0x0111, r24	; 0x800111 <output_state>
    1a08:	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1a0c:	and	r24, r24
    1a0e:	breq	.+26     	; 0x1a2a <main+0x11f4>
    1a10:	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1a14:	cpse	r24, r1
    1a16:	rjmp	.+18     	; 0x1a2a <main+0x11f4>
    1a18:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a1c:	andi	r24, 0xEA	; 234
    1a1e:	sts	0x0111, r24	; 0x800111 <output_state>
    1a22:	sts	0x00D4, r9	; 0x8000d4 <door_close_cnt3>
    1a26:	sts	0x00D6, r14	; 0x8000d6 <door_close_cnt1>
    1a2a:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a2e:	sbrs	r24, 0
    1a30:	rjmp	.+50     	; 0x1a64 <main+0x122e>
    1a32:	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1a36:	and	r24, r24
    1a38:	breq	.+8      	; 0x1a42 <main+0x120c>
    1a3a:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1a3e:	cpi	r24, 0x4B	; 75
    1a40:	brcc	.+34     	; 0x1a64 <main+0x122e>
    1a42:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a46:	ori	r24, 0x04	; 4
    1a48:	sts	0x0111, r24	; 0x800111 <output_state>
    1a4c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a50:	sbrs	r24, 0
    1a52:	rjmp	.+24     	; 0x1a6c <main+0x1236>
    1a54:	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1a58:	cpse	r24, r1
    1a5a:	rjmp	.+16     	; 0x1a6c <main+0x1236>
    1a5c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a60:	ori	r24, 0x10	; 16
    1a62:	rjmp	.-1276   	; 0x1568 <main+0xd32>
    1a64:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a68:	andi	r24, 0xFB	; 251
    1a6a:	rjmp	.-36     	; 0x1a48 <main+0x1212>
    1a6c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a70:	andi	r24, 0xEF	; 239
    1a72:	rjmp	.-1292   	; 0x1568 <main+0xd32>
    1a74:	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    1a78:	rjmp	.-958    	; 0x16bc <main+0xe86>
    1a7a:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1a7e:	andi	r24, 0xF1	; 241
    1a80:	ori	r24, 0x04	; 4
    1a82:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1a86:	lds	r24, 0x0111	; 0x800111 <output_state>
    1a8a:	andi	r24, 0xCA	; 202
    1a8c:	sts	0x0111, r24	; 0x800111 <output_state>
    1a90:	sts	0x00CC, r17	; 0x8000cc <timer_16_c+0x1>
    1a94:	sts	0x00CB, r16	; 0x8000cb <timer_16_c>
    1a98:	sts	0x00FC, r11	; 0x8000fc <defrost_work_state>
    1a9c:	rjmp	.-862    	; 0x1740 <main+0xf0a>
    1a9e:	lds	r24, 0x0111	; 0x800111 <output_state>
    1aa2:	ori	r24, 0x01	; 1
    1aa4:	sts	0x0111, r24	; 0x800111 <output_state>
    1aa8:	lds	r24, 0x0111	; 0x800111 <output_state>
    1aac:	andi	r24, 0xEB	; 235
    1aae:	rjmp	.-846    	; 0x1762 <main+0xf2c>
    1ab0:	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1ab4:	cpi	r24, 0x9F	; 159
    1ab6:	brcc	.+2      	; 0x1aba <main+0x1284>
    1ab8:	rjmp	.-666    	; 0x1820 <main+0xfea>
    1aba:	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    1abe:	and	r24, r24
    1ac0:	brne	.+2      	; 0x1ac4 <main+0x128e>
    1ac2:	rjmp	.-676    	; 0x1820 <main+0xfea>
    1ac4:	sts	0x0117, r1	; 0x800117 <defrost_retry_cnt>
    1ac8:	rjmp	.-682    	; 0x1820 <main+0xfea>
    1aca:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ace:	andi	r24, 0xFE	; 254
    1ad0:	rjmp	.-650    	; 0x1848 <main+0x1012>
    1ad2:	lds	r24, 0x0111	; 0x800111 <output_state>
    1ad6:	andi	r24, 0xEF	; 239
    1ad8:	rjmp	.-608    	; 0x187a <main+0x1044>
    1ada:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ade:	sbrs	r24, 3
    1ae0:	rjmp	.-514    	; 0x18e0 <main+0x10aa>
    1ae2:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1ae6:	andi	r24, 0xF7	; 247
    1ae8:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1aec:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1af0:	andi	r24, 0xF3	; 243
    1af2:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1af6:	lds	r24, 0x0111	; 0x800111 <output_state>
    1afa:	andi	r24, 0xDF	; 223
    1afc:	sts	0x0111, r24	; 0x800111 <output_state>
    1b00:	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1b04:	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1b08:	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1b0c:	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1b10:	lds	r24, 0x00FD	; 0x8000fd <frz_exit_thr>
    1b14:	cp	r25, r24
    1b16:	brcs	.+56     	; 0x1b50 <main+0x131a>
    1b18:	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    1b1c:	cpi	r24, 0x8A	; 138
    1b1e:	brcs	.+48     	; 0x1b50 <main+0x131a>
    1b20:	sts	0x00B9, r1	; 0x8000b9 <precool_time_val>
    1b24:	sts	0x00B5, r1	; 0x8000b5 <comp_run_min>
    1b28:	lds	r24, 0x0111	; 0x800111 <output_state>
    1b2c:	andi	r24, 0xCF	; 207
    1b2e:	sts	0x0111, r24	; 0x800111 <output_state>
    1b32:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1b36:	sbrc	r24, 2
    1b38:	rjmp	.+42     	; 0x1b64 <main+0x132e>
    1b3a:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b3e:	ori	r24, 0x01	; 1
    1b40:	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1b44:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1b48:	andi	r24, 0xFB	; 251
    1b4a:	sts	0x00DA, r24	; 0x8000da <door_flags>
    1b4e:	rjmp	.-624    	; 0x18e0 <main+0x10aa>
    1b50:	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1b54:	subi	r24, 0x02	; 2
    1b56:	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1b5a:	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1b5e:	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1b62:	rjmp	.-60     	; 0x1b28 <main+0x12f2>
    1b64:	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1b68:	andi	r24, 0xFE	; 254
    1b6a:	rjmp	.-44     	; 0x1b40 <main+0x130a>
    1b6c:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1b70:	andi	r24, 0xDF	; 223
    1b72:	rjmp	.-624    	; 0x1904 <main+0x10ce>
    1b74:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1b78:	andi	r24, 0xBF	; 191
    1b7a:	rjmp	.-614    	; 0x1916 <main+0x10e0>
    1b7c:	lds	r24, 0x0111	; 0x800111 <output_state>
    1b80:	andi	r24, 0xFB	; 251
    1b82:	rjmp	.-568    	; 0x194c <main+0x1116>
    1b84:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b88:	ori	r24, 0x01	; 1
    1b8a:	jmp	0xb38	; 0xb38 <main+0x302>
    1b8e:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b92:	ori	r24, 0x04	; 4
    1b94:	jmp	0xb5a	; 0xb5a <main+0x324>
    1b98:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b9c:	ori	r24, 0x08	; 8
    1b9e:	jmp	0xb7c	; 0xb7c <main+0x346>
    1ba2:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1ba6:	ori	r24, 0x10	; 16
    1ba8:	jmp	0xb9e	; 0xb9e <main+0x368>
    1bac:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1bb0:	cpi	r24, 0x63	; 99
    1bb2:	brcs	.+4      	; 0x1bb8 <main+0x1382>
    1bb4:	jmp	0xbd0	; 0xbd0 <main+0x39a>
    1bb8:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1bbc:	andi	r24, 0xBF	; 191
    1bbe:	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1bc2:	sts	0x00DF, r14	; 0x8000df <high_temp_mute>
    1bc6:	jmp	0xbd0	; 0xbd0 <main+0x39a>
    1bca:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1bce:	andi	r24, 0xFB	; 251
    1bd0:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1bd4:	rjmp	.-4008   	; 0xc2e <main+0x3f8>
    1bd6:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1bda:	ori	r24, 0x80	; 128
    1bdc:	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1be0:	ldi	r24, 0x04	; 4
    1be2:	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    1be6:	rjmp	.-4006   	; 0xc42 <main+0x40c>
    1be8:	sts	0x0109, r10	; 0x800109 <disp_seg+0x5>
    1bec:	rjmp	.-3802   	; 0xd14 <main+0x4de>
    1bee:	ldi	r24, 0xDB	; 219
    1bf0:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1bf4:	rjmp	.-3810   	; 0xd14 <main+0x4de>
    1bf6:	ldi	r24, 0xDE	; 222
    1bf8:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1bfc:	rjmp	.-3818   	; 0xd14 <main+0x4de>
    1bfe:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1c02:	ori	r24, 0x10	; 16
    1c04:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c08:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1c0c:	ori	r24, 0x10	; 16
    1c0e:	rjmp	.-3756   	; 0xd64 <main+0x52e>
    1c10:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1c14:	ori	r24, 0x10	; 16
    1c16:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c1a:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1c1e:	ori	r24, 0x10	; 16
    1c20:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1c24:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1c28:	ori	r24, 0x10	; 16
    1c2a:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1c2e:	ldi	r24, 0x1D	; 29
    1c30:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1c34:	rjmp	.-3776   	; 0xd76 <main+0x540>
    1c36:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1c3a:	ori	r24, 0x10	; 16
    1c3c:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c40:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1c44:	ori	r24, 0x10	; 16
    1c46:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1c4a:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1c4e:	andi	r24, 0xEF	; 239
    1c50:	rjmp	.-40     	; 0x1c2a <main+0x13f4>
    1c52:	ldi	r24, 0x1F	; 31
    1c54:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c58:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1c5c:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1c60:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1c64:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1c68:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1c6c:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1c70:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1c74:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c78:	sbrs	r24, 3
    1c7a:	rjmp	.+6      	; 0x1c82 <main+0x144c>
    1c7c:	ldi	r24, 0x1E	; 30
    1c7e:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c82:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c86:	sbrs	r24, 2
    1c88:	rjmp	.+6      	; 0x1c90 <main+0x145a>
    1c8a:	ldi	r24, 0x1F	; 31
    1c8c:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1c90:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1c94:	sbrs	r24, 0
    1c96:	rjmp	.+6      	; 0x1c9e <main+0x1468>
    1c98:	ldi	r24, 0x1F	; 31
    1c9a:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1c9e:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1ca2:	sbrs	r24, 4
    1ca4:	rjmp	.+6      	; 0x1cac <main+0x1476>
    1ca6:	ldi	r24, 0x1F	; 31
    1ca8:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1cac:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1cb0:	sbrs	r24, 7
    1cb2:	rjmp	.+6      	; 0x1cba <main+0x1484>
    1cb4:	ldi	r24, 0x1F	; 31
    1cb6:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1cba:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1cbe:	sbrs	r24, 6
    1cc0:	rjmp	.+12     	; 0x1cce <main+0x1498>
    1cc2:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1cc6:	andi	r24, 0xFD	; 253
    1cc8:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ccc:	rjmp	.-3928   	; 0xd76 <main+0x540>
    1cce:	lds	r24, 0x0125	; 0x800125 <state_flags>
    1cd2:	sbrc	r24, 6
    1cd4:	rjmp	.-20     	; 0x1cc2 <main+0x148c>
    1cd6:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1cda:	ori	r24, 0x02	; 2
    1cdc:	rjmp	.-22     	; 0x1cc8 <main+0x1492>
    1cde:	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1ce2:	cpse	r24, r1
    1ce4:	rjmp	.-3852   	; 0xdda <main+0x5a4>
    1ce6:	ldi	r25, 0x00	; 0
    1ce8:	ldi	r24, 0x00	; 0
    1cea:	movw	r30, r24
    1cec:	subi	r30, 0xFC	; 252
    1cee:	sbci	r31, 0xFE	; 254
    1cf0:	ld	r18, Z
    1cf2:	andi	r18, 0x1F	; 31
    1cf4:	st	Z, r18
    1cf6:	adiw	r24, 0x01	; 1
    1cf8:	cpi	r24, 0x08	; 8
    1cfa:	cpc	r25, r1
    1cfc:	brne	.-20     	; 0x1cea <main+0x14b4>
    1cfe:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1d02:	and	r24, r24
    1d04:	breq	.+12     	; 0x1d12 <main+0x14dc>
    1d06:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d0a:	ori	r24, 0x02	; 2
    1d0c:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1d10:	rjmp	.-3896   	; 0xdda <main+0x5a4>
    1d12:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d16:	andi	r24, 0xFD	; 253
    1d18:	rjmp	.-14     	; 0x1d0c <main+0x14d6>
    1d1a:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1d1e:	andi	r24, 0xFD	; 253
    1d20:	rjmp	.-3880   	; 0xdfa <main+0x5c4>
    1d22:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d26:	ori	r24, 0x0C	; 12
    1d28:	rjmp	.-3860   	; 0xe16 <main+0x5e0>
    1d2a:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1d2e:	andi	r24, 0xFB	; 251
    1d30:	rjmp	.-3820   	; 0xe46 <main+0x610>
    1d32:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1d36:	sbrs	r24, 5
    1d38:	rjmp	.-3682   	; 0xed8 <main+0x6a2>
    1d3a:	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1d3e:	cpi	r24, 0x02	; 2
    1d40:	breq	.+2      	; 0x1d44 <main+0x150e>
    1d42:	rjmp	.-3692   	; 0xed8 <main+0x6a2>
    1d44:	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1d48:	andi	r24, 0xF3	; 243
    1d4a:	sts	0x0104, r24	; 0x800104 <disp_seg>
    1d4e:	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1d52:	andi	r24, 0xF3	; 243
    1d54:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1d58:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1d5c:	ori	r24, 0x08	; 8
    1d5e:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1d62:	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1d66:	ori	r24, 0x08	; 8
    1d68:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1d6c:	rjmp	.-3734   	; 0xed8 <main+0x6a2>
    1d6e:	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1d72:	subi	r24, 0x01	; 1
    1d74:	rjmp	.-3620   	; 0xf52 <main+0x71c>
    1d76:	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1d7a:	subi	r24, 0x01	; 1
    1d7c:	rjmp	.-3614   	; 0xf60 <main+0x72a>
    1d7e:	sts	0x00A6, r1	; 0x8000a6 <btn1_hold_timer>
    1d82:	rjmp	.-3558   	; 0xf9e <main+0x768>
    1d84:	sts	0x00A5, r1	; 0x8000a5 <btn2_hold_timer>
    1d88:	rjmp	.-3536   	; 0xfba <main+0x784>
    1d8a:	ldi	r24, 0x19	; 25
    1d8c:	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
    1d90:	ldi	r24, 0x03	; 3
    1d92:	sts	0x010E, r24	; 0x80010e <timing_param_1>
    1d96:	ldi	r24, 0x04	; 4
    1d98:	rjmp	.-3370   	; 0x1070 <main+0x83a>
    1d9a:	sts	0x00D4, r12	; 0x8000d4 <door_close_cnt3>
    1d9e:	rjmp	.-3250   	; 0x10ee <main+0x8b8>
    1da0:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1da4:	andi	r24, 0xBF	; 191
    1da6:	rjmp	.-3244   	; 0x10fc <main+0x8c6>
    1da8:	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1dac:	cpi	r24, 0x3C	; 60
    1dae:	brcc	.+10     	; 0x1dba <main+0x1584>
    1db0:	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1db4:	subi	r24, 0xFF	; 255
    1db6:	sts	0x00D8, r24	; 0x8000d8 <door_open_timer>
    1dba:	sts	0x00C2, r1	; 0x8000c2 <uptime_lo>
    1dbe:	sts	0x00C1, r1	; 0x8000c1 <uptime_hi>
    1dc2:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1dc6:	rjmp	.-3202   	; 0x1146 <main+0x910>
    1dc8:	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    1dcc:	subi	r24, 0x01	; 1
    1dce:	rjmp	.-3178   	; 0x1166 <main+0x930>
    1dd0:	lds	r24, 0x00B6	; 0x8000b6 <heating_time_cnt>
    1dd4:	subi	r24, 0xFF	; 255
    1dd6:	sts	0x00B6, r24	; 0x8000b6 <heating_time_cnt>
    1dda:	rjmp	.-3098   	; 0x11c2 <main+0x98c>
    1ddc:	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1de0:	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1de4:	cpi	r24, 0xFF	; 255
    1de6:	breq	.+12     	; 0x1df4 <main+0x15be>
    1de8:	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1dec:	subi	r24, 0xFF	; 255
    1dee:	sts	0x0115, r24	; 0x800115 <defrost_counter>
    1df2:	rjmp	.-3102   	; 0x11d6 <main+0x9a0>
    1df4:	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1df8:	rjmp	.-3108   	; 0x11d6 <main+0x9a0>
    1dfa:	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1dfe:	cpse	r24, r1
    1e00:	rjmp	.-3070   	; 0x1204 <main+0x9ce>
    1e02:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1e06:	sbrs	r24, 7
    1e08:	rjmp	.-3078   	; 0x1204 <main+0x9ce>
    1e0a:	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1e0e:	andi	r24, 0x7F	; 127
    1e10:	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1e14:	lds	r24, 0x0129	; 0x800129 <task_flags>
    1e18:	ori	r24, 0x10	; 16
    1e1a:	sts	0x0129, r24	; 0x800129 <task_flags>
    1e1e:	rjmp	.-3100   	; 0x1204 <main+0x9ce>
    1e20:	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1e24:	and	r24, r24
    1e26:	brne	.+2      	; 0x1e2a <main+0x15f4>
    1e28:	rjmp	.-3058   	; 0x1238 <main+0xa02>
    1e2a:	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1e2e:	subi	r24, 0x01	; 1
    1e30:	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt2>
    1e34:	rjmp	.-3070   	; 0x1238 <main+0xa02>
    1e36:	sts	0x00BF, r14	; 0x8000bf <defrost_tmr2>
    1e3a:	rjmp	.-2980   	; 0x1298 <main+0xa62>
    1e3c:	sts	0x00BC, r13	; 0x8000bc <defrost_tmr5>
    1e40:	rjmp	.-2942   	; 0x12c4 <main+0xa8e>
    1e42:	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    1e46:	cpi	r24, 0x01	; 1
    1e48:	brne	.+2      	; 0x1e4c <main+0x1616>
    1e4a:	rjmp	.-2872   	; 0x1314 <main+0xade>
    1e4c:	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1e50:	cpi	r24, 0x08	; 8
    1e52:	brcs	.+102    	; 0x1eba <main+0x1684>
    1e54:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1e58:	sbrc	r24, 1
    1e5a:	rjmp	.+1064   	; 0x2284 <main+0x1a4e>
    1e5c:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1e60:	sbrc	r24, 0
    1e62:	rjmp	.+1056   	; 0x2284 <main+0x1a4e>
    1e64:	lds	r24, 0x0111	; 0x800111 <output_state>
    1e68:	sbrc	r24, 1
    1e6a:	rjmp	.+1048   	; 0x2284 <main+0x1a4e>
    1e6c:	lds	r24, 0x00CD	; 0x8000cd <timer_16_b>
    1e70:	lds	r25, 0x00CE	; 0x8000ce <timer_16_b+0x1>
    1e74:	adiw	r24, 0x01	; 1
    1e76:	sts	0x00CE, r25	; 0x8000ce <timer_16_b+0x1>
    1e7a:	sts	0x00CD, r24	; 0x8000cd <timer_16_b>
    1e7e:	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1e82:	and	r24, r24
    1e84:	breq	.+18     	; 0x1e98 <main+0x1662>
    1e86:	lds	r24, 0x0111	; 0x800111 <output_state>
    1e8a:	sbrs	r24, 1
    1e8c:	rjmp	.+10     	; 0x1e98 <main+0x1662>
    1e8e:	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1e92:	subi	r24, 0x01	; 1
    1e94:	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1e98:	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1e9c:	sbrs	r24, 7
    1e9e:	rjmp	.+26     	; 0x1eba <main+0x1684>
    1ea0:	lds	r24, 0x0111	; 0x800111 <output_state>
    1ea4:	sbrc	r24, 1
    1ea6:	rjmp	.+998    	; 0x228e <main+0x1a58>
    1ea8:	lds	r24, 0x00C3	; 0x8000c3 <timer_16_comp>
    1eac:	lds	r25, 0x00C4	; 0x8000c4 <timer_16_comp+0x1>
    1eb0:	adiw	r24, 0x01	; 1
    1eb2:	sts	0x00C4, r25	; 0x8000c4 <timer_16_comp+0x1>
    1eb6:	sts	0x00C3, r24	; 0x8000c3 <timer_16_comp>
    1eba:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1ebe:	sbrs	r24, 5
    1ec0:	rjmp	.+18     	; 0x1ed4 <main+0x169e>
    1ec2:	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1ec6:	cpi	r24, 0xFF	; 255
    1ec8:	breq	.+10     	; 0x1ed4 <main+0x169e>
    1eca:	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1ece:	subi	r24, 0xFF	; 255
    1ed0:	sts	0x00B4, r24	; 0x8000b4 <comp_off_timer>
    1ed4:	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1ed8:	and	r24, r24
    1eda:	breq	.+10     	; 0x1ee6 <main+0x16b0>
    1edc:	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1ee0:	subi	r24, 0x01	; 1
    1ee2:	sts	0x00BA, r24	; 0x8000ba <defrost_delay_cnt>
    1ee6:	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1eea:	and	r24, r24
    1eec:	breq	.+10     	; 0x1ef8 <main+0x16c2>
    1eee:	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1ef2:	subi	r24, 0x01	; 1
    1ef4:	sts	0x00DF, r24	; 0x8000df <high_temp_mute>
    1ef8:	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1efc:	cpi	r24, 0x6F	; 111
    1efe:	brcs	.+2      	; 0x1f02 <main+0x16cc>
    1f00:	rjmp	.+918    	; 0x2298 <main+0x1a62>
    1f02:	sts	0x00DE, r1	; 0x8000de <temp_alarm_delay>
    1f06:	lds	r24, 0x0123	; 0x800123 <service_flags>
    1f0a:	sbrs	r24, 0
    1f0c:	rjmp	.+18     	; 0x1f20 <main+0x16ea>
    1f0e:	lds	r24, 0x0113	; 0x800113 <test_timer>
    1f12:	cpse	r24, r1
    1f14:	rjmp	.+920    	; 0x22ae <main+0x1a78>
    1f16:	lds	r24, 0x0123	; 0x800123 <service_flags>
    1f1a:	ori	r24, 0x08	; 8
    1f1c:	sts	0x0123, r24	; 0x800123 <service_flags>
    1f20:	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1f24:	cpi	r24, 0x3C	; 60
    1f26:	brcs	.+100    	; 0x1f8c <main+0x1756>
    1f28:	sts	0x00E1, r1	; 0x8000e1 <min_cnt>
    1f2c:	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1f30:	ori	r24, 0x80	; 128
    1f32:	sts	0x0128, r24	; 0x800128 <cmd_flags>
    1f36:	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    1f3a:	cpi	r24, 0xFF	; 255
    1f3c:	breq	.+18     	; 0x1f50 <main+0x171a>
    1f3e:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1f42:	sbrc	r24, 2
    1f44:	rjmp	.+10     	; 0x1f50 <main+0x171a>
    1f46:	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1f4a:	andi	r24, 0x21	; 33
    1f4c:	brne	.+2      	; 0x1f50 <main+0x171a>
    1f4e:	rjmp	.+874    	; 0x22ba <main+0x1a84>
    1f50:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1f54:	sbrs	r24, 2
    1f56:	rjmp	.+16     	; 0x1f68 <main+0x1732>
    1f58:	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1f5c:	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1f60:	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1f64:	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1f68:	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1f6c:	cpi	r24, 0xFF	; 255
    1f6e:	breq	.+10     	; 0x1f7a <main+0x1744>
    1f70:	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1f74:	subi	r24, 0xFF	; 255
    1f76:	sts	0x0119, r24	; 0x800119 <work_minutes>
    1f7a:	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    1f7e:	cpi	r24, 0xFF	; 255
    1f80:	breq	.+10     	; 0x1f8c <main+0x1756>
    1f82:	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    1f86:	subi	r24, 0xFF	; 255
    1f88:	sts	0x00E0, r24	; 0x8000e0 <high_temp_cnt>
    1f8c:	lds	r24, 0x012A	; 0x80012a <event_flags>
    1f90:	andi	r24, 0xFE	; 254
    1f92:	sts	0x012A, r24	; 0x80012a <event_flags>
    1f96:	lds	r24, 0x0129	; 0x800129 <task_flags>
    1f9a:	sbrs	r24, 6
    1f9c:	rjmp	.+136    	; 0x2026 <main+0x17f0>
    1f9e:	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
    1fa2:	cpi	r24, 0xFF	; 255
    1fa4:	brne	.+108    	; 0x2012 <main+0x17dc>
    1fa6:	sts	0x00F7, r1	; 0x8000f7 <adc_scan_state>
    1faa:	sts	0x00F5, r1	; 0x8000f5 <alarm_mask_copy>
    1fae:	ldi	r25, 0x00	; 0
    1fb0:	ldi	r24, 0x00	; 0
    1fb2:	movw	r30, r24
    1fb4:	add	r30, r30
    1fb6:	adc	r31, r31
    1fb8:	subi	r30, 0x13	; 19
    1fba:	sbci	r31, 0xFF	; 255
    1fbc:	ld	r18, Z
    1fbe:	ldd	r19, Z+1	; 0x01
    1fc0:	lsr	r19
    1fc2:	ror	r18
    1fc4:	sts	0x00F6, r18	; 0x8000f6 <adc_temp_val>
    1fc8:	std	Z+1, r1	; 0x01
    1fca:	st	Z, r1
    1fcc:	lds	r18, 0x0129	; 0x800129 <task_flags>
    1fd0:	sbrc	r18, 3
    1fd2:	rjmp	.+750    	; 0x22c2 <main+0x1a8c>
    1fd4:	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    1fd8:	movw	r30, r24
    1fda:	subi	r30, 0x17	; 23
    1fdc:	sbci	r31, 0xFF	; 255
    1fde:	st	Z, r18
    1fe0:	adiw	r24, 0x01	; 1
    1fe2:	cpi	r24, 0x04	; 4
    1fe4:	cpc	r25, r1
    1fe6:	brne	.-54     	; 0x1fb2 <main+0x177c>
    1fe8:	lds	r24, 0x0129	; 0x800129 <task_flags>
    1fec:	ori	r24, 0x08	; 8
    1fee:	sts	0x0129, r24	; 0x800129 <task_flags>
    1ff2:	lds	r24, 0x00E9	; 0x8000e9 <sensor_filtered>
    1ff6:	sts	0x011D, r24	; 0x80011d <sensor1_raw>
    1ffa:	lds	r24, 0x00EA	; 0x8000ea <sensor_filtered+0x1>
    1ffe:	sts	0x011C, r24	; 0x80011c <sensor2_raw>
    2002:	lds	r24, 0x00EB	; 0x8000eb <sensor_filtered+0x2>
    2006:	sts	0x011B, r24	; 0x80011b <sensor3_raw>
    200a:	lds	r24, 0x00EC	; 0x8000ec <sensor_filtered+0x3>
    200e:	sts	0x011A, r24	; 0x80011a <sensor4_raw>
    2012:	lds	r24, 0x0129	; 0x800129 <task_flags>
    2016:	ori	r24, 0x20	; 32
    2018:	sts	0x0129, r24	; 0x800129 <task_flags>
    201c:	lds	r24, 0x0129	; 0x800129 <task_flags>
    2020:	andi	r24, 0xBF	; 191
    2022:	sts	0x0129, r24	; 0x800129 <task_flags>
    2026:	lds	r24, 0x0129	; 0x800129 <task_flags>
    202a:	sbrs	r24, 5
    202c:	rjmp	.+440    	; 0x21e6 <main+0x19b0>
    202e:	lds	r25, 0x00A8	; 0x8000a8 <btn_state+0x1>
    2032:	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
    2036:	cpse	r25, r24
    2038:	rjmp	.+728    	; 0x2312 <main+0x1adc>
    203a:	lds	r24, 0x0113	; 0x800113 <test_timer>
    203e:	cpi	r24, 0xFF	; 255
    2040:	breq	.+10     	; 0x204c <main+0x1816>
    2042:	lds	r24, 0x0113	; 0x800113 <test_timer>
    2046:	subi	r24, 0xFF	; 255
    2048:	sts	0x0113, r24	; 0x800113 <test_timer>
    204c:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2050:	sbrs	r24, 0
    2052:	rjmp	.+86     	; 0x20aa <main+0x1874>
    2054:	ldi	r24, 0x02	; 2
    2056:	sts	0x0114, r24	; 0x800114 <reset_state_flag>
    205a:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    205e:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2062:	andi	r24, 0xFE	; 254
    2064:	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    2068:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    206c:	ori	r24, 0x04	; 4
    206e:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2072:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2076:	sbrc	r24, 0
    2078:	rjmp	.+34     	; 0x209c <main+0x1866>
    207a:	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    207e:	sbrc	r24, 0
    2080:	rjmp	.+702    	; 0x2340 <main+0x1b0a>
    2082:	lds	r24, 0x0125	; 0x800125 <state_flags>
    2086:	ori	r24, 0x02	; 2
    2088:	sts	0x0125, r24	; 0x800125 <state_flags>
    208c:	sts	0x0137, r1	; 0x800137 <btn_hold_cnt+0x4>
    2090:	sts	0x0138, r1	; 0x800138 <btn_hold_cnt+0x5>
    2094:	sts	0x0139, r1	; 0x800139 <btn_hold_cnt+0x6>
    2098:	sts	0x013A, r1	; 0x80013a <btn_hold_cnt+0x7>
    209c:	lds	r22, 0x0125	; 0x800125 <state_flags>
    20a0:	lsr	r22
    20a2:	andi	r22, 0x01	; 1
    20a4:	ldi	r24, 0x37	; 55
    20a6:	call	0x1a4	; 0x1a4 <eeprom_write>
    20aa:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    20ae:	sbrs	r24, 1
    20b0:	rjmp	.+80     	; 0x2102 <main+0x18cc>
    20b2:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    20b6:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    20ba:	andi	r24, 0xFD	; 253
    20bc:	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    20c0:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    20c4:	ori	r24, 0x04	; 4
    20c6:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    20ca:	ldi	r20, 0x00	; 0
    20cc:	ldi	r22, 0x00	; 0
    20ce:	ldi	r24, 0x0F	; 15
    20d0:	call	0x1bc	; 0x1bc <buzzer_beep>
    20d4:	lds	r24, 0x0123	; 0x800123 <service_flags>
    20d8:	sbrc	r24, 0
    20da:	rjmp	.+630    	; 0x2352 <main+0x1b1c>
    20dc:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    20e0:	cpi	r24, 0x03	; 3
    20e2:	brcs	.+2      	; 0x20e6 <main+0x18b0>
    20e4:	rjmp	.+614    	; 0x234c <main+0x1b16>
    20e6:	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    20ea:	subi	r24, 0xFF	; 255
    20ec:	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    20f0:	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    20f4:	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    20f8:	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    20fc:	ldi	r24, 0x00	; 0
    20fe:	call	0x1a4	; 0x1a4 <eeprom_write>
    2102:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2106:	sbrs	r24, 2
    2108:	rjmp	.+80     	; 0x215a <main+0x1924>
    210a:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    210e:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2112:	andi	r24, 0xFB	; 251
    2114:	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    2118:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    211c:	ori	r24, 0x04	; 4
    211e:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2122:	ldi	r20, 0x00	; 0
    2124:	ldi	r22, 0x00	; 0
    2126:	ldi	r24, 0x0F	; 15
    2128:	call	0x1bc	; 0x1bc <buzzer_beep>
    212c:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2130:	sbrc	r24, 0
    2132:	rjmp	.+578    	; 0x2376 <main+0x1b40>
    2134:	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    2138:	cpi	r24, 0x03	; 3
    213a:	brcs	.+2      	; 0x213e <main+0x1908>
    213c:	rjmp	.+562    	; 0x2370 <main+0x1b3a>
    213e:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    2142:	subi	r24, 0xFF	; 255
    2144:	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    2148:	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    214c:	sts	0x011E, r24	; 0x80011e <frz_temp_val>
    2150:	lds	r22, 0x011E	; 0x80011e <frz_temp_val>
    2154:	ldi	r24, 0x01	; 1
    2156:	call	0x1a4	; 0x1a4 <eeprom_write>
    215a:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    215e:	sbrs	r24, 3
    2160:	rjmp	.+64     	; 0x21a2 <main+0x196c>
    2162:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2166:	lds	r24, 0x0123	; 0x800123 <service_flags>
    216a:	sbrc	r24, 0
    216c:	rjmp	.+52     	; 0x21a2 <main+0x196c>
    216e:	ldi	r22, 0x00	; 0
    2170:	ldi	r24, 0x37	; 55
    2172:	call	0x1a4	; 0x1a4 <eeprom_write>
    2176:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    217a:	andi	r24, 0xF7	; 247
    217c:	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    2180:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2184:	ori	r24, 0x10	; 16
    2186:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    218a:	lds	r24, 0x0123	; 0x800123 <service_flags>
    218e:	ori	r24, 0x02	; 2
    2190:	sts	0x0123, r24	; 0x800123 <service_flags>
    2194:	lds	r24, 0x0113	; 0x800113 <test_timer>
    2198:	cpi	r24, 0x1E	; 30
    219a:	brne	.+6      	; 0x21a2 <main+0x196c>
    219c:	ldi	r24, 0x01	; 1
    219e:	sts	0x0112, r24	; 0x800112 <test_step>
    21a2:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    21a6:	sbrs	r24, 7
    21a8:	rjmp	.+50     	; 0x21dc <main+0x19a6>
    21aa:	sts	0x009D, r1	; 0x80009d <start_delay_15>
    21ae:	lds	r24, 0x0123	; 0x800123 <service_flags>
    21b2:	sbrc	r24, 0
    21b4:	rjmp	.+38     	; 0x21dc <main+0x19a6>
    21b6:	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    21ba:	cpi	r24, 0x03	; 3
    21bc:	brcs	.+2      	; 0x21c0 <main+0x198a>
    21be:	rjmp	.+468    	; 0x2394 <main+0x1b5e>
    21c0:	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    21c4:	subi	r24, 0xFF	; 255
    21c6:	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    21ca:	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    21ce:	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    21d2:	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    21d6:	ldi	r24, 0x00	; 0
    21d8:	call	0x1a4	; 0x1a4 <eeprom_write>
    21dc:	lds	r24, 0x0129	; 0x800129 <task_flags>
    21e0:	andi	r24, 0xDF	; 223
    21e2:	sts	0x0129, r24	; 0x800129 <task_flags>
    21e6:	in	r24, 0x33	; 51
    21e8:	cpi	r24, 0x6A	; 106
    21ea:	brne	.+30     	; 0x220a <main+0x19d4>
    21ec:	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
    21f0:	cpse	r24, r1
    21f2:	rjmp	.+22     	; 0x220a <main+0x19d4>
    21f4:	ldi	r24, 0x68	; 104
    21f6:	out	0x33, r24	; 51
    21f8:	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    21fc:	and	r24, r24
    21fe:	breq	.+10     	; 0x220a <main+0x19d4>
    2200:	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    2204:	subi	r24, 0x01	; 1
    2206:	sts	0x0092, r24	; 0x800092 <beep_repeats>
    220a:	in	r24, 0x33	; 51
    220c:	cpi	r24, 0x68	; 104
    220e:	brne	.+32     	; 0x2230 <main+0x19fa>
    2210:	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
    2214:	cpse	r24, r1
    2216:	rjmp	.+24     	; 0x2230 <main+0x19fa>
    2218:	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    221c:	and	r24, r24
    221e:	breq	.+16     	; 0x2230 <main+0x19fa>
    2220:	lds	r20, 0x0092	; 0x800092 <beep_repeats>
    2224:	lds	r22, 0x0093	; 0x800093 <beep_off_saved>
    2228:	lds	r24, 0x0094	; 0x800094 <beep_on_saved>
    222c:	call	0x1bc	; 0x1bc <buzzer_beep>
    2230:	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
    2234:	subi	r24, 0xFF	; 255
    2236:	sts	0x0110, r24	; 0x800110 <wdt_timeout_cnt>
    223a:	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
    223e:	and	r24, r24
    2240:	breq	.+6      	; 0x2248 <main+0x1a12>
    2242:	wdr
    2244:	sts	0x010F, r1	; 0x80010f <wdt_clear_flag>
    2248:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    224c:	sbrc	r24, 0
    224e:	rjmp	.+330    	; 0x239a <main+0x1b64>
    2250:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2254:	andi	r24, 0xFE	; 254
    2256:	sts	0x009E, r24	; 0x80009e <timer_flags>
    225a:	ldi	r24, 0x3F	; 63
    225c:	out	0x17, r24	; 23
    225e:	ldi	r24, 0x62	; 98
    2260:	out	0x11, r24	; 17
    2262:	out	0x21, r15	; 33
    2264:	ldi	r24, 0x04	; 4
    2266:	out	0x25, r24	; 37
    2268:	lds	r24, 0x0123	; 0x800123 <service_flags>
    226c:	sbrs	r24, 3
    226e:	rjmp	.+566    	; 0x24a6 <main+0x1c70>
    2270:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2274:	andi	r24, 0xF7	; 247
    2276:	sts	0x0123, r24	; 0x800123 <service_flags>
    227a:	lds	r24, 0x0123	; 0x800123 <service_flags>
    227e:	sbrs	r24, 0
    2280:	rjmp	.+514    	; 0x2484 <main+0x1c4e>
    2282:	rjmp	.-2      	; 0x2282 <main+0x1a4c>
    2284:	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    2288:	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    228c:	rjmp	.-1040   	; 0x1e7e <main+0x1648>
    228e:	sts	0x00C4, r1	; 0x8000c4 <timer_16_comp+0x1>
    2292:	sts	0x00C3, r1	; 0x8000c3 <timer_16_comp>
    2296:	rjmp	.-990    	; 0x1eba <main+0x1684>
    2298:	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    229c:	cpi	r24, 0xFF	; 255
    229e:	brne	.+2      	; 0x22a2 <main+0x1a6c>
    22a0:	rjmp	.-924    	; 0x1f06 <main+0x16d0>
    22a2:	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    22a6:	subi	r24, 0xFF	; 255
    22a8:	sts	0x00DE, r24	; 0x8000de <temp_alarm_delay>
    22ac:	rjmp	.-936    	; 0x1f06 <main+0x16d0>
    22ae:	lds	r24, 0x0113	; 0x800113 <test_timer>
    22b2:	subi	r24, 0x01	; 1
    22b4:	sts	0x0113, r24	; 0x800113 <test_timer>
    22b8:	rjmp	.-922    	; 0x1f20 <main+0x16ea>
    22ba:	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    22be:	subi	r24, 0xFF	; 255
    22c0:	rjmp	.-862    	; 0x1f64 <main+0x172e>
    22c2:	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    22c6:	cpi	r18, 0xFF	; 255
    22c8:	breq	.+32     	; 0x22ea <main+0x1ab4>
    22ca:	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    22ce:	movw	r30, r24
    22d0:	subi	r30, 0x17	; 23
    22d2:	sbci	r31, 0xFF	; 255
    22d4:	ld	r20, Z
    22d6:	ldi	r19, 0x00	; 0
    22d8:	subi	r18, 0xFF	; 255
    22da:	sbci	r19, 0xFF	; 255
    22dc:	cp	r20, r18
    22de:	cpc	r1, r19
    22e0:	breq	.+8      	; 0x22ea <main+0x1ab4>
    22e2:	brcs	.+6      	; 0x22ea <main+0x1ab4>
    22e4:	ld	r18, Z
    22e6:	subi	r18, 0x01	; 1
    22e8:	st	Z, r18
    22ea:	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    22ee:	and	r18, r18
    22f0:	brne	.+2      	; 0x22f4 <main+0x1abe>
    22f2:	rjmp	.-788    	; 0x1fe0 <main+0x17aa>
    22f4:	movw	r30, r24
    22f6:	subi	r30, 0x17	; 23
    22f8:	sbci	r31, 0xFF	; 255
    22fa:	ld	r20, Z
    22fc:	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    2300:	subi	r18, 0x01	; 1
    2302:	sbc	r19, r19
    2304:	cp	r20, r18
    2306:	cpc	r1, r19
    2308:	brcs	.+2      	; 0x230c <main+0x1ad6>
    230a:	rjmp	.-812    	; 0x1fe0 <main+0x17aa>
    230c:	ld	r18, Z
    230e:	subi	r18, 0xFF	; 255
    2310:	rjmp	.-820    	; 0x1fde <main+0x17a8>
    2312:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2316:	andi	r24, 0xDF	; 223
    2318:	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    231c:	sts	0x0113, r1	; 0x800113 <test_timer>
    2320:	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2324:	andi	r24, 0x1F	; 31
    2326:	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    232a:	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    232e:	andi	r24, 0x7C	; 124
    2330:	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
    2334:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2338:	andi	r24, 0xBF	; 191
    233a:	sts	0x0123, r24	; 0x800123 <service_flags>
    233e:	rjmp	.-756    	; 0x204c <main+0x1816>
    2340:	lds	r24, 0x0125	; 0x800125 <state_flags>
    2344:	andi	r24, 0xFD	; 253
    2346:	sts	0x0125, r24	; 0x800125 <state_flags>
    234a:	rjmp	.-688    	; 0x209c <main+0x1866>
    234c:	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    2350:	rjmp	.-610    	; 0x20f0 <main+0x18ba>
    2352:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2356:	sbrc	r24, 4
    2358:	rjmp	.-600    	; 0x2102 <main+0x18cc>
    235a:	lds	r24, 0x0112	; 0x800112 <test_step>
    235e:	cpi	r24, 0x01	; 1
    2360:	brne	.+2      	; 0x2364 <main+0x1b2e>
    2362:	rjmp	.-610    	; 0x2102 <main+0x18cc>
    2364:	lds	r24, 0x0112	; 0x800112 <test_step>
    2368:	subi	r24, 0xFF	; 255
    236a:	sts	0x0112, r24	; 0x800112 <test_step>
    236e:	rjmp	.-622    	; 0x2102 <main+0x18cc>
    2370:	sts	0x011F, r1	; 0x80011f <frz_temp_set>
    2374:	rjmp	.-558    	; 0x2148 <main+0x1912>
    2376:	lds	r24, 0x0123	; 0x800123 <service_flags>
    237a:	sbrc	r24, 4
    237c:	rjmp	.-548    	; 0x215a <main+0x1924>
    237e:	lds	r24, 0x0112	; 0x800112 <test_step>
    2382:	cpi	r24, 0x01	; 1
    2384:	brne	.+2      	; 0x2388 <main+0x1b52>
    2386:	rjmp	.-558    	; 0x215a <main+0x1924>
    2388:	lds	r24, 0x0112	; 0x800112 <test_step>
    238c:	subi	r24, 0xFF	; 255
    238e:	sts	0x0112, r24	; 0x800112 <test_step>
    2392:	rjmp	.-570    	; 0x215a <main+0x1924>
    2394:	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    2398:	rjmp	.-464    	; 0x21ca <main+0x1994>
    239a:	lds	r24, 0x008F	; 0x80008f <proto_state>
    239e:	cpi	r24, 0x03	; 3
    23a0:	brne	.+2      	; 0x23a4 <main+0x1b6e>
    23a2:	rjmp	.+132    	; 0x2428 <main+0x1bf2>
    23a4:	brcc	.+16     	; 0x23b6 <main+0x1b80>
    23a6:	cpi	r24, 0x01	; 1
    23a8:	breq	.+72     	; 0x23f2 <main+0x1bbc>
    23aa:	cpi	r24, 0x02	; 2
    23ac:	breq	.+118    	; 0x2424 <main+0x1bee>
    23ae:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    23b2:	andi	r24, 0xFE	; 254
    23b4:	rjmp	.+100    	; 0x241a <main+0x1be4>
    23b6:	cpi	r24, 0x04	; 4
    23b8:	brne	.+2      	; 0x23bc <main+0x1b86>
    23ba:	rjmp	.+140    	; 0x2448 <main+0x1c12>
    23bc:	cpi	r24, 0x05	; 5
    23be:	brne	.-18     	; 0x23ae <main+0x1b78>
    23c0:	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    23c4:	cpi	r24, 0x2A	; 42
    23c6:	brcc	.+26     	; 0x23e2 <main+0x1bac>
    23c8:	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    23cc:	cpi	r24, 0x08	; 8
    23ce:	brcs	.+2      	; 0x23d2 <main+0x1b9c>
    23d0:	rjmp	.+142    	; 0x2460 <main+0x1c2a>
    23d2:	lds	r30, 0x008D	; 0x80008d <proto_cnt_b>
    23d6:	ldi	r31, 0x00	; 0
    23d8:	subi	r30, 0x90	; 144
    23da:	sbci	r31, 0xFF	; 255
    23dc:	ld	r24, Z
    23de:	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    23e2:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    23e6:	sbrc	r24, 0
    23e8:	rjmp	.+122    	; 0x2464 <main+0x1c2e>
    23ea:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    23ee:	andi	r24, 0x8B	; 139
    23f0:	rjmp	.-412    	; 0x2256 <main+0x1a20>
    23f2:	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    23f6:	cpi	r24, 0x06	; 6
    23f8:	brcs	.+2      	; 0x23fc <main+0x1bc6>
    23fa:	rjmp	.-428    	; 0x2250 <main+0x1a1a>
    23fc:	lds	r24, 0x0097	; 0x800097 <countdown_val>
    2400:	cpi	r24, 0x10	; 16
    2402:	brcc	.+28     	; 0x2420 <main+0x1bea>
    2404:	lds	r30, 0x0097	; 0x800097 <countdown_val>
    2408:	ldi	r31, 0x00	; 0
    240a:	subi	r30, 0x88	; 136
    240c:	sbci	r31, 0xFF	; 255
    240e:	ld	r24, Z
    2410:	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2414:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2418:	ori	r24, 0x40	; 64
    241a:	sts	0x009E, r24	; 0x80009e <timer_flags>
    241e:	rjmp	.-62     	; 0x23e2 <main+0x1bac>
    2420:	ldi	r24, 0x00	; 0
    2422:	rjmp	.-20     	; 0x2410 <main+0x1bda>
    2424:	ldi	r24, 0xAA	; 170
    2426:	rjmp	.-24     	; 0x2410 <main+0x1bda>
    2428:	lds	r24, 0x0078	; 0x800078 <proto_buf>
    242c:	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    2430:	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2434:	com	r24
    2436:	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    243a:	ldi	r24, 0x01	; 1
    243c:	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
    2440:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2444:	ori	r24, 0x50	; 80
    2446:	rjmp	.-46     	; 0x241a <main+0x1be4>
    2448:	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
    244c:	andi	r24, 0x7F	; 127
    244e:	sts	0x0088, r24	; 0x800088 <proto_tick_snap>
    2452:	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    2456:	and	r24, r24
    2458:	breq	.-18     	; 0x2448 <main+0x1c12>
    245a:	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    245e:	rjmp	.-80     	; 0x2410 <main+0x1bda>
    2460:	ldi	r24, 0x00	; 0
    2462:	rjmp	.-134    	; 0x23de <main+0x1ba8>
    2464:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2468:	andi	r24, 0x30	; 48
    246a:	brne	.+20     	; 0x2480 <main+0x1c4a>
    246c:	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2470:	ori	r24, 0x04	; 4
    2472:	sts	0x009E, r24	; 0x80009e <timer_flags>
    2476:	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    247a:	com	r24
    247c:	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    2480:	sbi	0x0a, 5	; 10
    2482:	rjmp	.-554    	; 0x225a <main+0x1a24>
    2484:	lds	r24, 0x0123	; 0x800123 <service_flags>
    2488:	ori	r24, 0x01	; 1
    248a:	sts	0x0123, r24	; 0x800123 <service_flags>
    248e:	ldi	r24, 0x1E	; 30
    2490:	sts	0x0113, r24	; 0x800113 <test_timer>
    2494:	sts	0x0111, r1	; 0x800111 <output_state>
    2498:	ldi	r24, 0x01	; 1
    249a:	sts	0x0112, r24	; 0x800112 <test_step>
    249e:	ldi	r22, 0xAA	; 170
    24a0:	ldi	r24, 0xAA	; 170
    24a2:	call	0x1a4	; 0x1a4 <eeprom_write>
    24a6:	lds	r24, 0x0123	; 0x800123 <service_flags>
    24aa:	sbrc	r24, 0
    24ac:	rjmp	.+4      	; 0x24b2 <main+0x1c7c>
    24ae:	jmp	0x9b4	; 0x9b4 <main+0x17e>
    24b2:	lds	r24, 0x0123	; 0x800123 <service_flags>
    24b6:	andi	r24, 0xBF	; 191
    24b8:	sts	0x0123, r24	; 0x800123 <service_flags>
    24bc:	lds	r24, 0x0112	; 0x800112 <test_step>
    24c0:	cpi	r24, 0x02	; 2
    24c2:	brne	.+2      	; 0x24c6 <main+0x1c90>
    24c4:	rjmp	.+126    	; 0x2544 <main+0x1d0e>
    24c6:	brcc	.+76     	; 0x2514 <main+0x1cde>
    24c8:	ldi	r19, 0x00	; 0
    24ca:	ldi	r18, 0x00	; 0
    24cc:	cpi	r24, 0x01	; 1
    24ce:	breq	.+4      	; 0x24d4 <main+0x1c9e>
    24d0:	jmp	0x9a8	; 0x9a8 <main+0x172>
    24d4:	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    24d8:	lsr	r24
    24da:	andi	r24, 0x01	; 1
    24dc:	neg	r24
    24de:	movw	r30, r18
    24e0:	subi	r30, 0xFC	; 252
    24e2:	sbci	r31, 0xFE	; 254
    24e4:	st	Z, r24
    24e6:	subi	r18, 0xFF	; 255
    24e8:	sbci	r19, 0xFF	; 255
    24ea:	cpi	r18, 0x08	; 8
    24ec:	cpc	r19, r1
    24ee:	brne	.-28     	; 0x24d4 <main+0x1c9e>
    24f0:	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    24f4:	sbrs	r24, 4
    24f6:	rjmp	.+4      	; 0x24fc <main+0x1cc6>
    24f8:	jmp	0x9a8	; 0x9a8 <main+0x172>
    24fc:	ldi	r20, 0x00	; 0
    24fe:	ldi	r22, 0x00	; 0
    2500:	ldi	r24, 0xFF	; 255
    2502:	call	0x1bc	; 0x1bc <buzzer_beep>
    2506:	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    250a:	ori	r24, 0x10	; 16
    250c:	sts	0x00A1, r24	; 0x8000a1 <test_init_flags>
    2510:	jmp	0x9a8	; 0x9a8 <main+0x172>
    2514:	cpi	r24, 0x03	; 3
    2516:	breq	.+98     	; 0x257a <main+0x1d44>
    2518:	cpi	r24, 0x04	; 4
    251a:	breq	.+4      	; 0x2520 <main+0x1cea>
    251c:	jmp	0x9a8	; 0x9a8 <main+0x172>
    2520:	ldi	r24, 0xFF	; 255
    2522:	sts	0x0104, r24	; 0x800104 <disp_seg>
    2526:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    252a:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    252e:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2532:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2536:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    253a:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    253e:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2542:	rjmp	.+46     	; 0x2572 <main+0x1d3c>
    2544:	ldi	r24, 0xFF	; 255
    2546:	sts	0x0104, r24	; 0x800104 <disp_seg>
    254a:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    254e:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2552:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2556:	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    255a:	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    255e:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2562:	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2566:	ldi	r24, 0xF7	; 247
    2568:	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    256c:	ldi	r24, 0xFB	; 251
    256e:	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2572:	call	0x29e	; 0x29e <check_door_switches>
    2576:	jmp	0x9a8	; 0x9a8 <main+0x172>
    257a:	call	0x29e	; 0x29e <check_door_switches>
    257e:	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    2582:	cpi	r24, 0x05	; 5
    2584:	brne	.+2      	; 0x2588 <main+0x1d52>
    2586:	rjmp	.+150    	; 0x261e <main+0x1de8>
    2588:	brcs	.+2      	; 0x258c <main+0x1d56>
    258a:	rjmp	.+130    	; 0x260e <main+0x1dd8>
    258c:	cpi	r24, 0x03	; 3
    258e:	brne	.+2      	; 0x2592 <main+0x1d5c>
    2590:	rjmp	.+150    	; 0x2628 <main+0x1df2>
    2592:	lds	r24, 0x00F6	; 0x8000f6 <adc_temp_val>
    2596:	cpi	r24, 0x1E	; 30
    2598:	brcs	.+2      	; 0x259c <main+0x1d66>
    259a:	rjmp	.+176    	; 0x264c <main+0x1e16>
    259c:	lds	r25, 0x0106	; 0x800106 <disp_seg+0x2>
    25a0:	ori	r25, 0x08	; 8
    25a2:	sts	0x0106, r25	; 0x800106 <disp_seg+0x2>
    25a6:	lds	r25, 0x0104	; 0x800104 <disp_seg>
    25aa:	ori	r25, 0x0C	; 12
    25ac:	sts	0x0104, r25	; 0x800104 <disp_seg>
    25b0:	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    25b4:	ori	r25, 0x08	; 8
    25b6:	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    25ba:	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    25be:	ori	r25, 0x08	; 8
    25c0:	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    25c4:	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    25c8:	sbrs	r24, 0
    25ca:	rjmp	.+104    	; 0x2634 <main+0x1dfe>
    25cc:	ori	r25, 0x08	; 8
    25ce:	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    25d2:	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    25d6:	sbrs	r24, 1
    25d8:	rjmp	.+94     	; 0x2638 <main+0x1e02>
    25da:	ori	r25, 0x08	; 8
    25dc:	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    25e0:	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    25e4:	sbrs	r24, 2
    25e6:	rjmp	.+84     	; 0x263c <main+0x1e06>
    25e8:	ori	r25, 0x04	; 4
    25ea:	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    25ee:	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    25f2:	sbrs	r24, 3
    25f4:	rjmp	.+74     	; 0x2640 <main+0x1e0a>
    25f6:	ori	r25, 0x08	; 8
    25f8:	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    25fc:	sbrs	r24, 4
    25fe:	rjmp	.+68     	; 0x2644 <main+0x1e0e>
    2600:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2604:	ori	r24, 0x08	; 8
    2606:	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    260a:	jmp	0x9a8	; 0x9a8 <main+0x172>
    260e:	cpi	r24, 0x07	; 7
    2610:	breq	.+28     	; 0x262e <main+0x1df8>
    2612:	cpi	r24, 0x09	; 9
    2614:	breq	.+2      	; 0x2618 <main+0x1de2>
    2616:	rjmp	.-134    	; 0x2592 <main+0x1d5c>
    2618:	lds	r24, 0x00E7	; 0x8000e7 <test_sensor+0x2>
    261c:	rjmp	.+4      	; 0x2622 <main+0x1dec>
    261e:	lds	r24, 0x00E6	; 0x8000e6 <test_sensor+0x1>
    2622:	sts	0x00F6, r24	; 0x8000f6 <adc_temp_val>
    2626:	rjmp	.-150    	; 0x2592 <main+0x1d5c>
    2628:	lds	r24, 0x00E5	; 0x8000e5 <test_sensor>
    262c:	rjmp	.-12     	; 0x2622 <main+0x1dec>
    262e:	lds	r24, 0x00E8	; 0x8000e8 <test_sensor+0x3>
    2632:	rjmp	.-18     	; 0x2622 <main+0x1dec>
    2634:	andi	r25, 0xF7	; 247
    2636:	rjmp	.-106    	; 0x25ce <main+0x1d98>
    2638:	andi	r25, 0xF7	; 247
    263a:	rjmp	.-96     	; 0x25dc <main+0x1da6>
    263c:	andi	r25, 0xFB	; 251
    263e:	rjmp	.-86     	; 0x25ea <main+0x1db4>
    2640:	andi	r25, 0xF7	; 247
    2642:	rjmp	.-76     	; 0x25f8 <main+0x1dc2>
    2644:	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2648:	andi	r24, 0xF7	; 247
    264a:	rjmp	.-70     	; 0x2606 <main+0x1dd0>
    264c:	subi	r24, 0x1E	; 30
    264e:	lds	r25, 0x010A	; 0x80010a <disp_seg+0x6>
    2652:	ori	r25, 0x08	; 8
    2654:	sts	0x010A, r25	; 0x80010a <disp_seg+0x6>
    2658:	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    265c:	ori	r25, 0x08	; 8
    265e:	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    2662:	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2666:	ori	r25, 0x04	; 4
    2668:	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    266c:	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    2670:	ori	r25, 0x08	; 8
    2672:	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    2676:	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    267a:	ori	r25, 0x08	; 8
    267c:	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    2680:	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    2684:	sbrs	r24, 0
    2686:	rjmp	.+66     	; 0x26ca <main+0x1e94>
    2688:	andi	r25, 0xF7	; 247
    268a:	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    268e:	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2692:	sbrs	r24, 1
    2694:	rjmp	.+56     	; 0x26ce <main+0x1e98>
    2696:	andi	r25, 0xF7	; 247
    2698:	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    269c:	lds	r25, 0x0104	; 0x800104 <disp_seg>
    26a0:	sbrs	r24, 2
    26a2:	rjmp	.+46     	; 0x26d2 <main+0x1e9c>
    26a4:	andi	r25, 0xFB	; 251
    26a6:	sts	0x0104, r25	; 0x800104 <disp_seg>
    26aa:	lds	r25, 0x0104	; 0x800104 <disp_seg>
    26ae:	sbrs	r24, 3
    26b0:	rjmp	.+36     	; 0x26d6 <main+0x1ea0>
    26b2:	andi	r25, 0xF7	; 247
    26b4:	sts	0x0104, r25	; 0x800104 <disp_seg>
    26b8:	sbrs	r24, 4
    26ba:	rjmp	.+30     	; 0x26da <main+0x1ea4>
    26bc:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    26c0:	andi	r24, 0xF7	; 247
    26c2:	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    26c6:	jmp	0x9a8	; 0x9a8 <main+0x172>
    26ca:	ori	r25, 0x08	; 8
    26cc:	rjmp	.-68     	; 0x268a <main+0x1e54>
    26ce:	ori	r25, 0x08	; 8
    26d0:	rjmp	.-58     	; 0x2698 <main+0x1e62>
    26d2:	ori	r25, 0x04	; 4
    26d4:	rjmp	.-48     	; 0x26a6 <main+0x1e70>
    26d6:	ori	r25, 0x08	; 8
    26d8:	rjmp	.-38     	; 0x26b4 <main+0x1e7e>
    26da:	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    26de:	ori	r24, 0x08	; 8
    26e0:	rjmp	.-32     	; 0x26c2 <main+0x1e8c>

000026e2 <__tablejump2__>:
    26e2:	add	r30, r30
    26e4:	adc	r31, r31
    26e6:	lpm	r0, Z+
    26e8:	lpm	r31, Z
    26ea:	mov	r30, r0
    26ec:	ijmp

000026ee <_exit>:
    26ee:	cli

000026f0 <__stop_program>:
    26f0:	rjmp	.-2      	; 0x26f0 <__stop_program>
