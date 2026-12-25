# Проверка входов/выходов MCU по дампу Flash

Дамп: `Arcelik ALASKA_V0_R6.bin`, 16384 байт.

## Векторы прерываний

| Вектор | Адрес | Цель (jmp/call) |
|---|---|---|
| RESET | 0x0000 | jmp 0x3A22 |
| INT0 | 0x0004 | 9518 9518 |
| INT1 | 0x0008 | 9518 9518 |
| TIMER2_COMP | 0x000C | 9518 9518 |
| TIMER2_OVF | 0x0010 | jmp 0x306C |
| TIMER1_CAPT | 0x0014 | 9518 9518 |
| TIMER1_COMPA | 0x0018 | 9518 9518 |
| TIMER1_COMPB | 0x001C | 9518 9518 |
| TIMER1_OVF | 0x0020 | 9518 9518 |
| TIMER0_OVF | 0x0024 | 9518 9518 |
| SPI_STC | 0x0028 | 9518 9518 |
| USART_RXC | 0x002C | jmp 0x2EC8 |
| USART_UDRE | 0x0030 | jmp 0x2FD0 |
| USART_TXC | 0x0034 | 9518 9518 |
| ADC | 0x0038 | 9518 9518 |
| EE_RDY | 0x003C | 9518 9518 |
| ANA_COMP | 0x0040 | 9518 9518 |
| TWI | 0x0044 | 9518 9518 |
| INT2 | 0x0048 | 9518 9518 |
| TIMER0_COMP | 0x004C | 9518 9518 |
| SPM_RDY | 0x0050 | 9518 9518 |

## Все обращения к портам (PINA..PORTD)

| Адрес | Инстр. | Регистр | Доп. |
|---|---|---|---|
| 0x02EE | OUT | DDRB |  |
| 0x02F2 | OUT | DDRD |  |
| 0x10AA | OUT | DDRA |  |
| 0x10AE | OUT | PORTB |  |
| 0x10B2 | OUT | DDRB |  |
| 0x10B6 | OUT | PORTC |  |
| 0x10BA | OUT | DDRC |  |
| 0x10BE | OUT | PORTD |  |
| 0x10C2 | OUT | DDRD |  |
| 0x10C4 | CBI | PORTC | bit7 |
| 0x10C6 | SBI | PORTB | bit3 |
| 0x3106 | SBIS | PINA | bit4 |
| 0x3136 | SBIS | PINA | bit4 |
| 0x318C | SBIS | PINA | bit4 |
| 0x31BA | SBIC | PINA | bit4 |
| 0x31CC | SBIS | PINA | bit4 |
| 0x32B6 | SBIS | PINA | bit4 |
| 0x32E6 | SBIS | PINA | bit4 |
| 0x333C | SBIS | PINA | bit4 |
| 0x336A | SBIC | PINA | bit4 |
| 0x337C | SBIS | PINA | bit4 |
| 0x3470 | SBIS | PINA | bit4 |
| 0x34A0 | SBIS | PINA | bit4 |
| 0x34F6 | SBIS | PINA | bit4 |
| 0x3524 | SBIC | PINA | bit4 |
| 0x3536 | SBIS | PINA | bit4 |
| 0x362A | SBIS | PINA | bit4 |
| 0x365A | SBIS | PINA | bit4 |
| 0x36B0 | SBIS | PINA | bit4 |
| 0x36DE | SBIC | PINA | bit4 |
| 0x36F0 | SBIS | PINA | bit4 |
| 0x3802 | CBI | PORTC | bit6 |
| 0x3804 | CBI | PORTC | bit1 |
| 0x3806 | CBI | PORTC | bit0 |
| 0x381C | SBI | PORTC | bit1 |
| 0x3820 | CBI | PORTC | bit1 |
| 0x3824 | SBI | PORTC | bit0 |
| 0x3828 | CBI | PORTC | bit0 |
| 0x3844 | SBI | PORTC | bit1 |
| 0x3848 | CBI | PORTC | bit1 |
| 0x384C | SBI | PORTC | bit0 |
| 0x3850 | CBI | PORTC | bit0 |
| 0x3858 | CBI | PORTC | bit1 |
| 0x385A | CBI | PORTC | bit0 |
| 0x385C | SBI | PORTC | bit6 |
| 0x3868 | CBI | PORTD | bit5 |
| 0x386C | SBI | PORTD | bit5 |
| 0x3874 | CBI | PORTD | bit6 |
| 0x3878 | SBI | PORTD | bit6 |
| 0x3880 | CBI | PORTB | bit2 |
| 0x3884 | SBI | PORTB | bit2 |
| 0x388C | CBI | PORTB | bit4 |
| 0x3890 | SBI | PORTB | bit4 |
| 0x3898 | CBI | PORTB | bit1 |
| 0x389C | SBI | PORTB | bit1 |
| 0x38A4 | CBI | PORTB | bit0 |
| 0x38A8 | SBI | PORTB | bit0 |
| 0x3952 | SBIS | PIND | bit4 |
| 0x396E | SBIS | PIND | bit3 |
| 0x3B50 | SBIS | PINC | bit0 |
| 0x3B5C | OUT | PORTB |  |

## Сводка по регистрам (кол-во обращений)

| Регистр | Раз | Типы |
|---|---|---|
| mem_01BC | 43 | LDS |
| mem_00BC | 37 | LDS |
| mem_00D1 | 29 | LDS,STS |
| mem_00BD | 27 | LDS |
| mem_00C0 | 22 | LDS |
| PINA | 20 | SBIC,SBIS |
| mem_00BE | 19 | LDS |
| mem_00C3 | 19 | LDS,STS |
| mem_00C7 | 19 | LDS |
| mem_00C2 | 18 | LDS,STS |
| mem_01C2 | 17 | LDS,STS |
| mem_00C4 | 16 | LDS,STS |
| PORTC | 16 | CBI,OUT,SBI |
| mem_00BA | 15 | LDS |
| mem_01A3 | 15 | LDS,STS |
| mem_00BF | 14 | LDS |
| mem_01F1 | 14 | LDS |
| mem_01C6 | 14 | LDS,STS |
| mem_00C1 | 12 | LDS,STS |
| mem_01A2 | 12 | LDS,STS |
| mem_00C5 | 11 | LDS |
| mem_00D0 | 11 | LDS |
| PORTB | 11 | CBI,OUT,SBI |
| mem_00C6 | 10 | LDS |
| mem_01ED | 10 | LDS,STS |
| mem_0209 | 10 | LDS,STS |
| mem_00D4 | 9 | LDS,STS |
| mem_00D5 | 9 | LDS,STS |
| mem_01DB | 9 | LDS,STS |
| mem_01A1 | 9 | LDS,STS |
| mem_00CD | 8 | LDS,STS |
| mem_01EB | 8 | LDS,STS |
| mem_0221 | 8 | LDS |
| mem_0204 | 7 | LDS,STS |
| mem_01D0 | 7 | LDS,STS |
| mem_01F3 | 7 | LDS,STS |
| mem_022C | 7 | LDS,STS |
| mem_00CB | 6 | LDS,STS |
| mem_00CC | 6 | LDS,STS |
| mem_00C8 | 6 | LDS |
| mem_01F5 | 6 | LDS |
| mem_01C9 | 6 | LDS,STS |
| mem_00D7 | 6 | LDS,STS |
| mem_00D8 | 6 | LDS,STS |
| mem_00D9 | 6 | LDS,STS |
| mem_00DA | 6 | LDS,STS |
| mem_00DB | 6 | LDS,STS |
| mem_00DC | 6 | LDS,STS |
| mem_00DD | 6 | LDS,STS |
| mem_00DE | 6 | LDS,STS |
| mem_01D3 | 6 | LDS,STS |
| mem_01D6 | 6 | LDS,STS |
| mem_01D2 | 6 | LDS,STS |
| SREG | 6 | IN,OUT |
| mem_00C9 | 5 | LDS,STS |
| mem_01E7 | 5 | LDS,STS |
| mem_01D9 | 5 | LDS,STS |
| mem_01DC | 5 | LDS,STS |
| mem_01A7 | 5 | LDS,STS |
| mem_01E9 | 5 | LDS,STS |
| mem_01EC | 5 | LDS,STS |
| mem_0220 | 5 | LDS,STS |
| mem_00DF | 5 | LDS,STS |
| mem_00CF | 5 | LDS,STS |
| mem_0200 | 5 | LDS,STS |
| PORTD | 5 | CBI,OUT,SBI |
| mem_01D4 | 5 | LDS,STS |
| mem_01D5 | 5 | LDS,STS |
| mem_01D7 | 5 | LDS,STS |
| mem_01D8 | 5 | LDS,STS |
| mem_01D1 | 5 | STS |
| TCCR0 | 5 | IN,OUT |
| mem_01F4 | 5 | LDS |
| EECR | 5 | SBI,SBIC |
| mem_00CE | 4 | LDS,STS |
| WDTCR | 4 | OUT |
| mem_021F | 4 | LDS,STS |
| mem_01FB | 4 | LDS,STS |
| mem_01DA | 4 | LDS,STS |
| mem_01E8 | 4 | LDS,STS |
| mem_01EA | 4 | LDS,STS |
| mem_01F6 | 4 | LDS,STS |
| ADCSRA | 4 | OUT,SBI,SBIC |
| UCSRB | 4 | CBI,OUT,SBI |
| UBRRH/UCSRC | 4 | IN,OUT |
| mem_01CF | 4 | LDS,STS |
| mem_0229 | 4 | LDS,STS |
| UDR | 4 | IN,OUT |
| mem_00B9 | 3 | LDS |
| mem_0201 | 3 | LDS,STS |
| mem_01F9 | 3 | LDS,STS |
| mem_01E3 | 3 | LDS,STS |
| mem_01E6 | 3 | LDS,STS |
| mem_01F7 | 3 | LDS,STS |
| TCNT2 | 3 | IN,OUT |
| mem_01FC | 3 | LDS,STS |
| mem_01FD | 3 | LDS,STS |
| mem_0223 | 3 | LDS |
| mem_0225 | 3 | LDS |
| mem_0228 | 3 | LDS,STS |
| mem_01A6 | 3 | LDS,STS |
| mem_01AC | 3 | LDS |
| OSCCAL | 2 | OUT |
| DDRB | 2 | OUT |
| DDRD | 2 | OUT |
| TCCR2 | 2 | OUT |
| TIMSK | 2 | OUT |
| mem_01A9 | 2 | LDS |
| mem_01AA | 2 | LDS,STS |
| mem_01AB | 2 | LDS,STS |
| mem_00D6 | 2 | LDS,STS |
| mem_01A8 | 2 | LDS,STS |
| mem_01AD | 2 | LDS,STS |
| ADMUX | 2 | OUT |
| mem_00F8 | 2 | LDS |
| mem_00FD | 2 | LDS |
| mem_01FE | 2 | LDS,STS |
| mem_01FF | 2 | LDS,STS |
| mem_01F2 | 2 | LDS,STS |
| mem_020B | 2 | LDS,STS |
| mem_020C | 2 | LDS,STS |
| mem_020D | 2 | LDS,STS |
| mem_020E | 2 | LDS,STS |
| mem_020F | 2 | LDS,STS |
| mem_0210 | 2 | LDS,STS |
| mem_0211 | 2 | LDS,STS |
| mem_0212 | 2 | LDS,STS |
| EEARH | 2 | OUT |
| EEARL | 2 | OUT |
| EEDR | 2 | IN,OUT |
| mem_022A | 2 | LDS,STS |
| mem_022B | 2 | LDS,STS |
| mem_00D2 | 2 | LDS,STS |
| mem_020A | 2 | LDS,STS |
| ADCH | 2 | IN |
| mem_01A4 | 2 | LDS,STS |
| PIND | 2 | SBIS |
| SPL | 2 | OUT |
| mem_00B8 | 1 | LDS |
| mem_01FA | 1 | LDS |
| mem_01CE | 1 | LDS |
| mem_0206 | 1 | LDS |
| mem_01C0 | 1 | LDS |
| mem_01EF | 1 | LDS |
| mem_01F0 | 1 | LDS |
| mem_01BD | 1 | LDS |
| mem_0203 | 1 | LDS |
| mem_01B9 | 1 | LDS |
| mem_01B8 | 1 | LDS |
| mem_01BB | 1 | LDS |
| mem_01BA | 1 | LDS |
| mem_01F8 | 1 | STS |
| MCUCSR | 1 | OUT |
| mem_00FE | 1 | LDS |
| DDRA | 1 | OUT |
| DDRC | 1 | OUT |
| mem_01EE | 1 | STS |
| mem_01C5 | 1 | STS |
| UBRRL | 1 | OUT |
| UCSRA | 1 | OUT |
| mem_00EE | 1 | LDS |
| mem_00F3 | 1 | LDS |
| mem_00E0 | 1 | LDS |
| mem_00E5 | 1 | LDS |
| mem_00E4 | 1 | LDS |
| mem_00E9 | 1 | LDS |
| mem_01E4 | 1 | STS |
| mem_01E5 | 1 | STS |
| mem_00BB | 1 | LDS |
| OCR0 | 1 | OUT |
| mem_021B | 1 | STS |
| mem_021C | 1 | STS |
| mem_021D | 1 | STS |
| mem_021E | 1 | STS |
| mem_0224 | 1 | LDS |
| mem_0226 | 1 | LDS |
| mem_0227 | 1 | LDS |
| mem_0222 | 1 | LDS |
| SPH | 1 | OUT |
| io_00 | 1 | SBIC |
| PINC | 1 | SBIS |
| SPSR | 1 | IN |

## Поразрядные обращения к PINx (входы, SBIC/SBIS)

- **PINA bit4** — 20 шт: 0x3106, 0x3136, 0x318C, 0x31BA, 0x31CC, 0x32B6, 0x32E6, 0x333C, 0x336A, 0x337C, 0x3470, 0x34A0
- **PINC bit0** — 1 шт: 0x3B50
- **PIND bit3** — 1 шт: 0x396E
- **PIND bit4** — 1 шт: 0x3952
- **PORTB bit0** — 2 шт: 0x38A4, 0x38A8
- **PORTB bit1** — 2 шт: 0x3898, 0x389C
- **PORTB bit2** — 2 шт: 0x3880, 0x3884
- **PORTB bit3** — 1 шт: 0x10C6
- **PORTB bit4** — 2 шт: 0x388C, 0x3890
- **PORTC bit0** — 6 шт: 0x3806, 0x3824, 0x3828, 0x384C, 0x3850, 0x385A
- **PORTC bit1** — 6 шт: 0x3804, 0x381C, 0x3820, 0x3844, 0x3848, 0x3858
- **PORTC bit6** — 2 шт: 0x3802, 0x385C
- **PORTC bit7** — 1 шт: 0x10C4
- **PORTD bit5** — 2 шт: 0x3868, 0x386C
- **PORTD bit6** — 2 шт: 0x3874, 0x3878