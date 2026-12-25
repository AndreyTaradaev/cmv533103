# Карта периферии ATmega16 по дампу (адрес прошивки → регистр)

Все обращения к регистрам ввода-вывода и служебным SFR, найденные декодером.

| Адрес | Инстр. | Регистр | Значение/бит |
|---|---|---|---|
| 0x005A | OUT | OSCCAL |  |
| 0x02EE | OUT | DDRB |  |
| 0x02F2 | OUT | DDRD |  |
| 0x02F6 | OUT | WDTCR |  |
| 0x02FA | OUT | TCCR2 |  |
| 0x02FE | OUT | TIMSK |  |
| 0x1084 | OUT | WDTCR |  |
| 0x108E | OUT | MCUCSR |  |
| 0x1092 | OUT | TCCR2 |  |
| 0x1096 | OUT | TCNT2 |  |
| 0x109A | OUT | TIMSK |  |
| 0x109E | OUT | ADCSRA |  |
| 0x10A4 | OUT | ADMUX |  |
| 0x10A6 | SBI | ADCSRA | бит6 |
| 0x10AA | OUT | DDRA |  |
| 0x10AE | OUT | PORTB |  |
| 0x10B2 | OUT | DDRB |  |
| 0x10B6 | OUT | PORTC |  |
| 0x10BA | OUT | DDRC |  |
| 0x10BE | OUT | PORTD |  |
| 0x10C2 | OUT | DDRD |  |
| 0x10C4 | CBI | PORTC | бит7 |
| 0x10C6 | SBI | PORTB | бит3 |
| 0x10D4 | OUT | UBRRL |  |
| 0x10D8 | OUT | UCSRB |  |
| 0x10DA | IN | UCSRC/UBRRH |  |
| 0x10DE | OUT | UCSRC/UBRRH |  |
| 0x10E2 | OUT | UCSRC/UBRRH |  |
| 0x10E6 | OUT | UCSRA |  |
| 0x2006 | OUT | TCCR0 |  |
| 0x200A | OUT | OCR0 |  |
| 0x200E | IN | TCCR0 |  |
| 0x201E | OUT | TCCR0 |  |
| 0x2030 | IN | TCCR0 |  |
| 0x2DCC | SBIC | EECR | бит1 |
| 0x2DD0 | OUT | EEARH |  |
| 0x2DD2 | OUT | EEARL |  |
| 0x2DD4 | OUT | EEDR |  |
| 0x2DD6 | SBI | EECR | бит2 |
| 0x2DD8 | SBI | EECR | бит1 |
| 0x2DDC | SBIC | EECR | бит1 |
| 0x2DE0 | OUT | EEARH |  |
| 0x2DE2 | OUT | EEARL |  |
| 0x2DE4 | SBI | EECR | бит0 |
| 0x2DE6 | IN | EEDR |  |
| 0x2EB6 | SBI | UCSRB | бит5 |
| 0x2ED6 | IN | SREG |  |
| 0x2EF2 | IN | UDR |  |
| 0x2FBE | OUT | SREG |  |
| 0x2FE2 | IN | SREG |  |
| 0x2FF2 | OUT | UDR |  |
| 0x3008 | OUT | UDR |  |
| 0x300A | CBI | UCSRB | бит5 |
| 0x302E | OUT | UDR |  |
| 0x3046 | CBI | UCSRB | бит5 |
| 0x3048 | OUT | SREG |  |
| 0x308A | IN | SREG |  |
| 0x308C | IN | TCNT2 |  |
| 0x3090 | OUT | TCNT2 |  |
| 0x3106 | SBIS | PINA | бит4 |
| 0x3136 | SBIS | PINA | бит4 |
| 0x318C | SBIS | PINA | бит4 |
| 0x31BA | SBIC | PINA | бит4 |
| 0x31CC | SBIS | PINA | бит4 |
| 0x32B6 | SBIS | PINA | бит4 |
| 0x32E6 | SBIS | PINA | бит4 |
| 0x333C | SBIS | PINA | бит4 |
| 0x336A | SBIC | PINA | бит4 |
| 0x337C | SBIS | PINA | бит4 |
| 0x3470 | SBIS | PINA | бит4 |
| 0x34A0 | SBIS | PINA | бит4 |
| 0x34F6 | SBIS | PINA | бит4 |
| 0x3524 | SBIC | PINA | бит4 |
| 0x3536 | SBIS | PINA | бит4 |
| 0x362A | SBIS | PINA | бит4 |
| 0x365A | SBIS | PINA | бит4 |
| 0x36B0 | SBIS | PINA | бит4 |
| 0x36DE | SBIC | PINA | бит4 |
| 0x36F0 | SBIS | PINA | бит4 |
| 0x3802 | CBI | PORTC | бит6 |
| 0x3804 | CBI | PORTC | бит1 |
| 0x3806 | CBI | PORTC | бит0 |
| 0x381C | SBI | PORTC | бит1 |
| 0x3820 | CBI | PORTC | бит1 |
| 0x3824 | SBI | PORTC | бит0 |
| 0x3828 | CBI | PORTC | бит0 |
| 0x3844 | SBI | PORTC | бит1 |
| 0x3848 | CBI | PORTC | бит1 |
| 0x384C | SBI | PORTC | бит0 |
| 0x3850 | CBI | PORTC | бит0 |
| 0x3858 | CBI | PORTC | бит1 |
| 0x385A | CBI | PORTC | бит0 |
| 0x385C | SBI | PORTC | бит6 |
| 0x3868 | CBI | PORTD | бит5 |
| 0x386C | SBI | PORTD | бит5 |
| 0x3874 | CBI | PORTD | бит6 |
| 0x3878 | SBI | PORTD | бит6 |
| 0x3880 | CBI | PORTB | бит2 |
| 0x3884 | SBI | PORTB | бит2 |
| 0x388C | CBI | PORTB | бит4 |
| 0x3890 | SBI | PORTB | бит4 |
| 0x3898 | CBI | PORTB | бит1 |
| 0x389C | SBI | PORTB | бит1 |
| 0x38A4 | CBI | PORTB | бит0 |
| 0x38A8 | SBI | PORTB | бит0 |
| 0x38AA | SBIC | ADCSRA | бит6 |
| 0x38B8 | IN | ADCH |  |
| 0x38BE | IN | ADCH |  |
| 0x391C | OUT | ADMUX |  |
| 0x3922 | SBI | ADCSRA | бит6 |
| 0x3952 | SBIS | PIND | бит4 |
| 0x396E | SBIS | PIND | бит3 |
| 0x39FC | OUT | SREG |  |
| 0x3A24 | OUT | SPL |  |
| 0x3A28 | OUT | SPH |  |
| 0x3B20 | SBIC | io_00 | бит3 |
| 0x3B50 | SBIS | PINC | бит0 |
| 0x3B58 | IN | SPSR |  |
| 0x3B5A | IN | TCCR0 |  |
| 0x3B5C | OUT | PORTB |  |
| 0x3B5E | OUT | SPL |  |
| 0x3B8E | OUT | WDTCR |  |
| 0x3B96 | OUT | WDTCR |  |
| 0x3BA2 | OUT | OSCCAL |  |
| 0x3BBE | OUT | UCSRC/UBRRH |  |

## Итог: какие SFR реально используются

| Регистр | Обращений |
|---|---|
| PINA | 20 |
| PORTC | 16 |
| PORTB | 11 |
| SREG | 6 |
| PORTD | 5 |
| TCCR0 | 5 |
| EECR | 5 |
| WDTCR | 4 |
| ADCSRA | 4 |
| UCSRB | 4 |
| UCSRC/UBRRH | 4 |
| UDR | 4 |
| TCNT2 | 3 |
| OSCCAL | 2 |
| DDRB | 2 |
| DDRD | 2 |
| TCCR2 | 2 |
| TIMSK | 2 |
| ADMUX | 2 |
| EEARH | 2 |
| EEARL | 2 |
| EEDR | 2 |
| ADCH | 2 |
| PIND | 2 |
| SPL | 2 |
| MCUCSR | 1 |
| DDRA | 1 |
| DDRC | 1 |
| UBRRL | 1 |
| UCSRA | 1 |
| OCR0 | 1 |
| SPH | 1 |
| io_00 | 1 |
| PINC | 1 |
| SPSR | 1 |