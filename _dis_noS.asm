
main.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 2a 00 	jmp	0x54	; 0x54 <__ctors_end>
       4:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
       8:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
       c:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      10:	0c 94 2a 01 	jmp	0x254	; 0x254 <__vector_4>
      14:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      18:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      1c:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      20:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      24:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      28:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      2c:	0c 94 e2 02 	jmp	0x5c4	; 0x5c4 <__vector_11>
      30:	0c 94 51 03 	jmp	0x6a2	; 0x6a2 <__vector_12>
      34:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      38:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      3c:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      40:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      44:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      48:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      4c:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>
      50:	0c 94 47 00 	jmp	0x8e	; 0x8e <__bad_interrupt>

00000054 <__ctors_end>:
      54:	11 24       	eor	r1, r1
      56:	1f be       	out	0x3f, r1	; 63
      58:	cf e5       	ldi	r28, 0x5F	; 95
      5a:	d4 e0       	ldi	r29, 0x04	; 4
      5c:	de bf       	out	0x3e, r29	; 62
      5e:	cd bf       	out	0x3d, r28	; 61

00000060 <__do_copy_data>:
      60:	10 e0       	ldi	r17, 0x00	; 0
      62:	a0 e6       	ldi	r26, 0x60	; 96
      64:	b0 e0       	ldi	r27, 0x00	; 0
      66:	e0 ec       	ldi	r30, 0xC0	; 192
      68:	f5 e2       	ldi	r31, 0x25	; 37
      6a:	02 c0       	rjmp	.+4      	; 0x70 <__do_copy_data+0x10>
      6c:	05 90       	lpm	r0, Z+
      6e:	0d 92       	st	X+, r0
      70:	a0 37       	cpi	r26, 0x70	; 112
      72:	b1 07       	cpc	r27, r17
      74:	d9 f7       	brne	.-10     	; 0x6c <__do_copy_data+0xc>

00000076 <__do_clear_bss>:
      76:	21 e0       	ldi	r18, 0x01	; 1
      78:	a0 e7       	ldi	r26, 0x70	; 112
      7a:	b0 e0       	ldi	r27, 0x00	; 0
      7c:	01 c0       	rjmp	.+2      	; 0x80 <.do_clear_bss_start>

0000007e <.do_clear_bss_loop>:
      7e:	1d 92       	st	X+, r1

00000080 <.do_clear_bss_start>:
      80:	ab 34       	cpi	r26, 0x4B	; 75
      82:	b2 07       	cpc	r27, r18
      84:	e1 f7       	brne	.-8      	; 0x7e <.do_clear_bss_loop>
      86:	0e 94 97 03 	call	0x72e	; 0x72e <main>
      8a:	0c 94 de 12 	jmp	0x25bc	; 0x25bc <_exit>

0000008e <__bad_interrupt>:
      8e:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

00000092 <eeprom_read>:
      92:	e1 99       	sbic	0x1c, 1	; 28
      94:	fe cf       	rjmp	.-4      	; 0x92 <eeprom_read>
      96:	90 e0       	ldi	r25, 0x00	; 0
      98:	9f bb       	out	0x1f, r25	; 31
      9a:	8e bb       	out	0x1e, r24	; 30
      9c:	e0 9a       	sbi	0x1c, 0	; 28
      9e:	8d b3       	in	r24, 0x1d	; 29
      a0:	08 95       	ret

000000a2 <eeprom_write>:
      a2:	e1 99       	sbic	0x1c, 1	; 28
      a4:	fe cf       	rjmp	.-4      	; 0xa2 <eeprom_write>
      a6:	90 e0       	ldi	r25, 0x00	; 0
      a8:	9f bb       	out	0x1f, r25	; 31
      aa:	8e bb       	out	0x1e, r24	; 30
      ac:	6d bb       	out	0x1d, r22	; 29
      ae:	e2 9a       	sbi	0x1c, 2	; 28
      b0:	e1 9a       	sbi	0x1c, 1	; 28
      b2:	08 95       	ret

000000b4 <buzzer_beep>:
      b4:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
      b8:	60 93 95 00 	sts	0x0095, r22	; 0x800095 <beep_off_cnt>
      bc:	80 93 94 00 	sts	0x0094, r24	; 0x800094 <beep_on_saved>
      c0:	60 93 93 00 	sts	0x0093, r22	; 0x800093 <beep_off_saved>
      c4:	40 93 92 00 	sts	0x0092, r20	; 0x800092 <beep_repeats>
      c8:	8a e6       	ldi	r24, 0x6A	; 106
      ca:	83 bf       	out	0x33, r24	; 51
      cc:	8f eb       	ldi	r24, 0xBF	; 191
      ce:	8c bf       	out	0x3c, r24	; 60
      d0:	08 95       	ret

000000d2 <button_scan_poll>:
      d2:	0f 93       	push	r16
      d4:	1f 93       	push	r17
      d6:	cf 93       	push	r28
      d8:	df 93       	push	r29
      da:	09 b3       	in	r16, 0x19	; 25
      dc:	00 71       	andi	r16, 0x10	; 16
      de:	86 30       	cpi	r24, 0x06	; 6
      e0:	08 f0       	brcs	.+2      	; 0xe4 <button_scan_poll+0x12>
      e2:	51 c0       	rjmp	.+162    	; 0x186 <button_scan_poll+0xb4>
      e4:	94 e0       	ldi	r25, 0x04	; 4
      e6:	89 9f       	mul	r24, r25
      e8:	e0 01       	movw	r28, r0
      ea:	11 24       	eor	r1, r1
      ec:	cd 5c       	subi	r28, 0xCD	; 205
      ee:	de 4f       	sbci	r29, 0xFE	; 254
      f0:	00 23       	and	r16, r16
      f2:	e9 f0       	breq	.+58     	; 0x12e <button_scan_poll+0x5c>
      f4:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
      f8:	91 fd       	sbrc	r25, 1
      fa:	04 c0       	rjmp	.+8      	; 0x104 <button_scan_poll+0x32>
      fc:	90 91 22 01 	lds	r25, 0x0122	; 0x800122 <sensor_status>
     100:	93 ff       	sbrs	r25, 3
     102:	15 c0       	rjmp	.+42     	; 0x12e <button_scan_poll+0x5c>
     104:	48 81       	ld	r20, Y
     106:	59 81       	ldd	r21, Y+1	; 0x01
     108:	6a 81       	ldd	r22, Y+2	; 0x02
     10a:	7b 81       	ldd	r23, Y+3	; 0x03
     10c:	4f 3f       	cpi	r20, 0xFF	; 255
     10e:	5f 4f       	sbci	r21, 0xFF	; 255
     110:	6f 4f       	sbci	r22, 0xFF	; 255
     112:	7f 4f       	sbci	r23, 0xFF	; 255
     114:	61 f0       	breq	.+24     	; 0x12e <button_scan_poll+0x5c>
     116:	48 81       	ld	r20, Y
     118:	59 81       	ldd	r21, Y+1	; 0x01
     11a:	6a 81       	ldd	r22, Y+2	; 0x02
     11c:	7b 81       	ldd	r23, Y+3	; 0x03
     11e:	4f 5f       	subi	r20, 0xFF	; 255
     120:	5f 4f       	sbci	r21, 0xFF	; 255
     122:	6f 4f       	sbci	r22, 0xFF	; 255
     124:	7f 4f       	sbci	r23, 0xFF	; 255
     126:	48 83       	st	Y, r20
     128:	59 83       	std	Y+1, r21	; 0x01
     12a:	6a 83       	std	Y+2, r22	; 0x02
     12c:	7b 83       	std	Y+3, r23	; 0x03
     12e:	48 81       	ld	r20, Y
     130:	59 81       	ldd	r21, Y+1	; 0x01
     132:	6a 81       	ldd	r22, Y+2	; 0x02
     134:	7b 81       	ldd	r23, Y+3	; 0x03
     136:	40 31       	cpi	r20, 0x10	; 16
     138:	51 05       	cpc	r21, r1
     13a:	61 05       	cpc	r22, r1
     13c:	71 05       	cpc	r23, r1
     13e:	c1 f4       	brne	.+48     	; 0x170 <button_scan_poll+0x9e>
     140:	18 2f       	mov	r17, r24
     142:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
     146:	40 e0       	ldi	r20, 0x00	; 0
     148:	60 e0       	ldi	r22, 0x00	; 0
     14a:	8f e0       	ldi	r24, 0x0F	; 15
     14c:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
     150:	81 e0       	ldi	r24, 0x01	; 1
     152:	90 e0       	ldi	r25, 0x00	; 0
     154:	01 c0       	rjmp	.+2      	; 0x158 <button_scan_poll+0x86>
     156:	88 0f       	add	r24, r24
     158:	1a 95       	dec	r17
     15a:	ea f7       	brpl	.-6      	; 0x156 <button_scan_poll+0x84>
     15c:	90 91 b2 00 	lds	r25, 0x00B2	; 0x8000b2 <btn_edge_flags>
     160:	98 2b       	or	r25, r24
     162:	90 93 b2 00 	sts	0x00B2, r25	; 0x8000b2 <btn_edge_flags>
     166:	90 91 b1 00 	lds	r25, 0x00B1	; 0x8000b1 <btn_latch_flags>
     16a:	89 2b       	or	r24, r25
     16c:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     170:	01 11       	cpse	r16, r1
     172:	04 c0       	rjmp	.+8      	; 0x17c <button_scan_poll+0xaa>
     174:	18 82       	st	Y, r1
     176:	19 82       	std	Y+1, r1	; 0x01
     178:	1a 82       	std	Y+2, r1	; 0x02
     17a:	1b 82       	std	Y+3, r1	; 0x03
     17c:	df 91       	pop	r29
     17e:	cf 91       	pop	r28
     180:	1f 91       	pop	r17
     182:	0f 91       	pop	r16
     184:	08 95       	ret
     186:	cb e2       	ldi	r28, 0x2B	; 43
     188:	d1 e0       	ldi	r29, 0x01	; 1
     18a:	86 30       	cpi	r24, 0x06	; 6
     18c:	09 f0       	breq	.+2      	; 0x190 <button_scan_poll+0xbe>
     18e:	b0 cf       	rjmp	.-160    	; 0xf0 <button_scan_poll+0x1e>
     190:	cf e2       	ldi	r28, 0x2F	; 47
     192:	d1 e0       	ldi	r29, 0x01	; 1
     194:	ad cf       	rjmp	.-166    	; 0xf0 <button_scan_poll+0x1e>

00000196 <check_door_switches>:
     196:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     19a:	82 33       	cpi	r24, 0x32	; 50
     19c:	58 f5       	brcc	.+86     	; 0x1f4 <check_door_switches+0x5e>
     19e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1a2:	88 60       	ori	r24, 0x08	; 8
     1a4:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     1a8:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     1ac:	82 33       	cpi	r24, 0x32	; 50
     1ae:	30 f5       	brcc	.+76     	; 0x1fc <check_door_switches+0x66>
     1b0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1b4:	80 61       	ori	r24, 0x10	; 16
     1b6:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     1ba:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1be:	88 71       	andi	r24, 0x18	; 24
     1c0:	09 f5       	brne	.+66     	; 0x204 <check_door_switches+0x6e>
     1c2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1c6:	81 60       	ori	r24, 0x01	; 1
     1c8:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     1cc:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1d0:	8d 7f       	andi	r24, 0xFD	; 253
     1d2:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     1d6:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     1da:	10 92 d7 00 	sts	0x00D7, r1	; 0x8000d7 <door_closed_flag>
     1de:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     1e2:	8f 7b       	andi	r24, 0xBF	; 191
     1e4:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     1e8:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     1ec:	8f 7b       	andi	r24, 0xBF	; 191
     1ee:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
     1f2:	08 95       	ret
     1f4:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     1f8:	87 7f       	andi	r24, 0xF7	; 247
     1fa:	d4 cf       	rjmp	.-88     	; 0x1a4 <check_door_switches+0xe>
     1fc:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     200:	8f 7e       	andi	r24, 0xEF	; 239
     202:	d9 cf       	rjmp	.-78     	; 0x1b6 <check_door_switches+0x20>
     204:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     208:	8e 7f       	andi	r24, 0xFE	; 254
     20a:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     20e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     212:	82 60       	ori	r24, 0x02	; 2
     214:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     218:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
     21c:	88 30       	cpi	r24, 0x08	; 8
     21e:	28 f0       	brcs	.+10     	; 0x22a <check_door_switches+0x94>
     220:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     224:	81 60       	ori	r24, 0x01	; 1
     226:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     22a:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
     22e:	8c 33       	cpi	r24, 0x3C	; 60
     230:	80 f0       	brcs	.+32     	; 0x252 <check_door_switches+0xbc>
     232:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     236:	86 fd       	sbrc	r24, 6
     238:	0c c0       	rjmp	.+24     	; 0x252 <check_door_switches+0xbc>
     23a:	4c e3       	ldi	r20, 0x3C	; 60
     23c:	62 e3       	ldi	r22, 0x32	; 50
     23e:	82 e3       	ldi	r24, 0x32	; 50
     240:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
     244:	10 92 d8 00 	sts	0x00D8, r1	; 0x8000d8 <door_open_timer>
     248:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     24c:	80 64       	ori	r24, 0x40	; 64
     24e:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     252:	08 95       	ret

00000254 <__vector_4>:
     254:	1f 92       	push	r1
     256:	0f 92       	push	r0
     258:	0f b6       	in	r0, 0x3f	; 63
     25a:	0f 92       	push	r0
     25c:	11 24       	eor	r1, r1
     25e:	2f 93       	push	r18
     260:	3f 93       	push	r19
     262:	4f 93       	push	r20
     264:	5f 93       	push	r21
     266:	6f 93       	push	r22
     268:	7f 93       	push	r23
     26a:	8f 93       	push	r24
     26c:	9f 93       	push	r25
     26e:	af 93       	push	r26
     270:	bf 93       	push	r27
     272:	ef 93       	push	r30
     274:	ff 93       	push	r31
     276:	84 b5       	in	r24, 0x24	; 36
     278:	81 54       	subi	r24, 0x41	; 65
     27a:	84 bd       	out	0x24, r24	; 36
     27c:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
     280:	8f 5f       	subi	r24, 0xFF	; 255
     282:	80 93 0f 01 	sts	0x010F, r24	; 0x80010f <wdt_clear_flag>
     286:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
     28a:	88 23       	and	r24, r24
     28c:	19 f0       	breq	.+6      	; 0x294 <__vector_4+0x40>
     28e:	a8 95       	wdr
     290:	10 92 10 01 	sts	0x0110, r1	; 0x800110 <wdt_timeout_cnt>
     294:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     298:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     29c:	89 2b       	or	r24, r25
     29e:	49 f0       	breq	.+18     	; 0x2b2 <__vector_4+0x5e>
     2a0:	80 91 d1 00 	lds	r24, 0x00D1	; 0x8000d1 <delay_cnt16>
     2a4:	90 91 d2 00 	lds	r25, 0x00D2	; 0x8000d2 <delay_cnt16+0x1>
     2a8:	01 97       	sbiw	r24, 0x01	; 1
     2aa:	90 93 d2 00 	sts	0x00D2, r25	; 0x8000d2 <delay_cnt16+0x1>
     2ae:	80 93 d1 00 	sts	0x00D1, r24	; 0x8000d1 <delay_cnt16>
     2b2:	80 91 9a 00 	lds	r24, 0x009A	; 0x80009a <periodic_flags>
     2b6:	81 60       	ori	r24, 0x01	; 1
     2b8:	80 93 9a 00 	sts	0x009A, r24	; 0x80009a <periodic_flags>
     2bc:	80 91 b0 00 	lds	r24, 0x00B0	; 0x8000b0 <btn_sm_state>
     2c0:	8f 3e       	cpi	r24, 0xEF	; 239
     2c2:	09 f4       	brne	.+2      	; 0x2c6 <__vector_4+0x72>
     2c4:	2a c1       	rjmp	.+596    	; 0x51a <__stack+0xbb>
     2c6:	80 f4       	brcc	.+32     	; 0x2e8 <__vector_4+0x94>
     2c8:	8f 3b       	cpi	r24, 0xBF	; 191
     2ca:	59 f1       	breq	.+86     	; 0x322 <__vector_4+0xce>
     2cc:	8f 3d       	cpi	r24, 0xDF	; 223
     2ce:	09 f4       	brne	.+2      	; 0x2d2 <__vector_4+0x7e>
     2d0:	1b c1       	rjmp	.+566    	; 0x508 <__stack+0xa9>
     2d2:	8f 37       	cpi	r24, 0x7F	; 127
     2d4:	81 f4       	brne	.+32     	; 0x2f6 <__vector_4+0xa2>
     2d6:	87 e0       	ldi	r24, 0x07	; 7
     2d8:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     2dc:	80 91 ad 00 	lds	r24, 0x00AD	; 0x8000ad <btn_scan_hi>
     2e0:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     2e4:	8f eb       	ldi	r24, 0xBF	; 191
     2e6:	25 c0       	rjmp	.+74     	; 0x332 <__vector_4+0xde>
     2e8:	8b 3f       	cpi	r24, 0xFB	; 251
     2ea:	09 f4       	brne	.+2      	; 0x2ee <__vector_4+0x9a>
     2ec:	28 c1       	rjmp	.+592    	; 0x53e <__stack+0xdf>
     2ee:	58 f4       	brcc	.+22     	; 0x306 <__vector_4+0xb2>
     2f0:	87 3f       	cpi	r24, 0xF7	; 247
     2f2:	09 f4       	brne	.+2      	; 0x2f6 <__vector_4+0xa2>
     2f4:	1b c1       	rjmp	.+566    	; 0x52c <__stack+0xcd>
     2f6:	8f eb       	ldi	r24, 0xBF	; 191
     2f8:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     2fc:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     300:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     304:	18 c0       	rjmp	.+48     	; 0x336 <__vector_4+0xe2>
     306:	8d 3f       	cpi	r24, 0xFD	; 253
     308:	09 f4       	brne	.+2      	; 0x30c <__vector_4+0xb8>
     30a:	22 c1       	rjmp	.+580    	; 0x550 <__stack+0xf1>
     30c:	8e 3f       	cpi	r24, 0xFE	; 254
     30e:	99 f7       	brne	.-26     	; 0x2f6 <__vector_4+0xa2>
     310:	86 e0       	ldi	r24, 0x06	; 6
     312:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     316:	80 91 ae 00 	lds	r24, 0x00AE	; 0x8000ae <btn_scan_lo>
     31a:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     31e:	8f e7       	ldi	r24, 0x7F	; 127
     320:	08 c0       	rjmp	.+16     	; 0x332 <__vector_4+0xde>
     322:	80 e0       	ldi	r24, 0x00	; 0
     324:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     328:	80 91 a7 00 	lds	r24, 0x00A7	; 0x8000a7 <btn_state>
     32c:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     330:	8f ed       	ldi	r24, 0xDF	; 223
     332:	80 93 b0 00 	sts	0x00B0, r24	; 0x8000b0 <btn_sm_state>
     336:	20 91 b0 00 	lds	r18, 0x00B0	; 0x8000b0 <btn_sm_state>
     33a:	40 91 af 00 	lds	r20, 0x00AF	; 0x8000af <btn_adc_mux>
     33e:	ae 98       	cbi	0x15, 6	; 21
     340:	90 e0       	ldi	r25, 0x00	; 0
     342:	80 e0       	ldi	r24, 0x00	; 0
     344:	50 e0       	ldi	r21, 0x00	; 0
     346:	ba 01       	movw	r22, r20
     348:	08 2e       	mov	r0, r24
     34a:	02 c0       	rjmp	.+4      	; 0x350 <__vector_4+0xfc>
     34c:	75 95       	asr	r23
     34e:	67 95       	ror	r22
     350:	0a 94       	dec	r0
     352:	e2 f7       	brpl	.-8      	; 0x34c <__vector_4+0xf8>
     354:	60 ff       	sbrs	r22, 0
     356:	05 c1       	rjmp	.+522    	; 0x562 <__stack+0x103>
     358:	a9 9a       	sbi	0x15, 1	; 21
     35a:	a8 9a       	sbi	0x15, 0	; 21
     35c:	a8 98       	cbi	0x15, 0	; 21
     35e:	01 96       	adiw	r24, 0x01	; 1
     360:	88 30       	cpi	r24, 0x08	; 8
     362:	91 05       	cpc	r25, r1
     364:	81 f7       	brne	.-32     	; 0x346 <__vector_4+0xf2>
     366:	90 e0       	ldi	r25, 0x00	; 0
     368:	80 e0       	ldi	r24, 0x00	; 0
     36a:	30 e0       	ldi	r19, 0x00	; 0
     36c:	a9 01       	movw	r20, r18
     36e:	08 2e       	mov	r0, r24
     370:	02 c0       	rjmp	.+4      	; 0x376 <__vector_4+0x122>
     372:	55 95       	asr	r21
     374:	47 95       	ror	r20
     376:	0a 94       	dec	r0
     378:	e2 f7       	brpl	.-8      	; 0x372 <__vector_4+0x11e>
     37a:	40 ff       	sbrs	r20, 0
     37c:	f4 c0       	rjmp	.+488    	; 0x566 <__stack+0x107>
     37e:	a9 9a       	sbi	0x15, 1	; 21
     380:	a8 9a       	sbi	0x15, 0	; 21
     382:	a8 98       	cbi	0x15, 0	; 21
     384:	01 96       	adiw	r24, 0x01	; 1
     386:	88 30       	cpi	r24, 0x08	; 8
     388:	91 05       	cpc	r25, r1
     38a:	81 f7       	brne	.-32     	; 0x36c <__vector_4+0x118>
     38c:	ae 9a       	sbi	0x15, 6	; 21
     38e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     392:	80 ff       	sbrs	r24, 0
     394:	ea c0       	rjmp	.+468    	; 0x56a <__stack+0x10b>
     396:	95 98       	cbi	0x12, 5	; 18
     398:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     39c:	83 ff       	sbrs	r24, 3
     39e:	e7 c0       	rjmp	.+462    	; 0x56e <__stack+0x10f>
     3a0:	96 98       	cbi	0x12, 6	; 18
     3a2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     3a6:	84 ff       	sbrs	r24, 4
     3a8:	e4 c0       	rjmp	.+456    	; 0x572 <__stack+0x113>
     3aa:	c2 98       	cbi	0x18, 2	; 24
     3ac:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     3b0:	81 ff       	sbrs	r24, 1
     3b2:	e1 c0       	rjmp	.+450    	; 0x576 <__stack+0x117>
     3b4:	c4 98       	cbi	0x18, 4	; 24
     3b6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     3ba:	82 ff       	sbrs	r24, 2
     3bc:	de c0       	rjmp	.+444    	; 0x57a <__stack+0x11b>
     3be:	c1 98       	cbi	0x18, 1	; 24
     3c0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     3c4:	85 ff       	sbrs	r24, 5
     3c6:	db c0       	rjmp	.+438    	; 0x57e <__stack+0x11f>
     3c8:	c0 98       	cbi	0x18, 0	; 24
     3ca:	36 99       	sbic	0x06, 6	; 6
     3cc:	39 c0       	rjmp	.+114    	; 0x440 <__LOCK_REGION_LENGTH__+0x40>
     3ce:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     3d2:	84 30       	cpi	r24, 0x04	; 4
     3d4:	08 f0       	brcs	.+2      	; 0x3d8 <__vector_4+0x184>
     3d6:	d5 c0       	rjmp	.+426    	; 0x582 <__stack+0x123>
     3d8:	85 b1       	in	r24, 0x05	; 5
     3da:	80 93 f8 00 	sts	0x00F8, r24	; 0x8000f8 <adc_ch_prev>
     3de:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     3e2:	86 fd       	sbrc	r24, 6
     3e4:	2d c0       	rjmp	.+90     	; 0x440 <__LOCK_REGION_LENGTH__+0x40>
     3e6:	80 91 f8 00 	lds	r24, 0x00F8	; 0x8000f8 <adc_ch_prev>
     3ea:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     3ee:	f0 e0       	ldi	r31, 0x00	; 0
     3f0:	ee 0f       	add	r30, r30
     3f2:	ff 1f       	adc	r31, r31
     3f4:	e3 51       	subi	r30, 0x13	; 19
     3f6:	ff 4f       	sbci	r31, 0xFF	; 255
     3f8:	20 81       	ld	r18, Z
     3fa:	31 81       	ldd	r19, Z+1	; 0x01
     3fc:	82 0f       	add	r24, r18
     3fe:	93 2f       	mov	r25, r19
     400:	91 1d       	adc	r25, r1
     402:	91 83       	std	Z+1, r25	; 0x01
     404:	80 83       	st	Z, r24
     406:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     40a:	8f 5f       	subi	r24, 0xFF	; 255
     40c:	80 93 f9 00 	sts	0x00F9, r24	; 0x8000f9 <adc_ch_idx>
     410:	80 91 f9 00 	lds	r24, 0x00F9	; 0x8000f9 <adc_ch_idx>
     414:	84 30       	cpi	r24, 0x04	; 4
     416:	60 f0       	brcs	.+24     	; 0x430 <__LOCK_REGION_LENGTH__+0x30>
     418:	10 92 f9 00 	sts	0x00F9, r1	; 0x8000f9 <adc_ch_idx>
     41c:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
     420:	8f 5f       	subi	r24, 0xFF	; 255
     422:	80 93 f7 00 	sts	0x00F7, r24	; 0x8000f7 <adc_scan_state>
     426:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     42a:	80 64       	ori	r24, 0x40	; 64
     42c:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     430:	e0 91 f9 00 	lds	r30, 0x00F9	; 0x8000f9 <adc_ch_idx>
     434:	f0 e0       	ldi	r31, 0x00	; 0
     436:	e0 5a       	subi	r30, 0xA0	; 160
     438:	ff 4f       	sbci	r31, 0xFF	; 255
     43a:	80 81       	ld	r24, Z
     43c:	87 b9       	out	0x07, r24	; 7
     43e:	36 9a       	sbi	0x06, 6	; 6
     440:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     444:	81 ff       	sbrs	r24, 1
     446:	0b c0       	rjmp	.+22     	; 0x45e <__LOCK_REGION_LENGTH__+0x5e>
     448:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     44c:	81 11       	cpse	r24, r1
     44e:	9c c0       	rjmp	.+312    	; 0x588 <__stack+0x129>
     450:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     454:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     458:	8d 7f       	andi	r24, 0xFD	; 253
     45a:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     45e:	80 91 99 00 	lds	r24, 0x0099	; 0x800099 <scan_enable_flag>
     462:	80 fd       	sbrc	r24, 0
     464:	9a c0       	rjmp	.+308    	; 0x59a <__stack+0x13b>
     466:	84 99       	sbic	0x10, 4	; 16
     468:	95 c0       	rjmp	.+298    	; 0x594 <__stack+0x135>
     46a:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     46e:	8f 3f       	cpi	r24, 0xFF	; 255
     470:	29 f0       	breq	.+10     	; 0x47c <__stack+0x1d>
     472:	80 91 dc 00 	lds	r24, 0x00DC	; 0x8000dc <door1_debounce>
     476:	8f 5f       	subi	r24, 0xFF	; 255
     478:	80 93 dc 00 	sts	0x00DC, r24	; 0x8000dc <door1_debounce>
     47c:	83 99       	sbic	0x10, 3	; 16
     47e:	8f c0       	rjmp	.+286    	; 0x59e <__stack+0x13f>
     480:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     484:	8f 3f       	cpi	r24, 0xFF	; 255
     486:	29 f0       	breq	.+10     	; 0x492 <__stack+0x33>
     488:	80 91 db 00 	lds	r24, 0x00DB	; 0x8000db <door2_debounce>
     48c:	8f 5f       	subi	r24, 0xFF	; 255
     48e:	80 93 db 00 	sts	0x00DB, r24	; 0x8000db <door2_debounce>
     492:	80 91 e4 00 	lds	r24, 0x00E4	; 0x8000e4 <tick_10>
     496:	8f 5f       	subi	r24, 0xFF	; 255
     498:	80 93 e4 00 	sts	0x00E4, r24	; 0x8000e4 <tick_10>
     49c:	8a 30       	cpi	r24, 0x0A	; 10
     49e:	18 f1       	brcs	.+70     	; 0x4e6 <__stack+0x87>
     4a0:	10 92 e4 00 	sts	0x00E4, r1	; 0x8000e4 <tick_10>
     4a4:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     4a8:	88 23       	and	r24, r24
     4aa:	29 f0       	breq	.+10     	; 0x4b6 <__stack+0x57>
     4ac:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
     4b0:	81 50       	subi	r24, 0x01	; 1
     4b2:	80 93 96 00 	sts	0x0096, r24	; 0x800096 <beep_on_cnt>
     4b6:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     4ba:	88 23       	and	r24, r24
     4bc:	29 f0       	breq	.+10     	; 0x4c8 <__stack+0x69>
     4be:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
     4c2:	81 50       	subi	r24, 0x01	; 1
     4c4:	80 93 95 00 	sts	0x0095, r24	; 0x800095 <beep_off_cnt>
     4c8:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     4cc:	8f 5f       	subi	r24, 0xFF	; 255
     4ce:	80 93 e3 00 	sts	0x00E3, r24	; 0x8000e3 <tick_100>
     4d2:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     4d6:	82 33       	cpi	r24, 0x32	; 50
     4d8:	09 f0       	breq	.+2      	; 0x4dc <__stack+0x7d>
     4da:	64 c0       	rjmp	.+200    	; 0x5a4 <__stack+0x145>
     4dc:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     4e0:	82 60       	ori	r24, 0x02	; 2
     4e2:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     4e6:	ff 91       	pop	r31
     4e8:	ef 91       	pop	r30
     4ea:	bf 91       	pop	r27
     4ec:	af 91       	pop	r26
     4ee:	9f 91       	pop	r25
     4f0:	8f 91       	pop	r24
     4f2:	7f 91       	pop	r23
     4f4:	6f 91       	pop	r22
     4f6:	5f 91       	pop	r21
     4f8:	4f 91       	pop	r20
     4fa:	3f 91       	pop	r19
     4fc:	2f 91       	pop	r18
     4fe:	0f 90       	pop	r0
     500:	0f be       	out	0x3f, r0	; 63
     502:	0f 90       	pop	r0
     504:	1f 90       	pop	r1
     506:	18 95       	reti
     508:	81 e0       	ldi	r24, 0x01	; 1
     50a:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     50e:	80 91 a8 00 	lds	r24, 0x00A8	; 0x8000a8 <btn_state+0x1>
     512:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     516:	8f ee       	ldi	r24, 0xEF	; 239
     518:	0c cf       	rjmp	.-488    	; 0x332 <__vector_4+0xde>
     51a:	82 e0       	ldi	r24, 0x02	; 2
     51c:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     520:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
     524:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     528:	87 ef       	ldi	r24, 0xF7	; 247
     52a:	03 cf       	rjmp	.-506    	; 0x332 <__vector_4+0xde>
     52c:	83 e0       	ldi	r24, 0x03	; 3
     52e:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     532:	80 91 aa 00 	lds	r24, 0x00AA	; 0x8000aa <btn_state+0x3>
     536:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     53a:	8b ef       	ldi	r24, 0xFB	; 251
     53c:	fa ce       	rjmp	.-524    	; 0x332 <__vector_4+0xde>
     53e:	84 e0       	ldi	r24, 0x04	; 4
     540:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     544:	80 91 ab 00 	lds	r24, 0x00AB	; 0x8000ab <btn_state+0x4>
     548:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     54c:	8d ef       	ldi	r24, 0xFD	; 253
     54e:	f1 ce       	rjmp	.-542    	; 0x332 <__vector_4+0xde>
     550:	85 e0       	ldi	r24, 0x05	; 5
     552:	0e 94 69 00 	call	0xd2	; 0xd2 <button_scan_poll>
     556:	80 91 ac 00 	lds	r24, 0x00AC	; 0x8000ac <btn_state+0x5>
     55a:	80 93 af 00 	sts	0x00AF, r24	; 0x8000af <btn_adc_mux>
     55e:	8e ef       	ldi	r24, 0xFE	; 254
     560:	e8 ce       	rjmp	.-560    	; 0x332 <__vector_4+0xde>
     562:	a9 98       	cbi	0x15, 1	; 21
     564:	fa ce       	rjmp	.-524    	; 0x35a <__vector_4+0x106>
     566:	a9 98       	cbi	0x15, 1	; 21
     568:	0b cf       	rjmp	.-490    	; 0x380 <__vector_4+0x12c>
     56a:	95 9a       	sbi	0x12, 5	; 18
     56c:	15 cf       	rjmp	.-470    	; 0x398 <__vector_4+0x144>
     56e:	96 9a       	sbi	0x12, 6	; 18
     570:	18 cf       	rjmp	.-464    	; 0x3a2 <__vector_4+0x14e>
     572:	c2 9a       	sbi	0x18, 2	; 24
     574:	1b cf       	rjmp	.-458    	; 0x3ac <__vector_4+0x158>
     576:	c4 9a       	sbi	0x18, 4	; 24
     578:	1e cf       	rjmp	.-452    	; 0x3b6 <__vector_4+0x162>
     57a:	c1 9a       	sbi	0x18, 1	; 24
     57c:	21 cf       	rjmp	.-446    	; 0x3c0 <__vector_4+0x16c>
     57e:	c0 9a       	sbi	0x18, 0	; 24
     580:	24 cf       	rjmp	.-440    	; 0x3ca <__vector_4+0x176>
     582:	85 b1       	in	r24, 0x05	; 5
     584:	80 95       	com	r24
     586:	29 cf       	rjmp	.-430    	; 0x3da <__vector_4+0x186>
     588:	80 91 98 00 	lds	r24, 0x0098	; 0x800098 <countdown_flag>
     58c:	81 50       	subi	r24, 0x01	; 1
     58e:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     592:	65 cf       	rjmp	.-310    	; 0x45e <__LOCK_REGION_LENGTH__+0x5e>
     594:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     598:	71 cf       	rjmp	.-286    	; 0x47c <__stack+0x1d>
     59a:	10 92 dc 00 	sts	0x00DC, r1	; 0x8000dc <door1_debounce>
     59e:	10 92 db 00 	sts	0x00DB, r1	; 0x8000db <door2_debounce>
     5a2:	77 cf       	rjmp	.-274    	; 0x492 <__stack+0x33>
     5a4:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
     5a8:	84 36       	cpi	r24, 0x64	; 100
     5aa:	08 f4       	brcc	.+2      	; 0x5ae <__stack+0x14f>
     5ac:	9c cf       	rjmp	.-200    	; 0x4e6 <__stack+0x87>
     5ae:	10 92 e3 00 	sts	0x00E3, r1	; 0x8000e3 <tick_100>
     5b2:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     5b6:	81 60       	ori	r24, 0x01	; 1
     5b8:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     5bc:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     5c0:	8d 7f       	andi	r24, 0xFD	; 253
     5c2:	8f cf       	rjmp	.-226    	; 0x4e2 <__stack+0x83>

000005c4 <__vector_11>:
     5c4:	1f 92       	push	r1
     5c6:	0f 92       	push	r0
     5c8:	0f b6       	in	r0, 0x3f	; 63
     5ca:	0f 92       	push	r0
     5cc:	11 24       	eor	r1, r1
     5ce:	2f 93       	push	r18
     5d0:	3f 93       	push	r19
     5d2:	8f 93       	push	r24
     5d4:	9f 93       	push	r25
     5d6:	ef 93       	push	r30
     5d8:	ff 93       	push	r31
     5da:	9c b1       	in	r25, 0x0c	; 12
     5dc:	90 93 91 00 	sts	0x0091, r25	; 0x800091 <uart_rx_byte>
     5e0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     5e4:	80 fd       	sbrc	r24, 0
     5e6:	4e c0       	rjmp	.+156    	; 0x684 <__vector_11+0xc0>
     5e8:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     5ec:	81 fd       	sbrc	r24, 1
     5ee:	08 c0       	rjmp	.+16     	; 0x600 <__vector_11+0x3c>
     5f0:	80 ef       	ldi	r24, 0xF0	; 240
     5f2:	80 93 98 00 	sts	0x0098, r24	; 0x800098 <countdown_flag>
     5f6:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     5fa:	82 60       	ori	r24, 0x02	; 2
     5fc:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     600:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
     604:	80 31       	cpi	r24, 0x10	; 16
     606:	30 f4       	brcc	.+12     	; 0x614 <__vector_11+0x50>
     608:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
     60c:	f0 e0       	ldi	r31, 0x00	; 0
     60e:	e8 58       	subi	r30, 0x88	; 136
     610:	ff 4f       	sbci	r31, 0xFF	; 255
     612:	90 83       	st	Z, r25
     614:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     618:	8f 5f       	subi	r24, 0xFF	; 255
     61a:	80 93 8c 00 	sts	0x008C, r24	; 0x80008c <proto_cnt_c>
     61e:	80 91 8c 00 	lds	r24, 0x008C	; 0x80008c <proto_cnt_c>
     622:	85 30       	cpi	r24, 0x05	; 5
     624:	48 f0       	brcs	.+18     	; 0x638 <__vector_11+0x74>
     626:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     62a:	83 ff       	sbrs	r24, 3
     62c:	36 c0       	rjmp	.+108    	; 0x69a <__vector_11+0xd6>
     62e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     632:	87 7f       	andi	r24, 0xF7	; 247
     634:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     638:	80 91 8e 00 	lds	r24, 0x008E	; 0x80008e <proto_cnt_a>
     63c:	30 91 8d 00 	lds	r19, 0x008D	; 0x80008d <proto_cnt_b>
     640:	20 91 8c 00 	lds	r18, 0x008C	; 0x80008c <proto_cnt_c>
     644:	90 91 8b 00 	lds	r25, 0x008B	; 0x80008b <proto_cnt_d>
     648:	83 0f       	add	r24, r19
     64a:	82 0f       	add	r24, r18
     64c:	89 0f       	add	r24, r25
     64e:	8f 3f       	cpi	r24, 0xFF	; 255
     650:	91 f4       	brne	.+36     	; 0x676 <__vector_11+0xb2>
     652:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     656:	8d 7c       	andi	r24, 0xCD	; 205
     658:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     65c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     660:	81 60       	ori	r24, 0x01	; 1
     662:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     666:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     66a:	83 fd       	sbrc	r24, 3
     66c:	09 c0       	rjmp	.+18     	; 0x680 <__vector_11+0xbc>
     66e:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
     672:	87 ff       	sbrs	r24, 7
     674:	05 c0       	rjmp	.+10     	; 0x680 <__vector_11+0xbc>
     676:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     67a:	8e 7f       	andi	r24, 0xFE	; 254
     67c:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     680:	10 92 97 00 	sts	0x0097, r1	; 0x800097 <countdown_val>
     684:	ff 91       	pop	r31
     686:	ef 91       	pop	r30
     688:	9f 91       	pop	r25
     68a:	8f 91       	pop	r24
     68c:	3f 91       	pop	r19
     68e:	2f 91       	pop	r18
     690:	0f 90       	pop	r0
     692:	0f be       	out	0x3f, r0	; 63
     694:	0f 90       	pop	r0
     696:	1f 90       	pop	r1
     698:	18 95       	reti
     69a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     69e:	88 60       	ori	r24, 0x08	; 8
     6a0:	c9 cf       	rjmp	.-110    	; 0x634 <__vector_11+0x70>

000006a2 <__vector_12>:
     6a2:	1f 92       	push	r1
     6a4:	0f 92       	push	r0
     6a6:	0f b6       	in	r0, 0x3f	; 63
     6a8:	0f 92       	push	r0
     6aa:	11 24       	eor	r1, r1
     6ac:	8f 93       	push	r24
     6ae:	9f 93       	push	r25
     6b0:	ef 93       	push	r30
     6b2:	ff 93       	push	r31
     6b4:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6b8:	86 ff       	sbrs	r24, 6
     6ba:	11 c0       	rjmp	.+34     	; 0x6de <__vector_12+0x3c>
     6bc:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
     6c0:	8c b9       	out	0x0c, r24	; 12
     6c2:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6c6:	8f 7b       	andi	r24, 0xBF	; 191
     6c8:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
     6cc:	ff 91       	pop	r31
     6ce:	ef 91       	pop	r30
     6d0:	9f 91       	pop	r25
     6d2:	8f 91       	pop	r24
     6d4:	0f 90       	pop	r0
     6d6:	0f be       	out	0x3f, r0	; 63
     6d8:	0f 90       	pop	r0
     6da:	1f 90       	pop	r1
     6dc:	18 95       	reti
     6de:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6e2:	82 ff       	sbrs	r24, 2
     6e4:	0a c0       	rjmp	.+20     	; 0x6fa <__vector_12+0x58>
     6e6:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     6ea:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
     6ee:	8c b9       	out	0x0c, r24	; 12
     6f0:	55 98       	cbi	0x0a, 5	; 10
     6f2:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
     6f6:	8b 7f       	andi	r24, 0xFB	; 251
     6f8:	e7 cf       	rjmp	.-50     	; 0x6c8 <__vector_12+0x26>
     6fa:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     6fe:	88 30       	cpi	r24, 0x08	; 8
     700:	10 f0       	brcs	.+4      	; 0x706 <__vector_12+0x64>
     702:	55 98       	cbi	0x0a, 5	; 10
     704:	e3 cf       	rjmp	.-58     	; 0x6cc <__vector_12+0x2a>
     706:	e0 91 8a 00 	lds	r30, 0x008A	; 0x80008a <spi_byte_cnt>
     70a:	f0 e0       	ldi	r31, 0x00	; 0
     70c:	e0 59       	subi	r30, 0x90	; 144
     70e:	ff 4f       	sbci	r31, 0xFF	; 255
     710:	90 81       	ld	r25, Z
     712:	90 93 90 00 	sts	0x0090, r25	; 0x800090 <proto_rx_byte>
     716:	9c b9       	out	0x0c, r25	; 12
     718:	80 91 8a 00 	lds	r24, 0x008A	; 0x80008a <spi_byte_cnt>
     71c:	8f 5f       	subi	r24, 0xFF	; 255
     71e:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
     722:	80 91 89 00 	lds	r24, 0x0089	; 0x800089 <proto_last_byte>
     726:	89 1b       	sub	r24, r25
     728:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
     72c:	cf cf       	rjmp	.-98     	; 0x6cc <__vector_12+0x2a>

0000072e <main>:
     72e:	e0 ef       	ldi	r30, 0xF0	; 240
     730:	ff e3       	ldi	r31, 0x3F	; 63
     732:	e4 91       	lpm	r30, Z
     734:	e1 bf       	out	0x31, r30	; 49
     736:	80 e5       	ldi	r24, 0x50	; 80
     738:	9f ef       	ldi	r25, 0xFF	; 255
     73a:	01 97       	sbiw	r24, 0x01	; 1
     73c:	09 f0       	breq	.+2      	; 0x740 <main+0x12>
     73e:	f9 c0       	rjmp	.+498    	; 0x932 <main+0x204>
     740:	8f e0       	ldi	r24, 0x0F	; 15
     742:	81 bd       	out	0x21, r24	; 33
     744:	84 e0       	ldi	r24, 0x04	; 4
     746:	85 bd       	out	0x25, r24	; 37
     748:	8f eb       	ldi	r24, 0xBF	; 191
     74a:	84 bd       	out	0x24, r24	; 36
     74c:	89 b7       	in	r24, 0x39	; 57
     74e:	80 64       	ori	r24, 0x40	; 64
     750:	89 bf       	out	0x39, r24	; 57
     752:	81 e6       	ldi	r24, 0x61	; 97
     754:	87 b9       	out	0x07, r24	; 7
     756:	86 e8       	ldi	r24, 0x86	; 134
     758:	86 b9       	out	0x06, r24	; 6
     75a:	1a ba       	out	0x1a, r1	; 26
     75c:	1b ba       	out	0x1b, r1	; 27
     75e:	9f e3       	ldi	r25, 0x3F	; 63
     760:	97 bb       	out	0x17, r25	; 23
     762:	97 ef       	ldi	r25, 0xF7	; 247
     764:	98 bb       	out	0x18, r25	; 24
     766:	c3 9a       	sbi	0x18, 3	; 24
     768:	c1 9a       	sbi	0x18, 1	; 24
     76a:	93 ec       	ldi	r25, 0xC3	; 195
     76c:	94 bb       	out	0x14, r25	; 20
     76e:	9c eb       	ldi	r25, 0xBC	; 188
     770:	95 bb       	out	0x15, r25	; 21
     772:	af 98       	cbi	0x15, 7	; 21
     774:	92 e6       	ldi	r25, 0x62	; 98
     776:	91 bb       	out	0x11, r25	; 17
     778:	93 e6       	ldi	r25, 0x63	; 99
     77a:	92 bb       	out	0x12, r25	; 18
     77c:	93 e3       	ldi	r25, 0x33	; 51
     77e:	99 b9       	out	0x09, r25	; 9
     780:	92 e0       	ldi	r25, 0x02	; 2
     782:	9b b9       	out	0x0b, r25	; 11
     784:	98 e9       	ldi	r25, 0x98	; 152
     786:	9a b9       	out	0x0a, r25	; 10
     788:	80 bd       	out	0x20, r24	; 32
     78a:	10 92 14 01 	sts	0x0114, r1	; 0x800114 <reset_state_flag>
     78e:	10 92 26 01 	sts	0x0126, r1	; 0x800126 <alarm_flags>
     792:	10 92 24 01 	sts	0x0124, r1	; 0x800124 <defrost_flags>
     796:	8a ea       	ldi	r24, 0xAA	; 170
     798:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     79c:	8a 3a       	cpi	r24, 0xAA	; 170
     79e:	e1 f0       	breq	.+56     	; 0x7d8 <main+0xaa>
     7a0:	62 e0       	ldi	r22, 0x02	; 2
     7a2:	80 e0       	ldi	r24, 0x00	; 0
     7a4:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7a8:	62 e0       	ldi	r22, 0x02	; 2
     7aa:	81 e0       	ldi	r24, 0x01	; 1
     7ac:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7b0:	60 e0       	ldi	r22, 0x00	; 0
     7b2:	82 e0       	ldi	r24, 0x02	; 2
     7b4:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7b8:	60 e0       	ldi	r22, 0x00	; 0
     7ba:	83 e0       	ldi	r24, 0x03	; 3
     7bc:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7c0:	69 e1       	ldi	r22, 0x19	; 25
     7c2:	84 e0       	ldi	r24, 0x04	; 4
     7c4:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7c8:	60 e0       	ldi	r22, 0x00	; 0
     7ca:	85 e0       	ldi	r24, 0x05	; 5
     7cc:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7d0:	6a ea       	ldi	r22, 0xAA	; 170
     7d2:	8a ea       	ldi	r24, 0xAA	; 170
     7d4:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     7d8:	80 e0       	ldi	r24, 0x00	; 0
     7da:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     7de:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     7e2:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     7e6:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     7ea:	81 e0       	ldi	r24, 0x01	; 1
     7ec:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     7f0:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     7f4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     7f8:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     7fc:	82 e0       	ldi	r24, 0x02	; 2
     7fe:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     802:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     806:	84 e0       	ldi	r24, 0x04	; 4
     808:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     80c:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     810:	83 e0       	ldi	r24, 0x03	; 3
     812:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     816:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     81a:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     81e:	86 60       	ori	r24, 0x06	; 6
     820:	80 93 22 01 	sts	0x0122, r24	; 0x800122 <sensor_status>
     824:	10 92 19 01 	sts	0x0119, r1	; 0x800119 <work_minutes>
     828:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     82c:	80 ff       	sbrs	r24, 0
     82e:	83 c0       	rjmp	.+262    	; 0x936 <main+0x208>
     830:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     834:	82 fd       	sbrc	r24, 2
     836:	7f c0       	rjmp	.+254    	; 0x936 <main+0x208>
     838:	85 e0       	ldi	r24, 0x05	; 5
     83a:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     83e:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
     842:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
     846:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
     84a:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
     84e:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
     852:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     856:	87 7f       	andi	r24, 0xF7	; 247
     858:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     85c:	78 94       	sei
     85e:	fc e3       	ldi	r31, 0x3C	; 60
     860:	ef 2e       	mov	r14, r31
     862:	a6 e0       	ldi	r26, 0x06	; 6
     864:	ca 2e       	mov	r12, r26
     866:	cc e3       	ldi	r28, 0x3C	; 60
     868:	d0 e0       	ldi	r29, 0x00	; 0
     86a:	00 ee       	ldi	r16, 0xE0	; 224
     86c:	11 e0       	ldi	r17, 0x01	; 1
     86e:	b4 e1       	ldi	r27, 0x14	; 20
     870:	bb 2e       	mov	r11, r27
     872:	85 e0       	ldi	r24, 0x05	; 5
     874:	d8 2e       	mov	r13, r24
     876:	60 ee       	ldi	r22, 0xE0	; 224
     878:	96 2e       	mov	r9, r22
     87a:	7f e0       	ldi	r23, 0x0F	; 15
     87c:	f7 2e       	mov	r15, r23
     87e:	ec ed       	ldi	r30, 0xDC	; 220
     880:	ae 2e       	mov	r10, r30
     882:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     886:	88 23       	and	r24, r24
     888:	31 f1       	breq	.+76     	; 0x8d6 <main+0x1a8>
     88a:	90 e0       	ldi	r25, 0x00	; 0
     88c:	80 e0       	ldi	r24, 0x00	; 0
     88e:	fc 01       	movw	r30, r24
     890:	ee 0f       	add	r30, r30
     892:	ff 1f       	adc	r31, r31
     894:	ee 0f       	add	r30, r30
     896:	ff 1f       	adc	r31, r31
     898:	ed 5c       	subi	r30, 0xCD	; 205
     89a:	fe 4f       	sbci	r31, 0xFE	; 254
     89c:	10 82       	st	Z, r1
     89e:	11 82       	std	Z+1, r1	; 0x01
     8a0:	12 82       	std	Z+2, r1	; 0x02
     8a2:	13 82       	std	Z+3, r1	; 0x03
     8a4:	01 96       	adiw	r24, 0x01	; 1
     8a6:	86 30       	cpi	r24, 0x06	; 6
     8a8:	91 05       	cpc	r25, r1
     8aa:	89 f7       	brne	.-30     	; 0x88e <main+0x160>
     8ac:	10 92 2f 01 	sts	0x012F, r1	; 0x80012f <btn_aux_cnt>
     8b0:	10 92 30 01 	sts	0x0130, r1	; 0x800130 <btn_aux_cnt+0x1>
     8b4:	10 92 31 01 	sts	0x0131, r1	; 0x800131 <btn_aux_cnt+0x2>
     8b8:	10 92 32 01 	sts	0x0132, r1	; 0x800132 <btn_aux_cnt+0x3>
     8bc:	10 92 2b 01 	sts	0x012B, r1	; 0x80012b <btn_aux2_cnt>
     8c0:	10 92 2c 01 	sts	0x012C, r1	; 0x80012c <btn_aux2_cnt+0x1>
     8c4:	10 92 2d 01 	sts	0x012D, r1	; 0x80012d <btn_aux2_cnt+0x2>
     8c8:	10 92 2e 01 	sts	0x012E, r1	; 0x80012e <btn_aux2_cnt+0x3>
     8cc:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     8d0:	81 50       	subi	r24, 0x01	; 1
     8d2:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     8d6:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     8da:	80 fd       	sbrc	r24, 0
     8dc:	59 c1       	rjmp	.+690    	; 0xb90 <main+0x462>
     8de:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     8e2:	86 fd       	sbrc	r24, 6
     8e4:	7b c0       	rjmp	.+246    	; 0x9dc <main+0x2ae>
     8e6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     8ea:	84 fd       	sbrc	r24, 4
     8ec:	9e c4       	rjmp	.+2364   	; 0x122a <main+0xafc>
     8ee:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     8f2:	81 11       	cpse	r24, r1
     8f4:	80 c4       	rjmp	.+2304   	; 0x11f6 <main+0xac8>
     8f6:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     8fa:	87 fd       	sbrc	r24, 7
     8fc:	7c c4       	rjmp	.+2296   	; 0x11f6 <main+0xac8>
     8fe:	e0 91 e2 00 	lds	r30, 0x00E2	; 0x8000e2 <sec_cnt>
     902:	e0 31       	cpi	r30, 0x10	; 16
     904:	08 f0       	brcs	.+2      	; 0x908 <main+0x1da>
     906:	4e c0       	rjmp	.+156    	; 0x9a4 <main+0x276>
     908:	f0 e0       	ldi	r31, 0x00	; 0
     90a:	e7 57       	subi	r30, 0x77	; 119
     90c:	fb 4f       	sbci	r31, 0xFB	; 251
     90e:	0c 94 d8 12 	jmp	0x25b0	; 0x25b0 <__tablejump2__>
     912:	c7 04       	cpc	r12, r7
     914:	d2 04       	cpc	r13, r2
     916:	a0 04       	cpc	r10, r0
     918:	d2 04       	cpc	r13, r2
     91a:	c7 04       	cpc	r12, r7
     91c:	a6 04       	cpc	r10, r6
     91e:	b7 04       	cpc	r11, r7
     920:	c7 04       	cpc	r12, r7
     922:	b7 04       	cpc	r11, r7
     924:	c7 04       	cpc	r12, r7
     926:	bb 04       	cpc	r11, r11
     928:	c7 04       	cpc	r12, r7
     92a:	bf 04       	cpc	r11, r15
     92c:	c7 04       	cpc	r12, r7
     92e:	c7 04       	cpc	r12, r7
     930:	f7 08       	sbc	r15, r7
     932:	a8 95       	wdr
     934:	02 cf       	rjmp	.-508    	; 0x73a <main+0xc>
     936:	83 e0       	ldi	r24, 0x03	; 3
     938:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     93c:	82 e0       	ldi	r24, 0x02	; 2
     93e:	7f cf       	rjmp	.-258    	; 0x83e <main+0x110>
     940:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     944:	80 62       	ori	r24, 0x20	; 32
     946:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
     94a:	23 c0       	rjmp	.+70     	; 0x992 <main+0x264>
     94c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     950:	83 fd       	sbrc	r24, 3
     952:	09 c0       	rjmp	.+18     	; 0x966 <main+0x238>
     954:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     958:	80 61       	ori	r24, 0x10	; 16
     95a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
     95e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     962:	82 60       	ori	r24, 0x02	; 2
     964:	f0 cf       	rjmp	.-32     	; 0x946 <main+0x218>
     966:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     96a:	8f 7e       	andi	r24, 0xEF	; 239
     96c:	f6 cf       	rjmp	.-20     	; 0x95a <main+0x22c>
     96e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     972:	88 60       	ori	r24, 0x08	; 8
     974:	e8 cf       	rjmp	.-48     	; 0x946 <main+0x218>
     976:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     97a:	84 fd       	sbrc	r24, 4
     97c:	04 c0       	rjmp	.+8      	; 0x986 <main+0x258>
     97e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     982:	84 60       	ori	r24, 0x04	; 4
     984:	e0 cf       	rjmp	.-64     	; 0x946 <main+0x218>
     986:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     98a:	8b 7f       	andi	r24, 0xFB	; 251
     98c:	dc cf       	rjmp	.-72     	; 0x946 <main+0x218>
     98e:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
     992:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     996:	8f 30       	cpi	r24, 0x0F	; 15
     998:	28 f0       	brcs	.+10     	; 0x9a4 <main+0x276>
     99a:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     99e:	80 61       	ori	r24, 0x10	; 16
     9a0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
     9a4:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     9a8:	87 ff       	sbrs	r24, 7
     9aa:	18 c0       	rjmp	.+48     	; 0x9dc <main+0x2ae>
     9ac:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
     9b0:	8f 77       	andi	r24, 0x7F	; 127
     9b2:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
     9b6:	60 91 15 01 	lds	r22, 0x0115	; 0x800115 <defrost_counter>
     9ba:	82 e0       	ldi	r24, 0x02	; 2
     9bc:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     9c0:	60 91 17 01 	lds	r22, 0x0117	; 0x800117 <defrost_retry_cnt>
     9c4:	83 e0       	ldi	r24, 0x03	; 3
     9c6:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     9ca:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     9ce:	88 31       	cpi	r24, 0x18	; 24
     9d0:	28 f4       	brcc	.+10     	; 0x9dc <main+0x2ae>
     9d2:	80 91 18 01 	lds	r24, 0x0118	; 0x800118 <save_cycle_cnt>
     9d6:	8f 5f       	subi	r24, 0xFF	; 255
     9d8:	80 93 18 01 	sts	0x0118, r24	; 0x800118 <save_cycle_cnt>
     9dc:	0e 94 cb 00 	call	0x196	; 0x196 <check_door_switches>
     9e0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     9e4:	83 ff       	sbrs	r24, 3
     9e6:	44 c0       	rjmp	.+136    	; 0xa70 <main+0x342>
     9e8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     9ec:	8b 3f       	cpi	r24, 0xFB	; 251
     9ee:	10 f0       	brcs	.+4      	; 0x9f4 <main+0x2c6>
     9f0:	0c 94 29 0d 	jmp	0x1a52	; 0x1a52 <main+0x1324>
     9f4:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     9f8:	85 30       	cpi	r24, 0x05	; 5
     9fa:	10 f4       	brcc	.+4      	; 0xa00 <main+0x2d2>
     9fc:	0c 94 29 0d 	jmp	0x1a52	; 0x1a52 <main+0x1324>
     a00:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a04:	8e 7f       	andi	r24, 0xFE	; 254
     a06:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     a0a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     a0e:	8b 3f       	cpi	r24, 0xFB	; 251
     a10:	10 f0       	brcs	.+4      	; 0xa16 <main+0x2e8>
     a12:	0c 94 2e 0d 	jmp	0x1a5c	; 0x1a5c <main+0x132e>
     a16:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
     a1a:	85 30       	cpi	r24, 0x05	; 5
     a1c:	10 f4       	brcc	.+4      	; 0xa22 <main+0x2f4>
     a1e:	0c 94 2e 0d 	jmp	0x1a5c	; 0x1a5c <main+0x132e>
     a22:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a26:	8b 7f       	andi	r24, 0xFB	; 251
     a28:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     a2c:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     a30:	8b 3f       	cpi	r24, 0xFB	; 251
     a32:	10 f0       	brcs	.+4      	; 0xa38 <main+0x30a>
     a34:	0c 94 33 0d 	jmp	0x1a66	; 0x1a66 <main+0x1338>
     a38:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
     a3c:	85 30       	cpi	r24, 0x05	; 5
     a3e:	10 f4       	brcc	.+4      	; 0xa44 <main+0x316>
     a40:	0c 94 33 0d 	jmp	0x1a66	; 0x1a66 <main+0x1338>
     a44:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a48:	87 7f       	andi	r24, 0xF7	; 247
     a4a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     a4e:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     a52:	8b 3f       	cpi	r24, 0xFB	; 251
     a54:	10 f0       	brcs	.+4      	; 0xa5a <main+0x32c>
     a56:	0c 94 38 0d 	jmp	0x1a70	; 0x1a70 <main+0x1342>
     a5a:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     a5e:	85 30       	cpi	r24, 0x05	; 5
     a60:	10 f4       	brcc	.+4      	; 0xa66 <main+0x338>
     a62:	0c 94 38 0d 	jmp	0x1a70	; 0x1a70 <main+0x1342>
     a66:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a6a:	8f 7e       	andi	r24, 0xEF	; 239
     a6c:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     a70:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
     a74:	8f 36       	cpi	r24, 0x6F	; 111
     a76:	10 f4       	brcc	.+4      	; 0xa7c <main+0x34e>
     a78:	0c 94 3d 0d 	jmp	0x1a7a	; 0x1a7a <main+0x134c>
     a7c:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
     a80:	88 31       	cpi	r24, 0x18	; 24
     a82:	68 f0       	brcs	.+26     	; 0xa9e <main+0x370>
     a84:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
     a88:	81 11       	cpse	r24, r1
     a8a:	09 c0       	rjmp	.+18     	; 0xa9e <main+0x370>
     a8c:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
     a90:	8c 33       	cpi	r24, 0x3C	; 60
     a92:	28 f0       	brcs	.+10     	; 0xa9e <main+0x370>
     a94:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     a98:	80 64       	ori	r24, 0x40	; 64
     a9a:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     a9e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     aa2:	80 93 f5 00 	sts	0x00F5, r24	; 0x8000f5 <alarm_mask_copy>
     aa6:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     aaa:	88 23       	and	r24, r24
     aac:	39 f1       	breq	.+78     	; 0xafc <main+0x3ce>
     aae:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     ab2:	84 ff       	sbrs	r24, 4
     ab4:	23 c0       	rjmp	.+70     	; 0xafc <main+0x3ce>
     ab6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     aba:	82 fd       	sbrc	r24, 2
     abc:	ed c7       	rjmp	.+4058   	; 0x1a98 <main+0x136a>
     abe:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     ac2:	8f 5f       	subi	r24, 0xFF	; 255
     ac4:	80 93 dd 00 	sts	0x00DD, r24	; 0x8000dd <alarm_blink_idx>
     ac8:	80 91 dd 00 	lds	r24, 0x00DD	; 0x8000dd <alarm_blink_idx>
     acc:	88 30       	cpi	r24, 0x08	; 8
     ace:	10 f0       	brcs	.+4      	; 0xad4 <main+0x3a6>
     ad0:	10 92 dd 00 	sts	0x00DD, r1	; 0x8000dd <alarm_blink_idx>
     ad4:	e0 91 dd 00 	lds	r30, 0x00DD	; 0x8000dd <alarm_blink_idx>
     ad8:	80 91 f5 00 	lds	r24, 0x00F5	; 0x8000f5 <alarm_mask_copy>
     adc:	f0 e0       	ldi	r31, 0x00	; 0
     ade:	ec 59       	subi	r30, 0x9C	; 156
     ae0:	ff 4f       	sbci	r31, 0xFF	; 255
     ae2:	90 81       	ld	r25, Z
     ae4:	89 23       	and	r24, r25
     ae6:	29 f0       	breq	.+10     	; 0xaf2 <main+0x3c4>
     ae8:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
     aec:	84 60       	ori	r24, 0x04	; 4
     aee:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
     af2:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     af6:	8f 7e       	andi	r24, 0xEF	; 239
     af8:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
     afc:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
     b00:	84 30       	cpi	r24, 0x04	; 4
     b02:	08 f0       	brcs	.+2      	; 0xb06 <main+0x3d8>
     b04:	cf c7       	rjmp	.+3998   	; 0x1aa4 <main+0x1376>
     b06:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     b0a:	8f 77       	andi	r24, 0x7F	; 127
     b0c:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
     b10:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
     b14:	83 ff       	sbrs	r24, 3
     b16:	3c c0       	rjmp	.+120    	; 0xb90 <main+0x462>
     b18:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
     b1c:	81 fd       	sbrc	r24, 1
     b1e:	38 c0       	rjmp	.+112    	; 0xb90 <main+0x462>
     b20:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
     b24:	82 60       	ori	r24, 0x02	; 2
     b26:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
     b2a:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
     b2e:	8f 39       	cpi	r24, 0x9F	; 159
     b30:	48 f0       	brcs	.+18     	; 0xb44 <main+0x416>
     b32:	81 2c       	mov	r8, r1
     b34:	60 e0       	ldi	r22, 0x00	; 0
     b36:	88 2d       	mov	r24, r8
     b38:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
     b3c:	83 94       	inc	r8
     b3e:	86 e0       	ldi	r24, 0x06	; 6
     b40:	88 12       	cpse	r8, r24
     b42:	f8 cf       	rjmp	.-16     	; 0xb34 <main+0x406>
     b44:	84 e0       	ldi	r24, 0x04	; 4
     b46:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     b4a:	80 93 16 01 	sts	0x0116, r24	; 0x800116 <defrost_time_set>
     b4e:	80 e0       	ldi	r24, 0x00	; 0
     b50:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     b54:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
     b58:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     b5c:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
     b60:	81 e0       	ldi	r24, 0x01	; 1
     b62:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     b66:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
     b6a:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     b6e:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
     b72:	82 e0       	ldi	r24, 0x02	; 2
     b74:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     b78:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
     b7c:	83 e0       	ldi	r24, 0x03	; 3
     b7e:	0e 94 49 00 	call	0x92	; 0x92 <eeprom_read>
     b82:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
     b86:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     b8a:	8d 7f       	andi	r24, 0xFD	; 253
     b8c:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
     b90:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     b94:	80 fd       	sbrc	r24, 0
     b96:	07 c1       	rjmp	.+526    	; 0xda6 <main+0x678>
     b98:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     b9c:	83 fd       	sbrc	r24, 3
     b9e:	c0 c7       	rjmp	.+3968   	; 0x1b20 <main+0x13f2>
     ba0:	8f e1       	ldi	r24, 0x1F	; 31
     ba2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     ba6:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     baa:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     bae:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     bb2:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     bb6:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     bba:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     bbe:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     bc2:	f0 92 06 01 	sts	0x0106, r15	; 0x800106 <disp_seg+0x2>
     bc6:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     bca:	82 30       	cpi	r24, 0x02	; 2
     bcc:	09 f4       	brne	.+2      	; 0xbd0 <main+0x4a2>
     bce:	73 c7       	rjmp	.+3814   	; 0x1ab6 <main+0x1388>
     bd0:	83 30       	cpi	r24, 0x03	; 3
     bd2:	09 f4       	brne	.+2      	; 0xbd6 <main+0x4a8>
     bd4:	73 c7       	rjmp	.+3814   	; 0x1abc <main+0x138e>
     bd6:	81 30       	cpi	r24, 0x01	; 1
     bd8:	09 f0       	breq	.+2      	; 0xbdc <main+0x4ae>
     bda:	74 c7       	rjmp	.+3816   	; 0x1ac4 <main+0x1396>
     bdc:	8d ed       	ldi	r24, 0xDD	; 221
     bde:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     be2:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     be6:	81 ff       	sbrs	r24, 1
     be8:	03 c0       	rjmp	.+6      	; 0xbf0 <main+0x4c2>
     bea:	8d e1       	ldi	r24, 0x1D	; 29
     bec:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     bf0:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
     bf4:	82 ff       	sbrs	r24, 2
     bf6:	03 c0       	rjmp	.+6      	; 0xbfe <main+0x4d0>
     bf8:	8e e1       	ldi	r24, 0x1E	; 30
     bfa:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     bfe:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     c02:	80 ff       	sbrs	r24, 0
     c04:	03 c0       	rjmp	.+6      	; 0xc0c <main+0x4de>
     c06:	8c e1       	ldi	r24, 0x1C	; 28
     c08:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     c0c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
     c10:	82 30       	cpi	r24, 0x02	; 2
     c12:	09 f4       	brne	.+2      	; 0xc16 <main+0x4e8>
     c14:	5b c7       	rjmp	.+3766   	; 0x1acc <main+0x139e>
     c16:	83 30       	cpi	r24, 0x03	; 3
     c18:	09 f4       	brne	.+2      	; 0xc1c <main+0x4ee>
     c1a:	61 c7       	rjmp	.+3778   	; 0x1ade <main+0x13b0>
     c1c:	81 30       	cpi	r24, 0x01	; 1
     c1e:	09 f0       	breq	.+2      	; 0xc22 <main+0x4f4>
     c20:	71 c7       	rjmp	.+3810   	; 0x1b04 <main+0x13d6>
     c22:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     c26:	80 61       	ori	r24, 0x10	; 16
     c28:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     c2c:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     c30:	8f 7e       	andi	r24, 0xEF	; 239
     c32:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     c36:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     c3a:	80 61       	ori	r24, 0x10	; 16
     c3c:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     c40:	f0 92 05 01 	sts	0x0105, r15	; 0x800105 <disp_seg+0x1>
     c44:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     c48:	81 30       	cpi	r24, 0x01	; 1
     c4a:	09 f0       	breq	.+2      	; 0xc4e <main+0x520>
     c4c:	af c7       	rjmp	.+3934   	; 0x1bac <main+0x147e>
     c4e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c52:	83 ff       	sbrs	r24, 3
     c54:	05 c0       	rjmp	.+10     	; 0xc60 <main+0x532>
     c56:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     c5a:	80 6e       	ori	r24, 0xE0	; 224
     c5c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     c60:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c64:	82 ff       	sbrs	r24, 2
     c66:	05 c0       	rjmp	.+10     	; 0xc72 <main+0x544>
     c68:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     c6c:	80 6e       	ori	r24, 0xE0	; 224
     c6e:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     c72:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c76:	80 ff       	sbrs	r24, 0
     c78:	05 c0       	rjmp	.+10     	; 0xc84 <main+0x556>
     c7a:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     c7e:	80 6e       	ori	r24, 0xE0	; 224
     c80:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     c84:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c88:	84 ff       	sbrs	r24, 4
     c8a:	05 c0       	rjmp	.+10     	; 0xc96 <main+0x568>
     c8c:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     c90:	80 6e       	ori	r24, 0xE0	; 224
     c92:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     c96:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     c9a:	87 ff       	sbrs	r24, 7
     c9c:	05 c0       	rjmp	.+10     	; 0xca8 <main+0x57a>
     c9e:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     ca2:	80 6e       	ori	r24, 0xE0	; 224
     ca4:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     ca8:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
     cac:	88 23       	and	r24, r24
     cae:	49 f0       	breq	.+18     	; 0xcc2 <main+0x594>
     cb0:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
     cb4:	82 fd       	sbrc	r24, 2
     cb6:	05 c0       	rjmp	.+10     	; 0xcc2 <main+0x594>
     cb8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     cbc:	81 72       	andi	r24, 0x21	; 33
     cbe:	09 f4       	brne	.+2      	; 0xcc2 <main+0x594>
     cc0:	93 c7       	rjmp	.+3878   	; 0x1be8 <main+0x14ba>
     cc2:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     cc6:	82 60       	ori	r24, 0x02	; 2
     cc8:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     ccc:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     cd0:	85 ff       	sbrs	r24, 5
     cd2:	8e c7       	rjmp	.+3868   	; 0x1bf0 <main+0x14c2>
     cd4:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     cd8:	8b 7f       	andi	r24, 0xFB	; 251
     cda:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     cde:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     ce2:	88 60       	ori	r24, 0x08	; 8
     ce4:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     ce8:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     cec:	88 60       	ori	r24, 0x08	; 8
     cee:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     cf2:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     cf6:	88 60       	ori	r24, 0x08	; 8
     cf8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     cfc:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     d00:	88 60       	ori	r24, 0x08	; 8
     d02:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     d06:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     d0a:	80 fd       	sbrc	r24, 0
     d0c:	75 c7       	rjmp	.+3818   	; 0x1bf8 <main+0x14ca>
     d0e:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     d12:	84 60       	ori	r24, 0x04	; 4
     d14:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     d18:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     d1c:	88 60       	ori	r24, 0x08	; 8
     d1e:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     d22:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     d26:	88 60       	ori	r24, 0x08	; 8
     d28:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     d2c:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     d30:	88 60       	ori	r24, 0x08	; 8
     d32:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     d36:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     d3a:	88 60       	ori	r24, 0x08	; 8
     d3c:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     d40:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     d44:	81 72       	andi	r24, 0x21	; 33
     d46:	81 32       	cpi	r24, 0x21	; 33
     d48:	09 f0       	breq	.+2      	; 0xd4c <main+0x61e>
     d4a:	5a c7       	rjmp	.+3764   	; 0x1c00 <main+0x14d2>
     d4c:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     d50:	82 30       	cpi	r24, 0x02	; 2
     d52:	09 f0       	breq	.+2      	; 0xd56 <main+0x628>
     d54:	55 c7       	rjmp	.+3754   	; 0x1c00 <main+0x14d2>
     d56:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     d5a:	83 7f       	andi	r24, 0xF3	; 243
     d5c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
     d60:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     d64:	88 60       	ori	r24, 0x08	; 8
     d66:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
     d6a:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     d6e:	88 60       	ori	r24, 0x08	; 8
     d70:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
     d74:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     d78:	83 7f       	andi	r24, 0xF3	; 243
     d7a:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
     d7e:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     d82:	87 7f       	andi	r24, 0xF7	; 247
     d84:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
     d88:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     d8c:	87 7f       	andi	r24, 0xF7	; 247
     d8e:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
     d92:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     d96:	88 60       	ori	r24, 0x08	; 8
     d98:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
     d9c:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     da0:	88 60       	ori	r24, 0x08	; 8
     da2:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
     da6:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
     daa:	80 93 ae 00 	sts	0x00AE, r24	; 0x8000ae <btn_scan_lo>
     dae:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
     db2:	80 93 ad 00 	sts	0x00AD, r24	; 0x8000ad <btn_scan_hi>
     db6:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
     dba:	80 93 a7 00 	sts	0x00A7, r24	; 0x8000a7 <btn_state>
     dbe:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
     dc2:	80 93 a8 00 	sts	0x00A8, r24	; 0x8000a8 <btn_state+0x1>
     dc6:	80 91 08 01 	lds	r24, 0x0108	; 0x800108 <disp_seg+0x4>
     dca:	80 93 a9 00 	sts	0x00A9, r24	; 0x8000a9 <btn_state+0x2>
     dce:	80 91 09 01 	lds	r24, 0x0109	; 0x800109 <disp_seg+0x5>
     dd2:	80 93 aa 00 	sts	0x00AA, r24	; 0x8000aa <btn_state+0x3>
     dd6:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
     dda:	80 93 ab 00 	sts	0x00AB, r24	; 0x8000ab <btn_state+0x4>
     dde:	80 91 0b 01 	lds	r24, 0x010B	; 0x80010b <disp_seg+0x7>
     de2:	80 93 ac 00 	sts	0x00AC, r24	; 0x8000ac <btn_state+0x5>
     de6:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
     dea:	80 fd       	sbrc	r24, 0
     dec:	02 c0       	rjmp	.+4      	; 0xdf2 <main+0x6c4>
     dee:	0c 94 32 0f 	jmp	0x1e64	; 0x1e64 <main+0x1736>
     df2:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
     df6:	8f 5f       	subi	r24, 0xFF	; 255
     df8:	80 93 e2 00 	sts	0x00E2, r24	; 0x8000e2 <sec_cnt>
     dfc:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     e00:	88 23       	and	r24, r24
     e02:	29 f0       	breq	.+10     	; 0xe0e <main+0x6e0>
     e04:	80 91 14 01 	lds	r24, 0x0114	; 0x800114 <reset_state_flag>
     e08:	81 50       	subi	r24, 0x01	; 1
     e0a:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
     e0e:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
     e12:	81 11       	cpse	r24, r1
     e14:	13 c7       	rjmp	.+3622   	; 0x1c3c <main+0x150e>
     e16:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     e1a:	81 72       	andi	r24, 0x21	; 33
     e1c:	19 f0       	breq	.+6      	; 0xe24 <main+0x6f6>
     e1e:	82 e0       	ldi	r24, 0x02	; 2
     e20:	80 93 bd 00 	sts	0x00BD, r24	; 0x8000bd <defrost_tmr4>
     e24:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
     e28:	81 11       	cpse	r24, r1
     e2a:	0c c7       	rjmp	.+3608   	; 0x1c44 <main+0x1516>
     e2c:	81 e0       	ldi	r24, 0x01	; 1
     e2e:	80 93 9b 00 	sts	0x009B, r24	; 0x80009b <buzzer_timer>
     e32:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     e36:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     e3a:	89 2b       	or	r24, r25
     e3c:	49 f0       	breq	.+18     	; 0xe50 <main+0x722>
     e3e:	80 91 cf 00 	lds	r24, 0x00CF	; 0x8000cf <timer_16_a>
     e42:	90 91 d0 00 	lds	r25, 0x00D0	; 0x8000d0 <timer_16_a+0x1>
     e46:	01 97       	sbiw	r24, 0x01	; 1
     e48:	90 93 d0 00 	sts	0x00D0, r25	; 0x8000d0 <timer_16_a+0x1>
     e4c:	80 93 cf 00 	sts	0x00CF, r24	; 0x8000cf <timer_16_a>
     e50:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     e54:	80 ff       	sbrs	r24, 0
     e56:	fa c6       	rjmp	.+3572   	; 0x1c4c <main+0x151e>
     e58:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     e5c:	8f 3f       	cpi	r24, 0xFF	; 255
     e5e:	09 f4       	brne	.+2      	; 0xe62 <main+0x734>
     e60:	f5 c6       	rjmp	.+3562   	; 0x1c4c <main+0x151e>
     e62:	80 91 a6 00 	lds	r24, 0x00A6	; 0x8000a6 <btn1_hold_timer>
     e66:	8f 5f       	subi	r24, 0xFF	; 255
     e68:	80 93 a6 00 	sts	0x00A6, r24	; 0x8000a6 <btn1_hold_timer>
     e6c:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
     e70:	81 ff       	sbrs	r24, 1
     e72:	ef c6       	rjmp	.+3550   	; 0x1c52 <main+0x1524>
     e74:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     e78:	8f 3f       	cpi	r24, 0xFF	; 255
     e7a:	09 f4       	brne	.+2      	; 0xe7e <main+0x750>
     e7c:	ea c6       	rjmp	.+3540   	; 0x1c52 <main+0x1524>
     e7e:	80 91 a5 00 	lds	r24, 0x00A5	; 0x8000a5 <btn2_hold_timer>
     e82:	8f 5f       	subi	r24, 0xFF	; 255
     e84:	80 93 a5 00 	sts	0x00A5, r24	; 0x8000a5 <btn2_hold_timer>
     e88:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     e8c:	88 23       	and	r24, r24
     e8e:	29 f0       	breq	.+10     	; 0xe9a <main+0x76c>
     e90:	80 91 bb 00 	lds	r24, 0x00BB	; 0x8000bb <defrost_lock_cnt>
     e94:	81 50       	subi	r24, 0x01	; 1
     e96:	80 93 bb 00 	sts	0x00BB, r24	; 0x8000bb <defrost_lock_cnt>
     e9a:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     e9e:	8f 3f       	cpi	r24, 0xFF	; 255
     ea0:	29 f0       	breq	.+10     	; 0xeac <main+0x77e>
     ea2:	80 91 a2 00 	lds	r24, 0x00A2	; 0x8000a2 <test_hold_cnt>
     ea6:	8f 5f       	subi	r24, 0xFF	; 255
     ea8:	80 93 a2 00 	sts	0x00A2, r24	; 0x8000a2 <test_hold_cnt>
     eac:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
     eb0:	80 ff       	sbrs	r24, 0
     eb2:	05 c0       	rjmp	.+10     	; 0xebe <main+0x790>
     eb4:	80 91 a3 00 	lds	r24, 0x00A3	; 0x8000a3 <test_elapsed>
     eb8:	8f 5f       	subi	r24, 0xFF	; 255
     eba:	80 93 a3 00 	sts	0x00A3, r24	; 0x8000a3 <test_elapsed>
     ebe:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     ec2:	86 70       	andi	r24, 0x06	; 6
     ec4:	82 30       	cpi	r24, 0x02	; 2
     ec6:	39 f4       	brne	.+14     	; 0xed6 <main+0x7a8>
     ec8:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     ecc:	84 60       	ori	r24, 0x04	; 4
     ece:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     ed2:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
     ed6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     eda:	82 fd       	sbrc	r24, 2
     edc:	1d c0       	rjmp	.+58     	; 0xf18 <main+0x7ea>
     ede:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     ee2:	80 ff       	sbrs	r24, 0
     ee4:	19 c0       	rjmp	.+50     	; 0xf18 <main+0x7ea>
     ee6:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     eea:	82 fd       	sbrc	r24, 2
     eec:	15 c0       	rjmp	.+42     	; 0xf18 <main+0x7ea>
     eee:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     ef2:	82 fd       	sbrc	r24, 2
     ef4:	11 c0       	rjmp	.+34     	; 0xf18 <main+0x7ea>
     ef6:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     efa:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     efe:	07 97       	sbiw	r24, 0x07	; 7
     f00:	58 f0       	brcs	.+22     	; 0xf18 <main+0x7ea>
     f02:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     f06:	84 60       	ori	r24, 0x04	; 4
     f08:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
     f0c:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
     f10:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
     f14:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
     f18:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     f1c:	82 fd       	sbrc	r24, 2
     f1e:	9c c6       	rjmp	.+3384   	; 0x1c58 <main+0x152a>
     f20:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     f24:	80 ff       	sbrs	r24, 0
     f26:	98 c6       	rjmp	.+3376   	; 0x1c58 <main+0x152a>
     f28:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
     f2c:	82 fd       	sbrc	r24, 2
     f2e:	94 c6       	rjmp	.+3368   	; 0x1c58 <main+0x152a>
     f30:	82 e3       	ldi	r24, 0x32	; 50
     f32:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
     f36:	84 e0       	ldi	r24, 0x04	; 4
     f38:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
     f3c:	88 e0       	ldi	r24, 0x08	; 8
     f3e:	80 93 0d 01 	sts	0x010D, r24	; 0x80010d <timing_param_2>
     f42:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     f46:	82 ff       	sbrs	r24, 2
     f48:	10 c0       	rjmp	.+32     	; 0xf6a <main+0x83c>
     f4a:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
     f4e:	80 ff       	sbrs	r24, 0
     f50:	0c c0       	rjmp	.+24     	; 0xf6a <main+0x83c>
     f52:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
     f56:	89 31       	cpi	r24, 0x19	; 25
     f58:	40 f0       	brcs	.+16     	; 0xf6a <main+0x83c>
     f5a:	82 e0       	ldi	r24, 0x02	; 2
     f5c:	80 93 0c 01 	sts	0x010C, r24	; 0x80010c <defrost_flag_2>
     f60:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     f64:	88 60       	ori	r24, 0x08	; 8
     f66:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
     f6a:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
     f6e:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
     f72:	89 2b       	or	r24, r25
     f74:	69 f0       	breq	.+26     	; 0xf90 <main+0x862>
     f76:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     f7a:	80 ff       	sbrs	r24, 0
     f7c:	09 c0       	rjmp	.+18     	; 0xf90 <main+0x862>
     f7e:	80 91 cb 00 	lds	r24, 0x00CB	; 0x8000cb <timer_16_c>
     f82:	90 91 cc 00 	lds	r25, 0x00CC	; 0x8000cc <timer_16_c+0x1>
     f86:	01 97       	sbiw	r24, 0x01	; 1
     f88:	90 93 cc 00 	sts	0x00CC, r25	; 0x8000cc <timer_16_c+0x1>
     f8c:	80 93 cb 00 	sts	0x00CB, r24	; 0x8000cb <timer_16_c>
     f90:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     f94:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     f98:	89 2b       	or	r24, r25
     f9a:	49 f0       	breq	.+18     	; 0xfae <main+0x880>
     f9c:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
     fa0:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
     fa4:	01 97       	sbiw	r24, 0x01	; 1
     fa6:	90 93 ca 00 	sts	0x00CA, r25	; 0x8000ca <timer_16_d+0x1>
     faa:	80 93 c9 00 	sts	0x00C9, r24	; 0x8000c9 <timer_16_d>
     fae:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
     fb2:	80 fd       	sbrc	r24, 0
     fb4:	59 c6       	rjmp	.+3250   	; 0x1c68 <main+0x153a>
     fb6:	8a e0       	ldi	r24, 0x0A	; 10
     fb8:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
     fbc:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
     fc0:	81 11       	cpse	r24, r1
     fc2:	55 c6       	rjmp	.+3242   	; 0x1c6e <main+0x1540>
     fc4:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     fc8:	80 64       	ori	r24, 0x40	; 64
     fca:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
     fce:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
     fd2:	81 fd       	sbrc	r24, 1
     fd4:	50 c6       	rjmp	.+3232   	; 0x1c76 <main+0x1548>
     fd6:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
     fda:	84 35       	cpi	r24, 0x54	; 84
     fdc:	48 f0       	brcs	.+18     	; 0xff0 <main+0x8c2>
     fde:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
     fe2:	90 91 c2 00 	lds	r25, 0x00C2	; 0x8000c2 <uptime_lo>
     fe6:	84 55       	subi	r24, 0x54	; 84
     fe8:	90 36       	cpi	r25, 0x60	; 96
     fea:	a0 f4       	brcc	.+40     	; 0x1014 <main+0x8e6>
     fec:	81 30       	cpi	r24, 0x01	; 1
     fee:	90 f4       	brcc	.+36     	; 0x1014 <main+0x8e6>
     ff0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
     ff4:	82 fd       	sbrc	r24, 2
     ff6:	0e c0       	rjmp	.+28     	; 0x1014 <main+0x8e6>
     ff8:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
     ffc:	8f 5f       	subi	r24, 0xFF	; 255
     ffe:	80 93 c2 00 	sts	0x00C2, r24	; 0x8000c2 <uptime_lo>
    1002:	80 91 c2 00 	lds	r24, 0x00C2	; 0x8000c2 <uptime_lo>
    1006:	81 11       	cpse	r24, r1
    1008:	05 c0       	rjmp	.+10     	; 0x1014 <main+0x8e6>
    100a:	80 91 c1 00 	lds	r24, 0x00C1	; 0x8000c1 <uptime_hi>
    100e:	8f 5f       	subi	r24, 0xFF	; 255
    1010:	80 93 c1 00 	sts	0x00C1, r24	; 0x8000c1 <uptime_hi>
    1014:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    1018:	80 ff       	sbrs	r24, 0
    101a:	05 c0       	rjmp	.+10     	; 0x1026 <main+0x8f8>
    101c:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    1020:	80 61       	ori	r24, 0x10	; 16
    1022:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    1026:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    102a:	81 11       	cpse	r24, r1
    102c:	34 c6       	rjmp	.+3176   	; 0x1c96 <main+0x1568>
    102e:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    1032:	8f 7d       	andi	r24, 0xDF	; 223
    1034:	80 93 a0 00 	sts	0x00A0, r24	; 0x8000a0 <flags_0202>
    1038:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    103c:	8e 31       	cpi	r24, 0x1E	; 30
    103e:	48 f0       	brcs	.+18     	; 0x1052 <main+0x924>
    1040:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1044:	80 fd       	sbrc	r24, 0
    1046:	05 c0       	rjmp	.+10     	; 0x1052 <main+0x924>
    1048:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    104c:	82 60       	ori	r24, 0x02	; 2
    104e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1052:	80 91 e2 00 	lds	r24, 0x00E2	; 0x8000e2 <sec_cnt>
    1056:	8c 33       	cpi	r24, 0x3C	; 60
    1058:	08 f4       	brcc	.+2      	; 0x105c <main+0x92e>
    105a:	c9 c6       	rjmp	.+3474   	; 0x1dee <main+0x16c0>
    105c:	10 92 e2 00 	sts	0x00E2, r1	; 0x8000e2 <sec_cnt>
    1060:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1064:	8f 5f       	subi	r24, 0xFF	; 255
    1066:	80 93 e1 00 	sts	0x00E1, r24	; 0x8000e1 <min_cnt>
    106a:	80 91 22 01 	lds	r24, 0x0122	; 0x800122 <sensor_status>
    106e:	82 ff       	sbrs	r24, 2
    1070:	09 c0       	rjmp	.+18     	; 0x1084 <main+0x956>
    1072:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    1076:	8f 30       	cpi	r24, 0x0F	; 15
    1078:	28 f4       	brcc	.+10     	; 0x1084 <main+0x956>
    107a:	80 91 9d 00 	lds	r24, 0x009D	; 0x80009d <start_delay_15>
    107e:	8f 5f       	subi	r24, 0xFF	; 255
    1080:	80 93 9d 00 	sts	0x009D, r24	; 0x80009d <start_delay_15>
    1084:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1088:	83 fd       	sbrc	r24, 3
    108a:	09 c6       	rjmp	.+3090   	; 0x1c9e <main+0x1570>
    108c:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    1090:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    1094:	8c 33       	cpi	r24, 0x3C	; 60
    1096:	08 f0       	brcs	.+2      	; 0x109a <main+0x96c>
    1098:	08 c6       	rjmp	.+3088   	; 0x1caa <main+0x157c>
    109a:	80 91 b7 00 	lds	r24, 0x00B7	; 0x8000b7 <defrost_accum_min>
    109e:	8f 5f       	subi	r24, 0xFF	; 255
    10a0:	80 93 b7 00 	sts	0x00B7, r24	; 0x8000b7 <defrost_accum_min>
    10a4:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    10a8:	88 23       	and	r24, r24
    10aa:	29 f0       	breq	.+10     	; 0x10b6 <main+0x988>
    10ac:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    10b0:	81 50       	subi	r24, 0x01	; 1
    10b2:	80 93 fc 00 	sts	0x00FC, r24	; 0x8000fc <defrost_work_state>
    10b6:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    10ba:	88 23       	and	r24, r24
    10bc:	09 f4       	brne	.+2      	; 0x10c0 <main+0x992>
    10be:	04 c6       	rjmp	.+3080   	; 0x1cc8 <main+0x159a>
    10c0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    10c4:	80 fd       	sbrc	r24, 0
    10c6:	00 c6       	rjmp	.+3072   	; 0x1cc8 <main+0x159a>
    10c8:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    10cc:	81 50       	subi	r24, 0x01	; 1
    10ce:	80 93 d4 00 	sts	0x00D4, r24	; 0x8000d4 <door_close_cnt3>
    10d2:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    10d6:	88 23       	and	r24, r24
    10d8:	49 f0       	breq	.+18     	; 0x10ec <main+0x9be>
    10da:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    10de:	80 ff       	sbrs	r24, 0
    10e0:	05 c0       	rjmp	.+10     	; 0x10ec <main+0x9be>
    10e2:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    10e6:	81 50       	subi	r24, 0x01	; 1
    10e8:	80 93 d6 00 	sts	0x00D6, r24	; 0x8000d6 <door_close_cnt1>
    10ec:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    10f0:	80 fd       	sbrc	r24, 0
    10f2:	fd c5       	rjmp	.+3066   	; 0x1cee <main+0x15c0>
    10f4:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    10f8:	88 23       	and	r24, r24
    10fa:	29 f0       	breq	.+10     	; 0x1106 <main+0x9d8>
    10fc:	80 91 d3 00 	lds	r24, 0x00D3	; 0x8000d3 <door_close_cnt4>
    1100:	81 50       	subi	r24, 0x01	; 1
    1102:	80 93 d3 00 	sts	0x00D3, r24	; 0x8000d3 <door_close_cnt4>
    1106:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    110a:	82 fd       	sbrc	r24, 2
    110c:	16 c0       	rjmp	.+44     	; 0x113a <main+0xa0c>
    110e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1112:	86 fd       	sbrc	r24, 6
    1114:	12 c0       	rjmp	.+36     	; 0x113a <main+0xa0c>
    1116:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    111a:	88 23       	and	r24, r24
    111c:	29 f0       	breq	.+10     	; 0x1128 <main+0x9fa>
    111e:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    1122:	81 50       	subi	r24, 0x01	; 1
    1124:	80 93 c0 00 	sts	0x00C0, r24	; 0x8000c0 <defrost_tmr1>
    1128:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    112c:	88 23       	and	r24, r24
    112e:	29 f0       	breq	.+10     	; 0x113a <main+0xa0c>
    1130:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    1134:	81 50       	subi	r24, 0x01	; 1
    1136:	80 93 be 00 	sts	0x00BE, r24	; 0x8000be <defrost_tmr3>
    113a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    113e:	80 ff       	sbrs	r24, 0
    1140:	e1 c5       	rjmp	.+3010   	; 0x1d04 <main+0x15d6>
    1142:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1146:	80 33       	cpi	r24, 0x30	; 48
    1148:	08 f0       	brcs	.+2      	; 0x114c <main+0xa1e>
    114a:	dc c5       	rjmp	.+3000   	; 0x1d04 <main+0x15d6>
    114c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1150:	82 fd       	sbrc	r24, 2
    1152:	d8 c5       	rjmp	.+2992   	; 0x1d04 <main+0x15d6>
    1154:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1158:	88 23       	and	r24, r24
    115a:	29 f0       	breq	.+10     	; 0x1166 <main+0xa38>
    115c:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1160:	81 50       	subi	r24, 0x01	; 1
    1162:	80 93 bf 00 	sts	0x00BF, r24	; 0x8000bf <defrost_tmr2>
    1166:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    116a:	85 ff       	sbrs	r24, 5
    116c:	ce c5       	rjmp	.+2972   	; 0x1d0a <main+0x15dc>
    116e:	80 91 1b 01 	lds	r24, 0x011B	; 0x80011b <sensor3_raw>
    1172:	85 38       	cpi	r24, 0x85	; 133
    1174:	08 f0       	brcs	.+2      	; 0x1178 <main+0xa4a>
    1176:	c9 c5       	rjmp	.+2962   	; 0x1d0a <main+0x15dc>
    1178:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    117c:	82 fd       	sbrc	r24, 2
    117e:	c5 c5       	rjmp	.+2954   	; 0x1d0a <main+0x15dc>
    1180:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    1184:	88 23       	and	r24, r24
    1186:	29 f0       	breq	.+10     	; 0x1192 <main+0xa64>
    1188:	80 91 bc 00 	lds	r24, 0x00BC	; 0x8000bc <defrost_tmr5>
    118c:	81 50       	subi	r24, 0x01	; 1
    118e:	80 93 bc 00 	sts	0x00BC, r24	; 0x8000bc <defrost_tmr5>
    1192:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1196:	88 23       	and	r24, r24
    1198:	49 f0       	breq	.+18     	; 0x11ac <main+0xa7e>
    119a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    119e:	89 70       	andi	r24, 0x09	; 9
    11a0:	29 f0       	breq	.+10     	; 0x11ac <main+0xa7e>
    11a2:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    11a6:	81 50       	subi	r24, 0x01	; 1
    11a8:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    11ac:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    11b0:	88 23       	and	r24, r24
    11b2:	49 f0       	breq	.+18     	; 0x11c6 <main+0xa98>
    11b4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    11b8:	89 70       	andi	r24, 0x09	; 9
    11ba:	29 f0       	breq	.+10     	; 0x11c6 <main+0xa98>
    11bc:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    11c0:	81 50       	subi	r24, 0x01	; 1
    11c2:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    11c6:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    11ca:	81 30       	cpi	r24, 0x01	; 1
    11cc:	09 f0       	breq	.+2      	; 0x11d0 <main+0xaa2>
    11ce:	a0 c5       	rjmp	.+2880   	; 0x1d10 <main+0x15e2>
    11d0:	10 92 fa 00 	sts	0x00FA, r1	; 0x8000fa <alarm_blink_toggle>
    11d4:	8a e1       	ldi	r24, 0x1A	; 26
    11d6:	80 93 fb 00 	sts	0x00FB, r24	; 0x8000fb <alarm_blink_phase>
    11da:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    11de:	82 ff       	sbrs	r24, 2
    11e0:	9c c5       	rjmp	.+2872   	; 0x1d1a <main+0x15ec>
    11e2:	10 92 fb 00 	sts	0x00FB, r1	; 0x8000fb <alarm_blink_phase>
    11e6:	84 e2       	ldi	r24, 0x24	; 36
    11e8:	80 93 fa 00 	sts	0x00FA, r24	; 0x8000fa <alarm_blink_toggle>
    11ec:	96 c5       	rjmp	.+2860   	; 0x1d1a <main+0x15ec>
    11ee:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    11f2:	81 60       	ori	r24, 0x01	; 1
    11f4:	a8 cb       	rjmp	.-2224   	; 0x946 <main+0x218>
    11f6:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    11fa:	87 fd       	sbrc	r24, 7
    11fc:	d3 cb       	rjmp	.-2138   	; 0x9a4 <main+0x276>
    11fe:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1202:	8e 7f       	andi	r24, 0xFE	; 254
    1204:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1208:	f0 92 d4 00 	sts	0x00D4, r15	; 0x8000d4 <door_close_cnt3>
    120c:	a0 92 d6 00 	sts	0x00D6, r10	; 0x8000d6 <door_close_cnt1>
    1210:	d0 92 d5 00 	sts	0x00D5, r13	; 0x8000d5 <door_close_cnt2>
    1214:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1218:	8f 7e       	andi	r24, 0xEF	; 239
    121a:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    121e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1222:	80 68       	ori	r24, 0x80	; 128
    1224:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1228:	bd cb       	rjmp	.-2182   	; 0x9a4 <main+0x276>
    122a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    122e:	82 fd       	sbrc	r24, 2
    1230:	ac c1       	rjmp	.+856    	; 0x158a <main+0xe5c>
    1232:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1236:	89 70       	andi	r24, 0x09	; 9
    1238:	09 f0       	breq	.+2      	; 0x123c <main+0xb0e>
    123a:	19 c3       	rjmp	.+1586   	; 0x186e <main+0x1140>
    123c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1240:	80 fd       	sbrc	r24, 0
    1242:	fc c0       	rjmp	.+504    	; 0x143c <main+0xd0e>
    1244:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    1248:	96 51       	subi	r25, 0x16	; 22
    124a:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    124e:	81 51       	subi	r24, 0x11	; 17
    1250:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    1254:	29 17       	cp	r18, r25
    1256:	50 f4       	brcc	.+20     	; 0x126c <main+0xb3e>
    1258:	90 91 25 01 	lds	r25, 0x0125	; 0x800125 <state_flags>
    125c:	98 60       	ori	r25, 0x08	; 8
    125e:	90 93 25 01 	sts	0x0125, r25	; 0x800125 <state_flags>
    1262:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    1266:	90 62       	ori	r25, 0x20	; 32
    1268:	90 93 11 01 	sts	0x0111, r25	; 0x800111 <output_state>
    126c:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1270:	89 17       	cp	r24, r25
    1272:	70 f4       	brcc	.+28     	; 0x1290 <main+0xb62>
    1274:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1278:	83 ff       	sbrs	r24, 3
    127a:	0a c0       	rjmp	.+20     	; 0x1290 <main+0xb62>
    127c:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1280:	87 7f       	andi	r24, 0xF7	; 247
    1282:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1286:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    128a:	8f 7d       	andi	r24, 0xDF	; 223
    128c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1290:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1294:	80 fd       	sbrc	r24, 0
    1296:	d5 c0       	rjmp	.+426    	; 0x1442 <main+0xd14>
    1298:	90 91 1e 01 	lds	r25, 0x011E	; 0x80011e <frz_temp_val>
    129c:	9c 50       	subi	r25, 0x0C	; 12
    129e:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    12a2:	87 50       	subi	r24, 0x07	; 7
    12a4:	20 91 da 00 	lds	r18, 0x00DA	; 0x8000da <door_flags>
    12a8:	22 fd       	sbrc	r18, 2
    12aa:	19 c0       	rjmp	.+50     	; 0x12de <main+0xbb0>
    12ac:	20 91 9c 00 	lds	r18, 0x009C	; 0x80009c <sensor_valid_flags>
    12b0:	20 ff       	sbrs	r18, 0
    12b2:	15 c0       	rjmp	.+42     	; 0x12de <main+0xbb0>
    12b4:	20 91 24 01 	lds	r18, 0x0124	; 0x800124 <defrost_flags>
    12b8:	25 fd       	sbrc	r18, 5
    12ba:	11 c0       	rjmp	.+34     	; 0x12de <main+0xbb0>
    12bc:	20 91 11 01 	lds	r18, 0x0111	; 0x800111 <output_state>
    12c0:	20 ff       	sbrs	r18, 0
    12c2:	0d c0       	rjmp	.+26     	; 0x12de <main+0xbb0>
    12c4:	20 91 1b 01 	lds	r18, 0x011B	; 0x80011b <sensor3_raw>
    12c8:	29 17       	cp	r18, r25
    12ca:	48 f0       	brcs	.+18     	; 0x12de <main+0xbb0>
    12cc:	90 91 26 01 	lds	r25, 0x0126	; 0x800126 <alarm_flags>
    12d0:	91 11       	cpse	r25, r1
    12d2:	05 c0       	rjmp	.+10     	; 0x12de <main+0xbb0>
    12d4:	90 91 24 01 	lds	r25, 0x0124	; 0x800124 <defrost_flags>
    12d8:	92 60       	ori	r25, 0x02	; 2
    12da:	90 93 24 01 	sts	0x0124, r25	; 0x800124 <defrost_flags>
    12de:	90 91 11 01 	lds	r25, 0x0111	; 0x800111 <output_state>
    12e2:	90 ff       	sbrs	r25, 0
    12e4:	b1 c0       	rjmp	.+354    	; 0x1448 <main+0xd1a>
    12e6:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    12ea:	89 17       	cp	r24, r25
    12ec:	08 f0       	brcs	.+2      	; 0x12f0 <main+0xbc2>
    12ee:	ac c0       	rjmp	.+344    	; 0x1448 <main+0xd1a>
    12f0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    12f4:	8d 7f       	andi	r24, 0xFD	; 253
    12f6:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    12fa:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    12fe:	8f 7e       	andi	r24, 0xEF	; 239
    1300:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1304:	d0 93 c6 00 	sts	0x00C6, r29	; 0x8000c6 <comp_timer_16+0x1>
    1308:	c0 93 c5 00 	sts	0x00C5, r28	; 0x8000c5 <comp_timer_16>
    130c:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1310:	80 ff       	sbrs	r24, 0
    1312:	36 c0       	rjmp	.+108    	; 0x1380 <main+0xc52>
    1314:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1318:	81 fd       	sbrc	r24, 1
    131a:	32 c0       	rjmp	.+100    	; 0x1380 <main+0xc52>
    131c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1320:	83 71       	andi	r24, 0x13	; 19
    1322:	80 31       	cpi	r24, 0x10	; 16
    1324:	a1 f4       	brne	.+40     	; 0x134e <main+0xc20>
    1326:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    132a:	87 fd       	sbrc	r24, 7
    132c:	b9 c0       	rjmp	.+370    	; 0x14a0 <main+0xd72>
    132e:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1332:	80 68       	ori	r24, 0x80	; 128
    1334:	80 93 9f 00 	sts	0x009F, r24	; 0x80009f <comp_flags>
    1338:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    133c:	82 60       	ori	r24, 0x02	; 2
    133e:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1342:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    1346:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    134a:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    134e:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1352:	87 fd       	sbrc	r24, 7
    1354:	15 c0       	rjmp	.+42     	; 0x1380 <main+0xc52>
    1356:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    135a:	81 fd       	sbrc	r24, 1
    135c:	11 c0       	rjmp	.+34     	; 0x1380 <main+0xc52>
    135e:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1362:	80 fd       	sbrc	r24, 0
    1364:	0d c0       	rjmp	.+26     	; 0x1380 <main+0xc52>
    1366:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    136a:	81 fd       	sbrc	r24, 1
    136c:	09 c0       	rjmp	.+18     	; 0x1380 <main+0xc52>
    136e:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1372:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1376:	01 96       	adiw	r24, 0x01	; 1
    1378:	90 93 c6 00 	sts	0x00C6, r25	; 0x8000c6 <comp_timer_16+0x1>
    137c:	80 93 c5 00 	sts	0x00C5, r24	; 0x8000c5 <comp_timer_16>
    1380:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1384:	88 23       	and	r24, r24
    1386:	b9 f0       	breq	.+46     	; 0x13b6 <main+0xc88>
    1388:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    138c:	82 71       	andi	r24, 0x12	; 18
    138e:	80 31       	cpi	r24, 0x10	; 16
    1390:	91 f4       	brne	.+36     	; 0x13b6 <main+0xc88>
    1392:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1396:	81 fd       	sbrc	r24, 1
    1398:	0e c0       	rjmp	.+28     	; 0x13b6 <main+0xc88>
    139a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    139e:	80 fd       	sbrc	r24, 0
    13a0:	0a c0       	rjmp	.+20     	; 0x13b6 <main+0xc88>
    13a2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13a6:	82 60       	ori	r24, 0x02	; 2
    13a8:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    13ac:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    13b0:	81 50       	subi	r24, 0x01	; 1
    13b2:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    13b6:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    13ba:	80 fd       	sbrc	r24, 0
    13bc:	31 c2       	rjmp	.+1122   	; 0x1820 <main+0x10f2>
    13be:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    13c2:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    13c6:	80 3e       	cpi	r24, 0xE0	; 224
    13c8:	91 05       	cpc	r25, r1
    13ca:	c0 f0       	brcs	.+48     	; 0x13fc <main+0xcce>
    13cc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13d0:	82 71       	andi	r24, 0x12	; 18
    13d2:	80 31       	cpi	r24, 0x10	; 16
    13d4:	99 f4       	brne	.+38     	; 0x13fc <main+0xcce>
    13d6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    13da:	81 fd       	sbrc	r24, 1
    13dc:	0f c0       	rjmp	.+30     	; 0x13fc <main+0xcce>
    13de:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13e2:	80 fd       	sbrc	r24, 0
    13e4:	0b c0       	rjmp	.+22     	; 0x13fc <main+0xcce>
    13e6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    13ea:	82 60       	ori	r24, 0x02	; 2
    13ec:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    13f0:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    13f4:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    13f8:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    13fc:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1400:	84 ff       	sbrs	r24, 4
    1402:	12 c0       	rjmp	.+36     	; 0x1428 <main+0xcfa>
    1404:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1408:	88 23       	and	r24, r24
    140a:	71 f0       	breq	.+28     	; 0x1428 <main+0xcfa>
    140c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1410:	81 fd       	sbrc	r24, 1
    1412:	0a c0       	rjmp	.+20     	; 0x1428 <main+0xcfa>
    1414:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1418:	83 70       	andi	r24, 0x03	; 3
    141a:	83 30       	cpi	r24, 0x03	; 3
    141c:	29 f4       	brne	.+10     	; 0x1428 <main+0xcfa>
    141e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1422:	8d 7f       	andi	r24, 0xFD	; 253
    1424:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1428:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    142c:	81 ff       	sbrs	r24, 1
    142e:	40 c0       	rjmp	.+128    	; 0x14b0 <main+0xd82>
    1430:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1434:	8e 7f       	andi	r24, 0xFE	; 254
    1436:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    143a:	3a c0       	rjmp	.+116    	; 0x14b0 <main+0xd82>
    143c:	83 ef       	ldi	r24, 0xF3	; 243
    143e:	9e ee       	ldi	r25, 0xEE	; 238
    1440:	07 cf       	rjmp	.-498    	; 0x1250 <main+0xb22>
    1442:	8d ef       	ldi	r24, 0xFD	; 253
    1444:	98 ef       	ldi	r25, 0xF8	; 248
    1446:	2e cf       	rjmp	.-420    	; 0x12a4 <main+0xb76>
    1448:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    144c:	84 fd       	sbrc	r24, 4
    144e:	18 c0       	rjmp	.+48     	; 0x1480 <main+0xd52>
    1450:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1454:	82 60       	ori	r24, 0x02	; 2
    1456:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    145a:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    145e:	8f 7e       	andi	r24, 0xEF	; 239
    1460:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1464:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1468:	81 ff       	sbrs	r24, 1
    146a:	50 cf       	rjmp	.-352    	; 0x130c <main+0xbde>
    146c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1470:	83 fd       	sbrc	r24, 3
    1472:	12 c0       	rjmp	.+36     	; 0x1498 <main+0xd6a>
    1474:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1478:	80 61       	ori	r24, 0x10	; 16
    147a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    147e:	46 cf       	rjmp	.-372    	; 0x130c <main+0xbde>
    1480:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1484:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1488:	89 2b       	or	r24, r25
    148a:	11 f3       	breq	.-60     	; 0x1450 <main+0xd22>
    148c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1490:	8d 7f       	andi	r24, 0xFD	; 253
    1492:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1496:	e6 cf       	rjmp	.-52     	; 0x1464 <main+0xd36>
    1498:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    149c:	8f 7e       	andi	r24, 0xEF	; 239
    149e:	ed cf       	rjmp	.-38     	; 0x147a <main+0xd4c>
    14a0:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    14a4:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    14a8:	88 37       	cpi	r24, 0x78	; 120
    14aa:	91 05       	cpc	r25, r1
    14ac:	08 f0       	brcs	.+2      	; 0x14b0 <main+0xd82>
    14ae:	4f cf       	rjmp	.-354    	; 0x134e <main+0xc20>
    14b0:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    14b4:	80 ff       	sbrs	r24, 0
    14b6:	1d c0       	rjmp	.+58     	; 0x14f2 <main+0xdc4>
    14b8:	10 92 d0 00 	sts	0x00D0, r1	; 0x8000d0 <timer_16_a+0x1>
    14bc:	10 92 cf 00 	sts	0x00CF, r1	; 0x8000cf <timer_16_a>
    14c0:	80 91 c0 00 	lds	r24, 0x00C0	; 0x8000c0 <defrost_tmr1>
    14c4:	88 23       	and	r24, r24
    14c6:	61 f0       	breq	.+24     	; 0x14e0 <main+0xdb2>
    14c8:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    14cc:	80 33       	cpi	r24, 0x30	; 48
    14ce:	88 f4       	brcc	.+34     	; 0x14f2 <main+0xdc4>
    14d0:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    14d4:	81 11       	cpse	r24, r1
    14d6:	0d c0       	rjmp	.+26     	; 0x14f2 <main+0xdc4>
    14d8:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    14dc:	89 70       	andi	r24, 0x09	; 9
    14de:	49 f4       	brne	.+18     	; 0x14f2 <main+0xdc4>
    14e0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    14e4:	8e 7f       	andi	r24, 0xFE	; 254
    14e6:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    14ea:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    14ee:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    14f2:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    14f6:	80 ff       	sbrs	r24, 0
    14f8:	1d c0       	rjmp	.+58     	; 0x1534 <main+0xe06>
    14fa:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    14fe:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    1502:	80 91 be 00 	lds	r24, 0x00BE	; 0x8000be <defrost_tmr3>
    1506:	88 23       	and	r24, r24
    1508:	61 f0       	breq	.+24     	; 0x1522 <main+0xdf4>
    150a:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    150e:	80 33       	cpi	r24, 0x30	; 48
    1510:	88 f4       	brcc	.+34     	; 0x1534 <main+0xe06>
    1512:	80 91 bf 00 	lds	r24, 0x00BF	; 0x8000bf <defrost_tmr2>
    1516:	81 11       	cpse	r24, r1
    1518:	0d c0       	rjmp	.+26     	; 0x1534 <main+0xe06>
    151a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    151e:	89 70       	andi	r24, 0x09	; 9
    1520:	49 f4       	brne	.+18     	; 0x1534 <main+0xe06>
    1522:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1526:	8f 7e       	andi	r24, 0xEF	; 239
    1528:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    152c:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    1530:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    1534:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1538:	8c 70       	andi	r24, 0x0C	; 12
    153a:	39 f5       	brne	.+78     	; 0x158a <main+0xe5c>
    153c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1540:	85 fd       	sbrc	r24, 5
    1542:	23 c0       	rjmp	.+70     	; 0x158a <main+0xe5c>
    1544:	90 91 15 01 	lds	r25, 0x0115	; 0x800115 <defrost_counter>
    1548:	80 91 b8 00 	lds	r24, 0x00B8	; 0x8000b8 <stage_timeout_val>
    154c:	98 17       	cp	r25, r24
    154e:	e8 f0       	brcs	.+58     	; 0x158a <main+0xe5c>
    1550:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1554:	80 ff       	sbrs	r24, 0
    1556:	19 c0       	rjmp	.+50     	; 0x158a <main+0xe5c>
    1558:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    155c:	81 72       	andi	r24, 0x21	; 33
    155e:	a9 f4       	brne	.+42     	; 0x158a <main+0xe5c>
    1560:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1564:	86 fd       	sbrc	r24, 6
    1566:	11 c0       	rjmp	.+34     	; 0x158a <main+0xe5c>
    1568:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    156c:	84 60       	ori	r24, 0x04	; 4
    156e:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1572:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1576:	81 7f       	andi	r24, 0xF1	; 241
    1578:	82 60       	ori	r24, 0x02	; 2
    157a:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    157e:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1582:	82 ff       	sbrs	r24, 2
    1584:	de c1       	rjmp	.+956    	; 0x1942 <main+0x1214>
    1586:	d0 92 fc 00 	sts	0x00FC, r13	; 0x8000fc <defrost_work_state>
    158a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    158e:	82 ff       	sbrs	r24, 2
    1590:	0e c1       	rjmp	.+540    	; 0x17ae <main+0x1080>
    1592:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1596:	8c 7f       	andi	r24, 0xFC	; 252
    1598:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    159c:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    15a0:	e3 70       	andi	r30, 0x03	; 3
    15a2:	f0 e0       	ldi	r31, 0x00	; 0
    15a4:	e4 59       	subi	r30, 0x94	; 148
    15a6:	ff 4f       	sbci	r31, 0xFF	; 255
    15a8:	80 81       	ld	r24, Z
    15aa:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    15ae:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    15b2:	e3 70       	andi	r30, 0x03	; 3
    15b4:	f0 e0       	ldi	r31, 0x00	; 0
    15b6:	e4 59       	subi	r30, 0x94	; 148
    15b8:	ff 4f       	sbci	r31, 0xFF	; 255
    15ba:	80 81       	ld	r24, Z
    15bc:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    15c0:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    15c4:	8c 50       	subi	r24, 0x0C	; 12
    15c6:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    15ca:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    15ce:	87 50       	subi	r24, 0x07	; 7
    15d0:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    15d4:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    15d8:	86 51       	subi	r24, 0x16	; 22
    15da:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    15de:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    15e2:	81 51       	subi	r24, 0x11	; 17
    15e4:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    15e8:	90 91 1d 01 	lds	r25, 0x011D	; 0x80011d <sensor1_raw>
    15ec:	80 91 03 01 	lds	r24, 0x0103	; 0x800103 <ff_thr_lo>
    15f0:	89 17       	cp	r24, r25
    15f2:	08 f0       	brcs	.+2      	; 0x15f6 <main+0xec8>
    15f4:	a9 c1       	rjmp	.+850    	; 0x1948 <main+0x121a>
    15f6:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    15fa:	10 92 ca 00 	sts	0x00CA, r1	; 0x8000ca <timer_16_d+0x1>
    15fe:	10 92 c9 00 	sts	0x00C9, r1	; 0x8000c9 <timer_16_d>
    1602:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1606:	81 7f       	andi	r24, 0xF1	; 241
    1608:	82 60       	ori	r24, 0x02	; 2
    160a:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    160e:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1612:	86 70       	andi	r24, 0x06	; 6
    1614:	82 30       	cpi	r24, 0x02	; 2
    1616:	21 f5       	brne	.+72     	; 0x1660 <main+0xf32>
    1618:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    161c:	83 fd       	sbrc	r24, 3
    161e:	a6 c1       	rjmp	.+844    	; 0x196c <main+0x123e>
    1620:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1624:	85 60       	ori	r24, 0x05	; 5
    1626:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    162a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    162e:	8f 7e       	andi	r24, 0xEF	; 239
    1630:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1634:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    1638:	80 91 01 01 	lds	r24, 0x0101	; 0x800101 <frz_damper_lo>
    163c:	98 17       	cp	r25, r24
    163e:	28 f4       	brcc	.+10     	; 0x164a <main+0xf1c>
    1640:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1644:	80 62       	ori	r24, 0x20	; 32
    1646:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    164a:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    164e:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <frz_damper_hi>
    1652:	89 17       	cp	r24, r25
    1654:	28 f4       	brcc	.+10     	; 0x1660 <main+0xf32>
    1656:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    165a:	8f 7d       	andi	r24, 0xDF	; 223
    165c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1660:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1664:	8c 7f       	andi	r24, 0xFC	; 252
    1666:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    166a:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    166e:	8f 39       	cpi	r24, 0x9F	; 159
    1670:	20 f0       	brcs	.+8      	; 0x167a <main+0xf4c>
    1672:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1676:	84 ff       	sbrs	r24, 4
    1678:	18 c0       	rjmp	.+48     	; 0x16aa <main+0xf7c>
    167a:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    167e:	88 23       	and	r24, r24
    1680:	a1 f0       	breq	.+40     	; 0x16aa <main+0xf7c>
    1682:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1686:	82 ff       	sbrs	r24, 2
    1688:	10 c0       	rjmp	.+32     	; 0x16aa <main+0xf7c>
    168a:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    168e:	81 7f       	andi	r24, 0xF1	; 241
    1690:	84 60       	ori	r24, 0x04	; 4
    1692:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1696:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    169a:	8a 7f       	andi	r24, 0xFA	; 250
    169c:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    16a0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    16a4:	88 60       	ori	r24, 0x08	; 8
    16a6:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    16aa:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    16ae:	82 ff       	sbrs	r24, 2
    16b0:	1e c0       	rjmp	.+60     	; 0x16ee <main+0xfc0>
    16b2:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    16b6:	84 fd       	sbrc	r24, 4
    16b8:	1a c0       	rjmp	.+52     	; 0x16ee <main+0xfc0>
    16ba:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    16be:	82 fd       	sbrc	r24, 2
    16c0:	04 c0       	rjmp	.+8      	; 0x16ca <main+0xf9c>
    16c2:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    16c6:	80 fd       	sbrc	r24, 0
    16c8:	12 c0       	rjmp	.+36     	; 0x16ee <main+0xfc0>
    16ca:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    16ce:	84 30       	cpi	r24, 0x04	; 4
    16d0:	08 f0       	brcs	.+2      	; 0x16d4 <main+0xfa6>
    16d2:	55 c1       	rjmp	.+682    	; 0x197e <main+0x1250>
    16d4:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    16d8:	8f 39       	cpi	r24, 0x9F	; 159
    16da:	48 f4       	brcc	.+18     	; 0x16ee <main+0xfc0>
    16dc:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    16e0:	81 11       	cpse	r24, r1
    16e2:	05 c0       	rjmp	.+10     	; 0x16ee <main+0xfc0>
    16e4:	80 91 17 01 	lds	r24, 0x0117	; 0x800117 <defrost_retry_cnt>
    16e8:	8f 5f       	subi	r24, 0xFF	; 255
    16ea:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    16ee:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    16f2:	81 7f       	andi	r24, 0xF1	; 241
    16f4:	88 60       	ori	r24, 0x08	; 8
    16f6:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    16fa:	c0 92 fc 00 	sts	0x00FC, r12	; 0x8000fc <defrost_work_state>
    16fe:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1702:	82 7c       	andi	r24, 0xC2	; 194
    1704:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1708:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    170c:	82 fd       	sbrc	r24, 2
    170e:	44 c1       	rjmp	.+648    	; 0x1998 <main+0x126a>
    1710:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1714:	81 60       	ori	r24, 0x01	; 1
    1716:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    171a:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    171e:	80 91 fe 00 	lds	r24, 0x00FE	; 0x8000fe <frz_fan_hi>
    1722:	98 17       	cp	r25, r24
    1724:	c0 f4       	brcc	.+48     	; 0x1756 <main+0x1028>
    1726:	80 91 c9 00 	lds	r24, 0x00C9	; 0x8000c9 <timer_16_d>
    172a:	90 91 ca 00 	lds	r25, 0x00CA	; 0x8000ca <timer_16_d+0x1>
    172e:	89 2b       	or	r24, r25
    1730:	91 f4       	brne	.+36     	; 0x1756 <main+0x1028>
    1732:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1736:	8c 70       	andi	r24, 0x0C	; 12
    1738:	71 f0       	breq	.+28     	; 0x1756 <main+0x1028>
    173a:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    173e:	83 fd       	sbrc	r24, 3
    1740:	2f c1       	rjmp	.+606    	; 0x19a0 <main+0x1272>
    1742:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1746:	80 61       	ori	r24, 0x10	; 16
    1748:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    174c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1750:	80 62       	ori	r24, 0x20	; 32
    1752:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1756:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    175a:	80 91 ff 00 	lds	r24, 0x00FF	; 0x8000ff <frz_fan_lo>
    175e:	98 17       	cp	r25, r24
    1760:	68 f0       	brcs	.+26     	; 0x177c <main+0x104e>
    1762:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1766:	8c 70       	andi	r24, 0x0C	; 12
    1768:	49 f0       	breq	.+18     	; 0x177c <main+0x104e>
    176a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    176e:	8f 7c       	andi	r24, 0xCF	; 207
    1770:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1774:	d0 93 ca 00 	sts	0x00CA, r29	; 0x8000ca <timer_16_d+0x1>
    1778:	c0 93 c9 00 	sts	0x00C9, r28	; 0x8000c9 <timer_16_d>
    177c:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1780:	8c 7f       	andi	r24, 0xFC	; 252
    1782:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1786:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    178a:	88 23       	and	r24, r24
    178c:	09 f4       	brne	.+2      	; 0x1790 <main+0x1062>
    178e:	0c c1       	rjmp	.+536    	; 0x19a8 <main+0x127a>
    1790:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1794:	83 ff       	sbrs	r24, 3
    1796:	0b c0       	rjmp	.+22     	; 0x17ae <main+0x1080>
    1798:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    179c:	81 7f       	andi	r24, 0xF1	; 241
    179e:	88 60       	ori	r24, 0x08	; 8
    17a0:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    17a4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    17a8:	82 7f       	andi	r24, 0xF2	; 242
    17aa:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    17ae:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    17b2:	83 30       	cpi	r24, 0x03	; 3
    17b4:	09 f0       	breq	.+2      	; 0x17b8 <main+0x108a>
    17b6:	41 c1       	rjmp	.+642    	; 0x1a3a <main+0x130c>
    17b8:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    17bc:	83 30       	cpi	r24, 0x03	; 3
    17be:	09 f0       	breq	.+2      	; 0x17c2 <main+0x1094>
    17c0:	3c c1       	rjmp	.+632    	; 0x1a3a <main+0x130c>
    17c2:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    17c6:	89 70       	andi	r24, 0x09	; 9
    17c8:	09 f0       	breq	.+2      	; 0x17cc <main+0x109e>
    17ca:	37 c1       	rjmp	.+622    	; 0x1a3a <main+0x130c>
    17cc:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    17d0:	80 62       	ori	r24, 0x20	; 32
    17d2:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    17d6:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    17da:	81 ff       	sbrs	r24, 1
    17dc:	32 c1       	rjmp	.+612    	; 0x1a42 <main+0x1314>
    17de:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    17e2:	80 64       	ori	r24, 0x40	; 64
    17e4:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    17e8:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    17ec:	88 30       	cpi	r24, 0x08	; 8
    17ee:	08 f4       	brcc	.+2      	; 0x17f2 <main+0x10c4>
    17f0:	d9 c8       	rjmp	.-3662   	; 0x9a4 <main+0x276>
    17f2:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    17f6:	80 ff       	sbrs	r24, 0
    17f8:	28 c1       	rjmp	.+592    	; 0x1a4a <main+0x131c>
    17fa:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    17fe:	81 fd       	sbrc	r24, 1
    1800:	24 c1       	rjmp	.+584    	; 0x1a4a <main+0x131c>
    1802:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1806:	8b 34       	cpi	r24, 0x4B	; 75
    1808:	08 f4       	brcc	.+2      	; 0x180c <main+0x10de>
    180a:	1f c1       	rjmp	.+574    	; 0x1a4a <main+0x131c>
    180c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1810:	84 fd       	sbrc	r24, 4
    1812:	1b c1       	rjmp	.+566    	; 0x1a4a <main+0x131c>
    1814:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1818:	84 60       	ori	r24, 0x04	; 4
    181a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    181e:	c2 c8       	rjmp	.-3708   	; 0x9a4 <main+0x276>
    1820:	80 91 c5 00 	lds	r24, 0x00C5	; 0x8000c5 <comp_timer_16>
    1824:	90 91 c6 00 	lds	r25, 0x00C6	; 0x8000c6 <comp_timer_16+0x1>
    1828:	88 37       	cpi	r24, 0x78	; 120
    182a:	91 05       	cpc	r25, r1
    182c:	08 f4       	brcc	.+2      	; 0x1830 <main+0x1102>
    182e:	e6 cd       	rjmp	.-1076   	; 0x13fc <main+0xcce>
    1830:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1834:	82 71       	andi	r24, 0x12	; 18
    1836:	80 31       	cpi	r24, 0x10	; 16
    1838:	09 f0       	breq	.+2      	; 0x183c <main+0x110e>
    183a:	e0 cd       	rjmp	.-1088   	; 0x13fc <main+0xcce>
    183c:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1840:	81 fd       	sbrc	r24, 1
    1842:	dc cd       	rjmp	.-1096   	; 0x13fc <main+0xcce>
    1844:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1848:	80 fd       	sbrc	r24, 0
    184a:	d8 cd       	rjmp	.-1104   	; 0x13fc <main+0xcce>
    184c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1850:	82 60       	ori	r24, 0x02	; 2
    1852:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1856:	f0 92 b3 00 	sts	0x00B3, r15	; 0x8000b3 <comp_timer_lo>
    185a:	10 92 c6 00 	sts	0x00C6, r1	; 0x8000c6 <comp_timer_16+0x1>
    185e:	10 92 c5 00 	sts	0x00C5, r1	; 0x8000c5 <comp_timer_16>
    1862:	80 91 27 01 	lds	r24, 0x0127	; 0x800127 <mode_flags>
    1866:	8e 7f       	andi	r24, 0xFE	; 254
    1868:	80 93 27 01 	sts	0x0127, r24	; 0x800127 <mode_flags>
    186c:	c7 cd       	rjmp	.-1138   	; 0x13fc <main+0xcce>
    186e:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1872:	e3 70       	andi	r30, 0x03	; 3
    1874:	f0 e0       	ldi	r31, 0x00	; 0
    1876:	e4 59       	subi	r30, 0x94	; 148
    1878:	ff 4f       	sbci	r31, 0xFF	; 255
    187a:	80 81       	ld	r24, Z
    187c:	80 93 03 01 	sts	0x0103, r24	; 0x800103 <ff_thr_lo>
    1880:	e0 91 20 01 	lds	r30, 0x0120	; 0x800120 <ff_temp_val>
    1884:	e3 70       	andi	r30, 0x03	; 3
    1886:	f0 e0       	ldi	r31, 0x00	; 0
    1888:	e4 59       	subi	r30, 0x94	; 148
    188a:	ff 4f       	sbci	r31, 0xFF	; 255
    188c:	80 81       	ld	r24, Z
    188e:	80 93 02 01 	sts	0x0102, r24	; 0x800102 <ff_thr_hi>
    1892:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    1896:	8c 50       	subi	r24, 0x0C	; 12
    1898:	80 93 ff 00 	sts	0x00FF, r24	; 0x8000ff <frz_fan_lo>
    189c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    18a0:	87 50       	subi	r24, 0x07	; 7
    18a2:	80 93 fe 00 	sts	0x00FE, r24	; 0x8000fe <frz_fan_hi>
    18a6:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    18aa:	86 51       	subi	r24, 0x16	; 22
    18ac:	80 93 01 01 	sts	0x0101, r24	; 0x800101 <frz_damper_lo>
    18b0:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    18b4:	81 51       	subi	r24, 0x11	; 17
    18b6:	80 93 00 01 	sts	0x0100, r24	; 0x800100 <frz_damper_hi>
    18ba:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    18be:	88 23       	and	r24, r24
    18c0:	51 f0       	breq	.+20     	; 0x18d6 <main+0x11a8>
    18c2:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    18c6:	81 11       	cpse	r24, r1
    18c8:	06 c0       	rjmp	.+12     	; 0x18d6 <main+0x11a8>
    18ca:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18ce:	86 7d       	andi	r24, 0xD6	; 214
    18d0:	81 60       	ori	r24, 0x01	; 1
    18d2:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    18d6:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    18da:	88 23       	and	r24, r24
    18dc:	69 f0       	breq	.+26     	; 0x18f8 <main+0x11ca>
    18de:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    18e2:	81 11       	cpse	r24, r1
    18e4:	09 c0       	rjmp	.+18     	; 0x18f8 <main+0x11ca>
    18e6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18ea:	8a 7e       	andi	r24, 0xEA	; 234
    18ec:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    18f0:	90 92 d4 00 	sts	0x00D4, r9	; 0x8000d4 <door_close_cnt3>
    18f4:	e0 92 d6 00 	sts	0x00D6, r14	; 0x8000d6 <door_close_cnt1>
    18f8:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    18fc:	80 ff       	sbrs	r24, 0
    18fe:	19 c0       	rjmp	.+50     	; 0x1932 <main+0x1204>
    1900:	80 91 fa 00 	lds	r24, 0x00FA	; 0x8000fa <alarm_blink_toggle>
    1904:	88 23       	and	r24, r24
    1906:	21 f0       	breq	.+8      	; 0x1910 <main+0x11e2>
    1908:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    190c:	8b 34       	cpi	r24, 0x4B	; 75
    190e:	88 f4       	brcc	.+34     	; 0x1932 <main+0x1204>
    1910:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1914:	84 60       	ori	r24, 0x04	; 4
    1916:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    191a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    191e:	80 ff       	sbrs	r24, 0
    1920:	0c c0       	rjmp	.+24     	; 0x193a <main+0x120c>
    1922:	80 91 d6 00 	lds	r24, 0x00D6	; 0x8000d6 <door_close_cnt1>
    1926:	81 11       	cpse	r24, r1
    1928:	08 c0       	rjmp	.+16     	; 0x193a <main+0x120c>
    192a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    192e:	80 61       	ori	r24, 0x10	; 16
    1930:	82 cd       	rjmp	.-1276   	; 0x1436 <main+0xd08>
    1932:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1936:	8b 7f       	andi	r24, 0xFB	; 251
    1938:	ee cf       	rjmp	.-36     	; 0x1916 <main+0x11e8>
    193a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    193e:	8f 7e       	andi	r24, 0xEF	; 239
    1940:	7a cd       	rjmp	.-1292   	; 0x1436 <main+0xd08>
    1942:	10 92 fc 00 	sts	0x00FC, r1	; 0x8000fc <defrost_work_state>
    1946:	21 ce       	rjmp	.-958    	; 0x158a <main+0xe5c>
    1948:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    194c:	81 7f       	andi	r24, 0xF1	; 241
    194e:	84 60       	ori	r24, 0x04	; 4
    1950:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1954:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1958:	8a 7c       	andi	r24, 0xCA	; 202
    195a:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    195e:	10 93 cc 00 	sts	0x00CC, r17	; 0x8000cc <timer_16_c+0x1>
    1962:	00 93 cb 00 	sts	0x00CB, r16	; 0x8000cb <timer_16_c>
    1966:	b0 92 fc 00 	sts	0x00FC, r11	; 0x8000fc <defrost_work_state>
    196a:	51 ce       	rjmp	.-862    	; 0x160e <main+0xee0>
    196c:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1970:	81 60       	ori	r24, 0x01	; 1
    1972:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1976:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    197a:	8b 7e       	andi	r24, 0xEB	; 235
    197c:	59 ce       	rjmp	.-846    	; 0x1630 <main+0xf02>
    197e:	80 91 1a 01 	lds	r24, 0x011A	; 0x80011a <sensor4_raw>
    1982:	8f 39       	cpi	r24, 0x9F	; 159
    1984:	08 f4       	brcc	.+2      	; 0x1988 <main+0x125a>
    1986:	b3 ce       	rjmp	.-666    	; 0x16ee <main+0xfc0>
    1988:	80 91 fc 00 	lds	r24, 0x00FC	; 0x8000fc <defrost_work_state>
    198c:	88 23       	and	r24, r24
    198e:	09 f4       	brne	.+2      	; 0x1992 <main+0x1264>
    1990:	ae ce       	rjmp	.-676    	; 0x16ee <main+0xfc0>
    1992:	10 92 17 01 	sts	0x0117, r1	; 0x800117 <defrost_retry_cnt>
    1996:	ab ce       	rjmp	.-682    	; 0x16ee <main+0xfc0>
    1998:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    199c:	8e 7f       	andi	r24, 0xFE	; 254
    199e:	bb ce       	rjmp	.-650    	; 0x1716 <main+0xfe8>
    19a0:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19a4:	8f 7e       	andi	r24, 0xEF	; 239
    19a6:	d0 ce       	rjmp	.-608    	; 0x1748 <main+0x101a>
    19a8:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    19ac:	83 ff       	sbrs	r24, 3
    19ae:	ff ce       	rjmp	.-514    	; 0x17ae <main+0x1080>
    19b0:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    19b4:	87 7f       	andi	r24, 0xF7	; 247
    19b6:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    19ba:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    19be:	83 7f       	andi	r24, 0xF3	; 243
    19c0:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    19c4:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19c8:	8f 7d       	andi	r24, 0xDF	; 223
    19ca:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    19ce:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
    19d2:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    19d6:	10 92 b6 00 	sts	0x00B6, r1	; 0x8000b6 <heating_time_cnt>
    19da:	90 91 1b 01 	lds	r25, 0x011B	; 0x80011b <sensor3_raw>
    19de:	80 91 fd 00 	lds	r24, 0x00FD	; 0x8000fd <frz_exit_thr>
    19e2:	98 17       	cp	r25, r24
    19e4:	e0 f0       	brcs	.+56     	; 0x1a1e <main+0x12f0>
    19e6:	80 91 1c 01 	lds	r24, 0x011C	; 0x80011c <sensor2_raw>
    19ea:	8a 38       	cpi	r24, 0x8A	; 138
    19ec:	c0 f0       	brcs	.+48     	; 0x1a1e <main+0x12f0>
    19ee:	10 92 b9 00 	sts	0x00B9, r1	; 0x8000b9 <precool_time_val>
    19f2:	10 92 b5 00 	sts	0x00B5, r1	; 0x8000b5 <comp_run_min>
    19f6:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    19fa:	8f 7c       	andi	r24, 0xCF	; 207
    19fc:	80 93 11 01 	sts	0x0111, r24	; 0x800111 <output_state>
    1a00:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1a04:	82 fd       	sbrc	r24, 2
    1a06:	15 c0       	rjmp	.+42     	; 0x1a32 <main+0x1304>
    1a08:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1a0c:	81 60       	ori	r24, 0x01	; 1
    1a0e:	80 93 9c 00 	sts	0x009C, r24	; 0x80009c <sensor_valid_flags>
    1a12:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1a16:	8b 7f       	andi	r24, 0xFB	; 251
    1a18:	80 93 da 00 	sts	0x00DA, r24	; 0x8000da <door_flags>
    1a1c:	c8 ce       	rjmp	.-624    	; 0x17ae <main+0x1080>
    1a1e:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1a22:	82 50       	subi	r24, 0x02	; 2
    1a24:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1a28:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1a2c:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1a30:	e2 cf       	rjmp	.-60     	; 0x19f6 <main+0x12c8>
    1a32:	80 91 9c 00 	lds	r24, 0x009C	; 0x80009c <sensor_valid_flags>
    1a36:	8e 7f       	andi	r24, 0xFE	; 254
    1a38:	ea cf       	rjmp	.-44     	; 0x1a0e <main+0x12e0>
    1a3a:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1a3e:	8f 7d       	andi	r24, 0xDF	; 223
    1a40:	c8 ce       	rjmp	.-624    	; 0x17d2 <main+0x10a4>
    1a42:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1a46:	8f 7b       	andi	r24, 0xBF	; 191
    1a48:	cd ce       	rjmp	.-614    	; 0x17e4 <main+0x10b6>
    1a4a:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1a4e:	8b 7f       	andi	r24, 0xFB	; 251
    1a50:	e4 ce       	rjmp	.-568    	; 0x181a <main+0x10ec>
    1a52:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a56:	81 60       	ori	r24, 0x01	; 1
    1a58:	0c 94 03 05 	jmp	0xa06	; 0xa06 <main+0x2d8>
    1a5c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a60:	84 60       	ori	r24, 0x04	; 4
    1a62:	0c 94 14 05 	jmp	0xa28	; 0xa28 <main+0x2fa>
    1a66:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a6a:	88 60       	ori	r24, 0x08	; 8
    1a6c:	0c 94 25 05 	jmp	0xa4a	; 0xa4a <main+0x31c>
    1a70:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a74:	80 61       	ori	r24, 0x10	; 16
    1a76:	0c 94 36 05 	jmp	0xa6c	; 0xa6c <main+0x33e>
    1a7a:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1a7e:	83 36       	cpi	r24, 0x63	; 99
    1a80:	10 f0       	brcs	.+4      	; 0x1a86 <main+0x1358>
    1a82:	0c 94 4f 05 	jmp	0xa9e	; 0xa9e <main+0x370>
    1a86:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1a8a:	8f 7b       	andi	r24, 0xBF	; 191
    1a8c:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1a90:	e0 92 df 00 	sts	0x00DF, r14	; 0x8000df <high_temp_mute>
    1a94:	0c 94 4f 05 	jmp	0xa9e	; 0xa9e <main+0x370>
    1a98:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1a9c:	8b 7f       	andi	r24, 0xFB	; 251
    1a9e:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1aa2:	2c c8       	rjmp	.-4008   	; 0xafc <main+0x3ce>
    1aa4:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1aa8:	80 68       	ori	r24, 0x80	; 128
    1aaa:	80 93 26 01 	sts	0x0126, r24	; 0x800126 <alarm_flags>
    1aae:	84 e0       	ldi	r24, 0x04	; 4
    1ab0:	80 93 17 01 	sts	0x0117, r24	; 0x800117 <defrost_retry_cnt>
    1ab4:	2d c8       	rjmp	.-4006   	; 0xb10 <main+0x3e2>
    1ab6:	a0 92 09 01 	sts	0x0109, r10	; 0x800109 <disp_seg+0x5>
    1aba:	93 c8       	rjmp	.-3802   	; 0xbe2 <main+0x4b4>
    1abc:	8b ed       	ldi	r24, 0xDB	; 219
    1abe:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1ac2:	8f c8       	rjmp	.-3810   	; 0xbe2 <main+0x4b4>
    1ac4:	8e ed       	ldi	r24, 0xDE	; 222
    1ac6:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1aca:	8b c8       	rjmp	.-3818   	; 0xbe2 <main+0x4b4>
    1acc:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1ad0:	80 61       	ori	r24, 0x10	; 16
    1ad2:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ad6:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1ada:	80 61       	ori	r24, 0x10	; 16
    1adc:	aa c8       	rjmp	.-3756   	; 0xc32 <main+0x504>
    1ade:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1ae2:	80 61       	ori	r24, 0x10	; 16
    1ae4:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1ae8:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1aec:	80 61       	ori	r24, 0x10	; 16
    1aee:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1af2:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1af6:	80 61       	ori	r24, 0x10	; 16
    1af8:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1afc:	8d e1       	ldi	r24, 0x1D	; 29
    1afe:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1b02:	a0 c8       	rjmp	.-3776   	; 0xc44 <main+0x516>
    1b04:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1b08:	80 61       	ori	r24, 0x10	; 16
    1b0a:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1b0e:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1b12:	80 61       	ori	r24, 0x10	; 16
    1b14:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1b18:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1b1c:	8f 7e       	andi	r24, 0xEF	; 239
    1b1e:	ec cf       	rjmp	.-40     	; 0x1af8 <main+0x13ca>
    1b20:	8f e1       	ldi	r24, 0x1F	; 31
    1b22:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1b26:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1b2a:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1b2e:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1b32:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1b36:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1b3a:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1b3e:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    1b42:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b46:	83 ff       	sbrs	r24, 3
    1b48:	03 c0       	rjmp	.+6      	; 0x1b50 <main+0x1422>
    1b4a:	8e e1       	ldi	r24, 0x1E	; 30
    1b4c:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1b50:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b54:	82 ff       	sbrs	r24, 2
    1b56:	03 c0       	rjmp	.+6      	; 0x1b5e <main+0x1430>
    1b58:	8f e1       	ldi	r24, 0x1F	; 31
    1b5a:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1b5e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b62:	80 ff       	sbrs	r24, 0
    1b64:	03 c0       	rjmp	.+6      	; 0x1b6c <main+0x143e>
    1b66:	8f e1       	ldi	r24, 0x1F	; 31
    1b68:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    1b6c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b70:	84 ff       	sbrs	r24, 4
    1b72:	03 c0       	rjmp	.+6      	; 0x1b7a <main+0x144c>
    1b74:	8f e1       	ldi	r24, 0x1F	; 31
    1b76:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    1b7a:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b7e:	87 ff       	sbrs	r24, 7
    1b80:	03 c0       	rjmp	.+6      	; 0x1b88 <main+0x145a>
    1b82:	8f e1       	ldi	r24, 0x1F	; 31
    1b84:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    1b88:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1b8c:	86 ff       	sbrs	r24, 6
    1b8e:	06 c0       	rjmp	.+12     	; 0x1b9c <main+0x146e>
    1b90:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1b94:	8d 7f       	andi	r24, 0xFD	; 253
    1b96:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1b9a:	54 c8       	rjmp	.-3928   	; 0xc44 <main+0x516>
    1b9c:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1ba0:	86 fd       	sbrc	r24, 6
    1ba2:	f6 cf       	rjmp	.-20     	; 0x1b90 <main+0x1462>
    1ba4:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1ba8:	82 60       	ori	r24, 0x02	; 2
    1baa:	f5 cf       	rjmp	.-22     	; 0x1b96 <main+0x1468>
    1bac:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1bb0:	81 11       	cpse	r24, r1
    1bb2:	7a c8       	rjmp	.-3852   	; 0xca8 <main+0x57a>
    1bb4:	90 e0       	ldi	r25, 0x00	; 0
    1bb6:	80 e0       	ldi	r24, 0x00	; 0
    1bb8:	fc 01       	movw	r30, r24
    1bba:	ec 5f       	subi	r30, 0xFC	; 252
    1bbc:	fe 4f       	sbci	r31, 0xFE	; 254
    1bbe:	20 81       	ld	r18, Z
    1bc0:	2f 71       	andi	r18, 0x1F	; 31
    1bc2:	20 83       	st	Z, r18
    1bc4:	01 96       	adiw	r24, 0x01	; 1
    1bc6:	88 30       	cpi	r24, 0x08	; 8
    1bc8:	91 05       	cpc	r25, r1
    1bca:	b1 f7       	brne	.-20     	; 0x1bb8 <main+0x148a>
    1bcc:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1bd0:	88 23       	and	r24, r24
    1bd2:	31 f0       	breq	.+12     	; 0x1be0 <main+0x14b2>
    1bd4:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1bd8:	82 60       	ori	r24, 0x02	; 2
    1bda:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1bde:	64 c8       	rjmp	.-3896   	; 0xca8 <main+0x57a>
    1be0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1be4:	8d 7f       	andi	r24, 0xFD	; 253
    1be6:	f9 cf       	rjmp	.-14     	; 0x1bda <main+0x14ac>
    1be8:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1bec:	8d 7f       	andi	r24, 0xFD	; 253
    1bee:	6c c8       	rjmp	.-3880   	; 0xcc8 <main+0x59a>
    1bf0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1bf4:	8c 60       	ori	r24, 0x0C	; 12
    1bf6:	76 c8       	rjmp	.-3860   	; 0xce4 <main+0x5b6>
    1bf8:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1bfc:	8b 7f       	andi	r24, 0xFB	; 251
    1bfe:	8a c8       	rjmp	.-3820   	; 0xd14 <main+0x5e6>
    1c00:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1c04:	85 ff       	sbrs	r24, 5
    1c06:	cf c8       	rjmp	.-3682   	; 0xda6 <main+0x678>
    1c08:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1c0c:	82 30       	cpi	r24, 0x02	; 2
    1c0e:	09 f0       	breq	.+2      	; 0x1c12 <main+0x14e4>
    1c10:	ca c8       	rjmp	.-3692   	; 0xda6 <main+0x678>
    1c12:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <disp_seg>
    1c16:	83 7f       	andi	r24, 0xF3	; 243
    1c18:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    1c1c:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <disp_seg+0x1>
    1c20:	83 7f       	andi	r24, 0xF3	; 243
    1c22:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    1c26:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    1c2a:	88 60       	ori	r24, 0x08	; 8
    1c2c:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    1c30:	80 91 07 01 	lds	r24, 0x0107	; 0x800107 <disp_seg+0x3>
    1c34:	88 60       	ori	r24, 0x08	; 8
    1c36:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    1c3a:	b5 c8       	rjmp	.-3734   	; 0xda6 <main+0x678>
    1c3c:	80 91 bd 00 	lds	r24, 0x00BD	; 0x8000bd <defrost_tmr4>
    1c40:	81 50       	subi	r24, 0x01	; 1
    1c42:	ee c8       	rjmp	.-3620   	; 0xe20 <main+0x6f2>
    1c44:	80 91 9b 00 	lds	r24, 0x009B	; 0x80009b <buzzer_timer>
    1c48:	81 50       	subi	r24, 0x01	; 1
    1c4a:	f1 c8       	rjmp	.-3614   	; 0xe2e <main+0x700>
    1c4c:	10 92 a6 00 	sts	0x00A6, r1	; 0x8000a6 <btn1_hold_timer>
    1c50:	0d c9       	rjmp	.-3558   	; 0xe6c <main+0x73e>
    1c52:	10 92 a5 00 	sts	0x00A5, r1	; 0x8000a5 <btn2_hold_timer>
    1c56:	18 c9       	rjmp	.-3536   	; 0xe88 <main+0x75a>
    1c58:	89 e1       	ldi	r24, 0x19	; 25
    1c5a:	80 93 b8 00 	sts	0x00B8, r24	; 0x8000b8 <stage_timeout_val>
    1c5e:	83 e0       	ldi	r24, 0x03	; 3
    1c60:	80 93 0e 01 	sts	0x010E, r24	; 0x80010e <timing_param_1>
    1c64:	84 e0       	ldi	r24, 0x04	; 4
    1c66:	6b c9       	rjmp	.-3370   	; 0xf3e <main+0x810>
    1c68:	c0 92 d4 00 	sts	0x00D4, r12	; 0x8000d4 <door_close_cnt3>
    1c6c:	a7 c9       	rjmp	.-3250   	; 0xfbc <main+0x88e>
    1c6e:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1c72:	8f 7b       	andi	r24, 0xBF	; 191
    1c74:	aa c9       	rjmp	.-3244   	; 0xfca <main+0x89c>
    1c76:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1c7a:	8c 33       	cpi	r24, 0x3C	; 60
    1c7c:	28 f4       	brcc	.+10     	; 0x1c88 <main+0x155a>
    1c7e:	80 91 d8 00 	lds	r24, 0x00D8	; 0x8000d8 <door_open_timer>
    1c82:	8f 5f       	subi	r24, 0xFF	; 255
    1c84:	80 93 d8 00 	sts	0x00D8, r24	; 0x8000d8 <door_open_timer>
    1c88:	10 92 c2 00 	sts	0x00C2, r1	; 0x8000c2 <uptime_lo>
    1c8c:	10 92 c1 00 	sts	0x00C1, r1	; 0x8000c1 <uptime_hi>
    1c90:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1c94:	bf c9       	rjmp	.-3202   	; 0x1014 <main+0x8e6>
    1c96:	80 91 a0 00 	lds	r24, 0x00A0	; 0x8000a0 <flags_0202>
    1c9a:	81 50       	subi	r24, 0x01	; 1
    1c9c:	cb c9       	rjmp	.-3178   	; 0x1034 <main+0x906>
    1c9e:	80 91 b6 00 	lds	r24, 0x00B6	; 0x8000b6 <heating_time_cnt>
    1ca2:	8f 5f       	subi	r24, 0xFF	; 255
    1ca4:	80 93 b6 00 	sts	0x00B6, r24	; 0x8000b6 <heating_time_cnt>
    1ca8:	f3 c9       	rjmp	.-3098   	; 0x1090 <main+0x962>
    1caa:	10 92 b7 00 	sts	0x00B7, r1	; 0x8000b7 <defrost_accum_min>
    1cae:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1cb2:	8f 3f       	cpi	r24, 0xFF	; 255
    1cb4:	31 f0       	breq	.+12     	; 0x1cc2 <main+0x1594>
    1cb6:	80 91 15 01 	lds	r24, 0x0115	; 0x800115 <defrost_counter>
    1cba:	8f 5f       	subi	r24, 0xFF	; 255
    1cbc:	80 93 15 01 	sts	0x0115, r24	; 0x800115 <defrost_counter>
    1cc0:	f1 c9       	rjmp	.-3102   	; 0x10a4 <main+0x976>
    1cc2:	10 92 15 01 	sts	0x0115, r1	; 0x800115 <defrost_counter>
    1cc6:	ee c9       	rjmp	.-3108   	; 0x10a4 <main+0x976>
    1cc8:	80 91 d4 00 	lds	r24, 0x00D4	; 0x8000d4 <door_close_cnt3>
    1ccc:	81 11       	cpse	r24, r1
    1cce:	01 ca       	rjmp	.-3070   	; 0x10d2 <main+0x9a4>
    1cd0:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1cd4:	87 ff       	sbrs	r24, 7
    1cd6:	fd c9       	rjmp	.-3078   	; 0x10d2 <main+0x9a4>
    1cd8:	80 91 24 01 	lds	r24, 0x0124	; 0x800124 <defrost_flags>
    1cdc:	8f 77       	andi	r24, 0x7F	; 127
    1cde:	80 93 24 01 	sts	0x0124, r24	; 0x800124 <defrost_flags>
    1ce2:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1ce6:	80 61       	ori	r24, 0x10	; 16
    1ce8:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1cec:	f2 c9       	rjmp	.-3100   	; 0x10d2 <main+0x9a4>
    1cee:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1cf2:	88 23       	and	r24, r24
    1cf4:	09 f4       	brne	.+2      	; 0x1cf8 <main+0x15ca>
    1cf6:	07 ca       	rjmp	.-3058   	; 0x1106 <main+0x9d8>
    1cf8:	80 91 d5 00 	lds	r24, 0x00D5	; 0x8000d5 <door_close_cnt2>
    1cfc:	81 50       	subi	r24, 0x01	; 1
    1cfe:	80 93 d5 00 	sts	0x00D5, r24	; 0x8000d5 <door_close_cnt2>
    1d02:	01 ca       	rjmp	.-3070   	; 0x1106 <main+0x9d8>
    1d04:	e0 92 bf 00 	sts	0x00BF, r14	; 0x8000bf <defrost_tmr2>
    1d08:	2e ca       	rjmp	.-2980   	; 0x1166 <main+0xa38>
    1d0a:	d0 92 bc 00 	sts	0x00BC, r13	; 0x8000bc <defrost_tmr5>
    1d0e:	41 ca       	rjmp	.-2942   	; 0x1192 <main+0xa64>
    1d10:	80 91 fb 00 	lds	r24, 0x00FB	; 0x8000fb <alarm_blink_phase>
    1d14:	81 30       	cpi	r24, 0x01	; 1
    1d16:	09 f4       	brne	.+2      	; 0x1d1a <main+0x15ec>
    1d18:	64 ca       	rjmp	.-2872   	; 0x11e2 <main+0xab4>
    1d1a:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1d1e:	88 30       	cpi	r24, 0x08	; 8
    1d20:	98 f1       	brcs	.+102    	; 0x1d88 <main+0x165a>
    1d22:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1d26:	81 fd       	sbrc	r24, 1
    1d28:	14 c2       	rjmp	.+1064   	; 0x2152 <main+0x1a24>
    1d2a:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1d2e:	80 fd       	sbrc	r24, 0
    1d30:	10 c2       	rjmp	.+1056   	; 0x2152 <main+0x1a24>
    1d32:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1d36:	81 fd       	sbrc	r24, 1
    1d38:	0c c2       	rjmp	.+1048   	; 0x2152 <main+0x1a24>
    1d3a:	80 91 cd 00 	lds	r24, 0x00CD	; 0x8000cd <timer_16_b>
    1d3e:	90 91 ce 00 	lds	r25, 0x00CE	; 0x8000ce <timer_16_b+0x1>
    1d42:	01 96       	adiw	r24, 0x01	; 1
    1d44:	90 93 ce 00 	sts	0x00CE, r25	; 0x8000ce <timer_16_b+0x1>
    1d48:	80 93 cd 00 	sts	0x00CD, r24	; 0x8000cd <timer_16_b>
    1d4c:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1d50:	88 23       	and	r24, r24
    1d52:	49 f0       	breq	.+18     	; 0x1d66 <main+0x1638>
    1d54:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1d58:	81 ff       	sbrs	r24, 1
    1d5a:	05 c0       	rjmp	.+10     	; 0x1d66 <main+0x1638>
    1d5c:	80 91 b3 00 	lds	r24, 0x00B3	; 0x8000b3 <comp_timer_lo>
    1d60:	81 50       	subi	r24, 0x01	; 1
    1d62:	80 93 b3 00 	sts	0x00B3, r24	; 0x8000b3 <comp_timer_lo>
    1d66:	80 91 9f 00 	lds	r24, 0x009F	; 0x80009f <comp_flags>
    1d6a:	87 ff       	sbrs	r24, 7
    1d6c:	0d c0       	rjmp	.+26     	; 0x1d88 <main+0x165a>
    1d6e:	80 91 11 01 	lds	r24, 0x0111	; 0x800111 <output_state>
    1d72:	81 fd       	sbrc	r24, 1
    1d74:	f3 c1       	rjmp	.+998    	; 0x215c <main+0x1a2e>
    1d76:	80 91 c3 00 	lds	r24, 0x00C3	; 0x8000c3 <timer_16_comp>
    1d7a:	90 91 c4 00 	lds	r25, 0x00C4	; 0x8000c4 <timer_16_comp+0x1>
    1d7e:	01 96       	adiw	r24, 0x01	; 1
    1d80:	90 93 c4 00 	sts	0x00C4, r25	; 0x8000c4 <timer_16_comp+0x1>
    1d84:	80 93 c3 00 	sts	0x00C3, r24	; 0x8000c3 <timer_16_comp>
    1d88:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1d8c:	85 ff       	sbrs	r24, 5
    1d8e:	09 c0       	rjmp	.+18     	; 0x1da2 <main+0x1674>
    1d90:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1d94:	8f 3f       	cpi	r24, 0xFF	; 255
    1d96:	29 f0       	breq	.+10     	; 0x1da2 <main+0x1674>
    1d98:	80 91 b4 00 	lds	r24, 0x00B4	; 0x8000b4 <comp_off_timer>
    1d9c:	8f 5f       	subi	r24, 0xFF	; 255
    1d9e:	80 93 b4 00 	sts	0x00B4, r24	; 0x8000b4 <comp_off_timer>
    1da2:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1da6:	88 23       	and	r24, r24
    1da8:	29 f0       	breq	.+10     	; 0x1db4 <main+0x1686>
    1daa:	80 91 ba 00 	lds	r24, 0x00BA	; 0x8000ba <defrost_delay_cnt>
    1dae:	81 50       	subi	r24, 0x01	; 1
    1db0:	80 93 ba 00 	sts	0x00BA, r24	; 0x8000ba <defrost_delay_cnt>
    1db4:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1db8:	88 23       	and	r24, r24
    1dba:	29 f0       	breq	.+10     	; 0x1dc6 <main+0x1698>
    1dbc:	80 91 df 00 	lds	r24, 0x00DF	; 0x8000df <high_temp_mute>
    1dc0:	81 50       	subi	r24, 0x01	; 1
    1dc2:	80 93 df 00 	sts	0x00DF, r24	; 0x8000df <high_temp_mute>
    1dc6:	80 91 1d 01 	lds	r24, 0x011D	; 0x80011d <sensor1_raw>
    1dca:	8f 36       	cpi	r24, 0x6F	; 111
    1dcc:	08 f0       	brcs	.+2      	; 0x1dd0 <main+0x16a2>
    1dce:	cb c1       	rjmp	.+918    	; 0x2166 <main+0x1a38>
    1dd0:	10 92 de 00 	sts	0x00DE, r1	; 0x8000de <temp_alarm_delay>
    1dd4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1dd8:	80 ff       	sbrs	r24, 0
    1dda:	09 c0       	rjmp	.+18     	; 0x1dee <main+0x16c0>
    1ddc:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1de0:	81 11       	cpse	r24, r1
    1de2:	cc c1       	rjmp	.+920    	; 0x217c <main+0x1a4e>
    1de4:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1de8:	88 60       	ori	r24, 0x08	; 8
    1dea:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    1dee:	80 91 e1 00 	lds	r24, 0x00E1	; 0x8000e1 <min_cnt>
    1df2:	8c 33       	cpi	r24, 0x3C	; 60
    1df4:	90 f1       	brcs	.+100    	; 0x1e5a <main+0x172c>
    1df6:	10 92 e1 00 	sts	0x00E1, r1	; 0x8000e1 <min_cnt>
    1dfa:	80 91 28 01 	lds	r24, 0x0128	; 0x800128 <cmd_flags>
    1dfe:	80 68       	ori	r24, 0x80	; 128
    1e00:	80 93 28 01 	sts	0x0128, r24	; 0x800128 <cmd_flags>
    1e04:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    1e08:	8f 3f       	cpi	r24, 0xFF	; 255
    1e0a:	49 f0       	breq	.+18     	; 0x1e1e <main+0x16f0>
    1e0c:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1e10:	82 fd       	sbrc	r24, 2
    1e12:	05 c0       	rjmp	.+10     	; 0x1e1e <main+0x16f0>
    1e14:	80 91 da 00 	lds	r24, 0x00DA	; 0x8000da <door_flags>
    1e18:	81 72       	andi	r24, 0x21	; 33
    1e1a:	09 f4       	brne	.+2      	; 0x1e1e <main+0x16f0>
    1e1c:	b5 c1       	rjmp	.+874    	; 0x2188 <main+0x1a5a>
    1e1e:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1e22:	82 ff       	sbrs	r24, 2
    1e24:	08 c0       	rjmp	.+16     	; 0x1e36 <main+0x1708>
    1e26:	80 91 0e 01 	lds	r24, 0x010E	; 0x80010e <timing_param_1>
    1e2a:	80 93 b9 00 	sts	0x00B9, r24	; 0x8000b9 <precool_time_val>
    1e2e:	80 91 0d 01 	lds	r24, 0x010D	; 0x80010d <timing_param_2>
    1e32:	80 93 b5 00 	sts	0x00B5, r24	; 0x8000b5 <comp_run_min>
    1e36:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1e3a:	8f 3f       	cpi	r24, 0xFF	; 255
    1e3c:	29 f0       	breq	.+10     	; 0x1e48 <main+0x171a>
    1e3e:	80 91 19 01 	lds	r24, 0x0119	; 0x800119 <work_minutes>
    1e42:	8f 5f       	subi	r24, 0xFF	; 255
    1e44:	80 93 19 01 	sts	0x0119, r24	; 0x800119 <work_minutes>
    1e48:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    1e4c:	8f 3f       	cpi	r24, 0xFF	; 255
    1e4e:	29 f0       	breq	.+10     	; 0x1e5a <main+0x172c>
    1e50:	80 91 e0 00 	lds	r24, 0x00E0	; 0x8000e0 <high_temp_cnt>
    1e54:	8f 5f       	subi	r24, 0xFF	; 255
    1e56:	80 93 e0 00 	sts	0x00E0, r24	; 0x8000e0 <high_temp_cnt>
    1e5a:	80 91 2a 01 	lds	r24, 0x012A	; 0x80012a <event_flags>
    1e5e:	8e 7f       	andi	r24, 0xFE	; 254
    1e60:	80 93 2a 01 	sts	0x012A, r24	; 0x80012a <event_flags>
    1e64:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1e68:	86 ff       	sbrs	r24, 6
    1e6a:	44 c0       	rjmp	.+136    	; 0x1ef4 <main+0x17c6>
    1e6c:	80 91 f7 00 	lds	r24, 0x00F7	; 0x8000f7 <adc_scan_state>
    1e70:	8f 3f       	cpi	r24, 0xFF	; 255
    1e72:	b1 f5       	brne	.+108    	; 0x1ee0 <main+0x17b2>
    1e74:	10 92 f7 00 	sts	0x00F7, r1	; 0x8000f7 <adc_scan_state>
    1e78:	10 92 f5 00 	sts	0x00F5, r1	; 0x8000f5 <alarm_mask_copy>
    1e7c:	90 e0       	ldi	r25, 0x00	; 0
    1e7e:	80 e0       	ldi	r24, 0x00	; 0
    1e80:	fc 01       	movw	r30, r24
    1e82:	ee 0f       	add	r30, r30
    1e84:	ff 1f       	adc	r31, r31
    1e86:	e3 51       	subi	r30, 0x13	; 19
    1e88:	ff 4f       	sbci	r31, 0xFF	; 255
    1e8a:	20 81       	ld	r18, Z
    1e8c:	31 81       	ldd	r19, Z+1	; 0x01
    1e8e:	36 95       	lsr	r19
    1e90:	27 95       	ror	r18
    1e92:	20 93 f6 00 	sts	0x00F6, r18	; 0x8000f6 <adc_temp_val>
    1e96:	11 82       	std	Z+1, r1	; 0x01
    1e98:	10 82       	st	Z, r1
    1e9a:	20 91 29 01 	lds	r18, 0x0129	; 0x800129 <task_flags>
    1e9e:	23 fd       	sbrc	r18, 3
    1ea0:	77 c1       	rjmp	.+750    	; 0x2190 <main+0x1a62>
    1ea2:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    1ea6:	fc 01       	movw	r30, r24
    1ea8:	e7 51       	subi	r30, 0x17	; 23
    1eaa:	ff 4f       	sbci	r31, 0xFF	; 255
    1eac:	20 83       	st	Z, r18
    1eae:	01 96       	adiw	r24, 0x01	; 1
    1eb0:	84 30       	cpi	r24, 0x04	; 4
    1eb2:	91 05       	cpc	r25, r1
    1eb4:	29 f7       	brne	.-54     	; 0x1e80 <main+0x1752>
    1eb6:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1eba:	88 60       	ori	r24, 0x08	; 8
    1ebc:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1ec0:	80 91 e9 00 	lds	r24, 0x00E9	; 0x8000e9 <sensor_filtered>
    1ec4:	80 93 1d 01 	sts	0x011D, r24	; 0x80011d <sensor1_raw>
    1ec8:	80 91 ea 00 	lds	r24, 0x00EA	; 0x8000ea <sensor_filtered+0x1>
    1ecc:	80 93 1c 01 	sts	0x011C, r24	; 0x80011c <sensor2_raw>
    1ed0:	80 91 eb 00 	lds	r24, 0x00EB	; 0x8000eb <sensor_filtered+0x2>
    1ed4:	80 93 1b 01 	sts	0x011B, r24	; 0x80011b <sensor3_raw>
    1ed8:	80 91 ec 00 	lds	r24, 0x00EC	; 0x8000ec <sensor_filtered+0x3>
    1edc:	80 93 1a 01 	sts	0x011A, r24	; 0x80011a <sensor4_raw>
    1ee0:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1ee4:	80 62       	ori	r24, 0x20	; 32
    1ee6:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1eea:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1eee:	8f 7b       	andi	r24, 0xBF	; 191
    1ef0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    1ef4:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    1ef8:	85 ff       	sbrs	r24, 5
    1efa:	dc c0       	rjmp	.+440    	; 0x20b4 <main+0x1986>
    1efc:	90 91 a8 00 	lds	r25, 0x00A8	; 0x8000a8 <btn_state+0x1>
    1f00:	80 91 a9 00 	lds	r24, 0x00A9	; 0x8000a9 <btn_state+0x2>
    1f04:	98 13       	cpse	r25, r24
    1f06:	6c c1       	rjmp	.+728    	; 0x21e0 <main+0x1ab2>
    1f08:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1f0c:	8f 3f       	cpi	r24, 0xFF	; 255
    1f0e:	29 f0       	breq	.+10     	; 0x1f1a <main+0x17ec>
    1f10:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    1f14:	8f 5f       	subi	r24, 0xFF	; 255
    1f16:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    1f1a:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1f1e:	80 ff       	sbrs	r24, 0
    1f20:	2b c0       	rjmp	.+86     	; 0x1f78 <main+0x184a>
    1f22:	82 e0       	ldi	r24, 0x02	; 2
    1f24:	80 93 14 01 	sts	0x0114, r24	; 0x800114 <reset_state_flag>
    1f28:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1f2c:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1f30:	8e 7f       	andi	r24, 0xFE	; 254
    1f32:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    1f36:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1f3a:	84 60       	ori	r24, 0x04	; 4
    1f3c:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1f40:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1f44:	80 fd       	sbrc	r24, 0
    1f46:	11 c0       	rjmp	.+34     	; 0x1f6a <main+0x183c>
    1f48:	80 91 26 01 	lds	r24, 0x0126	; 0x800126 <alarm_flags>
    1f4c:	80 fd       	sbrc	r24, 0
    1f4e:	5f c1       	rjmp	.+702    	; 0x220e <main+0x1ae0>
    1f50:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    1f54:	82 60       	ori	r24, 0x02	; 2
    1f56:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    1f5a:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <btn_hold_cnt+0x4>
    1f5e:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <btn_hold_cnt+0x5>
    1f62:	10 92 39 01 	sts	0x0139, r1	; 0x800139 <btn_hold_cnt+0x6>
    1f66:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <btn_hold_cnt+0x7>
    1f6a:	60 91 25 01 	lds	r22, 0x0125	; 0x800125 <state_flags>
    1f6e:	66 95       	lsr	r22
    1f70:	61 70       	andi	r22, 0x01	; 1
    1f72:	87 e3       	ldi	r24, 0x37	; 55
    1f74:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    1f78:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1f7c:	81 ff       	sbrs	r24, 1
    1f7e:	28 c0       	rjmp	.+80     	; 0x1fd0 <main+0x18a2>
    1f80:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1f84:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1f88:	8d 7f       	andi	r24, 0xFD	; 253
    1f8a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    1f8e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1f92:	84 60       	ori	r24, 0x04	; 4
    1f94:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1f98:	40 e0       	ldi	r20, 0x00	; 0
    1f9a:	60 e0       	ldi	r22, 0x00	; 0
    1f9c:	8f e0       	ldi	r24, 0x0F	; 15
    1f9e:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
    1fa2:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1fa6:	80 fd       	sbrc	r24, 0
    1fa8:	3b c1       	rjmp	.+630    	; 0x2220 <main+0x1af2>
    1faa:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    1fae:	83 30       	cpi	r24, 0x03	; 3
    1fb0:	08 f0       	brcs	.+2      	; 0x1fb4 <main+0x1886>
    1fb2:	33 c1       	rjmp	.+614    	; 0x221a <main+0x1aec>
    1fb4:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    1fb8:	8f 5f       	subi	r24, 0xFF	; 255
    1fba:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    1fbe:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    1fc2:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    1fc6:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    1fca:	80 e0       	ldi	r24, 0x00	; 0
    1fcc:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    1fd0:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1fd4:	82 ff       	sbrs	r24, 2
    1fd6:	28 c0       	rjmp	.+80     	; 0x2028 <main+0x18fa>
    1fd8:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    1fdc:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    1fe0:	8b 7f       	andi	r24, 0xFB	; 251
    1fe2:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    1fe6:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    1fea:	84 60       	ori	r24, 0x04	; 4
    1fec:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    1ff0:	40 e0       	ldi	r20, 0x00	; 0
    1ff2:	60 e0       	ldi	r22, 0x00	; 0
    1ff4:	8f e0       	ldi	r24, 0x0F	; 15
    1ff6:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
    1ffa:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    1ffe:	80 fd       	sbrc	r24, 0
    2000:	21 c1       	rjmp	.+578    	; 0x2244 <main+0x1b16>
    2002:	80 91 1e 01 	lds	r24, 0x011E	; 0x80011e <frz_temp_val>
    2006:	83 30       	cpi	r24, 0x03	; 3
    2008:	08 f0       	brcs	.+2      	; 0x200c <main+0x18de>
    200a:	19 c1       	rjmp	.+562    	; 0x223e <main+0x1b10>
    200c:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    2010:	8f 5f       	subi	r24, 0xFF	; 255
    2012:	80 93 1f 01 	sts	0x011F, r24	; 0x80011f <frz_temp_set>
    2016:	80 91 1f 01 	lds	r24, 0x011F	; 0x80011f <frz_temp_set>
    201a:	80 93 1e 01 	sts	0x011E, r24	; 0x80011e <frz_temp_val>
    201e:	60 91 1e 01 	lds	r22, 0x011E	; 0x80011e <frz_temp_val>
    2022:	81 e0       	ldi	r24, 0x01	; 1
    2024:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    2028:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    202c:	83 ff       	sbrs	r24, 3
    202e:	20 c0       	rjmp	.+64     	; 0x2070 <main+0x1942>
    2030:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    2034:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2038:	80 fd       	sbrc	r24, 0
    203a:	1a c0       	rjmp	.+52     	; 0x2070 <main+0x1942>
    203c:	60 e0       	ldi	r22, 0x00	; 0
    203e:	87 e3       	ldi	r24, 0x37	; 55
    2040:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    2044:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2048:	87 7f       	andi	r24, 0xF7	; 247
    204a:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    204e:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    2052:	80 61       	ori	r24, 0x10	; 16
    2054:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    2058:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    205c:	82 60       	ori	r24, 0x02	; 2
    205e:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2062:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    2066:	8e 31       	cpi	r24, 0x1E	; 30
    2068:	19 f4       	brne	.+6      	; 0x2070 <main+0x1942>
    206a:	81 e0       	ldi	r24, 0x01	; 1
    206c:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    2070:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    2074:	87 ff       	sbrs	r24, 7
    2076:	19 c0       	rjmp	.+50     	; 0x20aa <main+0x197c>
    2078:	10 92 9d 00 	sts	0x009D, r1	; 0x80009d <start_delay_15>
    207c:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2080:	80 fd       	sbrc	r24, 0
    2082:	13 c0       	rjmp	.+38     	; 0x20aa <main+0x197c>
    2084:	80 91 20 01 	lds	r24, 0x0120	; 0x800120 <ff_temp_val>
    2088:	83 30       	cpi	r24, 0x03	; 3
    208a:	08 f0       	brcs	.+2      	; 0x208e <main+0x1960>
    208c:	ea c0       	rjmp	.+468    	; 0x2262 <main+0x1b34>
    208e:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    2092:	8f 5f       	subi	r24, 0xFF	; 255
    2094:	80 93 21 01 	sts	0x0121, r24	; 0x800121 <ff_temp_set>
    2098:	80 91 21 01 	lds	r24, 0x0121	; 0x800121 <ff_temp_set>
    209c:	80 93 20 01 	sts	0x0120, r24	; 0x800120 <ff_temp_val>
    20a0:	60 91 20 01 	lds	r22, 0x0120	; 0x800120 <ff_temp_val>
    20a4:	80 e0       	ldi	r24, 0x00	; 0
    20a6:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    20aa:	80 91 29 01 	lds	r24, 0x0129	; 0x800129 <task_flags>
    20ae:	8f 7d       	andi	r24, 0xDF	; 223
    20b0:	80 93 29 01 	sts	0x0129, r24	; 0x800129 <task_flags>
    20b4:	83 b7       	in	r24, 0x33	; 51
    20b6:	8a 36       	cpi	r24, 0x6A	; 106
    20b8:	79 f4       	brne	.+30     	; 0x20d8 <main+0x19aa>
    20ba:	80 91 96 00 	lds	r24, 0x0096	; 0x800096 <beep_on_cnt>
    20be:	81 11       	cpse	r24, r1
    20c0:	0b c0       	rjmp	.+22     	; 0x20d8 <main+0x19aa>
    20c2:	88 e6       	ldi	r24, 0x68	; 104
    20c4:	83 bf       	out	0x33, r24	; 51
    20c6:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    20ca:	88 23       	and	r24, r24
    20cc:	29 f0       	breq	.+10     	; 0x20d8 <main+0x19aa>
    20ce:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    20d2:	81 50       	subi	r24, 0x01	; 1
    20d4:	80 93 92 00 	sts	0x0092, r24	; 0x800092 <beep_repeats>
    20d8:	83 b7       	in	r24, 0x33	; 51
    20da:	88 36       	cpi	r24, 0x68	; 104
    20dc:	81 f4       	brne	.+32     	; 0x20fe <main+0x19d0>
    20de:	80 91 95 00 	lds	r24, 0x0095	; 0x800095 <beep_off_cnt>
    20e2:	81 11       	cpse	r24, r1
    20e4:	0c c0       	rjmp	.+24     	; 0x20fe <main+0x19d0>
    20e6:	80 91 92 00 	lds	r24, 0x0092	; 0x800092 <beep_repeats>
    20ea:	88 23       	and	r24, r24
    20ec:	41 f0       	breq	.+16     	; 0x20fe <main+0x19d0>
    20ee:	40 91 92 00 	lds	r20, 0x0092	; 0x800092 <beep_repeats>
    20f2:	60 91 93 00 	lds	r22, 0x0093	; 0x800093 <beep_off_saved>
    20f6:	80 91 94 00 	lds	r24, 0x0094	; 0x800094 <beep_on_saved>
    20fa:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
    20fe:	80 91 10 01 	lds	r24, 0x0110	; 0x800110 <wdt_timeout_cnt>
    2102:	8f 5f       	subi	r24, 0xFF	; 255
    2104:	80 93 10 01 	sts	0x0110, r24	; 0x800110 <wdt_timeout_cnt>
    2108:	80 91 0f 01 	lds	r24, 0x010F	; 0x80010f <wdt_clear_flag>
    210c:	88 23       	and	r24, r24
    210e:	19 f0       	breq	.+6      	; 0x2116 <main+0x19e8>
    2110:	a8 95       	wdr
    2112:	10 92 0f 01 	sts	0x010F, r1	; 0x80010f <wdt_clear_flag>
    2116:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    211a:	80 fd       	sbrc	r24, 0
    211c:	a5 c0       	rjmp	.+330    	; 0x2268 <main+0x1b3a>
    211e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2122:	8e 7f       	andi	r24, 0xFE	; 254
    2124:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2128:	8f e3       	ldi	r24, 0x3F	; 63
    212a:	87 bb       	out	0x17, r24	; 23
    212c:	82 e6       	ldi	r24, 0x62	; 98
    212e:	81 bb       	out	0x11, r24	; 17
    2130:	f1 bc       	out	0x21, r15	; 33
    2132:	84 e0       	ldi	r24, 0x04	; 4
    2134:	85 bd       	out	0x25, r24	; 37
    2136:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    213a:	83 ff       	sbrs	r24, 3
    213c:	1b c1       	rjmp	.+566    	; 0x2374 <main+0x1c46>
    213e:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2142:	87 7f       	andi	r24, 0xF7	; 247
    2144:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    2148:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    214c:	80 ff       	sbrs	r24, 0
    214e:	01 c1       	rjmp	.+514    	; 0x2352 <main+0x1c24>
    2150:	ff cf       	rjmp	.-2      	; 0x2150 <main+0x1a22>
    2152:	10 92 ce 00 	sts	0x00CE, r1	; 0x8000ce <timer_16_b+0x1>
    2156:	10 92 cd 00 	sts	0x00CD, r1	; 0x8000cd <timer_16_b>
    215a:	f8 cd       	rjmp	.-1040   	; 0x1d4c <main+0x161e>
    215c:	10 92 c4 00 	sts	0x00C4, r1	; 0x8000c4 <timer_16_comp+0x1>
    2160:	10 92 c3 00 	sts	0x00C3, r1	; 0x8000c3 <timer_16_comp>
    2164:	11 ce       	rjmp	.-990    	; 0x1d88 <main+0x165a>
    2166:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    216a:	8f 3f       	cpi	r24, 0xFF	; 255
    216c:	09 f4       	brne	.+2      	; 0x2170 <main+0x1a42>
    216e:	32 ce       	rjmp	.-924    	; 0x1dd4 <main+0x16a6>
    2170:	80 91 de 00 	lds	r24, 0x00DE	; 0x8000de <temp_alarm_delay>
    2174:	8f 5f       	subi	r24, 0xFF	; 255
    2176:	80 93 de 00 	sts	0x00DE, r24	; 0x8000de <temp_alarm_delay>
    217a:	2c ce       	rjmp	.-936    	; 0x1dd4 <main+0x16a6>
    217c:	80 91 13 01 	lds	r24, 0x0113	; 0x800113 <test_timer>
    2180:	81 50       	subi	r24, 0x01	; 1
    2182:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    2186:	33 ce       	rjmp	.-922    	; 0x1dee <main+0x16c0>
    2188:	80 91 b5 00 	lds	r24, 0x00B5	; 0x8000b5 <comp_run_min>
    218c:	8f 5f       	subi	r24, 0xFF	; 255
    218e:	51 ce       	rjmp	.-862    	; 0x1e32 <main+0x1704>
    2190:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    2194:	2f 3f       	cpi	r18, 0xFF	; 255
    2196:	81 f0       	breq	.+32     	; 0x21b8 <main+0x1a8a>
    2198:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    219c:	fc 01       	movw	r30, r24
    219e:	e7 51       	subi	r30, 0x17	; 23
    21a0:	ff 4f       	sbci	r31, 0xFF	; 255
    21a2:	40 81       	ld	r20, Z
    21a4:	30 e0       	ldi	r19, 0x00	; 0
    21a6:	2f 5f       	subi	r18, 0xFF	; 255
    21a8:	3f 4f       	sbci	r19, 0xFF	; 255
    21aa:	42 17       	cp	r20, r18
    21ac:	13 06       	cpc	r1, r19
    21ae:	21 f0       	breq	.+8      	; 0x21b8 <main+0x1a8a>
    21b0:	18 f0       	brcs	.+6      	; 0x21b8 <main+0x1a8a>
    21b2:	20 81       	ld	r18, Z
    21b4:	21 50       	subi	r18, 0x01	; 1
    21b6:	20 83       	st	Z, r18
    21b8:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    21bc:	22 23       	and	r18, r18
    21be:	09 f4       	brne	.+2      	; 0x21c2 <main+0x1a94>
    21c0:	76 ce       	rjmp	.-788    	; 0x1eae <main+0x1780>
    21c2:	fc 01       	movw	r30, r24
    21c4:	e7 51       	subi	r30, 0x17	; 23
    21c6:	ff 4f       	sbci	r31, 0xFF	; 255
    21c8:	40 81       	ld	r20, Z
    21ca:	20 91 f6 00 	lds	r18, 0x00F6	; 0x8000f6 <adc_temp_val>
    21ce:	21 50       	subi	r18, 0x01	; 1
    21d0:	33 0b       	sbc	r19, r19
    21d2:	42 17       	cp	r20, r18
    21d4:	13 06       	cpc	r1, r19
    21d6:	08 f0       	brcs	.+2      	; 0x21da <main+0x1aac>
    21d8:	6a ce       	rjmp	.-812    	; 0x1eae <main+0x1780>
    21da:	20 81       	ld	r18, Z
    21dc:	2f 5f       	subi	r18, 0xFF	; 255
    21de:	66 ce       	rjmp	.-820    	; 0x1eac <main+0x177e>
    21e0:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    21e4:	8f 7d       	andi	r24, 0xDF	; 223
    21e6:	80 93 d9 00 	sts	0x00D9, r24	; 0x8000d9 <status_flags_2>
    21ea:	10 92 13 01 	sts	0x0113, r1	; 0x800113 <test_timer>
    21ee:	80 91 b2 00 	lds	r24, 0x00B2	; 0x8000b2 <btn_edge_flags>
    21f2:	8f 71       	andi	r24, 0x1F	; 31
    21f4:	80 93 b2 00 	sts	0x00B2, r24	; 0x8000b2 <btn_edge_flags>
    21f8:	80 91 b1 00 	lds	r24, 0x00B1	; 0x8000b1 <btn_latch_flags>
    21fc:	8c 77       	andi	r24, 0x7C	; 124
    21fe:	80 93 b1 00 	sts	0x00B1, r24	; 0x8000b1 <btn_latch_flags>
    2202:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2206:	8f 7b       	andi	r24, 0xBF	; 191
    2208:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    220c:	86 ce       	rjmp	.-756    	; 0x1f1a <main+0x17ec>
    220e:	80 91 25 01 	lds	r24, 0x0125	; 0x800125 <state_flags>
    2212:	8d 7f       	andi	r24, 0xFD	; 253
    2214:	80 93 25 01 	sts	0x0125, r24	; 0x800125 <state_flags>
    2218:	a8 ce       	rjmp	.-688    	; 0x1f6a <main+0x183c>
    221a:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    221e:	cf ce       	rjmp	.-610    	; 0x1fbe <main+0x1890>
    2220:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2224:	84 fd       	sbrc	r24, 4
    2226:	d4 ce       	rjmp	.-600    	; 0x1fd0 <main+0x18a2>
    2228:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    222c:	81 30       	cpi	r24, 0x01	; 1
    222e:	09 f4       	brne	.+2      	; 0x2232 <main+0x1b04>
    2230:	cf ce       	rjmp	.-610    	; 0x1fd0 <main+0x18a2>
    2232:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2236:	8f 5f       	subi	r24, 0xFF	; 255
    2238:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    223c:	c9 ce       	rjmp	.-622    	; 0x1fd0 <main+0x18a2>
    223e:	10 92 1f 01 	sts	0x011F, r1	; 0x80011f <frz_temp_set>
    2242:	e9 ce       	rjmp	.-558    	; 0x2016 <main+0x18e8>
    2244:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2248:	84 fd       	sbrc	r24, 4
    224a:	ee ce       	rjmp	.-548    	; 0x2028 <main+0x18fa>
    224c:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    2250:	81 30       	cpi	r24, 0x01	; 1
    2252:	09 f4       	brne	.+2      	; 0x2256 <main+0x1b28>
    2254:	e9 ce       	rjmp	.-558    	; 0x2028 <main+0x18fa>
    2256:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    225a:	8f 5f       	subi	r24, 0xFF	; 255
    225c:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    2260:	e3 ce       	rjmp	.-570    	; 0x2028 <main+0x18fa>
    2262:	10 92 21 01 	sts	0x0121, r1	; 0x800121 <ff_temp_set>
    2266:	18 cf       	rjmp	.-464    	; 0x2098 <main+0x196a>
    2268:	80 91 8f 00 	lds	r24, 0x008F	; 0x80008f <proto_state>
    226c:	83 30       	cpi	r24, 0x03	; 3
    226e:	09 f4       	brne	.+2      	; 0x2272 <main+0x1b44>
    2270:	42 c0       	rjmp	.+132    	; 0x22f6 <main+0x1bc8>
    2272:	40 f4       	brcc	.+16     	; 0x2284 <main+0x1b56>
    2274:	81 30       	cpi	r24, 0x01	; 1
    2276:	21 f1       	breq	.+72     	; 0x22c0 <main+0x1b92>
    2278:	82 30       	cpi	r24, 0x02	; 2
    227a:	d9 f1       	breq	.+118    	; 0x22f2 <main+0x1bc4>
    227c:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2280:	8e 7f       	andi	r24, 0xFE	; 254
    2282:	32 c0       	rjmp	.+100    	; 0x22e8 <main+0x1bba>
    2284:	84 30       	cpi	r24, 0x04	; 4
    2286:	09 f4       	brne	.+2      	; 0x228a <main+0x1b5c>
    2288:	46 c0       	rjmp	.+140    	; 0x2316 <main+0x1be8>
    228a:	85 30       	cpi	r24, 0x05	; 5
    228c:	b9 f7       	brne	.-18     	; 0x227c <main+0x1b4e>
    228e:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    2292:	8a 32       	cpi	r24, 0x2A	; 42
    2294:	68 f4       	brcc	.+26     	; 0x22b0 <main+0x1b82>
    2296:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    229a:	88 30       	cpi	r24, 0x08	; 8
    229c:	08 f0       	brcs	.+2      	; 0x22a0 <main+0x1b72>
    229e:	47 c0       	rjmp	.+142    	; 0x232e <main+0x1c00>
    22a0:	e0 91 8d 00 	lds	r30, 0x008D	; 0x80008d <proto_cnt_b>
    22a4:	f0 e0       	ldi	r31, 0x00	; 0
    22a6:	e0 59       	subi	r30, 0x90	; 144
    22a8:	ff 4f       	sbci	r31, 0xFF	; 255
    22aa:	80 81       	ld	r24, Z
    22ac:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    22b0:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    22b4:	80 fd       	sbrc	r24, 0
    22b6:	3d c0       	rjmp	.+122    	; 0x2332 <main+0x1c04>
    22b8:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    22bc:	8b 78       	andi	r24, 0x8B	; 139
    22be:	32 cf       	rjmp	.-412    	; 0x2124 <main+0x19f6>
    22c0:	80 91 8d 00 	lds	r24, 0x008D	; 0x80008d <proto_cnt_b>
    22c4:	86 30       	cpi	r24, 0x06	; 6
    22c6:	08 f0       	brcs	.+2      	; 0x22ca <main+0x1b9c>
    22c8:	2a cf       	rjmp	.-428    	; 0x211e <main+0x19f0>
    22ca:	80 91 97 00 	lds	r24, 0x0097	; 0x800097 <countdown_val>
    22ce:	80 31       	cpi	r24, 0x10	; 16
    22d0:	70 f4       	brcc	.+28     	; 0x22ee <main+0x1bc0>
    22d2:	e0 91 97 00 	lds	r30, 0x0097	; 0x800097 <countdown_val>
    22d6:	f0 e0       	ldi	r31, 0x00	; 0
    22d8:	e8 58       	subi	r30, 0x88	; 136
    22da:	ff 4f       	sbci	r31, 0xFF	; 255
    22dc:	80 81       	ld	r24, Z
    22de:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    22e2:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    22e6:	80 64       	ori	r24, 0x40	; 64
    22e8:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    22ec:	e1 cf       	rjmp	.-62     	; 0x22b0 <main+0x1b82>
    22ee:	80 e0       	ldi	r24, 0x00	; 0
    22f0:	f6 cf       	rjmp	.-20     	; 0x22de <main+0x1bb0>
    22f2:	8a ea       	ldi	r24, 0xAA	; 170
    22f4:	f4 cf       	rjmp	.-24     	; 0x22de <main+0x1bb0>
    22f6:	80 91 78 00 	lds	r24, 0x0078	; 0x800078 <proto_buf>
    22fa:	80 93 90 00 	sts	0x0090, r24	; 0x800090 <proto_rx_byte>
    22fe:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2302:	80 95       	com	r24
    2304:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    2308:	81 e0       	ldi	r24, 0x01	; 1
    230a:	80 93 8a 00 	sts	0x008A, r24	; 0x80008a <spi_byte_cnt>
    230e:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2312:	80 65       	ori	r24, 0x50	; 80
    2314:	e9 cf       	rjmp	.-46     	; 0x22e8 <main+0x1bba>
    2316:	80 91 e3 00 	lds	r24, 0x00E3	; 0x8000e3 <tick_100>
    231a:	8f 77       	andi	r24, 0x7F	; 127
    231c:	80 93 88 00 	sts	0x0088, r24	; 0x800088 <proto_tick_snap>
    2320:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    2324:	88 23       	and	r24, r24
    2326:	b9 f3       	breq	.-18     	; 0x2316 <main+0x1be8>
    2328:	80 91 88 00 	lds	r24, 0x0088	; 0x800088 <proto_tick_snap>
    232c:	d8 cf       	rjmp	.-80     	; 0x22de <main+0x1bb0>
    232e:	80 e0       	ldi	r24, 0x00	; 0
    2330:	bd cf       	rjmp	.-134    	; 0x22ac <main+0x1b7e>
    2332:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    2336:	80 73       	andi	r24, 0x30	; 48
    2338:	51 f4       	brne	.+20     	; 0x234e <main+0x1c20>
    233a:	80 91 9e 00 	lds	r24, 0x009E	; 0x80009e <timer_flags>
    233e:	84 60       	ori	r24, 0x04	; 4
    2340:	80 93 9e 00 	sts	0x009E, r24	; 0x80009e <timer_flags>
    2344:	80 91 90 00 	lds	r24, 0x0090	; 0x800090 <proto_rx_byte>
    2348:	80 95       	com	r24
    234a:	80 93 89 00 	sts	0x0089, r24	; 0x800089 <proto_last_byte>
    234e:	55 9a       	sbi	0x0a, 5	; 10
    2350:	eb ce       	rjmp	.-554    	; 0x2128 <main+0x19fa>
    2352:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2356:	81 60       	ori	r24, 0x01	; 1
    2358:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    235c:	8e e1       	ldi	r24, 0x1E	; 30
    235e:	80 93 13 01 	sts	0x0113, r24	; 0x800113 <test_timer>
    2362:	10 92 11 01 	sts	0x0111, r1	; 0x800111 <output_state>
    2366:	81 e0       	ldi	r24, 0x01	; 1
    2368:	80 93 12 01 	sts	0x0112, r24	; 0x800112 <test_step>
    236c:	6a ea       	ldi	r22, 0xAA	; 170
    236e:	8a ea       	ldi	r24, 0xAA	; 170
    2370:	0e 94 51 00 	call	0xa2	; 0xa2 <eeprom_write>
    2374:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2378:	80 fd       	sbrc	r24, 0
    237a:	02 c0       	rjmp	.+4      	; 0x2380 <main+0x1c52>
    237c:	0c 94 41 04 	jmp	0x882	; 0x882 <main+0x154>
    2380:	80 91 23 01 	lds	r24, 0x0123	; 0x800123 <service_flags>
    2384:	8f 7b       	andi	r24, 0xBF	; 191
    2386:	80 93 23 01 	sts	0x0123, r24	; 0x800123 <service_flags>
    238a:	80 91 12 01 	lds	r24, 0x0112	; 0x800112 <test_step>
    238e:	82 30       	cpi	r24, 0x02	; 2
    2390:	09 f4       	brne	.+2      	; 0x2394 <main+0x1c66>
    2392:	3f c0       	rjmp	.+126    	; 0x2412 <main+0x1ce4>
    2394:	30 f5       	brcc	.+76     	; 0x23e2 <main+0x1cb4>
    2396:	30 e0       	ldi	r19, 0x00	; 0
    2398:	20 e0       	ldi	r18, 0x00	; 0
    239a:	81 30       	cpi	r24, 0x01	; 1
    239c:	11 f0       	breq	.+4      	; 0x23a2 <main+0x1c74>
    239e:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    23a2:	80 91 d9 00 	lds	r24, 0x00D9	; 0x8000d9 <status_flags_2>
    23a6:	86 95       	lsr	r24
    23a8:	81 70       	andi	r24, 0x01	; 1
    23aa:	81 95       	neg	r24
    23ac:	f9 01       	movw	r30, r18
    23ae:	ec 5f       	subi	r30, 0xFC	; 252
    23b0:	fe 4f       	sbci	r31, 0xFE	; 254
    23b2:	80 83       	st	Z, r24
    23b4:	2f 5f       	subi	r18, 0xFF	; 255
    23b6:	3f 4f       	sbci	r19, 0xFF	; 255
    23b8:	28 30       	cpi	r18, 0x08	; 8
    23ba:	31 05       	cpc	r19, r1
    23bc:	91 f7       	brne	.-28     	; 0x23a2 <main+0x1c74>
    23be:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    23c2:	84 ff       	sbrs	r24, 4
    23c4:	02 c0       	rjmp	.+4      	; 0x23ca <main+0x1c9c>
    23c6:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    23ca:	40 e0       	ldi	r20, 0x00	; 0
    23cc:	60 e0       	ldi	r22, 0x00	; 0
    23ce:	8f ef       	ldi	r24, 0xFF	; 255
    23d0:	0e 94 5a 00 	call	0xb4	; 0xb4 <buzzer_beep>
    23d4:	80 91 a1 00 	lds	r24, 0x00A1	; 0x8000a1 <test_init_flags>
    23d8:	80 61       	ori	r24, 0x10	; 16
    23da:	80 93 a1 00 	sts	0x00A1, r24	; 0x8000a1 <test_init_flags>
    23de:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    23e2:	83 30       	cpi	r24, 0x03	; 3
    23e4:	89 f1       	breq	.+98     	; 0x2448 <main+0x1d1a>
    23e6:	84 30       	cpi	r24, 0x04	; 4
    23e8:	11 f0       	breq	.+4      	; 0x23ee <main+0x1cc0>
    23ea:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    23ee:	8f ef       	ldi	r24, 0xFF	; 255
    23f0:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    23f4:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    23f8:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    23fc:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2400:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2404:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    2408:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    240c:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2410:	17 c0       	rjmp	.+46     	; 0x2440 <main+0x1d12>
    2412:	8f ef       	ldi	r24, 0xFF	; 255
    2414:	80 93 04 01 	sts	0x0104, r24	; 0x800104 <disp_seg>
    2418:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    241c:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2420:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    2424:	80 93 08 01 	sts	0x0108, r24	; 0x800108 <disp_seg+0x4>
    2428:	80 93 09 01 	sts	0x0109, r24	; 0x800109 <disp_seg+0x5>
    242c:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    2430:	80 93 0b 01 	sts	0x010B, r24	; 0x80010b <disp_seg+0x7>
    2434:	87 ef       	ldi	r24, 0xF7	; 247
    2436:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <disp_seg+0x3>
    243a:	8b ef       	ldi	r24, 0xFB	; 251
    243c:	80 93 05 01 	sts	0x0105, r24	; 0x800105 <disp_seg+0x1>
    2440:	0e 94 cb 00 	call	0x196	; 0x196 <check_door_switches>
    2444:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    2448:	0e 94 cb 00 	call	0x196	; 0x196 <check_door_switches>
    244c:	80 91 a4 00 	lds	r24, 0x00A4	; 0x8000a4 <test_submode>
    2450:	85 30       	cpi	r24, 0x05	; 5
    2452:	09 f4       	brne	.+2      	; 0x2456 <main+0x1d28>
    2454:	4b c0       	rjmp	.+150    	; 0x24ec <main+0x1dbe>
    2456:	08 f0       	brcs	.+2      	; 0x245a <main+0x1d2c>
    2458:	41 c0       	rjmp	.+130    	; 0x24dc <main+0x1dae>
    245a:	83 30       	cpi	r24, 0x03	; 3
    245c:	09 f4       	brne	.+2      	; 0x2460 <main+0x1d32>
    245e:	4b c0       	rjmp	.+150    	; 0x24f6 <main+0x1dc8>
    2460:	80 91 f6 00 	lds	r24, 0x00F6	; 0x8000f6 <adc_temp_val>
    2464:	8e 31       	cpi	r24, 0x1E	; 30
    2466:	08 f0       	brcs	.+2      	; 0x246a <main+0x1d3c>
    2468:	58 c0       	rjmp	.+176    	; 0x251a <main+0x1dec>
    246a:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <disp_seg+0x2>
    246e:	98 60       	ori	r25, 0x08	; 8
    2470:	90 93 06 01 	sts	0x0106, r25	; 0x800106 <disp_seg+0x2>
    2474:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    2478:	9c 60       	ori	r25, 0x0C	; 12
    247a:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    247e:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2482:	98 60       	ori	r25, 0x08	; 8
    2484:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    2488:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    248c:	98 60       	ori	r25, 0x08	; 8
    248e:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    2492:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    2496:	80 ff       	sbrs	r24, 0
    2498:	34 c0       	rjmp	.+104    	; 0x2502 <main+0x1dd4>
    249a:	98 60       	ori	r25, 0x08	; 8
    249c:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    24a0:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    24a4:	81 ff       	sbrs	r24, 1
    24a6:	2f c0       	rjmp	.+94     	; 0x2506 <main+0x1dd8>
    24a8:	98 60       	ori	r25, 0x08	; 8
    24aa:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    24ae:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    24b2:	82 ff       	sbrs	r24, 2
    24b4:	2a c0       	rjmp	.+84     	; 0x250a <main+0x1ddc>
    24b6:	94 60       	ori	r25, 0x04	; 4
    24b8:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    24bc:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    24c0:	83 ff       	sbrs	r24, 3
    24c2:	25 c0       	rjmp	.+74     	; 0x250e <main+0x1de0>
    24c4:	98 60       	ori	r25, 0x08	; 8
    24c6:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    24ca:	84 ff       	sbrs	r24, 4
    24cc:	22 c0       	rjmp	.+68     	; 0x2512 <main+0x1de4>
    24ce:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    24d2:	88 60       	ori	r24, 0x08	; 8
    24d4:	80 93 0a 01 	sts	0x010A, r24	; 0x80010a <disp_seg+0x6>
    24d8:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    24dc:	87 30       	cpi	r24, 0x07	; 7
    24de:	71 f0       	breq	.+28     	; 0x24fc <main+0x1dce>
    24e0:	89 30       	cpi	r24, 0x09	; 9
    24e2:	09 f0       	breq	.+2      	; 0x24e6 <main+0x1db8>
    24e4:	bd cf       	rjmp	.-134    	; 0x2460 <main+0x1d32>
    24e6:	80 91 e7 00 	lds	r24, 0x00E7	; 0x8000e7 <test_sensor+0x2>
    24ea:	02 c0       	rjmp	.+4      	; 0x24f0 <main+0x1dc2>
    24ec:	80 91 e6 00 	lds	r24, 0x00E6	; 0x8000e6 <test_sensor+0x1>
    24f0:	80 93 f6 00 	sts	0x00F6, r24	; 0x8000f6 <adc_temp_val>
    24f4:	b5 cf       	rjmp	.-150    	; 0x2460 <main+0x1d32>
    24f6:	80 91 e5 00 	lds	r24, 0x00E5	; 0x8000e5 <test_sensor>
    24fa:	fa cf       	rjmp	.-12     	; 0x24f0 <main+0x1dc2>
    24fc:	80 91 e8 00 	lds	r24, 0x00E8	; 0x8000e8 <test_sensor+0x3>
    2500:	f7 cf       	rjmp	.-18     	; 0x24f0 <main+0x1dc2>
    2502:	97 7f       	andi	r25, 0xF7	; 247
    2504:	cb cf       	rjmp	.-106    	; 0x249c <main+0x1d6e>
    2506:	97 7f       	andi	r25, 0xF7	; 247
    2508:	d0 cf       	rjmp	.-96     	; 0x24aa <main+0x1d7c>
    250a:	9b 7f       	andi	r25, 0xFB	; 251
    250c:	d5 cf       	rjmp	.-86     	; 0x24b8 <main+0x1d8a>
    250e:	97 7f       	andi	r25, 0xF7	; 247
    2510:	da cf       	rjmp	.-76     	; 0x24c6 <main+0x1d98>
    2512:	80 91 0a 01 	lds	r24, 0x010A	; 0x80010a <disp_seg+0x6>
    2516:	87 7f       	andi	r24, 0xF7	; 247
    2518:	dd cf       	rjmp	.-70     	; 0x24d4 <main+0x1da6>
    251a:	8e 51       	subi	r24, 0x1E	; 30
    251c:	90 91 0a 01 	lds	r25, 0x010A	; 0x80010a <disp_seg+0x6>
    2520:	98 60       	ori	r25, 0x08	; 8
    2522:	90 93 0a 01 	sts	0x010A, r25	; 0x80010a <disp_seg+0x6>
    2526:	90 91 08 01 	lds	r25, 0x0108	; 0x800108 <disp_seg+0x4>
    252a:	98 60       	ori	r25, 0x08	; 8
    252c:	90 93 08 01 	sts	0x0108, r25	; 0x800108 <disp_seg+0x4>
    2530:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2534:	94 60       	ori	r25, 0x04	; 4
    2536:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    253a:	90 91 09 01 	lds	r25, 0x0109	; 0x800109 <disp_seg+0x5>
    253e:	98 60       	ori	r25, 0x08	; 8
    2540:	90 93 09 01 	sts	0x0109, r25	; 0x800109 <disp_seg+0x5>
    2544:	90 91 0b 01 	lds	r25, 0x010B	; 0x80010b <disp_seg+0x7>
    2548:	98 60       	ori	r25, 0x08	; 8
    254a:	90 93 0b 01 	sts	0x010B, r25	; 0x80010b <disp_seg+0x7>
    254e:	90 91 07 01 	lds	r25, 0x0107	; 0x800107 <disp_seg+0x3>
    2552:	80 ff       	sbrs	r24, 0
    2554:	21 c0       	rjmp	.+66     	; 0x2598 <main+0x1e6a>
    2556:	97 7f       	andi	r25, 0xF7	; 247
    2558:	90 93 07 01 	sts	0x0107, r25	; 0x800107 <disp_seg+0x3>
    255c:	90 91 05 01 	lds	r25, 0x0105	; 0x800105 <disp_seg+0x1>
    2560:	81 ff       	sbrs	r24, 1
    2562:	1c c0       	rjmp	.+56     	; 0x259c <main+0x1e6e>
    2564:	97 7f       	andi	r25, 0xF7	; 247
    2566:	90 93 05 01 	sts	0x0105, r25	; 0x800105 <disp_seg+0x1>
    256a:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    256e:	82 ff       	sbrs	r24, 2
    2570:	17 c0       	rjmp	.+46     	; 0x25a0 <main+0x1e72>
    2572:	9b 7f       	andi	r25, 0xFB	; 251
    2574:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    2578:	90 91 04 01 	lds	r25, 0x0104	; 0x800104 <disp_seg>
    257c:	83 ff       	sbrs	r24, 3
    257e:	12 c0       	rjmp	.+36     	; 0x25a4 <main+0x1e76>
    2580:	97 7f       	andi	r25, 0xF7	; 247
    2582:	90 93 04 01 	sts	0x0104, r25	; 0x800104 <disp_seg>
    2586:	84 ff       	sbrs	r24, 4
    2588:	0f c0       	rjmp	.+30     	; 0x25a8 <main+0x1e7a>
    258a:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    258e:	87 7f       	andi	r24, 0xF7	; 247
    2590:	80 93 06 01 	sts	0x0106, r24	; 0x800106 <disp_seg+0x2>
    2594:	0c 94 3b 04 	jmp	0x876	; 0x876 <main+0x148>
    2598:	98 60       	ori	r25, 0x08	; 8
    259a:	de cf       	rjmp	.-68     	; 0x2558 <main+0x1e2a>
    259c:	98 60       	ori	r25, 0x08	; 8
    259e:	e3 cf       	rjmp	.-58     	; 0x2566 <main+0x1e38>
    25a0:	94 60       	ori	r25, 0x04	; 4
    25a2:	e8 cf       	rjmp	.-48     	; 0x2574 <main+0x1e46>
    25a4:	98 60       	ori	r25, 0x08	; 8
    25a6:	ed cf       	rjmp	.-38     	; 0x2582 <main+0x1e54>
    25a8:	80 91 06 01 	lds	r24, 0x0106	; 0x800106 <disp_seg+0x2>
    25ac:	88 60       	ori	r24, 0x08	; 8
    25ae:	f0 cf       	rjmp	.-32     	; 0x2590 <main+0x1e62>

000025b0 <__tablejump2__>:
    25b0:	ee 0f       	add	r30, r30
    25b2:	ff 1f       	adc	r31, r31
    25b4:	05 90       	lpm	r0, Z+
    25b6:	f4 91       	lpm	r31, Z
    25b8:	e0 2d       	mov	r30, r0
    25ba:	09 94       	ijmp

000025bc <_exit>:
    25bc:	f8 94       	cli

000025be <__stop_program>:
    25be:	ff cf       	rjmp	.-2      	; 0x25be <__stop_program>
