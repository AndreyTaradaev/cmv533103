# -*- coding: utf-8 -*-
"""P7: проверка аппаратных watchpoint-ов simavr + событийный лог решений по выходам.

Стратегия: watch на образ выходов 0x00D1 (биты: 0->PD5 компрессор, 1->PB4, 2->PB1,
3->PD6, 4->PB2 вентилятор, 5->PB0 демпфер). Остановки — только при смене решения.
Модельное время берём из счётчика секунд прошивки R (0x01C3).

Использование: python p7_watch.py <часы> <адрес-watch> [<датчик-скан-индекс> <код>]
"""
import os
import re
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

HORIZON = float(sys.argv[1]) if len(sys.argv) > 1 else 120.0
WADDR = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0x00D1
SENS = [('adc0_1', 0x00C5), ('adc0_2', 0x00C6), ('adc0_3', 0x00C7), ('adc0_0', 0x00C8)]
BASE = {'adc0_1': 0x46, 'adc0_2': 0x7F, 'adc0_3': 0xB8, 'adc0_0': 0x8F}
codes = dict(BASE)
if len(sys.argv) > 4:
    codes[SENS[int(sys.argv[3])][0]] = int(sys.argv[4], 16)

vcd = os.path.join(L.RDIR, 'p7_in.vcd')
L.write_vcd(vcd, HORIZON, [(0.0, {c: L.mv_for_code(v) for c, v in codes.items()})],
            door_hz=None, door_level=0)
lines = []
lines.append('вход: ' + ', '.join('%s=0x%02X' % (c, codes[c]) for c, _a in SENS) + '; двери закрыты; горизонт %.0f с' % HORIZON)
lines.append('watch на 0x%04X (образ выходов), время — счётчик секунд 0x01C3' % WADDR)

sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p7.simavr.log'))
g = L.Gdb()
if not sim.alive():
    raise RuntimeError('simavr died')
# сначала доходим до известной точки (вход ISR), чтобы был живой контекст
g.hbreak(L.ISR_ENTRY)
g.ticks(3)
t = g.text()
print('--- ответ gdb на watch ---')
print(g.cmd('watch *(unsigned char *)0x%08x' % (0x800000 + WADDR)))
print(g.cmd('info watchpoints'))
lines.append('watchpoints: ' + ' '.join(g.cmd('info watchpoints').split()))
g.cmd('delete 1')          # снимаем hbreak на ISR, иначе continue сразу упирается в него
t0 = time.time()
nev = 0
while True:
    try:
        txt = g.cmd('continue', timeout=12)
    except RuntimeError as e:
        lines.append('--- наблюдения закончились (нет события за 25 с wall): %s' % (str(e)[:120],))
        break
    if 'Watchpoint' not in txt and 'watchpoint' not in txt and 'Old value' not in txt:
        lines.append('--- continue вернулся без события watch: %s' % (' '.join(txt.split())[-300:],))
        break
    s = g.sram(0x00B8, 0x28)
    s.update(g.sram(0x01B6, 0x20))
    io = g.io()
    nev += 1
    lines.append('ev%-3d wall=%6.1f uptime=%02X | D1=%02X | C5=%02X C6=%02X C7=%02X C8=%02X | C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X | 1BC=%02X 1BD=%02X 1BE=%02X 1BF=%02X 1C0=%02X 1C1=%02X 1C2=%02X 1C3=%02X | PB=%02X PD=%02X' % (
        nev, time.time() - t0, s[0x01C3], s[0x00D1],
        s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8], s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4],
        s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
        s[0x01BC], s[0x01BD], s[0x01BE], s[0x01BF], s[0x01C0], s[0x01C1], s[0x01C2], s[0x01C3],
        io[0x18], io[0x12]))
    print(lines[-1])
    if nev > 400:
        lines.append('--- предел 400 событий')
        break
g.quit()
sim.kill()
path = os.path.join(L.RDIR, 'p7_report.txt')
with open(path, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines) + '\n')
print('событий: %d; written %s' % (nev, path))
