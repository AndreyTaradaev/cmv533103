# -*- coding: utf-8 -*-
"""P8b: посекундный лог R при остывании датчиков (watchpoint на счётчике секунд 0x01C3).

Идея: 0x01C3 инкрементируется ровно раз в секунду модельного времени, поэтому
watchpoint на нём даёт детерминированные остановки t=1,2,3,... секунд без прерываний
и без гаданий о скорости. В каждой остановке читаем состояние и видим, что меняется.

Стимул (VCD, горизонт 900 с):
  t=0..420   все 4 датчика тёплые (код 0xCA);
  t=420..880 подопытный остывает 0xCA -> 0x30 шагом 1 код / 3 с (остальные тёплые).
k = all | 0 | 1 | 2 | 3  (датчики: 0->C5, 1->C6, 2->C7, 3->C8)

Использование: python p8b_sec.py all|0|1|2|3 [elf]
"""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

SENS = [('adc0_1', 0x00C5, 'C5/д1'), ('adc0_2', 0x00C6, 'C6/д2'),
        ('adc0_3', 0x00C7, 'C7/д3'), ('adc0_0', 0x00C8, 'C8/д4')]
WARM, COLD = 0xCA, 0x30
T_SPLIT, HORIZON, RAMP_DT = 420.0, 900.0, 3.0
BITS = [(0, 'COMPR'), (1, 'PB4'), (2, 'PB1'), (3, 'PD6'), (4, 'FAN'), (5, 'DAMP')]


def img(b):
    return ''.join('1' if b & (1 << i) else '.' for i, _n in BITS)


def make_vcd(k, path):
    if k == 'all':
        ch = None
    else:
        ch = SENS[k][0]
    events = [(0.0, {c: L.mv_for_code(WARM) for c, _a, _n in SENS})]
    code, t = WARM, T_SPLIT
    while code > COLD and t <= HORIZON:
        code -= 1
        t += RAMP_DT
        if k == 'all':
            events.append((t, {c: L.mv_for_code(code) for c, _a, _n in SENS}))
        else:
            events.append((t, {ch: L.mv_for_code(code)}))
    L.write_vcd(path, HORIZON, events, door_hz=None, door_level=0)
    return len(events)


def main():
    k = sys.argv[1]
    elf = sys.argv[2] if len(sys.argv) > 2 else None
    tag = str(k)
    vcd = os.path.join(L.RDIR, 'p8b_%s.vcd' % tag)
    nv = make_vcd(k if k == 'all' else int(k), vcd)
    lines = ['===== P8b k=%s elf=%s | VCD %s (событий %d) | горизонт %.0f с =====' % (
        k, os.path.basename(elf or L.ELF), vcd, nv, HORIZON)]
    lines.append('биты 0x00D1: %s' % ' '.join(n for _i, n in BITS))

    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p8b_%s.simavr.log' % tag))
    g = L.Gdb(elf=elf) if elf else L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died')
    g.hbreak(L.ISR_ENTRY)
    g.ticks(3)
    g.cmd('watch *(unsigned char *)0x8001C3')
    g.cmd('delete 1')
    t0 = time.time()
    prev = None
    sec = 0
    while sec < int(HORIZON):
        try:
            g.cmd('continue', timeout=25)
        except RuntimeError as e:
            lines.append('--- нет остановки за 25 с wall (uptime=%s, %s)' % (sec, str(e)[:60]))
            break
        sec += 1
        s = g.sram(0x00B8, 0x28)
        s.update(g.sram(0x01B6, 0x20))
        io = g.io()
        d1 = s[0x00D1]
        row = 't=%3d uptime=%3d D1=%02X[%s] COMPR=%d PD5=%d | C5=%02X C6=%02X C7=%02X C8=%02X | B8=%02X B9=%02X BA=%02X BB=%02X BC=%02X BD=%02X BE=%02X BF=%02X C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X D0=%02X D2=%02X D3=%02X D4=%02X D5=%02X | 1BC=%02X 1BD=%02X 1BE=%02X 1BF=%02X 1C0=%02X 1C1=%02X 1C2=%02X 1C3=%02X 1C4=%02X 1C5=%02X' % (
            sec, s[0x01C3], d1, img(d1), 1 if d1 & 1 else 0, 0 if (io[0x12] & 0x20) else 1,
            s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8],
            s[0x00B8], s[0x00B9], s[0x00BA], s[0x00BB], s[0x00BC], s[0x00BD], s[0x00BE], s[0x00BF],
            s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4],
            s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
            s[0x00D0], s[0x00D2], s[0x00D3], s[0x00D4], s[0x00D5],
            s[0x01BC], s[0x01BD], s[0x01BE], s[0x01BF], s[0x01C0], s[0x01C1], s[0x01C2], s[0x01C3], s[0x01C4], s[0x01C5])
        lines.append(row)
        if sec <= 30 or d1 != prev or sec % 30 == 0 or sec > HORIZON - 12:
            print(row)
        prev = d1
    g.quit()
    sim.kill()
    path = os.path.join(L.RDIR, 'p8b_%s.txt' % tag)
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('строк: %d; wall %.1f с; written %s' % (len(lines), time.time() - t0, path))


main()
