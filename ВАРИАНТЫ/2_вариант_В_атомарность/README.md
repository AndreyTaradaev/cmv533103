# Вариант В — атомарность ISR ↔ main (правка (б))

`main.c` = вариант 1 + **20 правок**, устраняющих read-modify-write гонки между
главным циклом и `ISR(TIMER2_OVF)` по общим флаговым байтам и счётчикам.
Открытые пункты (а) см. в `..\СРАВНЕНИЕ_вариантов.md`.

> ⚠️ Это **осознанное отклонение от оригинала**. В R те же самые неатомарные RMW
> есть (оба контекста пишут в `0x00B8`, `0x01BD`, `0x0221` без `cli/sei`).
> Правка делает поведение **надёжнее**, но **не идентичнее** эталону. Для сверки
> с R используйте вариант 1.

> **Правка от 25.12.2026 (лид `0x01F3`, перенесена из варианта 3).**
> Добавлены переменные `mode_code` (R `0x01F3`) / `mode_code_prev` (R `0x01F2`),
> функция `button_mode_update()` (R `0x2B82…0x2DCA`, инструкция-в-инструкцию),
> её вызов из конца `update_display_leds()` и замена условия входа
> `handle_button_events` с `btn_state[1] == btn_state[2]` на
> `mode_code_prev == mode_code`. Это **устранение дефекта разбора**, а не правка
> надёжности: места правок атомарности и лида не пересекаются, `flags_clr`
> в шапке `handle_button_events` сохранены. Подробности —
> `..\3_лид_01F3\ОТЧЁТ_лид_01F3.md`.
>
> **Правка от 25.12.2026 (диспетчер `mode_code`, R `0x20A8…0x21D8`).**
> Внесён блок действий по коду режима (фильтр 2/4/6/8, предварительный блок по
> счётчику удержания, `switch` по `mode_code`: коды 0/1/3/5/7/9). RMW по
> `btn_edge_flags`/`btn_latch_flags` в новом коде — через `flags_set()`/
> `flags_clr()`. Сборка: 10 914 → **11 334 Б**. Подробности —
> `ОТЧЁТ_диспетчер_mode_code.md`.

## Состав

| файл | размер | что это |
|---|---|---|
| `main.c` | 112 284 Б (2589 строк) | правленый исходник (шапка помечена «ВАРИАНТ В») |
| `main.elf` | 23 488 Б | ELF сборки |
| `main.hex` | 31 898 Б | Intel HEX |
| `main_rebuilt_flash.bin` | 11 334 Б | «прошивка» (+52 Б к варианту 1) |
| `main_rebuilt_dump.asm` | 442 454 Б | дизасм сборки |
| `ОТЧЁТ_диспетчер_mode_code.md` | — | отчёт по последней правке |
| `build.ps1` | — | сборка одной командой |
| полный diff | 14 173 Б | `..\diff_вариант1_вариант2.txt` |

## Результат сборки

```
Program:   11334 bytes (69.2% Full)     было 10914  (+420 Б — диспетчер mode_code)
Data:        240 bytes (23.4% Full)     (.data 16 + .bss 224)

__vector_4  (TIMER2_OVF)  0x0A64   (0x370 байт — как в варианте 1)
__vector_11 (USART_RXC)   0x0DD4
__vector_12 (USART_UDRE)  0x0EB2
main                      0x0F3E
flags_set                 0x0220 (16 Б)
flags_clr                 0x0230 (18 Б)
buzzer_beep               0x026A (36 Б)
button_scan_poll          0x028E (размер 0xC4)
mode_hold_tick 0x00A6, mode_toggle_bits 0x00A7, mode_code 0x00A9,
special_mode_setting 0x00A5  (SRAM, по `avr-nm -n`)
```
Предупреждений `-Wall` — нет.

## Что именно сделано

**Добавлены хелперы** (с сохранением/восстановлением `SREG`, поэтому вложенность
безопасна):

* `flags_set(reg, mask)` / `flags_clr(reg, mask)` — RMW по байту под `cli()`;
* `btn_counters_clear()` — обнуление `btn_hold_cnt[0..5]`, `btn_aux_cnt`,
  `btn_aux2_cnt` под `cli()` (ISR инкрементирует эти 32-битные счётчики по Z).

Обоснование достаточности: ISR не может быть прерван главным циклом, поэтому
защищать нужно **только ветвь main**; внутри `cli()`-секции main ISR вообще не
выполнится. Читатели однобайтовых флагов в main (`if (task_flags & …)`) в защите
не нуждаются — однобайтовое чтение атомарно на AVR.

**Защищённые места (main-контекст):**

| № | место | было | стало |
|---|---|---|---|
| 1 | планировщик: сброс счётчиков кнопок | `for(…) btn_hold_cnt[i]=0; btn_aux_cnt=0; btn_aux2_cnt=0;` | `btn_counters_clear()` |
| 2 | 1-сек. задачи | `event_flags &= ~EVENT_1S_TICK` | `flags_clr(…)` |
| 3 | ADC-фильтр | `task_flags &= ~TASK_ADC_READY` | `flags_clr(…)` |
| 4 | кнопки | `task_flags &= ~TASK_BUTTONS` | `flags_clr(…)` |
| 5 | watchdog | `wdt_timeout_cnt++` / `wdt_clear_flag = 0` | критическая секция |
| 6 | self-test (после 15 с) | `task_flags \|= TASK_1S` | `flags_set(…)` |
| 7 | `check_door_switches` | `btn_latch_flags &= ~0x40` | `flags_clr(…)` |
| 8 | мигание аварии | `status_flags_2 \|= 0x04`, `&= ~0x04`, `event_flags &= ~EVENT_ALARM_BLINK` | `flags_set/clr` |
| 9 | `update_timers_1sec` | `event_flags \|= EVENT_ALARM_BLINK` | `flags_set(…)` |
| 10 | минутный тик (выход из сервиса) | `task_flags \|= TASK_1S` | `flags_set(…)` |
| 11 | `process_adc_filters` | `task_flags \|= TASK_SENSOR_SYNC` | `flags_set(…)` |
| 12 | `process_adc_filters` | `task_flags \|= TASK_BUTTONS` | `flags_set(…)` |
| 13 | `handle_button_events` (шапка) | `status_flags_2 &= ~0x20`, `btn_edge_flags &= 0x1F`, `btn_latch_flags &= 0x7C` | `flags_clr(…)` ×3 |

*Кроме правок атомарности, 25.12.2026 сюда перенесён лид `0x01F3` из варианта 3
(см. врезку в начале): условие входа шапки теперь `mode_code_prev == mode_code`,
сбросы в ней по-прежнему через `flags_clr`.*
| 14 | кнопка 0 | `btn_edge_flags &= ~0x01`, `status_flags_2 \|= 0x04`, `btn_hold_cnt[1]=0` | `flags_clr/set` + крит. секция |
| 15 | кнопка 1 | `btn_edge_flags &= ~0x02`, `status_flags_2 \|= 0x04` | `flags_clr/set` |
| 16 | кнопка 2 | `btn_edge_flags &= ~0x04`, `status_flags_2 \|= 0x04` | `flags_clr/set` |
| 17 | кнопка 3 | `btn_edge_flags &= ~0x08`, `status_flags_2 \|= 0x10` | `flags_clr/set` |
| 18 | `buzzer_beep` | группа из 5 счётчиков пишется как есть | под `cli()` |
| 19 | `buzzer_update_state` | тело | под `cli()` |

## Остаточные (не устраняемые этой правкой) гонки

* `start_delay_15 = 0` выполняется **в ISR** (`button_scan_poll`), а main делает
  `start_delay_15++`. Это не RMW-гонка с потерей модификации, а «гонка намерений»
  (сброс против инкремента) — есть и в оригинале. Лечится только сменой структуры
  (флаг + обработка в main), вне объёма правки (б).
* 8-битные счётчики, которые пишет только ISR либо только main (`tick_10`,
  `tick_100`, `door*_debounce`, `countdown_flag`, `adc_*`), в защите не нуждаются.

## Что проверить на железе/стенде

1. Реакция на 4 кнопки: короткий писк ≈156 мс, удержание, сервисный вход (кнопка 3)
   — не должны «залипать» флаги.
2. Мигание аварии и 1-секундный тик (`EVENT_1S_TICK`/`status_flags_2`) при
   одновременном нажатии кнопки.
3. Длинный писк «дверь открыта» (60 × 0,52 с), отсутствие «залипшего» звука.
4. Watchdog: серия `wdt_timeout_cnt++` в main против сброса в ISR — отсутствие
   ложных сбросов МК.

## Сборка

```
powershell -File build.ps1
```
(команды — те же, что в варианте 1; результат — см. таблицу выше)

Параметры сборки `-Toolchain 8.5.0` / `-Lto` / `-OutDir <папка>` и разбор эффекта
LTO и второго тулчейна — `..\SBORKA_s_flto_i_avr-gcc-8.5.0.md`.
