/* ============================================================================
 *  main.c — Arcelik ALASKA V0 R6
 *           (блок управления холодильника Beko CMV533103 / CNX 321100)
 *
 *  ПОЛНАЯ читаемая реконструкция прошивки из дампа Flash (16 КБ, ATmega16).
 *  Восстановлено по дизассемблеру Ghidra (AVR8) с ручной сверкой по дампу.
 *
 *  MCU:       ATmega16 / ATmega16L_8AU (TQFP-44)
 *  Такт:      внутренний RC 4 МГц            (F_CPU = 4 000 000)
 *  Fuses:     LOW  = 0xA3, HIGH = 0x99
 *             (RC 4 МГц; BOOT 1024 words; SPIEN; JTAGEN)
 *  Тик:       TIMER2_OVF ≈ 961 Гц ≈ 1.04 мс  (F_CPU/64/65, TCNT2 += 0xBF)
 *  Интерфейс: UART 9600 8N1 (PD1/PD0) + 8-разр. дисплей на сдвиговых регистрах
 *
 *  Идентификация: 4326992685 V01R4,  1005098R-102,  B-794 BEKO
 *
 *  ВНИМАНИЕ. Это РЕКОНСТРУКЦИЯ, а не оригинальный исходник. Карта пинов,
 *  флаги, дерево вызовов и большинство порогов выверены по дизассемблеру,
 *  но побайтовое совпадение не гарантируется. Места, где логика спорна,
 *  помечены метками NOTE и BLANK.
 * ==========================================================================*/

#define F_CPU 4000000UL

#include <avr/io.h>
#include <avr/interrupt.h>
#include <avr/wdt.h>
#include <avr/eeprom.h>
#include <avr/pgmspace.h>
#include <stdint.h>
#include <stdbool.h>

/* ============================================================================
 *  КАРТА ПИНОВ  (сверено по init_hardware и ISR)
 * ==========================================================================*/
#define BTN_PORT        PINA
#define BTN_PIN         4      /* PA4 — вход опроса кнопок (PINA & 0x10)        */

#define DOOR1_PIN       4      /* PD4 — дверь 1 (PIND & 0x10)                    */
#define DOOR2_PIN       3      /* PD3 — дверь 2 (PIND & 0x08)                    */

#define COMPRESSOR_PIN  5      /* PD5 — компрессор (active LOW)                  */
#define RELAY_PD6_PIN   6      /* PD6 — реле                                     */

#define DAMPER_PIN      0      /* PB0 — заслонка / 2-я зона (active LOW)         */
#define RELAY_PB1_PIN   1      /* PB1 — реле                                     */
#define FAN_EVAP_PIN    2      /* PB2 — вентилятор испарителя (active LOW)       */
#define BUZZER_PIN      3      /* PB3 — буззер (OC0, Timer0 PWM)                 */
#define RELAY_PB4_PIN   4      /* PB4 — реле                                     */

#define DISP_CLK_PIN    0      /* PC0 — такт сдвига (16 бит за кадр) ≈ 78 кГц    */
#define DISP_DAT_PIN    1      /* PC1 — данные внутри тех же тактов              */
#define DISP_STRB_PIN   6      /* PC6 — строб через ключ T2: 0 на весь сдвиг     */
                               /*       (светодиоды погашены), 1 после 16-го     */
                               /*       такта; импульс на КАЖДУЮ фазу (961,5 Гц),*/
                               /*       низкий ≈200 мкс из 1040 мкс              */
#define DISP_PWR_PIN    7      /* PC7 — ключ T1: питание панели (активный низкий);*/
                               /*       пишется ОДИН раз (0x10C4), не бланк      */

/* ============================================================================
 *  БИТОВЫЕ ФЛАГИ
 * ==========================================================================*/

/* --- alarm_flags --- */
#define ALARM_SENSOR1       0x01
#define ALARM_SENSOR2       0x04
#define ALARM_SENSOR3       0x08
#define ALARM_SENSOR4       0x10
#define ALARM_COMP_OVERHEAT 0x40
#define ALARM_DEFROST_FAULT 0x80

/* --- defrost_flags --- */
#define DEFROST_SUPER_COOL  0x01   /* идёт режим Super Cool                  */
#define DEFROST_FAN_INHIBIT 0x02   /* запрет вентилятора испарителя          */
#define DEFROST_ACTIVE      0x04   /* мастер-флаг активной оттайки           */
#define DEFROST_HEATER      0x08   /* включён нагреватель (hot-gas)          */
#define DEFROST_EXIT_REQ    0x10   /* запрос выхода                          */
#define DEFROST_ECO         0x20   /* экономичный режим                      */
#define DEFROST_LOCK        0x40   /* блокировка (антицикл)                  */
#define DEFROST_SERVICE     0x80   /* сервисный / аварийный режим            */

/* --- cmd_flags --- */
#define CMD_COMP_INHIBIT    0x01   /* запрет компрессора                     */
#define CMD_DOOR_ALARM      0x40   /* сигнал открытой двери                  */
#define CMD_EEPROM_SAVE     0x80   /* запрос сохранения в EEPROM             */

/* --- task_flags --- */
#define TASK_SENSOR_SYNC    0x08
#define TASK_1S             0x10
#define TASK_BUTTONS        0x20
#define TASK_ADC_READY      0x40

/* --- event_flags --- */
#define EVENT_1S_TICK       0x01
#define EVENT_ALARM_BLINK   0x10

/* --- mode_state (SRAM 0x01BC) — флаги РЕЖИМОВ/СОСТОЯНИЙ, а НЕ «двери».
 *  ИСПРАВЛЕНО 25.12 (было `door_flags` / DOOR_*): тумблеры Super Cool/Freeze
 *  ставят ТОЛЬКО биты 0 и 5 (R 0x24C4/0x24DC), а дверная функция R 0x0C5A
 *  трогает лишь биты 1 (открыта любая), 3 (дверь №1), 4 (дверь №2). --- */
#define MODE_SUPER_COOL     0x01   /* активен Super Cool (ставит тумблер)    */
#define MODE_ANY_DOOR_OPEN  0x02   /* открыта хотя бы одна дверь             */
#define MODE_DEFROST        0x04   /* активна оттайка                        */
#define MODE_DOOR1_OPEN     0x08   /* дверь №1 открыта (по дебонсу)          */
#define MODE_DOOR2_OPEN     0x10   /* дверь №2 открыта (по дебонсу)          */
#define MODE_SUPER_FREEZE   0x20   /* активен Super Freeze (ставит тумблер)  */

/* --- output_state (активный НИЗКИЙ на пинах) --- */
#define OUT_COMPRESSOR      0x01   /* PD5 */
#define OUT_RELAY_PB4       0x02   /* PB4 */
#define OUT_RELAY_PB1       0x04   /* PB1 */
#define OUT_RELAY_PD6       0x08   /* PD6 */
#define OUT_FAN_EVAP        0x10   /* PB2 */
#define OUT_DAMPER          0x20   /* PB0 */

/* --- sensor_status --- */
#define SENSOR_STATUS_BIT0     0x01
#define SENSOR_STATUS_ADMUX    0x02
#define SENSOR_STATUS_FF_READY 0x04
#define SENSOR_VALID           0x08

/* --- sensor_valid_flags (валидность каналов при оттайке) --- */
#define SV_CH1  0x01
#define SV_CH2  0x02
#define SV_CH3  0x04
#define SV_CH4  0x08

/* ============================================================================
 *  ТАБЛИЦЫ ИЗ ПРОШИВКИ (значения взяты из дампа, см. ТАБЛИЦЫ_из_прошивки.md)
 * ==========================================================================*/

/* Таблица порогов FF (SRAM 0x00E5..0x00E9) — индекс = ff_temp_val (0..4) */
/* ПРАВКА 26.12: было 4 элемента {48 41 3D 39}; в образе R лента занимает 5 байт —
   пятый (0x05) реально читается при индексе >= 4 (R 0x1310, ветка lds 0x00FD),
   без него чтение уходило за границу таблицы. */
static const uint8_t ff_table[5] = { 0x48, 0x41, 0x3D, 0x39, 0x05 };

/* Ленты уставок морозильной камеры из SRAM-образа R, индекс = frz_temp_set (0..4):
 *   0x00EA: damper_lo = 86 86 86 86 86
 *   0x00EF: damper_hi = 88 88 88 88 88
 *   0x00F4: fan_lo    = 9B 95 90 89 03
 *   0x00F9: fan_hi    = 99 93 8E 87 05
 * В R пороги НЕ вычисляются арифметикой, а читаются из этих лент:
 *   R 0x16C6: ld r16,Z / sts 0x01D2 (ff);  R 0x1310: Z=0x0100+idx-7 / lds 0x00FD (fan_hi)
 *   индекс > 4 зажимается на последнем элементе (ветка lds 0x00FD = 5-й байт). */
/* ПРАВКА 26.12: было frz_temp_set - 12 / -7 / -22 / -17. При уставке 2 такая арифметика
   давала 246/251/236/241 (обёртка uint8 у отрицательных) — вентилятор и заслонка ходили
   по мусорным порогам. В R эти пороги не считаются вовсе — берутся готовыми из лент. */
static const uint8_t frz_damper_lo_table[5] = { 0x86, 0x86, 0x86, 0x86, 0x86 };
static const uint8_t frz_damper_hi_table[5] = { 0x88, 0x88, 0x88, 0x88, 0x88 };
static const uint8_t frz_fan_lo_table[5]    = { 0x9B, 0x95, 0x90, 0x89, 0x03 };
static const uint8_t frz_fan_hi_table[5]    = { 0x99, 0x93, 0x8E, 0x87, 0x05 };

/* Выбор элемента 5-элементной ленты с зажимом на последнем */
/* ПРАВКА 26.12: функция добавлена; раньше индекс маскировался (& 0x03) или шёл
   в арифметику, и при уставке >= 4 смысл терялся. В R ветка чтения последнего
   байта ленты (lds 0x00FD) — это именно зажим: всё, что больше 4, даёт 5-й элемент. */
static uint8_t ladder5(const uint8_t *tbl, uint8_t idx)
{
    return tbl[idx > 4 ? 4 : idx];
}

/* Маски мигания аварии (SRAM 0x013F..0x0146, one-hot) */
static const uint8_t blink_masks[8] = {
    0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80
};

/* Значения ADMUX для порядка сканирования (SRAM 0x00FE..0x0101, flash 0x3B26).
   ВНИМАНИЕ: это НЕ 0,1,2,3! В дампе лежит 61 62 63 60, т.е. АЦП переключается по
   каналам ADC1, ADC2, ADC3, ADC0 (байт = 0x60 | REFS=01(AVCC) | ADLAR=1 | MUX).
   Выборка попадает в накопитель ДО переключения ADMUX (R 0x38CC..0x391C):
   сначала add в acc[0x01AC] (SRAM 0x01AE+2*m), потом inc 0x01AC (со сбросом и
   счётом прогонов 0x01AD), и только затем out 0x07 = table[0x01AC].
   Значит acc[m] набирает канал table[m], т.е. РОТАЦИЮ ADC1,ADC2,ADC3,ADC0:
   m=0 -> ADC1, m=1 -> ADC2, m=2 -> ADC3, m=3 -> ADC0.
   Обработчик фильтра кладёт среднее acc[m] ровно в 0x00C5+m
   (R 0x0B6A..0x0B78 без флага синхронизации и R 0x0B8C..0x0BB0 с фильтром
   +-1: Z = 0x00C5 + 0x01A2). Значит ячейки SRAM привязаны к каналам так:
     acc[0] / SRAM 0x00C5 = ADC1 = PA1 = вывод 36 -> оттайка МК   = sensor4_raw
     acc[1] / SRAM 0x00C6 = ADC2 = PA2 = вывод 35 -> воздух МК    = sensor1_raw
     acc[2] / SRAM 0x00C7 = ADC3 = PA3 = вывод 34 -> воздух ХК    = sensor3_raw
     acc[3] / SRAM 0x00C8 = ADC0 = PA0 = вывод 37 -> испарит. ХК  = sensor2_raw
   ПРОВЕРЕНО ЗАМЕРОМ в simavr 26.12 (p58/p71: адрес анкера R 0x39E8, прямой
   замер ADMUX->ADCH->накопитель): поданный код канала 0x30/0x60/0x90/0xC0
   (adc0_0..adc0_3) оседает в слотах 3/0/1/2, т.е. слот m <- канал (1,2,3,0)[m].
   Прежняя запись «таблица 1,2,3,0 даёт ротацию, которая отменяется выборкой»
   (и ссылка на p20_adcmap.py) -- ОШИБКА: p20 сравнивал один и тот же слот у R
   и у реконструкции, что ротацию не различает. Роли ячеек доказаны КОДОМ
   ПОТРЕБИТЕЛЕЙ в R:
     0x00C5: 0x1E04/0x1E08 (cpi 0x9F), 0x1CEC/0x1778 (cpi 0x4B) -- оттайка МК;
     0x00C6: 0x1B66 (cpi 0x30, выход Super Cool), 0x0498 (cpi 0x6F, перегрев)
             и 0x0430 (аварийный бит 0x01 в 0x00BC);
     0x00C7: 0x1BAC/0x0926 (cpi 0x85, выход Super Freeze), 0x1266 (порог
             заслонки 0x01D3), 0x1962 (вентилятор 0x01D6), 0x0468 (бит 0x08);
     0x00C8: блоки cpi 0x8A (+3.0 C, испаритель ХК) и 0x0450 (бит 0x04).
   Раньше в process_adc_filters стояла привязка sensorN_raw = sf[N], из-за чего
   sensor2_raw и sensor3_raw читали чужой канал (воздух ХК <-> испаритель ХК). */
static const uint8_t adc_channel_table[4] = { 0x61, 0x62, 0x63, 0x60 };

/* ----------------------------------------------------------------------------
 *  ОБРАЗ ИНИЦИАЛИЗИРОВАННЫХ ДАННЫХ ИЗ ПЗУ (копия ROM оригинала)
 *
 *  В оригинале (ALASKA_V0_R6) штатный стартап копирует образ из ПЗУ в SRAM
 *  по двум дескрипторам таблицы R 0x3ABC (драйвер R 0x3A86):
 *     len=0x101  dst=0x00A0  src=0x3AC8   -> КОПИРОВАНИЕ (цикл lpm/st, R 0x3A72)
 *     len=0x8C   dst=0x01A1  src=0x0000   -> ОБНУЛЕНИЕ (.bss, R 0x3A6A: ldi r18,0)
 *  Т.е. реально копируются только 257 байт ROM 0x3AC8..0x3BC8 ->
 *  SRAM 0x00A0..0x01A0 (правило: SRAM = 0x00A0 + (ROM - 0x3AC8)),
 *  а хвост SRAM 0x01A1..0x022C стартап ОБНУЛЯЕТ.
 *
 *  БЫЛО (закомментировано, дефект разбора): дескриптор №2 читался как
 *     len=0x8C   dst=0x01A1  src=0x3BC9
 *  и образ считался непрерывным: 397 байт ROM 0x3AC8..0x3C54 -> SRAM
 *  0x00A0..0x022C. Тогда 0xFF стёртого флеша (ПЗУ 0x3BC9…) попадали в SRAM
 *  как «начальные значения» (см. alarm_blink_toggle в init_sram_defaults()).
 *  ПОЧЕМУ исправлено: байты таблицы по дампу R — 01 01 A0 00 C8 3A | 8C 00 A1 01
 *  00 00 (dst=0x01A1, src=0x0000), а драйвер R 0x3A86 при src==0 уходит в цикл
 *  обнуления R 0x3A6A. Проверено 25.12.2026 по Arcelik ALASKA_V0_R6.bin.
 *
 *  Здесь хранится только копируемая часть (257 байт, PROGMEM); она побайтово
 *  равна дампу R на диапазоне ROM 0x3AC8..0x3BC8 (проверено скриптом).
 *
 *  Ключевые смещения от базы 0x00A0:
 *     +0x24 (36)  = 0x00C4 = 02
 *     +0x34 (52)  = 0x00D4 = 03, 0x00D5 = 04, 0x00D6 = 02
 *     +0x37 (55)  = disp_seg[0..7] = 1F 1F 1E 1F 1F 1F 1F 1F
 *     +0x3F (63)  = alarm_blink_phase = 0x1A
 *     +0x40 (64)  = лесенка уставок МК №1 (49 42 3E 3A)
 *     +0x45 (69)  = лесенка МК №2 (48 41 3D 39) = ff_table
 *     +0x54 (84)  = лесенка уставок ХК №1 (9B 95 90 89)
 *     +0x59 (89)  = лесенка ХК №2 (99 93 8E 87)
 *     +0x5E (94)  = таблица каналов АЦП (61 62 63 60)
 *     +0x62 (98)  = таблица код АЦП <-> температура (60 Б, 0x27..0xCA)
 *     +0x9F (159) = маски мигания (01 02 04 08 10 20 40 80)
 *     +0xAD (173) = таблица указателей на переменные SRAM (42 слова)
 * ------------------------------------------------------------------------- */
/* ИСПРАВЛЕНО 25.12.2026: было [397] с 0xFF-хвостом стёртого флеша (см. БЫЛО
 * в комментарии выше). В R копируются только 257 байт ROM 0x3AC8..0x3BC8. */
static const uint8_t rom_init_image[257] PROGMEM = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  /* 0x00A0 */
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  /* 0x00A8 */
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  /* 0x00B0 */
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  /* 0x00B8 */
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,  /* 0x00C0 */
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  /* 0x00C8 */
    0x00, 0x00, 0x00, 0x00, 0x03, 0x04, 0x02, 0x1F,  /* 0x00D0 */
    0x1F, 0x1E, 0x1F, 0x1F, 0x1F, 0x1F, 0x1F, 0x1A,  /* 0x00D8 */
    0x49, 0x42, 0x3E, 0x3A, 0x03, 0x48, 0x41, 0x3D,  /* 0x00E0 */
    0x39, 0x05, 0x86, 0x86, 0x86, 0x86, 0x86, 0x88,  /* 0x00E8 */
    0x88, 0x88, 0x88, 0x88, 0x9B, 0x95, 0x90, 0x89,  /* 0x00F0 */
    0x03, 0x99, 0x93, 0x8E, 0x87, 0x05, 0x61, 0x62,  /* 0x00F8 */
    0x63, 0x60, 0x27, 0x2A, 0x2C, 0x2E, 0x30, 0x33,  /* 0x0100 */
    0x35, 0x38, 0x3B, 0x3D, 0x40, 0x43, 0x46, 0x49,  /* 0x0108 */
    0x4C, 0x4F, 0x52, 0x55, 0x58, 0x5C, 0x5F, 0x62,  /* 0x0110 */
    0x65, 0x69, 0x6C, 0x6F, 0x72, 0x76, 0x79, 0x7C,  /* 0x0118 */
    0x7F, 0x83, 0x86, 0x89, 0x8C, 0x8F, 0x92, 0x95,  /* 0x0120 */
    0x98, 0x9B, 0x9E, 0xA1, 0xA4, 0xA6, 0xA9, 0xAC,  /* 0x0128 */
    0xAE, 0xB1, 0xB3, 0xB6, 0xB8, 0xBA, 0xBD, 0xBF,  /* 0x0130 */
    0xC2, 0xC4, 0xC5, 0xC8, 0xC9, 0xCA, 0xFF, 0x01,  /* 0x0138 */
    0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x2A,  /* 0x0140 */
    0x02, 0x01, 0x0F, 0x00, 0x00, 0xD1, 0x00, 0xC3,  /* 0x0148 */
    0x00, 0xC7, 0x00, 0xC8, 0x00, 0xC6, 0x00, 0xC5,  /* 0x0150 */
    0x00, 0xC2, 0x00, 0xD1, 0x01, 0xD2, 0x01, 0xD3,  /* 0x0158 */
    0x01, 0xD4, 0x01, 0xD5, 0x01, 0xD6, 0x01, 0xBC,  /* 0x0160 */
    0x00, 0x20, 0x02, 0xDF, 0x00, 0xDB, 0x01, 0xBC,  /* 0x0168 */
    0x01, 0xE3, 0x01, 0xD6, 0x00, 0xE7, 0x01, 0xCD,  /* 0x0170 */
    0x00, 0xE4, 0x01, 0xBE, 0x00, 0xF1, 0x01, 0xC6,  /* 0x0178 */
    0x01, 0xDA, 0x01, 0xDC, 0x01, 0xD9, 0x01, 0xED,  /* 0x0180 */
    0x01, 0xE8, 0x01, 0xE9, 0x01, 0xEA, 0x01, 0xEC,  /* 0x0188 */
    0x01, 0xD0, 0x01, 0xD4, 0x00, 0xD5, 0x00, 0xBD,  /* 0x0190 */
    0x00, 0xDF, 0x01, 0xE1, 0x01, 0xDD, 0x01, 0x29,  /* 0x0198 */
    0x02,                                 /* 0x01A0 — последний КОПИРУЕМЫЙ байт R */
    /* БЫЛО (закомментировано, дефект разбора): далее в образе лежали 140 байт
     * 0xFF (SRAM 0x01A1..0x022C — стёртый флеш ПЗУ 0x3BC9…). В R эти байты НЕ
     * копируются: область обнуляется стартапом (дескриптор №2), поэтому
     * 0xFF-хвост из образа удалён. */
};

/* ============================================================================
 *  ГЛОБАЛЬНОЕ СОСТОЯНИЕ (SRAM ATmega16)
 * ==========================================================================*/

/* --- Кнопки --- */
static volatile uint32_t btn_hold_cnt[6];   /* обычные счётчики ключей: R 0x00A0..0x00B4 */
static volatile uint32_t btn_mode_cnt_a0;   /* счётчик режима ключа 0x00A0 — R 0x0213 */
static volatile uint32_t btn_mode_cnt_a4;   /* счётчик режима ключа 0x00A4 — R 0x0217 */

/* --- Главные флаги --- */
static volatile uint8_t event_flags;
static volatile uint8_t task_flags;
static volatile uint8_t cmd_flags;
static volatile uint8_t mode_flags;
static volatile uint8_t alarm_flags;
static volatile uint8_t state_flags;
static volatile uint8_t defrost_flags;
static volatile uint8_t service_flags;
static volatile uint8_t sensor_status;

/* --- Уставки и температуры --- */
static volatile uint8_t ff_temp_set;
static volatile uint8_t ff_temp_val;      /* 0..3 */
static volatile uint8_t frz_temp_set;
static volatile uint8_t frz_temp_val;

/* --- Сырые значения 4 датчиков (ADC), в порядке опроса (см. adc_channel_table) --- */
static volatile uint8_t sensor1_raw;
static volatile uint8_t sensor2_raw;
static volatile uint8_t sensor3_raw;
static volatile uint8_t sensor4_raw;

/* --- Счётчики работы --- */
static volatile uint8_t work_minutes;
static volatile uint8_t save_cycle_cnt;
static volatile uint8_t defrost_retry_cnt;   /* число неудачных оттаек      */
static volatile uint8_t cfg_val_19;          /* 0x00CC: значение EEPROM[0x19] */
static volatile uint8_t defrost_counter;     /* счётчик таймера оттайки     */
static volatile uint8_t reset_state_flag;
static volatile uint8_t test_timer;          /* R 0x00CF: отсчёт сервисного теста
                                            * (перезаряжается в 0x1E, убывает 1 раз/с,
                                            * по нулю → service_flags |= 0x08) */
static volatile uint8_t test_step;
/* R 0x01CF: тики НЕИЗМЕННОГО кода режима (насыщение на 0xFF, порог 0x21 в
 * предварительном блоке диспетчера). Прирастает 1 раз на вызов обработчика
 * кнопок, т.е. на цикл опроса АЦП (~4,2 мс; замер в simavr: 249 инкрементов
 * за 1,04 с). Раньше этот счётчик был слит с test_timer (0x00CF): сброс
 * удержания обнулял 30-тиковый отсчёт сервисного теста. Стартует нулём
 * (SRAM 0x01A1…0x022C стартап R обнуляет дескриптором №2). */
static volatile uint8_t btn_hold_tick;
static volatile uint8_t output_state;

static volatile uint8_t wdt_timeout_cnt;
static volatile uint8_t wdt_clear_flag;
static volatile uint8_t timing_param_1;
static volatile uint8_t timing_param_2;
static volatile uint8_t defrost_flag_2;

/* --- Буфер дисплея --- */
static volatile uint8_t disp_seg[8];

/* --- Пороговые переменные оттайки и дисплея --- */
static volatile uint8_t ff_thr_lo, ff_thr_hi;          /* было disp_temp_lo/hi */
static volatile uint8_t frz_damper_lo, frz_damper_hi;  /* 0x01D3 / 0x01D4     */
static volatile uint8_t frz_fan_lo, frz_fan_hi;        /* 0x01D5 / 0x01D6     */
static volatile uint8_t frz_exit_thr;                  /* 0x01D7              */
static volatile uint8_t defrost_work_state;            /* 0x01C6              */

/* --- Таймеры мигания аварии (быв. door_toggle/alarm_timer) --- */
static volatile uint8_t alarm_blink_phase;    /* 0x00DF */
static volatile uint8_t alarm_blink_toggle;   /* 0x0220 */

/* --- ADC --- */
static volatile uint8_t adc_ch_idx;
static volatile uint8_t adc_ch_prev;
static volatile uint8_t adc_scan_state;
static volatile uint8_t adc_temp_val;
static volatile uint8_t alarm_mask_copy;
static volatile uint16_t adc_acc[4];          /* накопители каналов          */
static volatile uint8_t sensor_filtered[4];   /* отфильтрованные значения    */
static volatile uint8_t test_sensor[4];

/* --- Тики и таймеры --- */
static volatile uint8_t tick_10;
static volatile uint8_t tick_100;
static volatile uint8_t sec_cnt;
static volatile uint8_t min_cnt;
static volatile uint8_t high_temp_cnt;
static volatile uint8_t high_temp_mute;
static volatile uint8_t temp_alarm_delay;
static volatile uint8_t alarm_blink_idx;

/* --- Датчики / двери --- */
static volatile uint8_t door1_debounce;
static volatile uint8_t door2_debounce;
static volatile uint8_t mode_state;
static volatile uint8_t status_flags_2;
static volatile uint8_t door_open_timer;
static volatile uint8_t door_closed_flag;

/* --- Таймеры дверей / компрессора --- */
static volatile uint8_t  door_close_cnt1;
static volatile uint8_t  door_close_cnt2;
static volatile uint8_t  door_close_cnt3;
static volatile uint8_t  door_close_cnt4;

/* --- 16-битные таймеры --- */
static volatile uint16_t delay_cnt16;
static volatile uint16_t timer_16_a;
static volatile uint16_t timer_16_b;
static volatile uint16_t timer_16_c;
static volatile uint16_t timer_16_d;
static volatile uint16_t uptime_16;
static volatile uint16_t comp_timer_16;
static volatile uint16_t timer_16_comp;
static volatile uint8_t  uptime_lo;
static volatile uint8_t  uptime_hi;

/* --- Таймеры стадий оттайки --- */
static volatile uint8_t defrost_tmr1;
static volatile uint8_t defrost_tmr2;
static volatile uint8_t defrost_tmr3;
static volatile uint8_t defrost_tmr4;
static volatile uint8_t defrost_tmr5;
static volatile uint8_t defrost_lock_cnt;
static volatile uint8_t defrost_delay_cnt;
static volatile uint8_t precool_time_val;
static volatile uint8_t stage_timeout_val;
static volatile uint8_t defrost_accum_min;
static volatile uint8_t heating_time_cnt;
static volatile uint8_t comp_run_min;
static volatile uint8_t comp_off_timer;
static volatile uint8_t comp_timer_lo;

/* --- Кнопки: антидребезг и состояние --- */
static volatile uint8_t btn_edge_flags;
static volatile uint8_t btn_latch_flags;
/* --- Код режима (R 0x01F3 / 0x01F2) и счётчик удержания режима (R 0x01C2) ---
 * mode_code вычисляется в button_mode_update() (R 0x2B88…0x2DCA, вызов — в
 * хвосте формирователя образа индикации, R 0x2B82) и потребляется диспетчером
 * в handle_button_events() (R 0x20A8…0x21D8). Оба байта стартап обнуляет. */
static volatile uint8_t mode_code;        /* R 0x01F3: 0/1/3/5/8/9               */
static volatile uint8_t mode_code_prev;   /* R 0x01F2: код на предыдущем вызове  */
/* Счётчик удержания режима R 0x01C2 в реконструкции назван start_delay_15
 * (объявлен выше, стр. ~397): он же обнуляется ветвями диспетчера кода
 * режима (R 0x210E…0x21AE), он же растёт в минутном тике (R 0x7E2-0x7F8)
 * и по нему ставится SENSOR_VALID (R 0x1BD8). Отдельная переменная не нужна. */
static volatile uint8_t btn_sm_state;
static volatile uint8_t btn_adc_mux;
static volatile uint8_t btn_scan_lo;
static volatile uint8_t btn_scan_hi;
static volatile uint8_t btn_state[6];
static volatile uint8_t btn1_hold_timer;
static volatile uint8_t btn2_hold_timer;

/* --- Сервисный режим --- */
static volatile uint8_t test_submode;
static volatile uint8_t test_elapsed;
static volatile uint8_t test_hold_cnt;
static volatile uint8_t test_init_flags;
static volatile uint8_t flags_0202;

/* --- Прочее --- */
static volatile uint8_t comp_flags;
static volatile uint8_t timer_flags;
static volatile uint8_t start_delay_15;
static volatile uint8_t sensor_valid_flags;
static volatile uint8_t buzzer_timer;
static volatile uint8_t periodic_flags;
static volatile uint8_t scan_enable_flag;
static volatile uint8_t countdown_flag;
static volatile uint8_t countdown_val;

/* --- Буззер (state machine) --- */
static volatile uint8_t beep_on_cnt;
static volatile uint8_t beep_off_cnt;
static volatile uint8_t beep_on_saved;
static volatile uint8_t beep_off_saved;
static volatile uint8_t beep_repeats;

/* --- UART / протокол --- */
static volatile uint8_t uart_rx_byte;
static volatile uint8_t proto_rx_byte;
static volatile uint8_t proto_state;
static volatile uint8_t proto_cnt_a;
static volatile uint8_t proto_cnt_b;
static volatile uint8_t proto_cnt_c;
static volatile uint8_t proto_cnt_d;
static volatile uint8_t spi_byte_cnt;
static volatile uint8_t proto_last_byte;
static volatile uint8_t proto_tick_snap;
static volatile uint8_t proto_buf[16];
static volatile uint8_t proto_tx_buf[8];

/* ============================================================================
 *  ПРОТОТИПЫ
 * ==========================================================================*/
static void     watchdog_reset(void);
static void     delay_ms(uint16_t ms) __attribute__((unused));
static uint8_t  eeprom_read(uint8_t addr);
static void     eeprom_write(uint8_t addr, uint8_t val);

static void     disp_output_16(uint8_t lo, uint8_t hi);
static void     button_scan_poll(uint8_t idx);
static void     buzzer_beep(uint8_t on_10ms, uint8_t off_10ms, uint8_t repeats);
static void     buzzer_update_state(void);

static void     init_hardware(void);
static void     init_sram_defaults(void);

static void     power_on_startup_sequence(void);
static void     control_damper_or_second_zone(void);
static void     control_evaporator_fan(void);
static void     control_compressor(void);
static void     emergency_compressor_cycle(void);
static void     check_super_cool_timer(void);
static void     check_super_freeze_timer(void);
static void     check_defrost_start_conditions(void);
static void     defrost_heating_phase(void);
static void     defrost_drip_phase(void);
static void     defrost_exit_to_normal(void);
static void     update_eco_mode_flag(void);
static void     update_compressor_delay_flag(void);
static void     control_condenser_fan_or_valve(void);

static void     check_door_switches(void);
static void     check_sensors_and_errors(void);
static void     update_timers_1sec(void);
static void     process_adc_filters(void);
static void     handle_button_events(void);
static void     button_mode_update(void);  /* R 0x2B88…0x2DCA: выбор кода режима */
static void     update_display_leds(void);
static void     run_service_test_mode(void);
static void     display_service_sensor_value(uint8_t v);

static void     uart_service_protocol(void);
static void     uart_rx_isr(void);

/* ============================================================================
 *  НИЗКОУРОВНЕВЫЕ ХЕЛПЕРЫ
 * ==========================================================================*/

static void watchdog_reset(void)
{
    wdt_reset();
}

static void delay_ms(uint16_t ms)
{
    /* В прошивке — пустой цикл (thunk_FUN_code_1832). Точная длительность
       некритична: используется только как пауза между шагами ADC. */
    while (ms--) {
        __asm__ volatile ("nop\n nop\n nop\n nop");
    }
}

/* EEPROM: ATmega16, регистры EECR/EEDR/EEAR (чтение EERE, запись EEMWE|EEWE) */
static uint8_t eeprom_read(uint8_t addr)
{
    while (EECR & (1 << EEWE)) { }
    EEAR = addr;
    EECR |= (1 << EERE);
    return EEDR;
}

static void eeprom_write(uint8_t addr, uint8_t val)
{
    uint8_t sreg;

    while (EECR & (1 << EEWE)) { }
    EEAR = addr;
    EEDR = val;

    /* По даташиту EEWE нужно выставить в пределах 4 тактов после EEMWE,
     * иначе флаг гаснет и запись не стартует. Поэтому пару EEMWE/EEWE
     * выполняем атомарно (как это делает и avr-libc). */
    sreg = SREG;
    cli();
    EECR |= (1 << EEMWE);   /* master write enable */
    EECR |= (1 << EEWE);    /* start write         */
    SREG = sreg;
}

/* ============================================================================
 *  ДИСПЛЕЙ: вывод 16 бит через PC0(такт)/PC1(данные)/PC6(строб), PC7(питание)
 *  Порядок — LSB-first: сначала байт столбцов (0x020A), затем байт стробов
 *  строки (0x0209). PC6 = 0 на всё время сдвига (≈200 мкс), затем 1; строб
 *  идёт КАЖДУЮ фазу (961,5 Гц), а не «раз за кадр». Защёлка RCK или
 *  бланкирование — решается схемой панели, см. ПРОТОКОЛ_дисплея_панели.md §5.
 * ==========================================================================*/
static void disp_output_16(uint8_t lo, uint8_t hi)
{
    PORTC &= ~(1 << DISP_STRB_PIN);

    for (uint8_t i = 0; i < 8; i++) {
        if (lo & (1 << i)) PORTC |=  (1 << DISP_DAT_PIN);
        else               PORTC &= ~(1 << DISP_DAT_PIN);
        PORTC |=  (1 << DISP_CLK_PIN);
        PORTC &= ~(1 << DISP_CLK_PIN);
    }
    for (uint8_t i = 0; i < 8; i++) {
        if (hi & (1 << i)) PORTC |=  (1 << DISP_DAT_PIN);
        else               PORTC &= ~(1 << DISP_DAT_PIN);
        PORTC |=  (1 << DISP_CLK_PIN);
        PORTC &= ~(1 << DISP_CLK_PIN);
    }

    PORTC |= (1 << DISP_STRB_PIN);

    /* R@0x3858..0x385A: после сдвига ДАННЫЕ и ТАКТ опускаются в 0.
     * Без этого на PC1 (данные) остаётся последний сдвинутый бит (в R там
     * всегда 0, на замерах simavr recon давал PORTC=0x7E против R 0x7C).
     * Внутрисхемно для панели неважно, но побитовое совпадение шины — да. */
    PORTC &= ~(1 << DISP_DAT_PIN);
    PORTC &= ~(1 << DISP_CLK_PIN);
}

/* ============================================================================
 *  БУЗЗЕР  (PB3 = OC0, Timer0 Fast PWM)
 *   TCCR0 = 0x6A -> PWM ON  (Fast PWM, clk/8, non-inverting)
 *   OCR0  = 0xBF -> скважность ≈ 75%
 *   TCCR0 = 0x68 -> Timer0 остановлен (тишина)
 *   F_CPU=4МГц -> 500 кГц / 256 ≈ 1.95 кГц
 *  Аргументы: on_10ms / off_10ms — длительности фаз в тиках по 10 мс,
 *             repeats — число повторов цикла ON+OFF.
 * ==========================================================================*/
static void buzzer_beep(uint8_t on_10ms, uint8_t off_10ms, uint8_t repeats)
{
    beep_on_cnt   = on_10ms;
    beep_off_cnt  = off_10ms;
    beep_on_saved = on_10ms;
    beep_off_saved = off_10ms;
    beep_repeats  = repeats;

    TCCR0 = 0x6A;   /* Fast PWM, clk/8, non-inverting  */
    OCR0  = 0xBF;   /* duty 75%                        */
}

static void buzzer_update_state(void)
{
    if (TCCR0 == 0x6A) {                 /* фаза звука завершена */
        if (beep_on_cnt == 0) {
            TCCR0 = 0x68;                /* тишина               */
            if (beep_repeats != 0) beep_repeats--;
        }
    }
    if (TCCR0 == 0x68) {                 /* фаза паузы завершена */
        if (beep_off_cnt == 0) {
            if (beep_repeats != 0) {
                buzzer_beep(beep_on_saved, beep_off_saved, beep_repeats);
            }
        }
    }
}

/* ============================================================================
 *  ОПРОС КНОПОК (из ISR).
 *
 *  ПРАВКА 27.12.2026: было — `1<<idx` для всех шагов и счётчики по индексу
 *  развёртки (btn_hold_cnt[0..5], aux 6/7); почему — в R ветвь шага развёртки
 *  привязана к КЛЮЧУ матрицы, а не к индексу 1:1 (ветви R 0x3106 (шаг 0x7F),
 *  R 0x32B6 (0xBF), R 0x3470 (0xDF), R 0x362A (0xEF); шаги R 0xF7/0xFB/0xFD/
 *  0xFE — R 0x37DC/0x37E8/0x37F4/0x30FA — логики ключей не содержат), и у
 *  каждого ключа два счётчика: обычный (набор R 0x00A0..0x00B4) и «счётчик
 *  режима» (набор R 0x0213/0x0217), который R увеличивает только при
 *  (0x00BD.1 | 0x00C0.3) — R 0x311A/0x32CA/0x3484/0x363E.
 *
 *  idx — шаг развёртки, соответствует значению R 0x0209; ключи и счётчики:
 *    idx 0 (R 0xBF): обычный счётчик 0x00A4, счётчик режима R 0x0217
 *    idx 1 (R 0xDF): обычный счётчик 0x00AC, счётчик режима он же 0x00B4
 *    idx 2 (R 0xEF): обычный счётчик 0x00A8, счётчик режима он же 0x00B0
 *    idx 3..6 (R 0xF7/0xFB/0xFD/0xFE): ключей нет
 *    idx 7 (R 0x7F): обычный счётчик 0x00A0, счётчик режима R 0x0213
 *  Пары по перекрёстной проверке «счётчик соседа == 0»: (0x00A0, 0x00A4) и
 *  (0x00A8, 0x00AC).
 * ==========================================================================*/

/* Блоки 1..4 ветви ключа со «счётчиком режима» (R 0x310A..0x3134,
 * 0x32B6..0x32E4 — ключи 0x00A0/0x00A4; R 0x3470..0x34F4, 0x362A..0x36AE —
 * ключи 0x00B4/0x00B0). b — указатель на счётчик режима. */
static void btn_branch_press(volatile uint32_t *b)
{
    if (BTN_PORT & (1 << BTN_PIN)) {                       /* нажато */
        if ((state_flags & 0x02) || (sensor_status & SENSOR_VALID)) {
            if (*b != 0xFFFFFFFFUL) (*b)++;                /* блок 1 */
            /* блок 2: запрос писка (R 0x34A0..0x34F0 — 0x00B4, R 0x365E..0x36AE) */
            if ((state_flags & 0x02) && (cmd_flags & CMD_DOOR_ALARM) && *b >= 0x10) {
                btn_latch_flags |= 0x40;                   /* R 0x34D0: 0x01F5 |= 0x40 */
                cmd_flags       &= (uint8_t)~CMD_DOOR_ALARM;  /* снятие 0x00BA.6 */
                *b = 0;
                buzzer_beep(0x0F, 0x00, 0x00);             /* R 0x34EE: call 0x1FF0 */
            }
            /* блок 3: сброс уставки 0x01C2 (R 0x34F6..0x3522, R 0x36B8..0x36EA) */
            else if ((sensor_status & SENSOR_VALID) && *b >= 0x10) {
                start_delay_15 = 0;                        /* R 0x351A/0x36D4 */
                buzzer_beep(0x0F, 0x00, 0x00);
            }
        }
    } else {
        *b = 0;                                            /* блок 4: отпущено */
    }
}

/* Блок 5 + обработчик события ключа с обычным счётчиком.
 * k — индекс в btn_hold_cnt[]: 0 -> 0x00A0, 1 -> 0x00A4, 2 -> 0x00A8,
 * 3 -> 0x00AC. R: 0x31FE..0x32AA (k=0), 0x33AE..0x3464 (k=1),
 * 0x3722..0x37D0 (k=2), 0x3568..0x361E (k=3). */
static void btn_key_event(uint8_t k)
{
    volatile uint32_t *cnt = &btn_hold_cnt[k];
    bool ok;

    /* снятие «своего» бита защёлки — первая операция обработчика в R */
    switch (k) {
    case 0:  btn_edge_flags  &= (uint8_t)~0x80; break;     /* R 0x3204: 0x01F4 &= 0x7F */
    case 1:  btn_latch_flags &= (uint8_t)~0x02; break;     /* R 0x33B4: 0x01F5 &= 0xFD */
    case 2:  btn_latch_flags &= (uint8_t)~0x01; break;     /* R 0x3728: 0x01F5 &= 0xFE */
    default: btn_edge_flags  &= (uint8_t)~0x40; break;     /* R 0x356E: 0x01F4 &= 0xBF */
    }

    /* общий гейт выпуска события: R 0x3208/0x3210/0x3224/0x322E и аналоги */
    ok = !(periodic_flags & 0x04) && !(sensor_status & SENSOR_VALID) &&
         (*cnt >= 0x10) && !(state_flags & 0x02);
    if (ok && (k == 0 || k == 1) && (sensor_status & 0x01))
        ok = false;                                        /* R 0x3236/0x33E0 */
    if (ok && k == 3 && (periodic_flags & 0x20))
        ok = false;                                        /* R 0x35A0 */
    if (ok) {                                   /* «счётчик соседа по паре == 0» */
        uint8_t nb = (uint8_t)((k & 1) ? (k - 1) : (k + 1));
        if (btn_hold_cnt[nb] != 0) ok = false;             /* R 0x323E/0x33EE/0x375A/0x35A8 */
    }

    if (ok) {
        buzzer_beep(0x0F, 0x00, 0x00);                     /* R 0x3258/0x3408/0x3774/0x35C2 */
        switch (k) {
        case 0:                                            /* R 0x326C-0x3274 */
            if (!(cmd_flags & CMD_DOOR_ALARM)) btn_edge_flags |= 0x84;
            break;
        case 1:                                            /* R 0x3420-0x342C */
            if (!(cmd_flags & CMD_DOOR_ALARM)) {
                btn_edge_flags  |= 0x10;
                btn_latch_flags |= 0x02;
            }
            break;
        case 2:                                            /* R 0x378E-0x3798 */
            if (!(cmd_flags & CMD_DOOR_ALARM)) {
                btn_edge_flags  |= 0x08;
                btn_latch_flags |= 0x01;
            }
            break;
        default:                                           /* R 0x35D6-0x35DE */
            if (!(cmd_flags & CMD_DOOR_ALARM)) btn_edge_flags |= 0x42;
            break;
        }
        if (cmd_flags & CMD_DOOR_ALARM) {                   /* рукопожатие 0x00BA.6 */
            btn_latch_flags |= 0x40;  /* R 0x3276/0x3430/0x37A0/0x35E0 */
            cmd_flags       &= (uint8_t)~CMD_DOOR_ALARM;
        }
    }

    /* сброс счётчика ключа и побочных флагов шага — на всех путях обработчика */
    *cnt = 0;                                    /* R 0x3292/0x344C/0x3602/0x37B8 */
    switch (k) {
    case 0:  sensor_status  &= (uint8_t)~0x01; break;      /* R 0x32A0: 0x00C0.0 */
    case 1:  periodic_flags &= (uint8_t)~0x80; break;      /* R 0x345A: 0x0221.7 */
    case 2:  periodic_flags &= (uint8_t)~0x10; break;      /* R 0x37C6: 0x0221.4 */
    default:                                               /* R 0x360A/0x3614 */
        service_flags  &= (uint8_t)~0x10;                  /* 0x00BF.4 */
        periodic_flags &= (uint8_t)~0x20;                  /* 0x0221.5 */
        break;
    }
}

static void button_scan_poll(uint8_t idx)
{
    bool pressed = (BTN_PORT & (1 << BTN_PIN)) != 0;
    /* блок 5 срабатывает только при нажатии без гейтов режима */
    bool plain   = pressed && !(state_flags & 0x02) && !(sensor_status & SENSOR_VALID);

    switch (idx) {
    case 0:                                    /* R 0x32B6: ключ 0x00A4 */
        btn_branch_press(&btn_mode_cnt_a4);    /* блоки 1..4, счётчик R 0x0217 */
        if (plain) { if (btn_hold_cnt[1] != 0xFFFFFFFFUL) btn_hold_cnt[1]++; }
        else       btn_key_event(1);           /* R 0x337C: блок 5 / обработчик */
        break;

    case 1:                                    /* R 0x3470: ключи 0x00B4 и 0x00AC */
        btn_branch_press(&btn_hold_cnt[5]);    /* блоки 1..4, счётчик R 0x00B4 */
        if (plain) { if (btn_hold_cnt[3] != 0xFFFFFFFFUL) btn_hold_cnt[3]++; }
        else       btn_key_event(3);           /* R 0x3536: блок 5 / обработчик */
        break;

    case 2:                                    /* R 0x362A: ключи 0x00B0 и 0x00A8 */
        btn_branch_press(&btn_hold_cnt[4]);    /* блоки 1..4, счётчик R 0x00B0 */
        if (plain) { if (btn_hold_cnt[2] != 0xFFFFFFFFUL) btn_hold_cnt[2]++; }
        else       btn_key_event(2);           /* R 0x36F0: блок 5 / обработчик */
        break;

    case 7:                                    /* R 0x3106: ключ 0x00A0 */
        btn_branch_press(&btn_mode_cnt_a0);    /* блоки 1..4, счётчик R 0x0213 */
        if (plain) { if (btn_hold_cnt[0] != 0xFFFFFFFFUL) btn_hold_cnt[0]++; }
        else       btn_key_event(0);           /* R 0x31CC: блок 5 / обработчик */
        break;

    default:                                   /* R 0x37DC/0x37E8/0x37F4/0x30FA:
                                                * ключей нет, только переход шага */
        break;
    }
}

/* ============================================================================
 *  ИНИЦИАЛИЗАЦИЯ ПЕРИФЕРИИ  (FUN_code_0831)
 * ==========================================================================*/
/* ============================================================================
 *  Начальные значения переменных SRAM (из образа rom_init_image)
 *
 *  Воспроизводит результат штатного копирования ROM 0x3AC8..0x3C54 в SRAM.
 *  Устанавливаются переменные, для которых известно имя; таблицы (лесенки,
 *  калибровка АЦП, указатели) в реконструкции хранятся во Flash константами.
 * ==========================================================================*/
static void init_sram_defaults(void)
{
    /* disp_seg[0..7] <- образ SRAM 0x00D7..0x00DE (1F 1F 1E 1F 1F 1F 1F 1F) */
    for (uint8_t i = 0; i < 8; i++) {
        disp_seg[i] = pgm_read_byte(&rom_init_image[0x37 + i]);
    }
    /* alarm_blink_phase <- 0x00DF (0x1A) */
    alarm_blink_phase  = pgm_read_byte(&rom_init_image[0x3F]);
    /* alarm_blink_toggle <- 0x0220 */
    /* БЫЛО (закомментировано, дефект разбора): значение бралось из стёртого
     * флеша — alarm_blink_toggle = pgm_read_byte(&rom_init_image[0x180]);  (= 0xFF) */
    /* ИСПРАВЛЕНО 25.12.2026 (внесено в варианты 1/3/4). ПОЧЕМУ: байт SRAM 0x0220 лежит в
     * области .bss R 0x01A1…0x022C, которую стартап ОБНУЛЯЕТ (дескриптор
     * 0x3ABC+6 = 8C 00 A1 01 00 00: len=0x8C, dst=0x01A1, src=0), поэтому
     * стартовое значение — 0x00, а не 0xFF. В R условия alarm_blink_toggle != 0
     * при включении ложны. */
    alarm_blink_toggle = 0;
}

static void init_hardware(void)
{
    /* Стартовая задержка с кормлением watchdog'а */
    uint16_t d = 0xFF4F;
    while (d--) {
        watchdog_reset();
    }

    /* Watchdog: WDE | прескалер 1:128 ≈ 2.1 c @ 4 МГц */
    WDTCR = 0x0F;

    /* --- Timer2: тик ≈1.04 мс --- */
    TCCR2 = 0x04;       /* clk/64 -> 62.5 кГц                              */
    TCNT2 = 0xBF;       /* 256-65=191 -> прерывание каждые 65 тиков        */
    TIMSK |= (1 << TOIE2);

    /* --- ADC --- */
    /* Порядок как в R @0x109C..0x10A6: ADCSRA=0x86 -> ADMUX=table[0] -> sbi ADCSRA,ADSC.
     * Старт первого преобразования СРАЗУ обязателен: без него первый вызов ISR видит
     * ADSC=0, читает ещё НЕ готовый ADCH (0) и кладёт мусорный нуль в накопитель
     * канала 0 -> среднее первого окна 200 вместо 201. Лимитер фильтра (мёртвая зона
     * +-1, как в R @0xB7C..0xBDE) закрепляет этот -1 навсегда. Проверено симуляцией. */
    ADCSRA = 0x86;                  /* ADEN | /64  (без ADSC)             */
    ADMUX  = adc_channel_table[0];  /* 0x61 = ADC1, AVCC, ADLAR=1 (факт. дамп) */
    ADCSRA |= (1 << ADSC);          /* R@0x10A6: старт первого преобразования */

    /* --- Порты --- */
    DDRA  = 0x00;       /* PA — входы                                     */
    PORTA = 0x00;

    DDRB  = 0x3F;       /* PB0..PB5 — выходы                              */
    PORTB = 0xF7;       /* PB3 = 0                                        */
    PORTB |= (1 << BUZZER_PIN);     /* PB3 = 1 (idle high)                  */
    PORTB |= (1 << RELAY_PB1_PIN);  /* реле выключено (active low)          */

    DDRC  = 0xC3;       /* PC0,1,6,7 — выходы (дисплей)                   */
    PORTC = 0xBC;       /* PC7=1, PC6=0, PC0/PC1=0                        */
    PORTC &= ~(1 << DISP_PWR_PIN);  /* PC7 = 0 -> ключ T1: панель запитана    */

    DDRD  = 0x62;       /* PD1(TX), PD5(компрессор), PD6(реле) — выходы   */
    PORTD = 0x63;

    /* --- UART: 9600 8N1 @ 4 МГц (U2X=1) --- */
    UBRRL = 0x33;       /* 51 -> ~9615 бод                                */
    UCSRA = 0x02;       /* U2X = 1                                        */
    UCSRB = 0x98;       /* RXCIE | RXEN | TXEN                            */
    UCSRC = 0x86;       /* URSEL | UCSZ1 | UCSZ0 -> 8 бит                 */

    /* --- Начальное состояние --- */
    reset_state_flag = 0;
    alarm_flags      = 0;
    defrost_flags    = 0;

    /* --- EEPROM: проверка маркера и дефолты  [R 0x10E8..0x1148] --- */
    if (eeprom_read(0x7F) != 0xAA) {       /* маркер «EEPROM инициализирована» */
        eeprom_write(0x4B, 0x00);   /* статус датчиков/флаги (→ 0x00BD.0)  */
        eeprom_write(0x19, 0x00);   /* флаг настроек (→ 0x00CC, 0x00BD.0)  */
        eeprom_write(0x7F, 0xAA);   /* маркер                              */
        eeprom_write(0x05, 0x00);   /* уставка ХК  (→ 0x00C1/0x00C2)       */
        eeprom_write(0x41, 0x02);   /* уставка МК  (→ 0x00C3/0x00C4)       */
        eeprom_write(0x0F, 0x0D);   /* счётчик оттайки (→ 0x00CD)          */
        eeprom_write(0x2D, 0x00);   /* повторы оттайки (→ 0x00CB)          */
        eeprom_write(0x37, 0x00);   /* флаги       (→ 0x00BD.1)            */
    }

    /* sensor_status (0x00C0): бит1 = EEPROM[0x4B].0, бит2 = копия бита1
     *  [R 0x1148..0x1168] */
    if (eeprom_read(0x4B) & 0x01) sensor_status |=  0x06;
    else                          sensor_status &= ~0x06;

    /* state_flags (0x00BD): бит0 = (EEPROM[0x19] == 1)   [R 0x116A..0x1186] */
    if (eeprom_read(0x19) == 0x01) state_flags |=  0x01;
    else                           state_flags &= ~0x01;

    /* Уставки температур: 0x00C2/0x00C1 (ХК), 0x00C4/0x00C3 (МК)
     *  [R 0x1188..0x11AC] */
    ff_temp_val  = eeprom_read(0x05);      /* 0x00C2 */
    ff_temp_set  = ff_temp_val;            /* 0x00C1 */
    frz_temp_val = eeprom_read(0x41);      /* 0x00C4 */
    frz_temp_set = frz_temp_val;           /* 0x00C3 */

    /* Счётчики оттайки  [R 0x11B0..0x11C6] */
    defrost_counter   = eeprom_read(0x0F); /* 0x00CD */
    defrost_retry_cnt = eeprom_read(0x2D); /* 0x00CB */

    /* state_flags (0x00BD): бит1 = EEPROM[0x37].0   [R 0x11C8..0x11DC] */
    if (eeprom_read(0x37) & 0x01) state_flags |=  0x02;
    else                          state_flags &= ~0x02;

    work_minutes = 0;                      /* 0x00C9 = 0   [R 0x11DE] */

    /* --- Начальные параметры оттайки --- */
    if ((sensor_valid_flags & SV_CH1) && !(alarm_flags & ALARM_SENSOR2)) {
        timing_param_1 = 5;
        timing_param_2 = 5;
    } else {
        timing_param_1 = 3;
        timing_param_2 = 2;
    }
    precool_time_val = timing_param_1;
    comp_run_min     = timing_param_2;
    state_flags &= ~0x08;
}

/* ============================================================================
 *  ISR: TIMER2_OVF — сердце системы (≈961 Гц, ~1.04 мс)
 *   - машина состояний кнопок (btn_sm_state, one-hot)
 *   - вывод текущего разряда дисплея (16 бит на сдвиговый регистр)
 *   - сканирование 4 каналов ADC
 *   - антидребезг дверей (PD3/PD4)
 *   - обновление выходов (output_state, active LOW)
 *   - тики 10 мс / 100 мс / 1 c
 * ==========================================================================*/
ISR(TIMER2_OVF_vect)
{
    /* 1. Перезапуск таймера: TCNT2 += 0xBF  (≈ 65 тиков до переполнения) */
    TCNT2 += 0xBF;

    /* 2. Watchdog */
    wdt_clear_flag++;
    if (wdt_timeout_cnt) {
        watchdog_reset();
        wdt_timeout_cnt = 0;
    }

    /* 3. Общий 16-битный счётчик задержки */
    if (delay_cnt16) delay_cnt16--;

    /* 4. Периодический флаг для задач из main */
    periodic_flags |= 0x01;

    /* 5. Машина состояний кнопок: one-hot 0xBF->0xDF->0xEF->0xF7->
     *    0xFB->0xFD->0xFE->0x7F->0xBF. На каждом шаге опрашивается
     *    соответствующая линия и в btn_adc_mux кладётся код сегментов
     *    текущего разряда (btn_state[]/btn_scan_*, копии disp_seg[]). */
    switch (btn_sm_state) {
    case 0xBF:  button_scan_poll(0); btn_adc_mux = btn_state[0]; btn_sm_state = 0xDF; break;
    case 0xDF:  button_scan_poll(1); btn_adc_mux = btn_state[1]; btn_sm_state = 0xEF; break;
    case 0xEF:  button_scan_poll(2); btn_adc_mux = btn_state[2]; btn_sm_state = 0xF7; break;
    case 0xF7:  button_scan_poll(3); btn_adc_mux = btn_state[3]; btn_sm_state = 0xFB; break;
    case 0xFB:  button_scan_poll(4); btn_adc_mux = btn_state[4]; btn_sm_state = 0xFD; break;
    case 0xFD:  button_scan_poll(5); btn_adc_mux = btn_state[5]; btn_sm_state = 0xFE; break;
    case 0xFE:  button_scan_poll(6); btn_adc_mux = btn_scan_lo;  btn_sm_state = 0x7F; break;
    case 0x7F:  button_scan_poll(7); btn_adc_mux = btn_scan_hi;  btn_sm_state = 0xBF; break;
    default:    btn_sm_state = 0xBF; btn_adc_mux = btn_state[0]; break;
    }

    /* 6. Вывод 16 бит на дисплей */
    disp_output_16(btn_adc_mux, btn_sm_state);

    /* 7. Обновление выходов (active LOW) */
    if (output_state & OUT_COMPRESSOR) PORTD &= ~(1 << COMPRESSOR_PIN);
    else                               PORTD |=  (1 << COMPRESSOR_PIN);

    if (output_state & OUT_RELAY_PD6)  PORTD &= ~(1 << RELAY_PD6_PIN);
    else                               PORTD |=  (1 << RELAY_PD6_PIN);

    if (output_state & OUT_FAN_EVAP)   PORTB &= ~(1 << FAN_EVAP_PIN);
    else                               PORTB |=  (1 << FAN_EVAP_PIN);

    if (output_state & OUT_RELAY_PB4)  PORTB &= ~(1 << RELAY_PB4_PIN);
    else                               PORTB |=  (1 << RELAY_PB4_PIN);

    if (output_state & OUT_RELAY_PB1)  PORTB &= ~(1 << RELAY_PB1_PIN);
    else                               PORTB |=  (1 << RELAY_PB1_PIN);

    if (output_state & OUT_DAMPER)     PORTB &= ~(1 << DAMPER_PIN);
    else                               PORTB |=  (1 << DAMPER_PIN);

    /* 8. ADC: результат + переключение канала */
    if (!(ADCSRA & (1 << ADSC))) {
        adc_ch_prev = (adc_ch_idx < 4) ? ADCH : (uint8_t)(0xFF - ADCH);

        if (!(task_flags & TASK_ADC_READY)) {
            adc_acc[adc_ch_idx] += adc_ch_prev;

            adc_ch_idx++;
            if (adc_ch_idx >= 4) {
                adc_ch_idx = 0;
                adc_scan_state++;
                task_flags |= TASK_ADC_READY;
            }

            ADMUX = adc_channel_table[adc_ch_idx];
            ADCSRA |= (1 << ADSC);
        }
    }

    /* 9. Таймер «обратного отсчёта» протокола */
    if (timer_flags & 0x02) {
        if (countdown_flag == 0) {
            countdown_val = 0;
            timer_flags &= ~0x02;
        } else {
            countdown_flag--;
        }
    }

    /* 10. Антидребезг дверей (PD3/PD4) */
    if (!(scan_enable_flag & 1)) {
        if (!(PIND & (1 << DOOR1_PIN))) {
            if (door1_debounce != 0xFF) door1_debounce++;
        } else {
            door1_debounce = 0;
        }
        if (!(PIND & (1 << DOOR2_PIN))) {
            if (door2_debounce != 0xFF) door2_debounce++;
        } else {
            door2_debounce = 0;
        }
    } else {
        door1_debounce = 0;
        door2_debounce = 0;
    }

    /* 11. Тики */
    if (++tick_10 >= 10) {           /* каждые ~10 мс */
        tick_10 = 0;

        /* --- буззер: декремент фаз --- */
        if (beep_on_cnt)  beep_on_cnt--;
        if (beep_off_cnt) beep_off_cnt--;

        /* --- 100 мс --- */
        tick_100++;
        if (tick_100 == 0x32) {
            status_flags_2 |= 0x02;          /* импульс 50 мс            */
        } else if (tick_100 >= 100) {
            tick_100 = 0;
            event_flags |= EVENT_1S_TICK;    /* 1-секундный тик          */
            status_flags_2 &= ~0x02;
        }
    }
}

/* ============================================================================
 *  ISR: USART_RXC — приём байта по UART (9600 8N1)
 * ==========================================================================*/
ISR(USART_RXC_vect)
{
    uart_rx_isr();
}

/* ============================================================================
 *  ISR: USART_UDRE — передатчик UART готов (буфер UDR пуст)
 *
 *  Реконструкция оригинала @0x2FD0. Работает по флагам timer_flags (0x01C1):
 *    бит 0x40 — «заряженный» байт уже лежит в регистре 0x01A1 (proto_rx_byte),
 *               отдать его в UDR и снять бит;
 *    бит 0x04 — отдать контрольную сумму 0x0229 (proto_last_byte) и ВЫКЛЮЧИТЬ
 *               передачу (cbi UCSRB,5), затем снять бит;
 *    иначе     — поток байт: индекс spi_byte_cnt (0x0228), источник — таблица
 *               (в оригинале 0x014D, здесь proto_tx_buf), КС 0x0229 -= байт.
 *  Любое завершение передачи сопровождается cbi UCSRB,5 (снятие UDRIE).
 * ==========================================================================*/
ISR(USART_UDRE_vect)
{
    if (timer_flags & 0x40) {                 /* бит 6: байт уже подготовлен   */
        UDR = proto_rx_byte;                  /* 0x01A1 -> UDR                 */
        timer_flags &= ~0x40;
        return;
    }

    if (timer_flags & 0x04) {                 /* бит 2: последним идёт КС       */
        uint8_t v = proto_last_byte;          /* 0x0229                        */
        proto_rx_byte = v;                    /* 0x01A1                        */
        UDR = v;
        UCSRB &= ~(1 << UDRIE);               /* cbi UCSRB,5 — конец           */
        timer_flags &= ~0x04;
        return;
    }

    if (spi_byte_cnt >= sizeof(proto_tx_buf)) {
        UCSRB &= ~(1 << UDRIE);               /* cbi UCSRB,5 — поток исчерпан  */
        return;
    }

    uint8_t v = proto_tx_buf[spi_byte_cnt];   /* поток: 0x014D + 2*idx         */
    proto_rx_byte = v;                        /* 0x01A1                        */
    UDR = v;
    spi_byte_cnt++;                           /* 0x0228++                      */
    proto_last_byte -= v;                     /* 0x0229 -= байт                */
}

/* ============================================================================
 *  ГЛАВНЫЙ ЦИКЛ (app_init)
 * ==========================================================================*/
/* ----------------------------------------------------------------------------
 *  Калибровочный байт внутреннего RC.
 *  В оригинале R байт лежит в САМОМ образе Flash по адресу 0x3FF0 (значение
 *  0xAC), а старт (R @0x54: ldi r30,0xF0 / ldi r31,0x3F / lpm r16,Z+ /
 *  out 0x31,r16) читает его в OSCCAL. Чтобы реконструкция вела себя 1:1
 *  (а не получала 0xFF из «стёртого» флеша), байт размещён отдельной секцией,
 *  которую линкер кладёт ровно по адресу 0x3FF0:
 *      -Wl,--section-start=.osccal=0x3FF0
 * --------------------------------------------------------------------------*/
__attribute__((used, section(".osccal")))
const uint8_t osccal_calib_byte = 0xAC;

int main(void)
{
    /* 1. Калибровка внутреннего RC из Flash[0x3FF0] (как R @0x54) */
    OSCCAL = pgm_read_byte((const uint8_t *)0x3FF0);

    /* 2. Инициализация периферии */
    init_hardware();

    /* 2b. Начальные значения SRAM (как в оригинале из ROM 0x3AC8) */
    init_sram_defaults();

    /* 3. Разрешение прерываний */
    sei();

    /* 4. Планировщик */
    while (1) {
        /* --- Сброс счётчиков кнопок --- */
        if (reset_state_flag) {
            for (uint8_t i = 0; i < 6; i++) btn_hold_cnt[i] = 0;
            btn_mode_cnt_a0 = 0;
            btn_mode_cnt_a4 = 0;
            reset_state_flag--;
        }

        if (!(service_flags & 0x01)) {

            if (!(state_flags & 0x40)) {
                /* ------- Первый запуск (self-test реле) ------- */
                if (!(task_flags & TASK_1S)) {
                    power_on_startup_sequence();
                } else {
                    /* ------- Обычный цикл ------- */
                    if (!(defrost_flags & DEFROST_ACTIVE)) {
                        if (!(alarm_flags & (ALARM_SENSOR1 | ALARM_SENSOR3))) {
                            control_damper_or_second_zone();
                            control_evaporator_fan();
                            control_compressor();
                        } else {
                            emergency_compressor_cycle();
                        }
                        check_super_cool_timer();
                        check_super_freeze_timer();
                        check_defrost_start_conditions();
                    }

                    /* ------- Стадии оттайки ------- */
                    if (defrost_flags & DEFROST_ACTIVE) {
                        defrost_heating_phase();
                        defrost_drip_phase();
                        defrost_exit_to_normal();
                    }

                    update_eco_mode_flag();
                    update_compressor_delay_flag();

                    /* ПРАВКА 26.12 (sim_norm p19): вызов БЕЗУСЛОВНЫЙ.
                     * В R диспетчер 0x0124 делает `call 0x1BF6` без каких-либо
                     * проверок перед ним (шлюз «work_minutes > 7» был домыслом).
                     * Сам PB1 внутри (R 0x1CD4..0x1D02) уже гейтится:
                     *   компрессор (0x00D1.0) && (0x01DF:0x01E0 == 0 || 0x00C5 < 0x4B).
                     * Найдено симуляцией: при шлюзе вентилятор МК (PB1) не включался
                     * за весь 200-секундный прогон, тогда как R включает его на 167.4 c. */
                    control_condenser_fan_or_valve();
                }

                /* ------- Сохранение в EEPROM ------- */
                if (cmd_flags & CMD_EEPROM_SAVE) {
                    cmd_flags &= ~CMD_EEPROM_SAVE;
                    eeprom_write(0x0F, defrost_counter);   /* R 0x014A: eeprom[0x0F] <- 0x00CD */
                    eeprom_write(0x2D, defrost_retry_cnt); /* R 0x0156: eeprom[0x2D] <- 0x00CB */
                    if (save_cycle_cnt < 0x18) save_cycle_cnt++;
                }
            }

            /* ------- Двери и датчики ------- */
            check_door_switches();
            check_sensors_and_errors();

            /* ------- Ограничение счётчика неудачных оттаек ------- */
            if (defrost_retry_cnt < 4) {
                alarm_flags &= ~ALARM_DEFROST_FAULT;
            } else {
                alarm_flags |= ALARM_DEFROST_FAULT;
                defrost_retry_cnt = 4;
            }

            /* ------- Чтение параметров из EEPROM (один раз) -------
             *  R 0x0192..0x0288: под флагом [0x00B9].3 (TASK_SENSOR_SYNC),
             *  однократно — латч [0x00BB].1 (recon: mode_flags & 0x02). */
            if ((task_flags & TASK_SENSOR_SYNC) && !(mode_flags & 0x02)) {
                mode_flags |= 0x02;

                /* R 0x01A2: код АЦП канала 0x00C5 >= 0x9F → дефолты */
                if (sensor4_raw > 0x9E) {
                    eeprom_write(0x19, 0x00);
                    eeprom_write(0x4B, 0x00);
                    eeprom_write(0x05, 0x00);
                    eeprom_write(0x41, 0x02);
                    eeprom_write(0x0F, 0x0D);
                    eeprom_write(0x37, 0x00);
                }

                /* sensor_status (0x00C0): бит1 = [0x4B].0, бит2 = бит1
                 *  [R 0x01E6..0x020E] */
                if (eeprom_read(0x4B) & 0x01) sensor_status |=  0x06;
                else                          sensor_status &= ~0x06;

                /* state_flags (0x00BD) бит0 = ([0x19] == 1); 0x00CC
                 *  [R 0x0210..0x022C] */
                cfg_val_19 = eeprom_read(0x19);
                if (cfg_val_19 == 0x01) state_flags |=  0x01;
                else                    state_flags &= ~0x01;

                /* Уставки: 0x00C2/0x00C1 (ХК), 0x00C4/0x00C3 (МК)
                 *  [R 0x022E..0x0254] */
                ff_temp_val  = eeprom_read(0x05);
                ff_temp_set  = ff_temp_val;
                frz_temp_val = eeprom_read(0x41);
                frz_temp_set = frz_temp_val;

                /* Счётчики: 0x00CD ← [0x0F], 0x00CB ← [0x2D]
                 *  [R 0x0256..0x026C] */
                defrost_counter   = eeprom_read(0x0F);
                defrost_retry_cnt = eeprom_read(0x2D);

                /* state_flags (0x00BD) бит1 = [0x37].0   [R 0x026E..0x0288] */
                if (eeprom_read(0x37) & 0x01) state_flags |=  0x02;
                else                          state_flags &= ~0x02;
            }
        }

        /* ------- Дисплей ------- */
        update_display_leds();

        /* ------- 1-секундные задачи ------- */
        if (event_flags & EVENT_1S_TICK) {
            update_timers_1sec();
            event_flags &= ~EVENT_1S_TICK;
        }

        /* ------- ADC-фильтр ------- */
        if (task_flags & TASK_ADC_READY) {
            process_adc_filters();
            task_flags &= ~TASK_ADC_READY;
        }

        /* ------- Кнопки ------- */
        if (task_flags & TASK_BUTTONS) {
            handle_button_events();
            task_flags &= ~TASK_BUTTONS;
        }

        /* ------- Буззер ------- */
        buzzer_update_state();

        /* ------- Watchdog ------- */
        wdt_timeout_cnt++;
        if (wdt_clear_flag) {
            watchdog_reset();
            wdt_clear_flag = 0;
        }

        /* ------- UART (диагностический разъём; без тестера — можно игнорировать) ------- */
        uart_service_protocol();

        /* ------- Переинициализация критичных регистров ------- */
        DDRB  = 0x3F;
        DDRD  = 0x62;
        WDTCR = 0x0F;
        TCCR2 = 0x04;

        /* ------- Вход/выход сервисного режима ------- */
        if (service_flags & 0x08) {
            service_flags &= ~0x08;
            if (service_flags & 0x01) {
                /* выход из теста: ждём перезапуска */
                while (1) { }
            } else {
                service_flags |= 0x01;
                test_timer    = 0x1E;
                output_state  = 0;
                test_step     = 1;
                /* ВНИМАНИЕ 26.12.2026: в R записи eeprom[0xAA] НЕТ.
                 * Ранее здесь было eeprom_write(0xAA, 0xAA) — вероятно, спутано
                 * с маркером eeprom[0x7F]=0xAA (init-ветка R @0x1112). Убрано. */
            }
        }

        if (service_flags & 0x01) {
            run_service_test_mode();
        }
    }
    return 0;
}

/* ============================================================================
 *  START — самоинициализация выходов (self-test реле)  [быв. FUN_code_0e95]
 *  Условие: alarm_flags == 0 && !(defrost_flags & DEFROST_SERVICE)
 *  Проходит по реле ~15 секунд (sec_cnt), затем включает компрессор.
 * ==========================================================================*/
static void power_on_startup_sequence(void)
{
    if (alarm_flags == 0 && !(defrost_flags & DEFROST_SERVICE)) {
        /* ПРАВКА 26.12: список секунд перенесён ТОЧНО из R 0x1D76..0x1E66
         * (это не «равномерный» график, а цепочка вычитаний:
         *  0 → сброс; 2 → |0x20; 4 → сброс; 5 → дверь1 + |0x02; 7 → сброс;
         *  8 → |0x08; 10 → сброс; 11 → дверь2; 13 → сброс; 14 → |0x01;
         *  19 → финал (гейт по датчику 4); ЛЮБАЯ другая секунда — ret,
         *  образ не меняется). Было 0/2/4/5/6/7/8/9/10/11/12/13/14/15
         *  с |0x08 на 6-й секунде и «переходом в цикл» уже на 15-й. */
        switch (sec_cnt) {
        case 0:  output_state = 0; break;
        case 2:  output_state |= OUT_DAMPER; break;        /* R 0x1DB0: |0x20 */
        case 4:  output_state = 0; break;
        case 5:                                            /* R 0x1DBA */
            if (mode_state & MODE_DOOR1_OPEN) output_state &= ~OUT_FAN_EVAP;
            else                              output_state |=  OUT_FAN_EVAP;
            output_state |= OUT_RELAY_PB4;                 /* R: |0x02 */
            break;
        case 7:  output_state = 0; break;
        case 8:  output_state |= OUT_RELAY_PD6;  break;     /* R 0x1DD8: |0x08 */
        case 10: output_state = 0; break;
        case 11:                                           /* R 0x1DE2 */
            if (mode_state & MODE_DOOR2_OPEN) output_state &= ~OUT_RELAY_PB1;
            else                              output_state |=  OUT_RELAY_PB1;
            break;
        case 13: output_state = 0; break;
        case 14: output_state |= OUT_COMPRESSOR; break;     /* R 0x1DFA: |0x01 */
        case 19:                                           /* R 0x1E04..0x1E64 */
            /* Конец самотеста: гейт по датчику оттайки морозилки (ADC1, вывод 36).
             * R: cpi 0x9F / brcs → «холодный испаритель» → компрессор НЕ
             * включается, а 0x01DB (door_close_cnt3) = 6. Выдержки R
             * 0x01DF/0x01E1 — 16-битные, записаны как 480 с в обеих ветвях. */
            if (sensor4_raw >= 0x9F) {
                output_state |=  OUT_COMPRESSOR;
                timer_16_c = 0x01E0;                       /* R 0x1E16: 480 */
                timer_16_d = 0x01E0;                       /* R 0x1E22: 480 */
                sensor_valid_flags |=  0x10;               /* R 0x1E2A: 0x01F1.4 */
            } else {
                output_state &= ~OUT_COMPRESSOR;
                door_close_cnt3 = 0x06;                    /* R 0x1E38: 0x01DB = 6 */
                timer_16_c = 0x01E0;
                timer_16_d = 0x01E0;
                sensor_valid_flags &= ~0x10;               /* R 0x1E52 */
            }
            task_flags |= TASK_1S;                         /* R 0x1E5C: 0x00B9.4 */
            break;
        default: return;                                   /* R: ret без изменений */
        }
    } else if (!(defrost_flags & DEFROST_SERVICE)) {
        /* R 0x1D3A..0x1D70 — ветка «есть авария» (0x00BC != 0) */
        output_state &= ~OUT_COMPRESSOR;                   /* R 0x1D3A */
        door_close_cnt3 = 0x0F;                            /* R 0x1D46: 0x01DB = 0x0F */
        timer_16_c = 0x05DC;                               /* R 0x1D4A: 1500 */
        timer_16_d = 0x05DC;                               /* R 0x1D56: 1500 */
        sensor_valid_flags &= ~0x10;                       /* R 0x1D5E: 0x01F1.4 */
        defrost_flags |= DEFROST_SERVICE;                  /* R 0x1D6E: 0x00BE.7 */
    }
}

/* ============================================================================
 *  АВАРИЙНЫЙ ЦИКЛ КОМПРЕССОРА  [быв. FUN_code_0e11 = alarm]
 *  Работает при отказе датчика 1/3 (alarm_flags & 9). Управление — по
 *  уставкам (ff_temp_val, frz_temp_set), а не по сырым датчикам.
 * ==========================================================================*/
static void emergency_compressor_cycle(void)
{
    /* 1. Пороги — из лент SRAM-образа R (индекс = уставка) */
    /* ПРАВКА 26.12: было ff_table[ff_temp_val & 0x03] и арифметика frz_temp_set-12/-7/-22/-17
       (при уставке 2 давала 246/251/236/241 — мусор), а маска & 0x03 не пускала к 5-му элементу. */
    ff_thr_lo     = ladder5(ff_table, ff_temp_val);
    ff_thr_hi     = ff_thr_lo;
    frz_fan_lo    = ladder5(frz_fan_lo_table, frz_temp_set);
    frz_fan_hi    = ladder5(frz_fan_hi_table, frz_temp_set);
    frz_damper_lo = ladder5(frz_damper_lo_table, frz_temp_set);
    frz_damper_hi = ladder5(frz_damper_hi_table, frz_temp_set);

    /* 2. R 0x1C94..0x1CA0: БЕЗУСЛОВНО — сбросить PD6 и заслонку, вкл. компрессор */
    /* ПРАВКА 26.12: раньше стояло под гейтом (alarm_blink_phase && door_close_cnt3 == 0).
       У R до 0x1CA2 нет ни одной проверки: обнуление битов 3/5 образа 0x00D1 и установка
       бита 0 идут каждый проход. Гейт перенесён в блок 3. */
    output_state = (uint8_t)((output_state & 0xD7) | OUT_COMPRESSOR);

    /* 3. R 0x1CA2..0x1CD2: вынужденная пауза компрессора при активной фазе мигания
       аварии (0x00DF) и истёкшей выдержке min-off (0x01D9 = door_close_cnt1) */
    /* ПРАВКА 26.12: в условии стоял alarm_blink_toggle (0x0220) вместо alarm_blink_phase
       (0x00DF, ставится в 26 с по R 0x0990); выдержки писались в 8-битные door_close_cnt3/1
       с усечением 0x1E0 & 0xFF (= 224 вместо 480). В R это 16-битные 0x01DF/0x01E1
       (R 0x1CBC: 0x01E0 и 0x003C), т.е. timer_16_c / timer_16_d. */
    if (alarm_blink_phase != 0 && door_close_cnt1 == 0) {
        output_state &= 0xEA;              /* сброс COMP, PB1, FAN */
        timer_16_c = 0x01E0;               /* R 0x01DF: 480 с      */
        timer_16_d = 0x003C;               /* R 0x01E1:  60 с      */
    }

    /* 4. R 0x1CD4..0x1D02: PB1 = компрессор && (timer_16_c == 0 || C5 < 0x4B) */
    /* ПРАВКА 26.12: было !(alarm_blink_toggle != 0 && sensor4_raw > 0x4A) — т.е. по датчику 4
       и с обратным знаком. В блоках PB1 у R (0x1CE8, 0x1E04) читается 0x00C5 — это датчик
       ОТТАЙКИ морозилки (ADC1, вывод 36), сравнение «< 0x4B»; 0x00C8/0x00D4/0x00D5 там
       не встречаются. PB1 = вентилятор морозилки (rF), гейт по датчику оттайки. */
    /* ПРАВКА 26.12 (доработка): сначала здесь был sensor1_raw — ошибка: R читает 0x00C5,
       а в реконструкции это sensor4_raw (та же переменная, что в проверке +10 °C / 0x9F). */
    if (output_state & OUT_COMPRESSOR) {
        if (timer_16_c == 0 || sensor4_raw < 0x4B)
            output_state |=  OUT_RELAY_PB1;
        else
            output_state &= ~OUT_RELAY_PB1;
    } else {
        output_state &= ~OUT_RELAY_PB1;
    }

    /* 5. R 0x1D04..0x1D26: вентилятор испарителя по timer_16_d */
    /* ПРАВКА 26.12: условие было door_close_cnt1 == 0 (0x01D9, выдержка min-off); R 0x1D04
       читает 0x01E1 (timer_16_d, выдержка фазы оттайки), а 0x01D9 здесь не читается вовсе. */
    if ((output_state & OUT_COMPRESSOR) && timer_16_d == 0)
        output_state |=  OUT_FAN_EVAP;
    else
        output_state &= ~OUT_FAN_EVAP;
}

/* ============================================================================
 *  SUPER COOL — выход из режима быстрого охлаждения  [быв. FUN_code_0da6]
 * ==========================================================================*/
static void check_super_cool_timer(void)
{
    if (!(mode_state & MODE_SUPER_COOL)) return;

    timer_16_a = 0;

    if (defrost_tmr1 != 0) {
        if (sensor1_raw > 0x2F) return;
        if (defrost_tmr2 != 0) return;
        if (alarm_flags & 0x09) return;
    }

    mode_state   &= ~MODE_SUPER_COOL;       /* R 0x1B7E: сброс 0x01BC.0 */
    ff_temp_set   = ff_temp_val;
}

/* ============================================================================
 *  SUPER FREEZE — выход из режима быстрой заморозки [быв. FUN_code_0dc9]
 *  Симметрично super cool, но для морозильной камеры.
 * ==========================================================================*/
static void check_super_freeze_timer(void)
{
    if (!(mode_state & MODE_SUPER_FREEZE)) return;   /* R 0x1B96: бит 5! */

    timer_16_b = 0;

    if (defrost_tmr3 != 0) {                  /* R 0x1BA4: 0x01EA != 0 */
        if (sensor3_raw > 0x84) return;       /* R 0x1BAC: 0x00C7 >= 0x85 */
        if (defrost_tmr5 != 0) return;        /* R 0x1BB4: 0x01EC != 0 */
        if (alarm_flags & 0x09) return;
    }

    mode_state    &= ~MODE_SUPER_FREEZE;    /* R 0x1BC8: сброс 0x01BC.5 */
    frz_temp_set   = frz_temp_val;
}

/* ============================================================================
 *  ТРИГГЕР ОТТАЙКИ  [быв. FUN_code_0d43]
 *  Условия: defrost_counter >= stage_timeout_val, нет активной оттайки,
 *           двери закрыты, нет перегрева, не ECO.
 * ==========================================================================*/
static void check_defrost_start_conditions(void)
{
    if (defrost_flags & (DEFROST_ACTIVE | DEFROST_HEATER)) return;
    if (defrost_flags & DEFROST_ECO) return;

    if (defrost_counter >= stage_timeout_val &&
        (sensor_valid_flags & SV_CH1) &&
        !(mode_state & 0x21) &&
        !(alarm_flags & ALARM_COMP_OVERHEAT)) {

        defrost_flags |= DEFROST_ACTIVE;
        sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x0C) | SV_CH2);

        if ((mode_state & MODE_DEFROST)) defrost_work_state = 5;
        else                                  defrost_work_state = 0;
    }
}

/* ============================================================================
 *  ОТТАЙКА, ФАЗА НАГРЕВА (hot-gas)  [быв. FUN_code_0b5e]
 * ==========================================================================*/
static void defrost_heating_phase(void)
{
    defrost_flags &= ~0x03;                  /* сброс битов 0,1 */

    /* Пороги FF/FRZ — из лент SRAM-образа R (индекс = уставка) */
    /* ПРАВКА 26.12: было ff_table[ff_temp_val & 0x03] и арифметика (при уставке 2 давала
       246/251/236/241 из-за обёртки uint8); в R пороги читаются готовыми: R 0x16C6 (ff),
       R 0x1310 (FRZ). */
    ff_thr_lo     = ladder5(ff_table, ff_temp_val);
    ff_thr_hi     = ff_thr_lo;
    frz_fan_lo    = ladder5(frz_fan_lo_table, frz_temp_set);
    frz_fan_hi    = ladder5(frz_fan_hi_table, frz_temp_set);
    frz_damper_lo = ladder5(frz_damper_lo_table, frz_temp_set);
    frz_damper_hi = ladder5(frz_damper_hi_table, frz_temp_set);

    if (sensor1_raw > ff_thr_lo) {
        /* "Тепло" — оттайка завершается */
        defrost_work_state = 0;
        timer_16_d = 0;
        sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x0C) | SV_CH2);
    } else {
        /* "Холодно" — нагрев продолжается */
        sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x0A) | SV_CH3);
        output_state &= ~(OUT_COMPRESSOR | OUT_RELAY_PB1 | OUT_FAN_EVAP | OUT_DAMPER);
        timer_16_c = 0x01E0;                 /* 480 */
        defrost_work_state = 20;
    }

    /* Компрессор + клапан при фазе нагрева */
    if ((sensor_valid_flags & 0x06) == 0x02) {
        if (!(mode_state & MODE_DOOR1_OPEN)) {
            output_state |=  (OUT_COMPRESSOR | OUT_RELAY_PB1);
            output_state &= ~OUT_FAN_EVAP;
        } else {
            output_state |=  OUT_COMPRESSOR;
            output_state &= ~(OUT_RELAY_PB1 | OUT_FAN_EVAP);
        }

        /* Заслонка по sensor3 */
        if (sensor3_raw < frz_damper_lo) output_state |=  OUT_DAMPER;
        if (sensor3_raw > frz_damper_hi) output_state &= ~OUT_DAMPER;
    }
}

/* ============================================================================
 *  ОТТАЙКА, ФАЗА СЛИВА  [быв. FUN_code_0c40]
 * ==========================================================================*/
static void defrost_drip_phase(void)
{
    defrost_flags &= ~0x03;

    if (sensor4_raw >= 0x9F && !(alarm_flags & ALARM_SENSOR4)) {
        /* sensor4 "горячий" без аварии — ничего */
    } else if (defrost_work_state != 0) {
        if (sensor_valid_flags & SV_CH3) {
            sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x0A) | SV_CH3);
            output_state &= ~(OUT_COMPRESSOR | OUT_RELAY_PB1);
            output_state |=  OUT_RELAY_PD6;
        }
    }

    /* Счётчик неудачных оттаек */
    if ((sensor_valid_flags & SV_CH3) && !(alarm_flags & ALARM_SENSOR4)) {
        if (!(mode_state & MODE_DEFROST) && (sensor_valid_flags & SV_CH1)) {
            /* нормальный путь */
        } else {
            if (defrost_retry_cnt < 4) {
                if (sensor4_raw < 0x9F && defrost_work_state == 0)
                    defrost_retry_cnt++;
            } else if (sensor4_raw > 0x9E && defrost_work_state != 0) {
                defrost_retry_cnt = 0;
            }
        }
    }

    /* Переход в состояние "слив завершён" */
    sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x06) | SV_CH4);
    defrost_work_state = 6;

    output_state &= ~(OUT_COMPRESSOR | OUT_RELAY_PB1 |
                      OUT_RELAY_PD6 | OUT_FAN_EVAP | OUT_DAMPER);

    if (!(mode_state & MODE_DEFROST)) sensor_valid_flags |=  SV_CH1;
    else                                   sensor_valid_flags &= ~SV_CH1;

    /* Вентилятор / заслонка по sensor3 */
    /* R 0x1348..0x1370: включение при C7 >= frz_fan_lo (тёплый испаритель) */
    /* ПРАВКА 26.12: было sensor3_raw < frz_fan_hi && timer_16_d == 0 — вентилятор включался
       на ХОЛОДНОМ испарителе; в R 0x1358 (cp C7, fan_lo / brcs -> 0x1372) ветка идёт только
       при C7 >= fan_lo, т.е. знак был перевёрнут. */
    if (sensor3_raw >= frz_fan_lo && timer_16_d == 0) {
        if (sensor_valid_flags & 0x0C) {
            if (!(mode_state & MODE_DOOR1_OPEN)) output_state |=  OUT_FAN_EVAP;
            else                            output_state &= ~OUT_FAN_EVAP;
            output_state |= OUT_DAMPER;
        }
    }
    /* R 0x1372..0x1386: выключение при C7 <= frz_fan_hi, затем выдержка 60 с (timer_16_d) */
    /* ПРАВКА 26.12: было sensor3_raw >= frz_fan_lo (порог включения в ветке выключения);
       R 0x137A сравнивает cp 0x01D6 (fan_hi), C7 / brcs -> выход, т.е. отключение при
       C7 <= fan_hi; вместе с правкой выше даёт гистерезис 2 ед. как в R. */
    if (sensor3_raw <= frz_fan_hi) {
        if (sensor_valid_flags & 0x0C) {
            output_state &= ~(OUT_FAN_EVAP | OUT_DAMPER);
            timer_16_d = 0x3C;              /* 60 */
        }
    }
}

/* ============================================================================
 *  ОТТАЙКА, ФАЗА ВЫХОДА  [быв. FUN_code_0ce6]
 * ==========================================================================*/
static void defrost_exit_to_normal(void)
{
    defrost_flags &= ~0x03;

    if (defrost_work_state != 0) {
        if (!(sensor_valid_flags & SV_CH4)) return;
        sensor_valid_flags = (uint8_t)((sensor_valid_flags & ~0x06) | SV_CH4);
        output_state &= ~(OUT_COMPRESSOR | OUT_RELAY_PB1 | OUT_RELAY_PD6);
        return;
    }

    if (!(sensor_valid_flags & SV_CH4)) return;
    sensor_valid_flags &= ~SV_CH4;

    defrost_flags &= ~(DEFROST_ACTIVE | DEFROST_HEATER);
    output_state  &= ~OUT_DAMPER;

    /* Сброс счётчиков оттайки */
    defrost_counter   = 0;
    defrost_accum_min = 0;
    heating_time_cnt  = 0;

    /* Антицикл после оттайки */
    if (sensor3_raw >= frz_exit_thr) {
        if (sensor2_raw > 0x89) {
            precool_time_val = 0;
            comp_run_min     = 0;
            goto after;
        }
    }
    comp_run_min     = timing_param_2 - 2;
    precool_time_val = timing_param_1;

after:
    output_state &= ~(OUT_FAN_EVAP | OUT_DAMPER);

    if (!(mode_state & MODE_DEFROST)) sensor_valid_flags |=  SV_CH1;
    else                                   sensor_valid_flags &= ~SV_CH1;

    mode_state &= ~MODE_DEFROST;
}

/* ============================================================================
 *  ECO-режим  [быв. FUN_code_0dec]
 * ==========================================================================*/
static void update_eco_mode_flag(void)
{
    /* ECO включается, если заданы обе уставки на максимум и нет аварий */
    if (ff_temp_val == 3 && frz_temp_val == 3 && !(alarm_flags & 0x09))
        defrost_flags |=  DEFROST_ECO;
    else
        defrost_flags &= ~DEFROST_ECO;
}

/* ============================================================================
 *  Флаг задержки компрессора  [быв. FUN_code_0dfb]
 * ==========================================================================*/
static void update_compressor_delay_flag(void)
{
    if (mode_state & MODE_ANY_DOOR_OPEN)
        defrost_flags |= DEFROST_LOCK;
    else
        defrost_flags &= ~DEFROST_LOCK;
}

/* ============================================================================
 *  УПРАВЛЕНИЕ КОМПРЕССОРОМ  [быв. FUN_code_0a08]
 * ==========================================================================*/
static void control_compressor(void)
{
    if ((cmd_flags & CMD_COMP_INHIBIT) && !(mode_state & MODE_ANY_DOOR_OPEN)) {

        if ((output_state & 0x13) == 0x10) {
            if (!(comp_flags & 0x80)) {
                comp_flags |= 0x80;
                output_state |= OUT_RELAY_PB4;
                comp_timer_lo = 0x0F;
                comp_timer_16 = 0;
            } else if (comp_timer_16 < 0x78) {
                return;                     /* ждём антицикл */
            }
        }

        if (!(comp_flags & 0x80)) {
            if (!(mode_state & MODE_ANY_DOOR_OPEN) &&
                !(cmd_flags & CMD_COMP_INHIBIT) &&
                !(output_state & OUT_RELAY_PB4)) {
                comp_timer_16++;
            }
        }
    }

    if (comp_timer_lo) {
        if ((output_state & 0x12) == 0x10) {
            if (!(mode_state & MODE_ANY_DOOR_OPEN)) {
                if (!(output_state & OUT_COMPRESSOR)) {
                    output_state |= OUT_RELAY_PB4;
                    comp_timer_lo--;
                }
            }
        }
    }

    if (!(mode_flags & 0x01)) {
        if (comp_timer_16 >= 0xE0) {
            if ((output_state & 0x12) == 0x10 &&
                !(mode_state & MODE_ANY_DOOR_OPEN) &&
                !(output_state & OUT_COMPRESSOR)) {
                output_state |= OUT_RELAY_PB4;
                comp_timer_lo = 0x0F;
                comp_timer_16 = 0;
            }
        }
    } else {
        if (comp_timer_16 >= 0x78) {
            if ((output_state & 0x12) == 0x10 &&
                !(mode_state & MODE_ANY_DOOR_OPEN) &&
                !(output_state & OUT_COMPRESSOR)) {
                output_state |= OUT_RELAY_PB4;
                comp_timer_lo = 0x0F;
                comp_timer_16 = 0;
                mode_flags &= ~0x01;
            }
        }
    }

    if (output_state & OUT_FAN_EVAP) {
        if (comp_timer_lo && !(mode_state & MODE_ANY_DOOR_OPEN)) {
            if ((output_state & 0x03) == 0x03) {
                output_state &= ~OUT_RELAY_PB4;
            }
        }
    }

    if (output_state & OUT_RELAY_PB4) {
        output_state &= ~OUT_COMPRESSOR;
    }
}

/* ============================================================================
 *  ВЕНТИЛЯТОР ИСПАРИТЕЛЯ  [быв. FUN_code_0978]
 * ==========================================================================*/
static void control_evaporator_fan(void)
{
    /* ПРАВКА 26.12: пороги вентилятора в R берутся из лент SRAM 0x00F4 (fan_lo)
     * и 0x00F9 (fan_hi) по индексу 0x00C4:
     *   R 0x12FE: Z = 0x00C4 - 12 + 0x100 = 0x00F4 + idx -> 0x01D5
     *   R 0x131E: Z = 0x00C4 -  7 + 0x100 = 0x00F9 + idx -> 0x01D6
     *   Super Cool: R 0x1308/0x1328 берёт 0x00F8 = 0x03 / 0x00FD = 0x05 (5-й элемент).
     * БЫЛО: frz_temp_val - 12 / - 7 -> при уставке 2 получалось 0xF6/0xFB. */
    uint8_t idx = (mode_state & MODE_SUPER_COOL) ? 4 : frz_temp_val;

    frz_fan_lo = ladder5(frz_fan_lo_table, idx);
    frz_fan_hi = ladder5(frz_fan_hi_table, idx);

    if (!(mode_state & MODE_DEFROST) &&
        (sensor_valid_flags & SV_CH1) &&
        !(defrost_flags & DEFROST_ECO)) {

        /* R 0x1348..0x1370: компрессор работает, C7 >= fan_lo и выдержка 0x01E1
         * истекла -> запрос вентилятора (0x00BE.1). ПРАВКА: убрано условие
         * «alarm_flags == 0» — в R 0x1350..0x1370 его нет. */
        if ((output_state & OUT_COMPRESSOR) &&
            sensor3_raw >= frz_fan_lo &&
            timer_16_d == 0) {
            defrost_flags |= DEFROST_FAN_INHIBIT;
        }

        if ((output_state & OUT_COMPRESSOR) && sensor3_raw > frz_fan_hi) {
            /* R 0x137A..0x1384: компрессор вкл и C7 > fan_hi -> вентилятор
             * не трогаем, сразу в хвост 0x13EE */
        } else {
            /* R 0x1386..0x13A4: снять запрос, вентилятор ВЫКЛ, 0x01E1 = 60 c.
             * Сюда же идёт ветка «компрессор выключен» (R 0x1376: sbrs -> 0x1386).
             * БЫЛО: ветка «компрессор выключен» уходила в блок 0x01F1.4, а
             * выдержка писалась в comp_timer_16 вместо 0x01E1 (timer_16_d). */
            defrost_flags &= ~DEFROST_FAN_INHIBIT;
            output_state  &= ~OUT_FAN_EVAP;
            timer_16_d     = 0x3C;                 /* R 0x139A: 0x01E1 = 60 */
        }
    } else {
        /* R 0x13A8..0x13BA: обычный цикл «не активен» */
        if ((output_state & OUT_COMPRESSOR) && frz_fan_hi >= sensor3_raw) {
            defrost_flags &= ~DEFROST_FAN_INHIBIT;
            output_state  &= ~OUT_FAN_EVAP;
            timer_16_d     = 0x3C;
        } else {
            /* R 0x13BC..0x13EC: бит готовности 0x01F1.4 + выдержка */
            if ((sensor_valid_flags & 0x10) && timer_16_d != 0) {
                defrost_flags &= ~DEFROST_FAN_INHIBIT;
            } else {
                defrost_flags |= DEFROST_FAN_INHIBIT;
                sensor_valid_flags &= ~0x10;
            }
        }
    }

    /* R 0x13EE..0x140C: собственно вентилятор — включается только когда
     * выставлен запрос 0x00BE.1, с учётом двери ХК */
    if (defrost_flags & DEFROST_FAN_INHIBIT) {
        if (!(mode_state & MODE_DOOR1_OPEN)) output_state |=  OUT_FAN_EVAP;
        else                                output_state &= ~OUT_FAN_EVAP;
    }
}

/* ============================================================================
 *  ЗАСЛОНКА / ВТОРАЯ ЗОНА  [быв. FUN_code_0917]
 * ==========================================================================*/
static void control_damper_or_second_zone(void)
{
    /* ПРАВКА 26.12: пороги заслонки в R не считаются арифметикой, а берутся из
     * лент SRAM 0x00EA (damper_lo) / 0x00EF (damper_hi) по индексу 0x00C4:
     *   R 0x1236: Z = 0x00C4 - 0x16 + 0x100 = 0x00EA + idx  -> 0x01D3
     *   R 0x1248: Z = 0x00C4 - 0x11 + 0x100 = 0x00EF + idx  -> 0x01D4
     *   Super Cool (0x01BC.0): R 0x1256/0x125E берёт готовые 0x00EE = 0x86 и
     *   0x00F3 = 0x88 (это 5-й элемент лент, т.е. то же зажатие индекса).
     * БЫЛО: frz_temp_val - 0x16 / - 0x11 -> при уставке 2 получалось 0xEC/0xF1. */
    uint8_t idx = (mode_state & MODE_SUPER_COOL) ? 4 : frz_temp_val;

    frz_damper_lo = ladder5(frz_damper_lo_table, idx);
    frz_damper_hi = ladder5(frz_damper_hi_table, idx);

    if (sensor3_raw < frz_damper_lo) {
        state_flags  |= 0x08;
        output_state |= OUT_DAMPER;
    }
    if (sensor3_raw > frz_damper_hi && (state_flags & 0x08)) {
        state_flags  &= ~0x08;
        output_state &= ~OUT_DAMPER;
    }

    /* R 0x12AA..0x12EC — ПРОПУЩЕНО в реконструкции до 26.12: в режиме ECO
     * заслонка ведётся компрессором, но только пока флаг 0x00BD.3 (тот же
     * 0x08) снят — этот флаг и есть «просьба заслонки» от термостата:
     *   компрессор выкл -> 0x00D1 |=  0x20 (R 0x12B2..0x12CA)
     *   компрессор вкл -> 0x00D1 &= ~0x20 (R 0x12D0..0x12EC) */
    if (!(state_flags & 0x08) && (defrost_flags & DEFROST_ECO)) {
        if (output_state & OUT_COMPRESSOR) output_state &= ~OUT_DAMPER;
        else                               output_state |=  OUT_DAMPER;
    }
}

/* ============================================================================
 *  ВЕНТИЛЯТОР КОНДЕНСАТОРА / КЛАПАН  [быв. FUN_code_0f34]
 * ==========================================================================*/
static void control_condenser_fan_or_valve(void)
{
    /* R 0x1CD4..0x1D02: PB1 (вентилятор морозилки, rF) = компрессор && (timer_16_c == 0
       || датчик оттайки < 0x4B) */
    /* ПРАВКА 26.12: было «(компрессор && нет открытой двери) -> PB1 по sensor4_raw > 0x4A
       и без аварии датчика 4». R читает 0x00C5 со сравнением «< 0x4B», условия
       двери в блоке 0x1CD4 нет; правило одно и то же для обеих функций (иначе две реализации
       конфликтовали бы по порядку вызова) — приведено к одному виду. */
    /* ПРАВКА 26.12 (доработка): sensor1_raw -> sensor4_raw: 0x00C5 в реконструкции — это
       датчик оттайки (ADC1, вывод 36), а не датчик воздуха; и «клапан» — неверное слово: заслонок
       в этой модели нет, PB1 = вентилятор морозилки (сервис-тест «rF»). */
    if (output_state & OUT_COMPRESSOR) {
        if (timer_16_c == 0 || sensor4_raw < 0x4B)
            output_state |=  OUT_RELAY_PB1;
        else
            output_state &= ~OUT_RELAY_PB1;
    } else {
        output_state &= ~OUT_RELAY_PB1;
    }
}

/* ============================================================================
 *  ДВЕРИ  [быв. FUN_code_062d]
 * ==========================================================================*/
static void check_door_switches(void)
{
    if (door1_debounce < 0x32) mode_state |=  MODE_DOOR1_OPEN;
    else                       mode_state &= ~MODE_DOOR1_OPEN;

    if (door2_debounce < 0x32) mode_state |=  MODE_DOOR2_OPEN;
    else                       mode_state &= ~MODE_DOOR2_OPEN;

    /* R 0x0C82..0x0CD0: дверная функция трогает только биты 1/3/4;
     * биты 0 и 5 (Super Cool/Freeze) ставит лишь тумблер — здесь их НЕ трогаем. */
    if ((mode_state & (MODE_DOOR1_OPEN | MODE_DOOR2_OPEN)) == 0) {
        mode_state &= ~MODE_ANY_DOOR_OPEN;
        door_open_timer = 0;
        door_closed_flag = 0;
        cmd_flags &= ~CMD_DOOR_ALARM;
        btn_latch_flags &= ~0x40;
        return;
    }

    mode_state |=  MODE_ANY_DOOR_OPEN;

    if (work_minutes > 7) cmd_flags |= CMD_COMP_INHIBIT;

    if (door_open_timer > 0x3B && !(btn_latch_flags & 0x40)) {
        buzzer_beep(0x32, 0x32, 0x3C);      /* 500 мс ON+OFF × 60 ≈ 60 c */
        door_open_timer = 0;
        cmd_flags |= CMD_DOOR_ALARM;
    }
}

/* ============================================================================
 *  ДАТЧИКИ И АВАРИИ  [быв. FUN_code_0214]
 * ==========================================================================*/
static void check_sensors_and_errors(void)
{
    if (task_flags & TASK_SENSOR_SYNC) {
        if (sensor1_raw < 0xFB && sensor1_raw > 4) alarm_flags &= ~ALARM_SENSOR1;
        else                                       alarm_flags |=  ALARM_SENSOR1;

        if (sensor2_raw < 0xFB && sensor2_raw > 4) alarm_flags &= ~ALARM_SENSOR2;
        else                                       alarm_flags |=  ALARM_SENSOR2;

        if (sensor3_raw < 0xFB && sensor3_raw > 4) alarm_flags &= ~ALARM_SENSOR3;
        else                                       alarm_flags |=  ALARM_SENSOR3;

        if (sensor4_raw < 0xFB && sensor4_raw > 4) alarm_flags &= ~ALARM_SENSOR4;
        else                                       alarm_flags |=  ALARM_SENSOR4;
    }

    /* Перегрев компрессора */
    if (sensor1_raw >= 0x6F) {
        if (high_temp_cnt > 0x17 &&
            high_temp_mute == 0 &&
            temp_alarm_delay > 0x3B) {
            alarm_flags |= ALARM_COMP_OVERHEAT;
        }
    } else if (sensor1_raw <= 0x62) {
        alarm_flags &= ~ALARM_COMP_OVERHEAT;
        high_temp_mute = 0x3C;
    }

    /* Мигание аварии */
    alarm_mask_copy = alarm_flags;

    if (alarm_mask_copy && (event_flags & EVENT_ALARM_BLINK)) {
        if (!(status_flags_2 & 0x04)) {
            alarm_blink_idx++;
            if (alarm_blink_idx >= 8) alarm_blink_idx = 0;

            if (blink_masks[alarm_blink_idx] & alarm_mask_copy) {
                status_flags_2 |= 0x04;
            }
            event_flags &= ~EVENT_ALARM_BLINK;
        } else {
            status_flags_2 &= ~0x04;
        }
    }
}

/* ============================================================================
 *  МИНУТНЫЕ / СЕКУНДНЫЕ ТАЙМЕРЫ  [быв. FUN_code_02a1]
 * ==========================================================================*/
static void update_timers_1sec(void)
{
    sec_cnt++;
    if (reset_state_flag) reset_state_flag--;

    /* ОТКРЫТЫЙ ПУНКТ (снято 26.12.2026): правило SENSOR_VALID R 0x1BD8-0x1BF4
     * (0x00C0.3 = 0x00C0.2 && счётчик удержания 0x01C2 >= 0x0B, вызов в R 0x120)
     * в 1-секундный блок НЕ переносится: эксперимент в simavr показал другую
     * частоту/порядок (при принудительно выставленных 0x00C0 = 0x06 и
     * 0x01C2 = 0x0B R даёт 0x00C0 = 0x00 к ~1,5 с, а вариант с правилом в 1-с
     * блоке — 0x08). Нужен отдельный разбор очерёдности блоков внутри прохода.
     * Счётчик 0x01C2 (start_delay_15) готов и инкрементится верно (минутный
     * тик, R 0x7E2-0x7F8, гвард 0x00C0.2 — проверено). */

    /* Таймер мигания оттайки (перезапуск каждые 2 c) */
    if (defrost_tmr4 == 0) {
        if (mode_state & 0x21) defrost_tmr4 = 2;
    } else {
        defrost_tmr4--;
    }

    /* Таймер буззера */
    if (buzzer_timer == 0) buzzer_timer = 1;
    else                   buzzer_timer--;

    if (timer_16_a) timer_16_a--;

    /* Таймеры удержания кнопок */
    if ((btn_latch_flags & 0x01) && btn1_hold_timer != 0xFF) btn1_hold_timer++;
    else btn1_hold_timer = 0;

    if ((btn_latch_flags & 0x02) && btn2_hold_timer != 0xFF) btn2_hold_timer++;
    else btn2_hold_timer = 0;

    if (defrost_lock_cnt) defrost_lock_cnt--;
    if (test_hold_cnt != 0xFF) test_hold_cnt++;
    if (service_flags & 0x01) test_elapsed++;

    /* --- Фазовые переходы оттайки --- */
    if ((mode_state & 0x06) == 0x02) {
        mode_state |= MODE_DEFROST;
        heating_time_cnt = 0;
    }

    if (!(mode_state & MODE_DEFROST) &&
        (sensor_valid_flags & SV_CH1) &&
        !(defrost_flags & DEFROST_ACTIVE) &&
        !(alarm_flags & ALARM_SENSOR2) &&
        timer_16_d >= 7) {
        mode_state |= MODE_DEFROST;
        heating_time_cnt = 0;
        timer_16_d = 0;
    }

    /* --- Пороги для оттайки --- */
    if (!(mode_state & MODE_DEFROST) &&
        (sensor_valid_flags & SV_CH1) &&
        !(alarm_flags & ALARM_SENSOR2)) {
        stage_timeout_val = 0x32;   /* 50 */
        timing_param_1    = 4;
        timing_param_2    = 8;
    } else {
        stage_timeout_val = 0x19;   /* 25 */
        timing_param_1    = 3;
        timing_param_2    = 4;
    }

    /* --- Запуск нагрева --- */
    if ((mode_state & MODE_DEFROST) &&
        (sensor_valid_flags & SV_CH1) &&
        defrost_counter > 0x18) {
        defrost_flag_2 = 2;
        defrost_flags |= DEFROST_HEATER;
    }

    /* --- Таймеры фаз --- */
    if (timer_16_c && (output_state & OUT_COMPRESSOR)) timer_16_c--;
    if (timer_16_d) timer_16_d--;

    /* --- Таймеры дверей / компрессора --- */
    if (!(output_state & OUT_COMPRESSOR)) door_close_cnt1 = 10;
    else                                  door_close_cnt3 = 6;

    if (door_close_cnt4 == 0) defrost_flags |=  0x40;
    else                      defrost_flags &= ~0x40;

    /* --- 16-битный uptime --- */
    if (!(mode_state & MODE_ANY_DOOR_OPEN)) {
        if ((uptime_hi < 0x54 || (uint8_t)(uptime_hi + 0xAC) < (uptime_lo < 0x60)) &&
            !(defrost_flags & DEFROST_ACTIVE)) {
            uptime_lo++;
            if (uptime_lo == 0) uptime_hi++;
        }
    } else {
        if (door_open_timer < 0x3C) door_open_timer++;
        uptime_lo = 0;
        uptime_hi = 0;
        start_delay_15 = 0;
    }

    /* --- Периодическое мигание аварии --- */
    if (sec_cnt & 1) event_flags |= EVENT_ALARM_BLINK;

    /* --- Таймер test_submode --- */
    if (test_submode == 0) flags_0202 &= ~0x20;
    else                   flags_0202--;

    /* --- Переход в "тест готов" --- */
    if (sec_cnt > 0x1D) {
        if (!(service_flags & 0x01)) service_flags |= 0x02;
    }

    /* --- Минутный тик --- */
    if (sec_cnt >= 0x3C) {
        sec_cnt = 0;
        min_cnt++;

        if ((sensor_status & 0x04) && start_delay_15 < 0x0F) start_delay_15++;

        if (!(defrost_flags & DEFROST_HEATER)) heating_time_cnt = 0;
        else                                    heating_time_cnt++;

        if (defrost_accum_min < 60) {
            defrost_accum_min++;
        } else {
            defrost_accum_min = 0;
            if (defrost_counter != 0xFF) defrost_counter++;
            else                         defrost_counter = 0;
        }

        if (defrost_work_state) defrost_work_state--;

        if (door_close_cnt3 && !(output_state & OUT_COMPRESSOR)) {
            door_close_cnt3--;
        } else if (!door_close_cnt3 && (defrost_flags & DEFROST_SERVICE)) {
            defrost_flags &= ~DEFROST_SERVICE;
            task_flags |= TASK_1S;      /* -> первый запуск start() */
        }

        if (door_close_cnt1 && (output_state & OUT_COMPRESSOR)) door_close_cnt1--;

        if (!(output_state & OUT_COMPRESSOR)) {
            if (door_close_cnt4) door_close_cnt4--;
        } else {
            if (door_close_cnt2) door_close_cnt2--;
        }

        if (!(defrost_flags & DEFROST_ACTIVE) && !(alarm_flags & 0x40)) {
            if (defrost_tmr1) defrost_tmr1--;
            if (defrost_tmr3) defrost_tmr3--;
        }

        if ((mode_state & MODE_SUPER_COOL) && sensor1_raw <= 0x2F &&
            !(defrost_flags & DEFROST_ACTIVE)) {
            if (defrost_tmr2) defrost_tmr2--;
        } else {
            defrost_tmr2 = 0x3C;
        }

        if ((mode_state & MODE_SUPER_FREEZE) && sensor3_raw <= 0x84 &&
            !(defrost_flags & DEFROST_ACTIVE)) {
            if (defrost_tmr5) defrost_tmr5--;
        } else {
            defrost_tmr5 = 5;
        }

        if (alarm_blink_toggle && (alarm_flags & 0x09)) alarm_blink_toggle--;
        if (alarm_blink_phase  && (alarm_flags & 0x09)) alarm_blink_phase--;

        if (alarm_blink_toggle == 1) {
            alarm_blink_toggle = 0;
            alarm_blink_phase  = 0x1A;
            if (defrost_flags & DEFROST_ACTIVE) {
                alarm_blink_phase  = 0;
                alarm_blink_toggle = 0x24;
            }
        } else if (alarm_blink_phase == 1) {
            alarm_blink_phase  = 0;
            alarm_blink_toggle = 0x24;
        }

        if (work_minutes > 7) {
            if (!(mode_state & MODE_ANY_DOOR_OPEN) &&
                !(cmd_flags & CMD_COMP_INHIBIT) &&
                !(output_state & OUT_RELAY_PB4)) {
                timer_16_b++;
            } else {
                timer_16_b = 0;
            }

            if (comp_timer_lo && (output_state & OUT_RELAY_PB4)) comp_timer_lo--;

            if (comp_flags & 0x80) {
                if (!(output_state & OUT_RELAY_PB4)) timer_16_comp++;
                else                                 timer_16_comp = 0;
            }
        }

        if (mode_state & MODE_SUPER_FREEZE) {
            if (comp_off_timer != 0xFF) comp_off_timer++;
        }
        if (defrost_delay_cnt) defrost_delay_cnt--;
        if (high_temp_mute)    high_temp_mute--;

        if (sensor1_raw < 0x6F) temp_alarm_delay = 0;
        else if (temp_alarm_delay != 0xFF) temp_alarm_delay++;

        if (service_flags & 0x01) {
            if (test_timer == 0) service_flags |= 0x08;
            else                 test_timer--;
        }
    }

    /* --- Глобальный минутный счётчик --- */
    if (min_cnt >= 0x3C) {
        min_cnt = 0;
        cmd_flags |= CMD_EEPROM_SAVE;

        if (comp_run_min == 0xFF ||
            (alarm_flags & ALARM_SENSOR2) ||
            (mode_state & 0x21)) {
            if (alarm_flags & ALARM_SENSOR2) {
                precool_time_val = timing_param_1;
                comp_run_min     = timing_param_2;
            }
        } else {
            comp_run_min++;
        }

        if (work_minutes != 0xFF) work_minutes++;
        if (high_temp_cnt != 0xFF) high_temp_cnt++;
    }
}

/* ============================================================================
 *  ФИЛЬТР ADC  [быв. FUN_code_0594]
 *  Накопители adc_acc[4] усредняются, из них формируются sensor_filtered[].
 *
 *  ВАЖНО (сверено с R @0xB28..0xC4A, 26.12.2026): за одну секунду в
 *  adc_acc[ch] копится РОВНО 255 выборок ADCH (счётчик adc_scan_state
 *  доходит до 0xFF; та же арифметика в R: [0x01AD] == 0xFF). Оригинал берёт
 *  СТАРШИЙ БАЙТ 16-битного накопителя -- R@0xB4E `ldd r16,Z+1` -- т.е.
 *  делит сумму на 256 (сумма 255*202 = 51510 -> 201 = 0xC9).
 *  Было `>> 1` + обрезка до uint8: 51510>>1 = 25755 -> 0x9B (мусор), из-за
 *  чего sensor_filtered[] разъезжался и всё управление шло по битым данным.
 * ==========================================================================*/
static void process_adc_filters(void)
{
    if (adc_scan_state == 0xFF) {
        adc_scan_state = 0;
        alarm_mask_copy = 0;

        for (uint8_t ch = 0; ch < 4; ch++) {
            adc_temp_val = (uint8_t)(adc_acc[ch] >> 8);   /* R@0xB4E: старший байт суммы 255 выборок */
            adc_acc[ch] = 0;

            if (!(task_flags & TASK_SENSOR_SYNC)) {
                sensor_filtered[ch] = adc_temp_val;
            } else {
                if (adc_temp_val != 0xFF && (uint16_t)(adc_temp_val + 1) < sensor_filtered[ch])
                    sensor_filtered[ch]--;
                if (adc_temp_val != 0 && sensor_filtered[ch] < (uint16_t)(adc_temp_val - 1))
                    sensor_filtered[ch]++;
            }
        }

        task_flags |= TASK_SENSOR_SYNC;

        /* Применение к 4 датчикам. Слот sf[m] набирает канал (1,2,3,0)[m]
         * (см. комментарий у adc_channel_table):
         *   sf[0]=0x00C5=ADC1=выв.36=оттайка МК    -> sensor4_raw
         *   sf[1]=0x00C6=ADC2=выв.35=воздух МК     -> sensor1_raw
         *   sf[2]=0x00C7=ADC3=выв.34=воздух ХК     -> sensor3_raw
         *   sf[3]=0x00C8=ADC0=выв.37=испарит. ХК   -> sensor2_raw */
        sensor4_raw = sensor_filtered[0];
        sensor1_raw = sensor_filtered[1];
        sensor3_raw = sensor_filtered[2];
        sensor2_raw = sensor_filtered[3];
    }

    /* ВНИМАНИЕ ПО ТАЙМИНГУ (проверено симуляцией 26.12.2026). Флаг ставится
     * здесь — после обхода 4 каналов АЦП, ровно как в R: там флаг задачи
     * кнопок 0x00B9.5 выставляется в той же функции АЦП после счётчика
     * 0x01A2 == 4 (R 0xBFE…0xC52). Замер в simavr: 1000 прерываний Т2 (~1,04 с)
     * дают у R btn_hold_tick (0x01CF) = 0xF9 = 249 → темп ≈ 4,2 мс, т.е. один
     * цикл АЦП, а НЕ 1 с. Поэтому обработчик кнопок вызывается из главного
     * цикла по этому флагу, а не из 1-секундного блока. */
    task_flags |= TASK_BUTTONS;
}

/* ============================================================================
 *  ОБРАБОТКА КНОПОК  [быв. FUN_code_102b]
 * ==========================================================================*/
static void handle_button_events(void)
{
    /* --- Условие входа: смена КОДА РЕЖИМА (R 0x01F2/0x01F3, R 0x2056-0x2060) ---
     * ИСПРАВЛЕНО 26.12.2026 (перенесено из ВАРИАНТЫ\1).
     * БЫЛО (дефект разбора): сравнивались сегменты индикатора
     * `btn_state[1] == btn_state[2]` (байты SRAM 0x020C/0x020D) — ветка «смена»
     * срабатывала по картинке на экране. В R командой `cp` сравниваются
     * mode_code_prev (0x01F2) и mode_code (0x01F3).
     * Второе исправление: счётчик удержания — байт 0x01CF (btn_hold_tick), а НЕ
     * 0x00CF (test_timer): слияние обнуляло 30-тиковый отсчёт сервисного теста
     * при каждой смене кода режима. */
    if (mode_code_prev == mode_code) {
        if (btn_hold_tick != 0xFF) btn_hold_tick++;      /* R 0x2090-0x209E */
    } else {                                             /* R 0x2062-0x208E */
        status_flags_2 &= ~0x20;                         /* R 0x2062-0x206A: 0x01BD.5 */
        btn_hold_tick = 0;                               /* R 0x206C-0x2070: 0x01CF   */
        btn_edge_flags &= 0x1F;                          /* R 0x2072-0x207A: 0x01F4   */
        btn_latch_flags &= 0x7C;                         /* R 0x207C-0x2084: 0x01F5   */
        service_flags &= ~0x40;                          /* R 0x2086-0x208E: 0x00BF.6 */
    }

    mode_code_prev = mode_code;                          /* R 0x20A0-0x20A6 */

    /* ========================================================================
     *  ДИСПЕТЧЕР ПО КОДУ РЕЖИМА   (R 0x20A8…0x21D8)
     *  ВНЕСЁН 26.12.2026 (перенос из ВАРИАНТЫ\1, где разобран 25.12.2026).
     *  ПОЧЕМУ: в корневой реконструкции этот блок отсутствовал целиком, поэтому
     *  обработка кнопки с кодом 3 (R 0x217A) не была воспроизведена — последний
     *  известный несведённый участок (см. СРАВНЕНИЕ_сборки_main_с_R.md §7).
     *
     *  Фильтр R 0x20A8-0x20BE: коды 2, 4, 6, 8 уходят сразу на общий хвост
     *  0x21D8 — ни предварительный блок, ни switch для них не выполняются.
     *  Предварительный блок R 0x20C0-0x20EC: если btn_hold_tick >= 0x21, счётчик
     *  обнуляется и однократно ставится btn_latch_flags.7 (+ писк, если нет
     *  края 0x01).
     *
     *  Ветви mode_code:
     *    0 (R 0x20F0-0x2106): btn_edge_flags |= 0x84 (если бит7 не стоит);
     *    1 (R 0x2108-0x213A): start_delay_15 = 0; при cmd_flags.6 —
     *                         btn_latch_flags |= 0x40 и снять cmd_flags.6;
     *                         btn_edge_flags |= 0x21 (если бит5 не стоит);
     *    3 (R 0x217A-0x21A6): start_delay_15 = 0; инвертировать cfg_val_19
     *                         (R 0x00CC) и записать его в EEPROM 0x19;
     *                         periodic_flags |= 0x20 (R 0x0221);
     *    5 (R 0x2162-0x2178): start_delay_15 = 0; service_flags |= 0x60 (если
     *                         бит6 не стоит);
     *    7 (R 0x213C-0x2160): start_delay_15 = 0; если btn_latch_flags.0 == 0, то
     *                         btn_edge_flags |= 0x08 и btn_latch_flags |= 0x01;
     *    9 (R 0x21A8-0x21D6): start_delay_15 = 0; инвертировать бит1 байта
     *                         0x00C0, выставить бит0, новое значение бита1 —
     *                         в EEPROM 0x4B;
     *    прочие (R 0x21AA → 0x21D8): ничего.
     *
     *  Тайминг (измерено в simavr 26.12.2026): в R обработчик вызывается по
     *  флагу 0x00B9.5, который ставится в функции АЦП после обхода 4 каналов
     *  (R 0xBFE…0xC52), т.е. раз в ~4,2 мс. При 1000 прерываниях Т2 (~1,04 с)
     *  R даёт 0x01CF = 0xF9 (249 инкрементов). Реконструкция вызывает
     *  обработчик так же — по TASK_BUTTONS в конце process_adc_filters.
     * ====================================================================== */
    if (mode_code != 2 && mode_code != 4 && mode_code != 6 && mode_code != 8) {
        if (btn_hold_tick >= 0x21) {                     /* R 0x20C0-0x20C8 */
            btn_hold_tick = 0;                           /* R 0x20CA-0x20CE */
            if (!(btn_latch_flags & 0x80)) {             /* R 0x20D0-0x20D8 */
                btn_latch_flags |= 0x80;                 /* R 0x20DA-0x20DC */
                if (!(btn_edge_flags & 0x01))            /* R 0x20DE-0x20E4 */
                    buzzer_beep(0x0F, 0, 0);             /* R 0x20E6-0x20EC */
            }
        }
    }

    switch (mode_code) {
    case 0:                                              /* R 0x20F0-0x2106 */
        if (!(btn_edge_flags & 0x80)) btn_edge_flags |= 0x84;
        break;

    case 1:                                              /* R 0x2108-0x213A */
        start_delay_15 = 0;                              /* R 0x210C-0x210E */
        if (cmd_flags & 0x40) {                          /* R 0x2112-0x2118: 0x00BA.6 */
            btn_latch_flags |= 0x40;                     /* R 0x211A-0x2122 */
            cmd_flags &= ~0x40;                          /* R 0x2124-0x212C */
        }
        if (!(btn_edge_flags & 0x20))                    /* R 0x212E-0x2136 */
            btn_edge_flags |= 0x21;                      /* R 0x2138 → 0x2104 */
        break;

    case 3:                                              /* R 0x217A-0x21A6 */
        start_delay_15 = 0;                              /* R 0x217E-0x2180 */
        /* Кнопка «код режима 3»: инверсия настройки EEPROM 0x19.
         * R 0x2184-0x2192: 0x00CC != 0 ? 0 : 1 */
        cfg_val_19 = cfg_val_19 ? 0 : 1;
        periodic_flags |= 0x20;                          /* R 0x2196-0x219E: 0x0221.5 */
        eeprom_write(0x19, cfg_val_19);                  /* R 0x21A0-0x21A6 → 0x21D2 */
        break;

    case 5:                                              /* R 0x2162-0x2178 */
        start_delay_15 = 0;                              /* R 0x2166-0x2168 */
        if (!(service_flags & 0x40))                     /* R 0x216C-0x2174 */
            service_flags |= 0x60;                       /* R 0x2176 → 0x2104 */
        break;

    case 7:                                              /* R 0x213C-0x2160 */
        start_delay_15 = 0;                              /* R 0x2140-0x2142 */
        if (!(btn_latch_flags & 0x01)) {                 /* R 0x2146-0x214C */
            btn_edge_flags |= 0x08;                      /* R 0x214E-0x2156 */
            btn_latch_flags |= 0x01;                     /* R 0x2158 → 0x2104 */
        }
        break;

    case 9:                                              /* R 0x21A8-0x21D6 */
        start_delay_15 = 0;                              /* R 0x21AC-0x21AE */
        {
            /* R 0x21B2-0x21CA: бит1 байта 0x00C0 инвертируется, бит0 ставится
             * (в R — bst/bld, а не операции над байтом). Новое значение бита1
             * уходит в EEPROM 0x4B (R 0x21CC-0x21D4). */
            uint8_t bit1 = (sensor_status & 0x02) ? 0 : 1;
            sensor_status = (uint8_t)((sensor_status & ~0x02) |
                                      (bit1 ? 0x02 : 0x00)) | 0x01;
            eeprom_write(0x4B, bit1);
        }
        break;

    default:                                             /* прочие коды */
        break;                                           /* R 0x21AA → 0x21D8 */
    }

    /* ========================================================================
     *  ПОТРЕБИТЕЛИ КРАЕВ КНОПОК  (R 0x21D8…0x260A) — ПРИВЕДЕНО К R 26.12.2026
     *
     *  В R пять потребителей идут в порядке краёв 3 → 4 → 2 → 1 → 0, после них
     *  общий хвост 0x25AA…0x260A (выполняется при КАЖДОМ вызове обработчика).
     *  Исправленные ошибки прежней редакции:
     *   1) тела были перепутаны: у R край 0x02 (кнопка 1) переключает Super Cool
     *      (0x01BC.0), край 0x04 (кнопка 2) — Super Freeze (0x01BC.5), уставку ХК
     *      (0x00C1) меняет край 0x08 (кнопка 3), уставку МК (0x00C3) — край 0x10
     *      (кнопка 4);
     *   2) сервисные экраны теста у R выполняются при service_flags.0 == 1, а
     *      цикл уставок / выход из Super — при 0 (в реконструкции было наоборот);
     *   3) побочные записи идут в R 0x0221 (periodic_flags), НЕ в R 0x01BD
     *      (status_flags_2) — это разные байты;
     *   4) блока «край 0x80» (кнопка 7) в R-потребителе НЕТ;
     *   5) общий хвост стоял внутри потребителя кнопки 0 — в R он общий.
     * ====================================================================== */

    /* --- Край 3 (0x08): уставка ХК / экран сервиса  (R 0x21D8…0x2254) --- */
    if (btn_edge_flags & 0x08) {
        start_delay_15 = 0;                              /* R 0x21E0-0x21E2 */
        if (service_flags & 0x01) {                      /* R 0x21EA-0x21EC */
            /* Сервис: экран подрежима 2 */
            btn_edge_flags &= ~0x08;                     /* R 0x2256-0x225E */
            periodic_flags |= 0x10;                      /* R 0x2260-0x2268 */
            test_timer = 0x1E;                           /* R 0x226A-0x226C */
            if (test_step == 4) {                        /* R 0x2270-0x2276 */
                output_state ^= OUT_RELAY_PB4;           /* R 0x2278-0x228C: 0x00D1.1 */
                test_submode = 2;                        /* R 0x228E-0x2292: 0x0204 */
            } else if (test_step < 4 && (service_flags & 0x10)) {  /* R 0x2296-0x229E */
                if (test_step != 1) test_step++;         /* R 0x22A0-0x22AE */
            }
        } else {
            buzzer_beep(0x0F, 0x00, 0x00);               /* R 0x21EE-0x21F4: call 0x1FF0 */
            btn_edge_flags &= ~0x08;                     /* R 0x21F8-0x2200 */
            periodic_flags |= 0x10;                      /* R 0x2202-0x220A */
            if (mode_state & MODE_SUPER_COOL) {          /* R 0x220C-0x2214 */
                mode_state &= ~MODE_SUPER_COOL;          /* R 0x2216-0x221A */
                ff_temp_set = ff_temp_val;               /* R 0x221C-0x2220 */
            } else if (ff_temp_set < 3) {                /* R 0x2226-0x222C */
                ff_temp_set++;                           /* R 0x2236-0x223E */
            } else {
                ff_temp_set = 0;                         /* R 0x222E-0x2234 */
            }
            ff_temp_val = ff_temp_set;                   /* R 0x2240-0x2244 */
            eeprom_write(0x05, ff_temp_val);             /* R 0x2248-0x2250 */
        }
    }

    /* --- Край 4 (0x10): уставка МК / выход из SF / экран сервиса (R 0x22B0…0x241E) --- */
    if (btn_edge_flags & 0x10) {
        start_delay_15 = 0;                              /* R 0x22B8-0x22BA */
        if (service_flags & 0x01) {                      /* R 0x22BE-0x22C8 */
            /* Сервис: экран подрежима 3 */
            btn_edge_flags &= ~0x10;                     /* R 0x2322-0x2326 */
            periodic_flags |= 0x80;                      /* R 0x2328-0x2330 */
            test_timer = 0x1E;                           /* R 0x2332-0x2334 */
            if (test_step == 4) {                        /* R 0x2338-0x233E */
                output_state ^= OUT_DAMPER;              /* R 0x2340-0x2354: 0x00D1.5 */
                if (mode_state & MODE_DOOR1_OPEN)        /* R 0x2356-0x235A */
                    output_state &= ~OUT_FAN_EVAP;       /* R 0x235E-0x2362: 0x00D1.4 */
                else
                    output_state ^= OUT_FAN_EVAP;        /* R 0x2364-0x2374 */
                if (mode_state & MODE_DOOR2_OPEN)        /* R 0x2376-0x237A */
                    output_state &= ~OUT_RELAY_PB4;      /* R 0x237E-0x2382: 0x00D1.2 */
                else
                    output_state ^= OUT_RELAY_PB4;       /* R 0x2384-0x2394 */
                test_submode = 3;                        /* R 0x2396-0x2398 */
            } else if (test_step < 4 && (service_flags & 0x10)) {  /* R 0x239E-0x23A4 */
                if (test_step != 1) test_step++;         /* R 0x23A8-0x23B6 */
            }
        } else {
            btn_edge_flags &= ~0x10;                     /* R 0x22CA-0x22CE */
            periodic_flags |= 0x80;                      /* R 0x22D0-0x22D8 */
            if (mode_state & MODE_SUPER_FREEZE) {        /* R 0x22DA-0x22E0 */
                mode_state &= ~MODE_SUPER_FREEZE;        /* R 0x22E4-0x22E6 */
                frz_temp_val = frz_temp_set;             /* R 0x22E8-0x22EE */
            } else {
                if (frz_temp_val < 3) frz_temp_val++;    /* R 0x22F2-0x22F8 */
                else                  frz_temp_val = 0;  /* R 0x22FA-0x2300 */
                frz_temp_set = frz_temp_val;             /* R 0x230C-0x2310 */
            }
            eeprom_write(0x41, frz_temp_set);            /* R 0x2314-0x231C */
        }
    }

    /* --- Край 2 (0x04): Super Freeze (МК) / экран сервиса  (R 0x23B8…0x2466) --- */
    if (btn_edge_flags & 0x04) {
        start_delay_15 = 0;                              /* R 0x23C2-0x23C4 */
        btn_edge_flags &= ~0x04;                         /* R 0x23C8-0x23CC */
        /* R 0x23CE-0x23D8: 0x01C3 = 0, 0x01C4 = 0. В реконструкции эти два байта
         * не заведены (в R читаются только через Z); см. отчёт по сверке. */
        if (service_flags & 0x01) {                      /* R 0x23DA-0x23E2 */
            /* Сервис: экран подрежима 5 */
            test_timer = 0x1E;                           /* R 0x23E4-0x23E6 */
            if (test_step == 4) {                        /* R 0x23EA-0x23F0 */
                output_state ^= OUT_COMPRESSOR;          /* R 0x23F2-0x2402: 0x00D1.0 */
                test_submode = 5;                        /* R 0x2404-0x2406 */
            } else if (test_step < 4 && (service_flags & 0x10)) {  /* R 0x240C-0x2410 */
                if (test_step != 1) test_step++;         /* R 0x2414-0x241C */
            }
        } else {
            mode_state ^= MODE_SUPER_FREEZE;             /* R 0x2420-0x2434: 0x01BC.5 */
            if (mode_state & MODE_SUPER_FREEZE) {        /* R 0x2436-0x2438 */
                frz_temp_val = frz_temp_set;             /* R 0x243A-0x243E */
                /* R 0x2442/0x2446: 0x01EA = 0, 0x01EC = 0 — мёртвые записи,
                 * ниже сразу перезаписываются */
                frz_temp_set = frz_temp_val;             /* R 0x2450-0x2454 */
                frz_temp_val = 4;                        /* R 0x2458-0x245A */
                defrost_tmr3 = 0x78;                     /* R 0x245E-0x2460: 0x01EA */
                defrost_tmr5 = 0x05;                     /* R 0x2464-0x2466: 0x01EC */
            }
        }
    }

    /* --- Край 1 (0x02): Super Cool (ХК) / экран сервиса  (R 0x246A…0x251E) --- */
    if (btn_edge_flags & 0x02) {
        start_delay_15 = 0;                              /* R 0x2474-0x2476 */
        btn_edge_flags &= ~0x02;                         /* R 0x247A-0x247E */
        /* R 0x2480-0x248A: 0x01C3 = 0, 0x01C4 = 0 (байты не заведены) */
        if (service_flags & 0x01) {                      /* R 0x248C-0x2494 */
            /* Сервис: экран подрежима 4 */
            test_timer = 0x1E;                           /* R 0x2496-0x2498 */
            if (test_step == 4) {                        /* R 0x249C-0x24A2 */
                output_state ^= OUT_RELAY_PD6;           /* R 0x24A4-0x24B8: 0x00D1.3 */
                test_submode = 4;                        /* R 0x24BA-0x24BC */
            } else if (test_step < 4 && (output_state & OUT_FAN_EVAP)) {
                /* ВНИМАНИЕ: в R здесь проверяется НЕ service_flags.4, а бит 4
                 * образа приводов 0x00D1 (R 0x24C4-0x24C8) — особенность R. */
                if (test_step != 1) test_step++;         /* R 0x24CA-0x24D8 */
            }
        } else {
            mode_state ^= MODE_SUPER_COOL;               /* R 0x24DC-0x24EC: 0x01BC.0 */
            if (mode_state & MODE_SUPER_COOL) {          /* R 0x24EE-0x24F0 */
                ff_temp_set = ff_temp_val;               /* R 0x24F2-0x24F6 */
                /* R 0x24FA/0x24FE: 0x01E8 = 0, 0x01E9 = 0 — мёртвые записи */
                ff_temp_val = ff_temp_set;               /* R 0x2502-0x250C */
                ff_temp_set = 4;                         /* R 0x2510-0x2512 */
                defrost_tmr1 = 0xF0;                     /* R 0x2516-0x2518: 0x01E8 */
                defrost_tmr2 = 0x3C;                     /* R 0x251C-0x251E: 0x01E9 */
            }
        }
    }

    /* --- Край 0 (0x01): питание / сброс режима  (R 0x2522…0x25A8) --- */
    if (btn_edge_flags & 0x01) {
        reset_state_flag = 2;                            /* R 0x252C-0x252E: 0x00CE */
        start_delay_15 = 0;                              /* R 0x2532-0x2534 */
        btn_edge_flags &= ~0x01;                         /* R 0x2538-0x253C */
        periodic_flags |= 0x04;                          /* R 0x253E-0x2546: 0x0221.2 */
        if (!(service_flags & 0x01)) {                   /* R 0x2548-0x254E */
            /* В R это ИНВЕРСИЯ бита (bst/bld/com), а не «поставить/снять»:
             * R 0x2564-0x2574 и R 0x2586-0x2596. */
            state_flags ^= 0x02;                         /* R 0x00BD.1 */
            if (!(alarm_flags & ALARM_SENSOR1))          /* R 0x2558-0x2562: 0x00BC.0 */
                btn_hold_cnt[1] = 0;                     /* R 0x2576-0x2582: 0x00A4..0x00A7 */
        }
        eeprom_write(0x37, (state_flags >> 1) & 1);      /* R 0x2598-0x25A6 */
    }

    /* ================== ОБЩИЙ ХВОСТ обработчика  (R 0x25AA…0x260A) ==========
     * В R выполняется при КАЖДОМ вызове (в него ведут все ветви потребителей). */
    if ((service_flags & 0x22) == 0x20) {                /* R 0x25AA-0x25B4 */
        reset_state_flag = 2;                            /* R 0x25B6-0x25B8 */
        service_flags &= ~0x20;                          /* R 0x25BC-0x25C0 */
        service_flags |= 0x1A;                           /* R 0x25C2-0x25C4 */
        state_flags &= ~0x02;                            /* R 0x25C6-0x25CE */
        /* R 0x25D0-0x25DE: 0x021B…0x021E = 0 — в реконструкции байты не заведены */
    }
    if (sensor_status & 0x02)                            /* R 0x25E2-0x25F2: */
        sensor_status |= 0x04;                           /*   бит1 → бит2 (зеркало) */
    else
        sensor_status &= ~0x04;
    if (cfg_val_19 == 0)                                 /* R 0x25F4-0x2608 */
        state_flags &= ~0x01;                            /*  0x00BD.0 = !0x00CC */
    else
        state_flags |= 0x01;
}

/* ============================================================================
 *  ОБНОВЛЕНИЕ ДИСПЛЕЯ  [быв. FUN_code_1306]
 *  Формирует disp_seg[0..7], затем копирует в btn_scan_lo/hi и btn_state[0..5],
 *  откуда ISR берёт код для текущего разряда (мультиплексирование).
 * ==========================================================================*/
static void update_display_leds(void)
{
    if (service_flags & 0x01) goto final_copy;                  /* R 0x260C: 0x00BF.0 */

    /* ================= Ветвь A (R 0x261C): датчики валидны =================
     * Образ «всё погашено»: 0x00D7=0xFE, 0x00D8..0x00DE=0xFF; при 0x021F==1
     * поверх выставляются аварийные иконки, иначе — сразу копирование. */
    if (sensor_status & SENSOR_VALID) {                          /* R 0x2614: 0x00C0.3 */
        disp_seg[0] = 0xFE;
        for (uint8_t i = 1; i < 8; i++) disp_seg[i] = 0xFF;

        if (buzzer_timer == 1) {                                 /* R 0x2640: 0x021F == 1 */
            if (alarm_flags & ALARM_SENSOR3)       disp_seg[0] = 0x1E;  /* 0x00BC.3 -> 0x00D7 */
            if (alarm_flags & ALARM_SENSOR2)       disp_seg[1] = 0x1F;  /* 0x00BC.2 -> 0x00D8 */
            if (alarm_flags & ALARM_SENSOR1)       disp_seg[7] = 0x1F;  /* 0x00BC.0 -> 0x00DE */
            if (alarm_flags & ALARM_SENSOR4)       disp_seg[6] = 0x1F;  /* 0x00BC.4 -> 0x00DD */
            if (alarm_flags & ALARM_DEFROST_FAULT) disp_seg[5] = 0x1F;  /* 0x00BC.7 -> 0x00DC */

            if ((alarm_flags & ALARM_COMP_OVERHEAT) || (state_flags & 0x40))
                disp_seg[0] &= ~0x02;                            /* R 0x269A: 0x00BC.6 || 0x00BD.6 */
            else
                disp_seg[0] |=  0x02;

            if (alarm_flags) disp_seg[0] &= ~0x02;               /* R 0x26BE */
            else             disp_seg[0] |=  0x02;
        }
        goto final_copy;
    }

    /* ============== Ветвь B (R 0x26D8): датчики не валидны ================= */
    for (uint8_t i = 0; i < 8; i++) disp_seg[i] = 0x1F;
    disp_seg[2] = 0x1E;                                          /* R 0x26FA: 0x00D9 */

    switch (ff_temp_val) {                                       /* R 0x2702: 0x00C2 */
        case 1:  disp_seg[6] = 0x0F; break;                      /* 0x00DD */
        case 2:  disp_seg[5] = 0x0F; break;                      /* 0x00DC */
        case 3:  disp_seg[4] = 0x0F; break;                      /* 0x00DB */
        default: disp_seg[7] = 0x0F; break;                      /* 0x00DE */
    }

    if (state_flags & 0x02)   disp_seg[3] = 0x1D;                /* R 0x272C: 0x00BD.1 */
    if (sensor_status & 0x04) disp_seg[0] = 0x1E;                /* R 0x273C: 0x00C0.2 */
    if (state_flags & 0x01)   disp_seg[2] = 0x1C;                /* R 0x274C: 0x00BD.0 */

    /* ПРАВКА 27.12: было ветвление в default по disp_seg[0]==0; считали, что
    0x2770 проверяет 0x00D7. На 0x276E стоит ld r16,Z — флаги он не меняет,
    поэтому breq 0x27CC = ветвь frz_temp_set==3 (результат dec на 0x2768),
    а путь 0x2772 — default для 0x00C3 вне 1..3.
    Уставка FRZ: R 0x275C — switch (0x00C3) */
    switch (frz_temp_set) {
        case 1:                                                  /* R 0x2792 */
            disp_seg[0] |= 0x10; disp_seg[2] &= ~0x10;
            disp_seg[3] |= 0x10; break;
        case 2:                                                  /* R 0x27A6 */
            disp_seg[0] |= 0x10; disp_seg[2] |=  0x10;
            disp_seg[3] |= 0x10; disp_seg[1] =  0x0F; break;
        case 3:                                                  /* R 0x27CC */
            disp_seg[0] &= ~0x10; disp_seg[2] |= 0x10;
            disp_seg[3] |=  0x10; break;
        default:                                                 /* R 0x2772 */
            disp_seg[0] |=  0x10; disp_seg[2] |= 0x10;
            disp_seg[3] &= ~0x10; disp_seg[1] =  0x1D;           /* R 0x278A */
            break;
    }

    /* R 0x27E4 / 0x2868: гейт по 0x021F — иконки гасятся битами 0xE0 либо маской 0x1F */
    if (buzzer_timer == 1) {
        if (alarm_flags & ALARM_SENSOR3)       disp_seg[0] |= 0xE0;
        if (alarm_flags & ALARM_SENSOR2)       disp_seg[1] |= 0xE0;
        if (alarm_flags & ALARM_SENSOR1)       disp_seg[7] |= 0xE0;
        if (alarm_flags & ALARM_SENSOR4)       disp_seg[6] |= 0xE0;
        if (alarm_flags & ALARM_DEFROST_FAULT) disp_seg[5] |= 0xE0;

        if ((alarm_flags & ALARM_COMP_OVERHEAT) || (state_flags & 0x40))
            disp_seg[0] &= ~0x02;                                /* R 0x2846 */
        else
            disp_seg[0] |=  0x02;
    } else if (buzzer_timer == 0) {
        disp_seg[0] &= 0x1F; disp_seg[1] &= 0x1F; disp_seg[2] &= 0x1F;
        disp_seg[5] &= 0x1F; disp_seg[6] &= 0x1F; disp_seg[7] &= 0x1F;
        if (alarm_flags) disp_seg[0] &= ~0x02;                   /* R 0x28A8 */
        else             disp_seg[0] |=  0x02;
    }

    /* --- Дверь / режим (R 0x28BA) --- */
    if ((ff_temp_val != 0 && !(state_flags & 0x04)) || (mode_state & 0x21))
        disp_seg[1] |=  0x02;
    else
        disp_seg[1] &= ~0x02;

    if (mode_state & MODE_SUPER_FREEZE) {                            /* R 0x28E6: 0x01BC.5 */
        disp_seg[0] &= ~0x04;
        disp_seg[0] |=  0x08;
    } else {
        disp_seg[0] |= 0x0C;
    }

    disp_seg[1] |= 0x08;                                         /* R 0x2900 */
    disp_seg[2] |= 0x08;
    disp_seg[3] |= 0x08;

    if (mode_state & MODE_SUPER_COOL) disp_seg[1] &= ~0x04;          /* R 0x291E: 0x01BC.0 */
    else                          disp_seg[1] |=  0x04;

    disp_seg[4] |= 0x08;                                         /* R 0x2936 */
    disp_seg[5] |= 0x08;
    disp_seg[6] |= 0x08;
    disp_seg[7] |= 0x08;

    /* --- Мигание при оттайке: R 0x295E / 0x299A / 0x29E6 (0x01EB == 2) --- */
    if ((mode_state & 0x21) == 0x21 && defrost_tmr4 == 2) {       /* R 0x2972 */
        disp_seg[0] &= 0xF3;
        disp_seg[2] |= 0x08;
        disp_seg[3] |= 0x08;
        disp_seg[1] &= 0xF3;
        disp_seg[4] &= ~0x08;
        disp_seg[5] &= ~0x08;
        disp_seg[6] |= 0x08;
        disp_seg[7] |= 0x08;
    } else if ((mode_state & MODE_SUPER_FREEZE) && defrost_tmr4 == 2) { /* R 0x29A0 */
        disp_seg[0] &= 0xF3;
        disp_seg[2] |= 0x08;
        disp_seg[3] |= 0x08;
        disp_seg[1] &= ~0x08; disp_seg[1] |= 0x04;
        disp_seg[4] |= 0x08;
        disp_seg[5] |= 0x08;
        disp_seg[6] |= 0x08;
        disp_seg[7] |= 0x08;
    } else if ((mode_state & MODE_SUPER_COOL) && defrost_tmr4 == 2) { /* R 0x29EC */
        disp_seg[0] |= 0x0C;
        disp_seg[2] |= 0x08;
        disp_seg[3] |= 0x08;
        disp_seg[1] &= ~0x04; disp_seg[1] |= 0x08;
        disp_seg[4] &= ~0x08;
        disp_seg[5] &= ~0x08;
        disp_seg[6] |= 0x08;
        disp_seg[7] |= 0x08;
    /* --- те же ветви при 0x01EB == 1: R 0x2A52 / 0x2A88 / 0x2AE8 --- */
    } else if ((mode_state & 0x21) == 0x21 && defrost_tmr4 == 1) { /* R 0x2A52 */
        disp_seg[0] &= 0xF3;
        disp_seg[2] &= ~0x08;
        disp_seg[3] &= ~0x08;
        disp_seg[1] &= 0xF3;
        disp_seg[4] &= ~0x08;
        disp_seg[5] &= ~0x08;
        disp_seg[6] &= ~0x08;
        disp_seg[7] &= ~0x08;
    } else if ((mode_state & MODE_SUPER_FREEZE) && defrost_tmr4 == 1) { /* R 0x2A88 */
        disp_seg[0] &= 0xF3;
        disp_seg[2] &= ~0x08;
        disp_seg[3] &= ~0x08;
        disp_seg[1] &= ~0x08; disp_seg[1] |= 0x04;
        disp_seg[4] |= 0x08;
        disp_seg[5] |= 0x08;
        disp_seg[6] |= 0x08;
        disp_seg[7] |= 0x08;
    } else if ((mode_state & MODE_SUPER_COOL) && defrost_tmr4 == 1) {  /* R 0x2AE8 */
        disp_seg[0] |= 0x0C;
        disp_seg[2] |= 0x08;
        disp_seg[3] |= 0x08;
        disp_seg[1] &= ~0x04; disp_seg[1] |= 0x08;
        disp_seg[4] &= ~0x08;
        disp_seg[5] &= ~0x08;
        disp_seg[6] &= ~0x08;
        disp_seg[7] &= ~0x08;
    }

    /* --- Хвост R 0x2B42: копия 0x00D7..0x00DE -> 0x020B..0x0212 (порядок 1:1) --- */
final_copy:
    /* Копирование в буфер, который читает ISR */
    btn_scan_lo = disp_seg[0];
    btn_scan_hi = disp_seg[1];
    btn_state[0] = disp_seg[2];
    btn_state[1] = disp_seg[3];
    btn_state[2] = disp_seg[4];
    btn_state[3] = disp_seg[5];
    btn_state[4] = disp_seg[6];
    btn_state[5] = disp_seg[7];

    /* --- R 0x2B82-0x2B84: сразу за снимком образа — выбор кода режима --- */
    button_mode_update();
}

/* ============================================================================
 *  ВЫБОР КОДА РЕЖИМА   (R 0x2B88…0x2DCA — хвост формирователя образа)
 *
 *  ВНЕСЕНО 26.12.2026 (перенос из ВАРИАНТЫ\1; там разобрано 25.12.2026).
 *  В R этот код идёт сразу за снимком 0x00D7…0x00DE → 0x020B…0x0212 и
 *  присвоением mode_code = 8 (R 0x2B82). Код уточняется по 32-битным счётчикам
 *  удержания кнопок (btn_hold_cnt[0..5], btn_mode_cnt_a0, btn_mode_cnt_a4).
 *  Порог «длинного» удержания — 0xFB (251 такт опроса), для режима 5 —
 *  0x012D (301 такт). Блоки 9/3/1 не завершают выбор: далее всегда проверяются
 *  условия 1 (по btn_hold_cnt[4..5]) и 5 (по btn_hold_cnt[0..1]). Фактический
 *  приоритет: 5 > 1 > 9 > 3 > 1 > 8 (значение по умолчанию).
 * ==========================================================================*/
static void button_mode_update(void)
{
    mode_code = 8;                                        /* R 0x2B82-0x2B84 */

    /* R 0x2B88-0x2BC4: кнопки 2 и 3 не удерживаются — снять блокировку */
    if (btn_hold_cnt[1] == 0 && btn_hold_cnt[2] == 0) {
        if (!(service_flags & 0x01)) {
            if (periodic_flags & 0x04)                     /* R 0x2BB8-0x2BC4 */
                periodic_flags &= ~0x04;
        }
    }

    /* --- R 0x2BC6: кандидат 9 (удержана кнопка 0, счётчики 1..3 нулевые) --- */
    if (btn_hold_cnt[0] < 0xFB) goto l_2c2e;              /* R 0x2BDA */
    if (btn_hold_cnt[1] || btn_hold_cnt[2] || btn_hold_cnt[3]) goto l_2c2e;
    if (((sensor_status & 0x01) | (service_flags & 0x01)) == 0)
        mode_code = 9;                                    /* R 0x2C2A-0x2C2C */
    goto l_2cfe;                                          /* R 0x2C28 */

l_2c2e:
    /* --- R 0x2C2E: кандидат 3 (удержана кнопка 3, счётчики 0..2 нулевые) --- */
    if (btn_hold_cnt[3] < 0xFB) goto l_2c94;              /* R 0x2C42 */
    if (btn_hold_cnt[0] || btn_hold_cnt[1] || btn_hold_cnt[2]) goto l_2c94;
    if ((periodic_flags & 0x20) || (service_flags & 0x01))
        goto l_2cfe;                                      /* R 0x2C86 / 0x2C8E */
    mode_code = 3;                                        /* R 0x2C90-0x2C92 */
    goto l_2cfe;

l_2c94:
    /* --- R 0x2C94: кандидат 1 (удержаны кнопки 2 и 3, 0..1 нулевые) --- */
    if (btn_hold_cnt[2] < 0xFB) goto l_2cfe;
    if (btn_hold_cnt[3] < 0xFB) goto l_2cfe;
    if (btn_hold_cnt[0] || btn_hold_cnt[1]) goto l_2cfe;
    if (service_flags & 0x01) goto l_2cfe;                /* R 0x2CE8-0x2CEE */
    if (periodic_flags & 0x04) goto l_2cfe;               /* R 0x2CF0-0x2CF6 */
    mode_code = 1;                                        /* R 0x2CF8-0x2CFC */

l_2cfe:
    /* --- R 0x2CFE: кандидат 1 по aux-счётчикам (удержаны кнопки 4 и 5) --- */
    if (btn_hold_cnt[4] >= 0xFB && btn_hold_cnt[5] >= 0xFB &&
        btn_mode_cnt_a0 == 0 && btn_mode_cnt_a4 == 0 &&
        !(service_flags & 0x01) && !(periodic_flags & 0x04))
        mode_code = 1;                                    /* R 0x2D62-0x2D64 */

    /* --- R 0x2D68: кандидат 5 (кнопки 0 и 1 удержаны по 0x012D такта) --- */
    if (btn_hold_cnt[0] >= 0x12D && btn_hold_cnt[1] >= 0x12D &&
        btn_hold_cnt[2] == 0 && btn_hold_cnt[3] == 0 &&
        !(service_flags & 0x03))
        mode_code = 5;                                    /* R 0x2DC4-0x2DC6 */
}

/* ============================================================================
 *  СЕРВИСНЫЙ / ТЕСТОВЫЙ РЕЖИМ  [быв. FUN_code_0679]
 * ==========================================================================*/
static void run_service_test_mode(void)
{
    service_flags &= ~0x40;

    switch (test_step) {
    case 1:
        for (uint8_t i = 0; i < 8; i++)
            disp_seg[i] = (status_flags_2 & 0x02) ? 0xFF : 0x00;
        if (!(test_init_flags & 0x10)) {
            buzzer_beep(0xFF, 0, 0);        /* 2.55 c */
            test_init_flags |= 0x10;
        }
        break;

    case 2:
        for (uint8_t i = 0; i < 8; i++) disp_seg[i] = 0xFF;
        disp_seg[3] = 0xF7;
        disp_seg[1] = 0xFB;
        check_door_switches();
        break;

    case 3:
        check_door_switches();
        switch (test_submode) {
            case 5: adc_temp_val = test_sensor[1]; break;
            case 3: adc_temp_val = test_sensor[0]; break;
            case 7: adc_temp_val = test_sensor[3]; break;
            case 9: adc_temp_val = test_sensor[2]; break;
        }
        display_service_sensor_value(adc_temp_val);
        break;

    case 4:
        for (uint8_t i = 0; i < 8; i++) disp_seg[i] = 0xFF;
        check_door_switches();
        break;

    default:
        break;
    }
}

/* Индикация значения датчика в сервисном режиме (две зоны: <0x1E / >=0x1E) */
static void display_service_sensor_value(uint8_t v)
{
    if (v < 0x1E) {
        disp_seg[2] |= 0x08;
        disp_seg[0] |= 0x0C;
        disp_seg[1] |= 0x08;
        disp_seg[3] |= 0x08;
        if (v & 1)    disp_seg[7] |= 0x08; else disp_seg[7] &= ~0x08;
        if (v & 2)    disp_seg[5] |= 0x08; else disp_seg[5] &= ~0x08;
        if (v & 4)    disp_seg[1] |= 0x04; else disp_seg[1] &= ~0x04;
        if (v & 8)    disp_seg[4] |= 0x08; else disp_seg[4] &= ~0x08;
        if (v & 0x10) disp_seg[6] |= 0x08; else disp_seg[6] &= ~0x08;
    } else {
        v -= 0x1E;
        disp_seg[6] |= 0x08;
        disp_seg[4] |= 0x08;
        disp_seg[1] |= 0x04;
        disp_seg[5] |= 0x08;
        disp_seg[7] |= 0x08;
        if (v & 1)    disp_seg[3] &= ~0x08; else disp_seg[3] |= 0x08;
        if (v & 2)    disp_seg[1] &= ~0x08; else disp_seg[1] |= 0x08;
        if (v & 4)    disp_seg[0] &= ~0x04; else disp_seg[0] |= 0x04;
        if (v & 8)    disp_seg[0] &= ~0x08; else disp_seg[0] |= 0x08;
        if (v & 0x10) disp_seg[2] &= ~0x08; else disp_seg[2] |= 0x08;
    }
}

/* ============================================================================
 *  UART — ТОЛЬКО ДИАГНОСТИЧЕСКИЙ РАЗЪЁМ  [быв. FUN_code_16f5]
 *
 *  ВНИМАНИЕ: этот интерфейс — сервисный порт для заводского диагностического
 *  тестера/программатора (PD0/PD1, 9600 8N1). К рабочему алгоритму холодильника
 *  отношения не имеет: без подключённого тестера блок работает штатно, а приём
 *  байт просто игнорируется.
 *
 *  Диагностического тестера нет -> разбор протокола НЕ ТРЕБУЕТСЯ.
 *  Код оставлен как минимальный каркас (чтобы файл оставался цельным и
 *  компилируемым) и может быть полностью вырезан. При разборе логики
 *  холодильника эти две функции можно не читать.
 * ==========================================================================*/
static void uart_rx_isr(void)
{
    uint8_t byte = UDR;
    uart_rx_byte = byte;

    if (timer_flags & 0x01) return;         /* ждём обработки */

    if (!(timer_flags & 0x02)) {
        countdown_flag = 0xF0;              /* тайм-аут пакета ≈240 мс */
        timer_flags |= 0x02;
    }

    if (countdown_val < 16) proto_buf[countdown_val] = byte;
    proto_cnt_c++;

    if (proto_cnt_c >= 5) {
        if (timer_flags & 0x08) timer_flags &= ~0x08;
        else                    timer_flags |=  0x08;
    }

    uint8_t sum = (uint8_t)(proto_cnt_a + proto_cnt_b + proto_cnt_c + proto_cnt_d + 1);
    if (sum == 0) {
        timer_flags &= 0xCD;
        timer_flags |= 0x01;                /* пакет готов */
        if (!(timer_flags & 0x08) && proto_state > 0x7F)
            timer_flags &= ~0x01;
    } else {
        timer_flags &= ~0x01;
    }

    countdown_val = 0;
}

static void uart_service_protocol(void)
{
    if (!(timer_flags & 0x01)) {
        timer_flags &= ~0x01;
        return;
    }

    switch (proto_state) {
    case 1:
        if (proto_cnt_b > 5) { timer_flags &= ~0x01; return; }
        proto_rx_byte = (countdown_val < 16) ? proto_buf[countdown_val] : 0;
        timer_flags |= 0x40;
        break;

    case 2:
        proto_rx_byte = 0xAA;               /* версия / идентификатор */
        timer_flags |= 0x40;
        break;

    case 3:
        proto_rx_byte  = proto_buf[0];
        proto_last_byte = (uint8_t)(0xFF - proto_rx_byte);
        spi_byte_cnt = 1;
        timer_flags |= 0x50;
        break;

    case 4:
        do {
            proto_tick_snap = (uint8_t)(tick_100 & 0x7F);
        } while (proto_tick_snap == 0);
        proto_rx_byte = proto_tick_snap;
        timer_flags |= 0x40;
        break;

    case 5:
        if (proto_cnt_b < 0x2A) {
            proto_rx_byte = (proto_cnt_b < 8) ? proto_tx_buf[proto_cnt_b] : 0;
        }
        break;

    default:
        timer_flags &= ~0x01;
        break;
    }

    if (!(timer_flags & 0x01)) {
        timer_flags &= 0x8B;
        return;
    }

    if (!(timer_flags & 0x30)) {
        timer_flags |= 0x04;
        proto_last_byte = (uint8_t)~proto_rx_byte;
    }

    UCSRB |= (1 << UDRIE);                  /* разрешить прерывание TX */
}

/* ============================================================================
 *  ЖУРНАЛ ПРАВОК — дополнять при каждой правке (в тексте ей отвечает пометка «ПРАВКА <дата>: …»)
 * ============================================================================
 *  26.12.2026 — P13, сравнение выходных таймлайнов R <-> recon:
 *    1. ff_table: 4 -> 5 элементов (+ 0x05)            R 0x00E5..0x00E9, ветка lds 0x00FD
 *    2. Пороги FRZ: арифметика -> 4 ленты SRAM          R 0x1310 (fan), R 0x16C6 (ff)
 *    3. ladder5(): зажим индекса на 5-м элементе        R 0x1310
 *    4. Блок 0x1C94 сделан безусловным                R 0x1C94..0x1CA0
 *    5. Пауза: alarm_blink_phase (было bl_toggle)      R 0x1CA2..0x1CB0 — 0x00DF
 *    6. Выдержки: 16-битные timer_16_c/d                R 0x1CBC — 0x01DF/0x01E1 = 480/60
 *    7. PB1: по датчику 1 (0x00C5), сравнение «< 0x4B»  R 0x1CD4..0x1D02 (0x1CE8, 0x1E04)
 *    8. Вентилятор испарителя: по timer_16_d            R 0x1D04..0x1D26 — 0x01E1
 *    9. Гистерезис испарителя развёрнут (вкл при C7 >= lo)  R 0x1348..0x1386
 *   10. То же правило PB1 во второй функции              R 0x1CD4 (иначе две реализации
 *       конфликтовали бы по порядку вызова)
 *   11. Датчик в гейте PB1: sensor1_raw -> sensor4_raw    R 0x1CE8/0x1E04 читают 0x00C5
 *       (это датчик оттайки МК, ADC1/выв.36, он же в проверке +10 °C / 0x9F)
 *  Контроль: сборка 0 предупреждений, flash 16369, OSCCAL 0xAC;
 *  результаты — fw_cmp\r_sim\sim_norm\ОТЧЁТ_P13_R_vs_recon.md
 *  27.12.2026 — P95/P97/P98, прогон со стимулом кнопок (расхождение PB3):
 *   12. button_scan_poll: гейт инкремента для idx 0..3 инвертирован
 *       R 0x337C..0x3390, R 0x36F0..0x3704 (счётчики 0x00A0/0x00A4/
 *       0x00A8/0x00AC растут при (0x00BD & 0x02)==0 и (0x00C0 & 0x08)==0);
 *       idx 4/5 (0x00B0/0x00B4) — без изменений, гейт != 0 (R 0x3470,
 *       R 0x362A); idx 6/7 гейт в R не установлен, оставлено как было
 *  27.12.2026 — P101, разбор расхождения счётчиков кнопок и PB3:
 *   13. button_scan_poll: событие (start_delay_15 = 0, писк, btn_edge_flags/
 *       btn_latch_flags |= 1<<idx) перенесено из ветки "нажато" (порог
 *       *cnt == 0x10) в ветку ОТПУСКАНИЯ при *cnt >= 0x10 — в R порог
 *       проверяется только там (R 0x3224/0x34C0/0x358E/0x35BA/0x367A/0x36C0),
 *       нажатие лишь инкрементирует счётчик (R 0x0E60/0x0E6C/0x0E7E).
 *       ОТКРЫТО: маски 1<<idx в R различаются по классу ключа (проверено для
 *       ключа со счётчиком 0x00A0: R 0x3272 `0x01F4 |= 0x84` = край 0x04 +
 *       защёлка 0x80, сброс защёлки — R 0x3204 `&= 0x7F`; для 0x00AC:
 *       R 0x35DC `0x01F4 |= 0x42`; для класса 0x00B0/0x00B4 — только защёлка
 *       R 0x34D0/R 0x35EE `0x01F5 |= 0x40` + снятие 0x00BA.6) — не перенесено,
 *       нужна полная таблица «индекс recon -> пин/маска R».
 *  27.12.2026 — П1, таблица масок кнопок (закрывает ОТКРЫТОЕ п.13):
 *   14. button_scan_poll: вместо `1<<idx` для всех ветвей — таблица масок R
 *       с гейтами и перекрёстными проверками «сосед по паре == 0»:
 *       idx0 (0x00A0) -> R 0x31FE..0x32AA, `0x01F4 |= 0x84` (защёлка 0x80 +
 *         край 0x04), гейты 0x0221.2 / 0x00C0.3 / порог / 0x00BD.1 /
 *         0x00C0.0 / 0x00A4 == 0 / 0x01F4.7 / 0x00BA.6, рукопожатие
 *       idx1 (0x00A4) -> R 0x33AE..0x344C, `0x01F4 |= 0x10` +
 *         `0x01F5 |= 0x02`, гейты 0x0221.2 / 0x00C0.3 / порог / 0x00BD.1 /
 *         0x00C0.0 / 0x00A0 == 0 / 0x01F5.1 / 0x00BA.6
 *       idx2 (0x00A8) -> R 0x3722..0x37B8, `0x01F4 |= 0x08` +
 *         `0x01F5 |= 0x01`, гейты 0x0221.2 / 0x00C0.3 / порог / 0x00BD.1 /
 *         0x00AC == 0 / 0x01F5.0 / 0x00BA.6
 *       idx3 (0x00AC) -> R 0x3568..0x35FC, `0x01F4 |= 0x42` (край 0x02 +
 *         защёлка 0x40), снятие 0x01F4.6 в начале, гейты 0x0221.2 /
 *         0x00C0.3 / порог / 0x00BD.1 / 0x0221.5 / 0x00A8 == 0 / 0x01F4.6 /
 *         0x00BA.6
 *       idx4/5 (0x00B4/0x00B0, класс B): на НАЖАТИИ при 0x00BD.1 и 0x00BA.6
 *         и счётчике >= 0x10 — `0x01F5 |= 0x40`, снятие 0x00BA.6, сброс
 *         счётчика, писк (R 0x34A0..0x34F0, R 0x365A..0x36AC)
 *       idx6/7 (aux) — масок не пишут, только сброс счётчика
 *       Сброс счётчика — на всех путях (R 0x3292/0x344C/0x35FC/0x37B8),
 *       поэтому в паре (0x00A0,0x00A4) срабатывает тот, кто опрашивается
 *       позже (idx1), в паре (0x00A8,0x00AC) — тоже позже (idx3); ранние
 *       ветви пропускаются по «сосед != 0». Писк PB3 — только при
 *       прохождении всех гейтов (R 0x3258/0x342C стоит за проверкой соседа).
 *  27.12.2026 — переразбор ветвей R по следу p97/p101, закрытие п.14:
 *   15. button_scan_poll переписан на структуру R: ветви привязаны к КЛЮЧАМ
 *       матрицы, а не к индексам развёртки. Введены помощники:
 *       btn_branch_press — блоки 1..4 (счётчик режима при 0x00BD.1 | 0x00C0.3,
 *         запрос писка `0x01F5 |= 0x40` R 0x34D0/0x368A, сброс
 *         start_delay_15 R 0x351A/0x36D4) и btn_key_event — блок 5 +
 *         обработчик (порог 0x10, писк, рукопожатие 0x00BA.6, снятие «своего»
 *         бита защёлки в начале, маски 0x84 / 0x10+0x02 / 0x08+0x01 / 0x42,
 *         сброс счётчика и побочных флагов 0x00C0.0 / 0x0221.7 / 0x0221.4 /
 *         0x00BF.4+0x0221.5).
 *       Маппинг шагов: idx0 -> 0x00A4 (счётчик режима R 0x0217), idx1 ->
 *         0x00B4 + 0x00AC, idx2 -> 0x00B0 + 0x00A8, idx7 -> 0x00A0 (счётчик
 *         режима R 0x0213), idx3..6 — ключей нет. Было по индексам
 *         (0x00A0..0x00B4 = idx0..5) — не совпадало с R (p97_slotcnt.txt).
 *       btn_aux_cnt/btn_aux2_cnt переименованы в btn_mode_cnt_a0/a4: это
 *         счётчики R 0x0213/0x0217, их же читает button_mode_update
 *         (R 0x2D2A/R 0x2D3E).
 *  27.12.2026 — P104/P105, расхождение образа индикации (байты 0 и 3) в окне кнопки:
 *   16. update_display_leds: ветвь уставки FRZ — добавлен отдельный case 3
 *       (R 0x27CC: disp_seg[0] &= ~0x10, disp_seg[2] |= 0x10,
 *       disp_seg[3] |= 0x10), default приведён к пути R 0x2772
 *       (disp_seg[0] |= 0x10, disp_seg[2] |= 0x10, disp_seg[3] &= ~0x10,
 *       disp_seg[1] = 0x1D). Раньше «0x00C3 == 3» попадал в default, из-за
 *       чего бит 0x10 переезжал с 3-й цифры на 0-ю.
 * ==========================================================================*/

/* ============================================================================
 *  КОНЕЦ ФАЙЛА
 * ==========================================================================*/
