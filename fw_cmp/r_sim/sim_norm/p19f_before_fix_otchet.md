# P19F: ОРИГИНАЛ (R) ПРОТИВ РЕКОНСТРУКЦИИ в simavr -- симметричные анкеры
# стимул p11_all.vcd: все 4 датчика +29 C, с 30 c -1 код/с до -30 C, дверь закрыта,
#   EEPROM пуст (0xFF) -> обе прошивки идут "заводской" веткой;
# анкер = вход в ветку "1 секунда" обработчика TIMER2_OVF: R 0x39E8 / recon 0x0CFC,
#   выполняется ровно раз на 1000 тиков (1.04 c) -> один останов = 1.04 c модельного.
# проб R 200, recon 200, сравнено 200 (окно 208 c)

===== 0. КОНТРОЛЬ АНКЕРА (счётчик 1 c обязан быть 0 на каждой пробе) =====
  R     0x01A6 != 0 на 0 пробах из 200
  recon 0x00FB != 0 на 0 пробах из 200
  recon uptime_lo 0x00DA: дельта между пробами [1]

===== 1. ОБРАЗ ВЫХОДОВ (исполнительные механизмы) =====
  расхождений: 190 из 200 (первое t=6.24 c: R=12 recon=1A)
  R 0x00D1: смен 12
    t=   0.00  00  -
    t=   2.08  20  TEN-HK(PB0)
    t=   4.16  00  -
    t=   5.20  12  ION(PB4),FAN-HK(PB2)
    t=   7.28  00  -
    t=   8.32  08  TEN-MK(PD6)
    t=  10.40  00  -
    t=  11.44  04  FAN-MK(PB1)
    t=  13.52  00  -
    t=  14.56  01  COMPR(PD5)
    t= 104.00  21  COMPR(PD5),TEN-HK(PB0)
    t= 166.40  25  COMPR(PD5),FAN-MK(PB1),TEN-HK(PB0)
  recon 0x0129: смен 13
    t=   0.00  00  -
    t=   2.08  20  TEN-HK(PB0)
    t=   4.16  00  -
    t=   5.20  12  ION(PB4),FAN-HK(PB2)
    t=   6.24  1A  ION(PB4),TEN-MK(PD6),FAN-HK(PB2)
    t=   7.28  00  -
    t=   8.32  08  TEN-MK(PD6)
    t=   9.36  00  -
    t=  10.40  04  FAN-MK(PB1)
    t=  11.44  00  -
    t=  12.48  04  FAN-MK(PB1)
    t=  13.52  00  -
    t=  15.60  31  COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)

  пробы с расхождением образа выходов:
    t=   6.24  R 12 [ION(PB4),FAN-HK(PB2)]  recon 1A [ION(PB4),TEN-MK(PD6),FAN-HK(PB2)]
    t=   9.36  R 08 [TEN-MK(PD6)]  recon 00 [-]
    t=  10.40  R 00 [-]  recon 04 [FAN-MK(PB1)]
    t=  11.44  R 04 [FAN-MK(PB1)]  recon 00 [-]
    t=  14.56  R 01 [COMPR(PD5)]  recon 00 [-]
    t=  15.60  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  16.64  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  17.68  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  18.72  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  19.76  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  20.80  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  21.84  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  22.88  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  23.92  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  24.96  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  26.00  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  27.04  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  28.08  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  29.12  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  30.16  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  31.20  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  32.24  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  33.28  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  34.32  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  35.36  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  36.40  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  37.44  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  38.48  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  39.52  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    t=  40.56  R 01 [COMPR(PD5)]  recon 31 [COMPR(PD5),FAN-HK(PB2),TEN-HK(PB0)]
    ...

===== 2. ОБРАЗ ИНДИКАЦИИ disp_seg (R 0x00D7..0x00DE vs recon 0x011C..0x0123) =====
  расхождений: 53 из 200 (первое t=1.04 c)
    t=   0.00  R[1F 0D 1E 1F 1F 1F 1F 0F]  recon[1F 0D 1E 1F 1F 1F 1F 0F]
    t=  52.00  R[1F 1F 1E 1F 1F 1F 1F 0F]  recon[1F 0D 1E 1F 1F 1F 1F 0F]
    t= 104.00  R[1F 0D 1E 1F 1F 1F 1F 0F]  recon[1F 0D 1E 1F 1F 1F 1F 0F]
    t= 156.00  R[1F 0D 1E 1F 1F 1F 1F 0F]  recon[1F 0D 1E 1F 1F 1F 1F 0F]
    t= 206.96  R[1F 0D 1E 1F 1F 1F 1F 0F]  recon[1F 0D 1E 1F 1F 1F 1F 0F]

===== 3. СОСТОЯНИЕ: проверенные пары (по дизассемблеру) =====
  output_state/образ выходов   R@00D1 recon@0129: расхожд 190 из 200 | первое t=6.24 (R=12 recon=1A), R[12 00 08 08 00 04 04 00] recon[1A 00 08 00 04 00 04 00]
  disp_seg[0]                  R@00D7 recon@011C: расхожд   0 из 200 | значения R[1F]
  event_flags 1c (бит0)        R@00B8 recon@0143: расхожд   0 из 200 | значения R[00 10]
  status_flags_2 50тик(бит1)   R@01BD recon@00F1: расхожд   0 из 200 | значения R[02]
  tick_100 (счётчик 1 c)       R@01A6 recon@00FB: расхожд   0 из 200 | значения R[00]
  state_flags                  R@00BD recon@013E: расхожд  85 из 200 | первое t=15.60 (R=00 recon=08), R[00 00 00 00 00 00 00 00] recon[08 08 08 08 08 08 08 08]
  sensor_status                R@00C0 recon@013B: расхожд   0 из 200 | значения R[00]
  ff_temp_set                  R@00C1 recon@013A: расхожд   0 из 200 | значения R[00]
  ff_temp_val                  R@00C2 recon@0139: расхожд   0 из 200 | значения R[00]
  frz_temp_set                 R@00C3 recon@0138: расхожд   0 из 200 | значения R[02]
  frz_temp_val                 R@00C4 recon@0137: расхожд   0 из 200 | значения R[02]
  defrost_retry                R@00CB recon@0130: расхожд   0 из 200 | значения R[00]
  cfg_val_19                   R@00CC recon@012F: расхожд   0 из 200 | значения R[00]
  defrost_counter              R@00CD recon@012E: расхожд   0 из 200 | значения R[0D]
  mode_state                   R@00CE recon@00F2: расхожд   0 из 200 | значения R[00]
  alarm_flags                  R@00CF recon@013F: расхожд   0 из 200 | значения R[00]
  панель: строка               R@0209 recon@00C6: расхожд 200 из 200 | первое t=0.00 (R=FD recon=7F), R[FD FD FD FD FD FD FD FD] recon[7F 7F 7F 7F 7F 7F 7F 7F]
  панель: сегменты             R@020A recon@00C5: расхожд   0 из 200 | значения R[1F]

===== 4. ДАТЧИКИ: R коды 0x00C5..0x00C8 vs recon sensor_filtered 0x0101..0x0104 =====
  R.C5: старт 00 -> мин 00 макс C9, смен 155
     лучшие соответствия: rec.sf3 0%, rec.sf2 0%, rec.sf1 0%, rec.sf0 0%
  R.C6: старт 00 -> мин 00 макс C9, смен 155
     лучшие соответствия: rec.sf3 0%, rec.sf2 0%, rec.sf1 0%, rec.sf0 0%
  R.C7: старт 00 -> мин 00 макс C9, смен 155
     лучшие соответствия: rec.sf3 0%, rec.sf2 0%, rec.sf1 0%, rec.sf0 0%
  R.C8: старт 00 -> мин 00 макс C9, смен 155
     лучшие соответствия: rec.sf3 0%, rec.sf2 0%, rec.sf1 0%, rec.sf0 0%
  rec.sf0: старт 00 -> мин 00 макс 87, смен 83
  rec.sf1: старт 00 -> мин 00 макс 9B, смен 25
  rec.sf2: старт 00 -> мин 00 макс 9B, смен 25
  rec.sf3: старт 00 -> мин 00 макс 9B, смен 25

===== 5. АВТОПОДБОР: каждой переменной реконструкции -- лучшие адреса R =====
  output_state         recon@0129 (7 значений): R@00D1 5%, R@01F9 4%, R@01F1 4%
  disp_seg0            recon@011C: постоянно 1F (все пробы) -- пару не различить
  disp_seg1            recon@011D (3 значений): R@00D8 74%, R@01DA 12%, R@00DE 7%
  event_flags          recon@0143 (2 значений): R@00B8 100%, R@01F1 91%, R@00BE 71%
  status_flags_2       recon@00F1: постоянно 02 (все пробы) -- пару не различить
  tick_100             recon@00FB: постоянно 00 (все пробы) -- пару не различить
  tick_10              recon@00FC: постоянно 00 (все пробы) -- пару не различить
  sec_cnt              recon@00FA (60 значений): R@01A7 100%, R@01C3 30%, R@01D9 2%
  uptime_lo            recon@00DA (200 значений): R@01C3 100%, R@01A7 30%, R@01E9 1%
  state_flags          recon@013E (2 значений): R@00BD 57%, R@01D9 30%, R@01F9 7%
  sensor_status        recon@013B: постоянно 00 (все пробы) -- пару не различить
  ff_temp_set          recon@013A: постоянно 00 (все пробы) -- пару не различить
  ff_temp_val          recon@0139: постоянно 00 (все пробы) -- пару не различить
  frz_temp_set         recon@0138: постоянно 02 (все пробы) -- пару не различить
  frz_temp_val         recon@0137: постоянно 02 (все пробы) -- пару не различить
  defrost_retry        recon@0130: постоянно 00 (все пробы) -- пару не различить
  cfg_val_19           recon@012F: постоянно 00 (все пробы) -- пару не различить
  defrost_counter      recon@012E: постоянно 0D (все пробы) -- пару не различить
  mode_state           recon@00F2: постоянно 00 (все пробы) -- пару не различить
  alarm_flags          recon@013F: постоянно 00 (все пробы) -- пару не различить
  comp_flags           recon@00B5: постоянно 00 (все пробы) -- пару не различить
  comp_timer_lo        recon@00CB: постоянно 00 (все пробы) -- пару не различить
  comp_off_timer       recon@00CC: постоянно 00 (все пробы) -- пару не различить
  comp_run_min         recon@00CD: постоянно 02 (все пробы) -- пару не различить
  defrost_accum_min    recon@00CF (4 значений): R@01E6 100%, R@01A8 100%, R@01F9 90%
  defrost_flags        recon@013D (3 значений): R@00BB 93%, R@00BF 85%, R@01AC 38%
  defrost_work_state   recon@0114: постоянно 00 (все пробы) -- пару не различить
  door_closed_flag     recon@00EF: постоянно 00 (все пробы) -- пару не различить
  door1_debounce       recon@00F4: постоянно FF (все пробы) -- пару не различить
  door2_debounce       recon@00F3: постоянно FF (все пробы) -- пару не различить
  btn_state            recon@00BD: постоянно 1E (все пробы) -- пару не различить
  btn_sm_state         recon@00C6: постоянно 7F (все пробы) -- пару не различить
  btn_adc_mux          recon@00C5: постоянно 1F (все пробы) -- пару не различить
  btn_scan_lo          recon@00C4: постоянно 1F (все пробы) -- пару не различить
  alarm_blink_idx      recon@00F5: постоянно 00 (все пробы) -- пару не различить
  adc_temp_val         recon@010E (118 значений): R@01DB 1%, R@01D7 1%, R@01D5 1%
  sensor_filtered0     recon@0101 (83 значений): R@01DF 1%, R@01C3 1%, R@01D3 1%
  sensor_filtered1     recon@0102 (25 значений): R@01D3 10%, R@01D7 5%, R@01D5 5%
