# -*- coding: utf-8 -*-
"""Семантические правки main.c: карта EEPROM (R) и флаги SRAM 0x01BC."""
import io, sys

P = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\main.c"
R = "\r\n"

def L(*lines):
    return R.join(lines)

edits = []

# --- A. Заголовок блока определений mode_state -------------------------------
edits.append((
L("/* --- mode_state --- */",
  "#define MODE_SUPER_COOL         0x01   /* обе двери закрыты                      */",
  "#define MODE_ANY_DOOR_OPEN       0x02",
  "#define MODE_DEFROST   0x04",
  "#define MODE_DOOR1_OPEN          0x08",
  "#define MODE_DOOR2_OPEN          0x10",
  "#define MODE_SUPER_FREEZE       0x20"),
L("/* --- mode_state (SRAM 0x01BC) — флаги РЕЖИМОВ/СОСТОЯНИЙ, а НЕ «двери».",
  " *  ИСПРАВЛЕНО 25.12 (было `door_flags` / DOOR_*): тумблеры Super Cool/Freeze",
  " *  ставят ТОЛЬКО биты 0 и 5 (R 0x24C4/0x24DC), а дверная функция R 0x0C5A",
  " *  трогает лишь биты 1 (открыта любая), 3 (дверь №1), 4 (дверь №2). --- */",
  "#define MODE_SUPER_COOL     0x01   /* активен Super Cool (ставит тумблер)    */",
  "#define MODE_ANY_DOOR_OPEN  0x02   /* открыта хотя бы одна дверь             */",
  "#define MODE_DEFROST        0x04   /* активна оттайка                        */",
  "#define MODE_DOOR1_OPEN     0x08   /* дверь №1 открыта (по дебонсу)          */",
  "#define MODE_DOOR2_OPEN     0x10   /* дверь №2 открыта (по дебонсу)          */",
  "#define MODE_SUPER_FREEZE   0x20   /* активен Super Freeze (ставит тумблер)  */")))

# --- B. 0x00CC вместо defrost_time_set ---------------------------------------
edits.append((
"static volatile uint8_t defrost_time_set;",
"static volatile uint8_t cfg_val_19;          /* 0x00CC: значение EEPROM[0x19] */"))

# --- C. Инициализация EEPROM (карта R) ---------------------------------------
edits.append((
L("    /* --- EEPROM: проверка магии и дефолты --- */",
  "    uint8_t magic = eeprom_read(0xAA);",
  "    if (magic != 0xAA) {",
  "        eeprom_write(0x00, 0x02);   /* ff_temp_val       */",
  "        eeprom_write(0x01, 0x02);   /* frz_temp_set      */",
  "        eeprom_write(0x02, 0x00);   /* defrost_counter   */",
  "        eeprom_write(0x03, 0x00);   /* defrost_retry_cnt */",
  "        eeprom_write(0x04, 0x19);   /* defrost_time_set  */",
  "        eeprom_write(0x05, 0x00);   /* work_minutes      */",
  "        eeprom_write(0xAA, 0xAA);",
  "    }",
  "",
  "    ff_temp_val       = eeprom_read(0x00);",
  "    ff_temp_set       = ff_temp_val;",
  "    frz_temp_set      = eeprom_read(0x01);",
  "    frz_temp_val      = frz_temp_set;",
  "    defrost_counter   = eeprom_read(0x02);",
  "    defrost_time_set  = eeprom_read(0x04);",
  "    defrost_retry_cnt = eeprom_read(0x03);",
  "",
  "    sensor_status |= (SENSOR_STATUS_ADMUX | SENSOR_STATUS_FF_READY);",
  "",
  "    work_minutes = 0;"),
L("    /* --- EEPROM: проверка маркера и дефолты  [R 0x10E8..0x1148] --- */",
  "    if (eeprom_read(0x7F) != 0xAA) {       /* маркер «EEPROM инициализирована» */",
  "        eeprom_write(0x4B, 0x00);   /* статус датчиков/флаги (→ 0x00BD.0)  */",
  "        eeprom_write(0x19, 0x00);   /* флаг настроек (→ 0x00CC, 0x00BD.0)  */",
  "        eeprom_write(0x7F, 0xAA);   /* маркер                              */",
  "        eeprom_write(0x05, 0x00);   /* уставка ХК  (→ 0x00C1/0x00C2)       */",
  "        eeprom_write(0x41, 0x02);   /* уставка МК  (→ 0x00C3/0x00C4)       */",
  "        eeprom_write(0x0F, 0x0D);   /* счётчик оттайки (→ 0x00CD)          */",
  "        eeprom_write(0x2D, 0x00);   /* повторы оттайки (→ 0x00CB)          */",
  "        eeprom_write(0x37, 0x00);   /* флаги       (→ 0x00BD.1)            */",
  "    }",
  "",
  "    /* sensor_status (0x00C0): бит1 = EEPROM[0x4B].0, бит2 = копия бита1",
  "     *  [R 0x1148..0x1168] */",
  "    if (eeprom_read(0x4B) & 0x01) sensor_status |=  0x06;",
  "    else                          sensor_status &= ~0x06;",
  "",
  "    /* state_flags (0x00BD): бит0 = (EEPROM[0x19] == 1)   [R 0x116A..0x1186] */",
  "    if (eeprom_read(0x19) == 0x01) state_flags |=  0x01;",
  "    else                           state_flags &= ~0x01;",
  "",
  "    /* Уставки температур: 0x00C2/0x00C1 (ХК), 0x00C4/0x00C3 (МК)",
  "     *  [R 0x1188..0x11AC] */",
  "    ff_temp_val  = eeprom_read(0x05);      /* 0x00C2 */",
  "    ff_temp_set  = ff_temp_val;            /* 0x00C1 */",
  "    frz_temp_val = eeprom_read(0x41);      /* 0x00C4 */",
  "    frz_temp_set = frz_temp_val;           /* 0x00C3 */",
  "",
  "    /* Счётчики оттайки  [R 0x11B0..0x11C6] */",
  "    defrost_counter   = eeprom_read(0x0F); /* 0x00CD */",
  "    defrost_retry_cnt = eeprom_read(0x2D); /* 0x00CB */",
  "",
  "    /* state_flags (0x00BD): бит1 = EEPROM[0x37].0   [R 0x11C8..0x11DC] */",
  "    if (eeprom_read(0x37) & 0x01) state_flags |=  0x02;",
  "    else                          state_flags &= ~0x02;",
  "",
  "    work_minutes = 0;                      /* 0x00C9 = 0   [R 0x11DE] */")))

# --- D. Сохранение в EEPROM --------------------------------------------------
edits.append((
L("                if (cmd_flags & CMD_EEPROM_SAVE) {",
  "                    cmd_flags &= ~CMD_EEPROM_SAVE;",
  "                    eeprom_write(0x02, defrost_counter);",
  "                    eeprom_write(0x03, defrost_retry_cnt);",
  "                    if (save_cycle_cnt < 0x18) save_cycle_cnt++;",
  "                }"),
L("                if (cmd_flags & CMD_EEPROM_SAVE) {",
  "                    cmd_flags &= ~CMD_EEPROM_SAVE;",
  "                    eeprom_write(0x0F, defrost_counter);   /* R 0x21D4 */",
  "                    eeprom_write(0x2D, defrost_retry_cnt); /* R 0x2250 */",
  "                    if (save_cycle_cnt < 0x18) save_cycle_cnt++;",
  "                }")))

# --- E. Перечтение параметров (однократно) -----------------------------------
edits.append((
L("            /* ------- Чтение параметров из EEPROM (один раз) ------- */",
  "            if ((task_flags & TASK_SENSOR_SYNC) && !(mode_flags & 0x02)) {",
  "                mode_flags |= 0x02;",
  "                if (sensor4_raw > 0x9E) {",
  "                    for (uint8_t i = 0; i < 6; i++) eeprom_write(i, 0);",
  "                }",
  "                defrost_time_set  = eeprom_read(0x04);",
  "                ff_temp_val       = eeprom_read(0x00);",
  "                ff_temp_set       = ff_temp_val;",
  "                frz_temp_set      = eeprom_read(0x01);",
  "                frz_temp_val      = frz_temp_set;",
  "                defrost_counter   = eeprom_read(0x02);",
  "                defrost_retry_cnt = eeprom_read(0x03);",
  "                state_flags &= ~0x02;",
  "            }"),
L("            /* ------- Чтение параметров из EEPROM (один раз) -------",
  "             *  R 0x0192..0x0288: под флагом [0x00B9].3 (TASK_SENSOR_SYNC),",
  "             *  однократно — латч [0x00BB].1 (recon: mode_flags & 0x02). */",
  "            if ((task_flags & TASK_SENSOR_SYNC) && !(mode_flags & 0x02)) {",
  "                mode_flags |= 0x02;",
  "",
  "                /* R 0x01A2: код АЦП канала 0x00C5 >= 0x9F → дефолты */",
  "                if (sensor4_raw > 0x9E) {",
  "                    eeprom_write(0x19, 0x00);",
  "                    eeprom_write(0x4B, 0x00);",
  "                    eeprom_write(0x05, 0x00);",
  "                    eeprom_write(0x41, 0x02);",
  "                    eeprom_write(0x0F, 0x0D);",
  "                    eeprom_write(0x37, 0x00);",
  "                }",
  "",
  "                /* sensor_status (0x00C0): бит1 = [0x4B].0, бит2 = бит1",
  "                 *  [R 0x01E6..0x020E] */",
  "                if (eeprom_read(0x4B) & 0x01) sensor_status |=  0x06;",
  "                else                          sensor_status &= ~0x06;",
  "",
  "                /* state_flags (0x00BD) бит0 = ([0x19] == 1); 0x00CC",
  "                 *  [R 0x0210..0x022C] */",
  "                cfg_val_19 = eeprom_read(0x19);",
  "                if (cfg_val_19 == 0x01) state_flags |=  0x01;",
  "                else                    state_flags &= ~0x01;",
  "",
  "                /* Уставки: 0x00C2/0x00C1 (ХК), 0x00C4/0x00C3 (МК)",
  "                 *  [R 0x022E..0x0254] */",
  "                ff_temp_val  = eeprom_read(0x05);",
  "                ff_temp_set  = ff_temp_val;",
  "                frz_temp_val = eeprom_read(0x41);",
  "                frz_temp_set = frz_temp_val;",
  "",
  "                /* Счётчики: 0x00CD ← [0x0F], 0x00CB ← [0x2D]",
  "                 *  [R 0x0256..0x026C] */",
  "                defrost_counter   = eeprom_read(0x0F);",
  "                defrost_retry_cnt = eeprom_read(0x2D);",
  "",
  "                /* state_flags (0x00BD) бит1 = [0x37].0   [R 0x026E..0x0288] */",
  "                if (eeprom_read(0x37) & 0x01) state_flags |=  0x02;",
  "                else                          state_flags &= ~0x02;",
  "            }")))

# --- F. check_super_cool_timer: сброс 0x01BC.0, а не бита в 0x00BE -----------
edits.append((
L("    defrost_flags &= ~DEFROST_SUPER_COOL;",
  "    ff_temp_set    = ff_temp_val;"),
L("    mode_state   &= ~MODE_SUPER_COOL;       /* R 0x1B7E: сброс 0x01BC.0 */",
  "    ff_temp_set   = ff_temp_val;")))

# --- G. check_super_freeze_timer: бит 5 0x01BC -------------------------------
edits.append((
L("    if (!(mode_state & MODE_SUPER_COOL)) return;",
  "",
  "    timer_16_b = 0;"),
L("    if (!(mode_state & MODE_SUPER_FREEZE)) return;   /* R 0x1B96: бит 5! */",
  "",
  "    timer_16_b = 0;")))

edits.append((
L("    defrost_flags &= ~0x10;                 /* снять запрос super freeze    */",
  "    frz_temp_set   = frz_temp_val;"),
L("    mode_state    &= ~MODE_SUPER_FREEZE;    /* R 0x1BC8: сброс 0x01BC.5 */",
  "    frz_temp_set   = frz_temp_val;")))

# --- H. check_door_switches: НЕ трогать бит 0 (Super Cool) --------------------
edits.append((
L("    if ((mode_state & (MODE_DOOR1_OPEN | MODE_DOOR2_OPEN)) == 0) {",
  "        mode_state |= MODE_SUPER_COOL;",
  "        mode_state &= ~MODE_ANY_DOOR_OPEN;"),
L("    /* R 0x0C82..0x0CD0: дверная функция трогает только биты 1/3/4;",
  "     * биты 0 и 5 (Super Cool/Freeze) ставит лишь тумблер — здесь их НЕ трогаем. */",
  "    if ((mode_state & (MODE_DOOR1_OPEN | MODE_DOOR2_OPEN)) == 0) {",
  "        mode_state &= ~MODE_ANY_DOOR_OPEN;")))

edits.append((
L("    mode_state &= ~MODE_SUPER_COOL;",
  "    mode_state |=  MODE_ANY_DOOR_OPEN;"),
"    mode_state |=  MODE_ANY_DOOR_OPEN;"))

with io.open(P, "r", encoding="utf-8", newline="") as f:
    s = f.read()

ok = True
for i, (old, new) in enumerate(edits, 1):
    n = s.count(old)
    if n != 1:
        print("ОШИБКА правки %d: найдено %d вхождений" % (i, n))
        ok = False
        continue
    s = s.replace(old, new, 1)
    print("правка %d: OK" % i)

if not ok:
    sys.exit(1)

with io.open(P, "w", encoding="utf-8", newline="") as f:
    f.write(s)
print("main.c записан")
