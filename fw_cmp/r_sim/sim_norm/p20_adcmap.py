# -*- coding: utf-8 -*-
"""P20: ЭКСПЕРИМЕНТ "какой канал АЦП в каком адресе SRAM".

Зачем. Документы проекта противоречат друг другу:
  * РАСПИНОВКА_TQFP44.md:105/153: слот сканирования 0..3 = ADC1,ADC2,ADC3,ADC0
    (flash 0x3B26 = 61 62 63 60), sensor1..sensor4_raw идут ПО СЛОТУ;
  * АЛГОРИТМ_и_НАГРУЗКИ.md:34-37: sensor1_raw=0x00C6 / sensor2_raw=0x00C8 /
    sensor3_raw=0x00C7 / sensor4_raw=0x00C5 -- другая (обратная) привязка.
От этого зависит, каким датчиком реконструкция гейтит вентилятор МК (PB1)
в control_condenser_fan_or_valve() и проверки +10 C (0x9F) оттайки МК.

Метод. На каждый пин АЦП подаём СВОЙ постоянный код (стимул p11_all.vcd даёт
всем четырём одинаковую рампу, поэтому различить каналы невозможно):
    PA0/adc0_0 = 0x11, PA1/adc0_1 = 0x22, PA2/adc0_2 = 0x33, PA3/adc0_3 = 0x44
Через 10 модельных секунд фильтр (1 шаг за цикл АЦП ~4,2 мс) сошёлся, читаем
адреса фильтрованных значений у R (0x00C5..0x00C8) и у реконструкции
(sensor_filtered[0..3] = 0x0101..0x0104). Значение прямо называет пин.

Запуск: python p20_adcmap.py
"""
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

RECON_ELF = os.path.join(L.ROOT, 'main.elf')
VCD = os.path.join(L.RDIR, 'p20_adc.vcd')
NS = 10                                   # проб = модельных секунд

CODES = [0x11, 0x22, 0x33, 0x44]          # коды на PA0, PA1, PA2, PA3
PIN_OF_CH = {0: 'PA0/выв.37', 1: 'PA1/выв.36', 2: 'PA2/выв.35', 3: 'PA3/выв.34'}
CODE_OF_PIN = {PIN_OF_CH[i]: CODES[i] for i in range(4)}
CH_OF_SLOT = {0: 1, 1: 2, 2: 3, 3: 0}     # гипотеза РАСПИНОВКИ: слот -> канал

BIN = {
    'R': dict(elf=L.HEX, anchor=0x39E8, addr=0x00C5, n=4, port=1271,
              log='p20_R.log'),
    'recon': dict(elf=RECON_ELF, anchor=0x0CFC, addr=0x0101, n=4, port=1272,
                  log='p20_recon.log'),
}


def make_vcd():
    ev = [(0.0, {'adc0_%d' % i: L.mv_for_code(CODES[i]) for i in range(4)})]
    L.write_vcd(VCD, NS * 1.04 + 1.0, ev, door_hz=0, door_level=0)
    print('стимул: %s' % VCD)
    for i in range(4):
        print('  %-12s (канал ADC%d) код 0x%02X -> %.1f мВ'
              % (PIN_OF_CH[i], i, CODES[i], L.mv_for_code(CODES[i])))


def run(tag):
    b = BIN[tag]
    sim = L.Sim(in_vcd=VCD, port=b['port'], verbose=0, hexpath=b['elf'],
                logpath=os.path.join(L.RDIR, b['log']), wait=1.5)
    g = L.Gdb(port=b['port'], elf=b['elf'], wait=1.0)
    out = g.cmd('hbreak *0x%04x' % b['anchor'], timeout=30)
    m = re.search(r'[Bb]reakpoint (\d+)', out)
    bp = int(m.group(1)) if m else 1
    t0 = time.time()
    ok = 0
    for i in range(NS):
        try:
            o = g.cmd('continue', timeout=120)
        except RuntimeError as e:
            print('%s: таймаут на пробе %d: %s' % (tag, i + 1, str(e)[-200:]))
            g.interrupt()
            break
        if ('Breakpoint %d' % bp) not in o:
            print('%s: останов не на анкере:\n%s' % (tag, o[-300:]))
            break
        ok += 1
    vals = g.dump(b['addr'], b['n'])
    extra = []
    if tag == 'R':
        extra = [(0x01A2, 'счётчик слота АЦП (0x01A2)'), (0x01AC, 'номер канала (0x01AC)'),
                 (0x01A4, 'ADCH последней выборки'), (0x01AE, 'накопитель слота 0 (16 бит)')]
        dump2 = g.dump(0x01A2, 1) + g.dump(0x01AC, 1) + g.dump(0x01A4, 1) + g.dump(0x01AE, 8)
    else:
        extra = [(0x00C5, 'btn_adc_mux'), (0x010E, 'adc_temp_val'), (0x0100, 'флаги задач')]
        dump2 = g.dump(0x00C5, 1) + g.dump(0x010E, 1) + g.dump(0x0100, 1)
    print('%s: проб %d, wall %.1f c' % (tag, ok, time.time() - t0))
    print('  %s[0..3] = %s' % (tag, ' '.join('0x%02X' % v for v in vals)))
    for (a, nm), v in zip(extra, dump2):
        print('  0x%04X %-28s = 0x%02X' % (a, nm, v))
    g.quit()
    sim.kill()
    return vals


def decode(tag, vals):
    print('  разбор %s:' % tag)
    for slot, v in enumerate(vals):
        hit = [PIN_OF_CH[c] for c in range(4) if CODES[c] == v]
        print('    слот %d -> 0x%02X  %s | гипотеза РАСПИНОВКИ: канал ADC%d (%s)'
              % (slot, v, ('= ' + hit[0]) if hit else '(значение ни одному пину не соответствует)',
                 CH_OF_SLOT[slot], PIN_OF_CH[CH_OF_SLOT[slot]]))


def main():
    make_vcd()
    r = run('R')
    c = run('recon')
    print('\n=== ИТОГ ===')
    decode('R', r)
    decode('recon', c)


main()
