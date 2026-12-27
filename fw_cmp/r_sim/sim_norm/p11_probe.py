# -*- coding: utf-8 -*-
"""P11: роль датчиков и пороги компрессора.

Стимул (VCD): t=0..T0 все датчики 0xCA (+29C); с T0 подопытный(е) остывают
1 код/сек до 0x30 (-30C); далее держим до горизонта.
Подопытный k: all | 0 (C5/adc0_1) | 1 (C6/adc0_2) | 2 (C7/adc0_3) | 3 (C8/adc0_0)

gdb: два watchpoint-а — 0x00D1 (образ выходов, стоп на каждое изменение) и
0x01C3 (секундный счётчик, стоп раз в секунду, насыщается на 120 -> дальше время
берём из значений датчиков по рампе). Модель без gdb идёт ~40x, весь прогон 480 с
модельного = ~12 с wall, поэтому остановки дёшевы.

Использование: python p11_probe.py [k=all,0,1,2,3]
"""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

SENS = [('adc0_1', 0x00C5, 'C5/д1'), ('adc0_2', 0x00C6, 'C6/д2'),
        ('adc0_3', 0x00C7, 'C7/д3'), ('adc0_0', 0x00C8, 'C8/д4')]
HOT, COLD = 0xCA, 0x30
T0, RAMP_DT, HORIZON = 30.0, 1.0, 480.0
# биты образа 0x00D1 по main.c: 01 КОМПРЕССОР, 02 PB4, 04 PB1, 08 PD6, 10 вент.исп., 20 заслонка
BITS = [(0, 'COMPR'), (1, 'PB4'), (2, 'PB1'), (3, 'PD6'), (4, 'FAN'), (5, 'DAMP')]


def img(b):
    return ''.join('1' if b & (1 << i) else '.' for i, _n in BITS)


def make_vcd(k, path):
    ch = None if k == 'all' else SENS[k][0]
    events = [(0.0, {c: L.mv_for_code(HOT) for c, _ad, _n in SENS})]
    code, t = HOT, T0
    while code > COLD and t <= HORIZON:
        code -= 1
        t += RAMP_DT
        if k == 'all':
            events.append((t, {c: L.mv_for_code(code) for c, _ad, _n in SENS}))
        else:
            events.append((t, {ch: L.mv_for_code(code)}))
    L.write_vcd(path, HORIZON, events, door_hz=None, door_level=0)
    return len(events), t


def ramptime(k, s):
    """Оценка модельного времени по значениям датчиков (рампа 1 код/с от T0)."""
    if k == 'all':
        vals = [s[a] for _c, a, _n in SENS]
    else:
        vals = [s[SENS[k][1]]]
    lo = min(vals)
    if lo > HOT:
        return None
    return T0 + (HOT - lo) * RAMP_DT


def run(k):
    tag = 'all' if k == 'all' else str(k)
    vcd = os.path.join(L.RDIR, 'p11_%s.vcd' % tag)
    nv, tend = make_vcd(k, vcd)
    nm = 'ВСЕ' if k == 'all' else SENS[k][2]
    lines = ['===== P11: подопытный %s | VCD событий %d, рампа t=%.0f..%.0f, горизонт %.0f =====' %
             (nm, nv, T0, tend, HORIZON)]
    print(lines[0])
    sys.stdout.flush()
    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p11_%s.simavr.log' % tag))
    g = L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died')
    g.hbreak(L.ISR_ENTRY)
    g.ticks(3)
    g.cmd('watch *(unsigned char *)0x8000D1')
    g.cmd('watch *(unsigned char *)0x8001C3')
    g.cmd('delete 1')
    t0 = time.time()
    prev, sec0, sec, nch, ntot = None, 0, 0, 0, 0
    stopped = False
    while time.time() - t0 < 150:
        try:
            g.cmd('continue', timeout=20)
        except RuntimeError as e:
            lines.append('--- таймаут 20 с wall, стоп (%s)' % str(e)[:50])
            print(lines[-1])
            stopped = True
            break
        ntot += 1
        try:
            s = g.sram(0x00B8, 0x40)
            s.update(g.sram(0x01B8, 0x10))
        except RuntimeError as e:
            lines.append('--- чтение не удалось (%s)' % str(e)[:50])
            print(lines[-1])
            break
        up = s[0x01C3]
        if up < sec0:
            sec0 = 0
        if up != sec:
            sec += up - sec
            sec0 = up
        tre = ramptime(k, s)
        d1 = s[0x00D1]
        row = 'st#%3d up=%3d T=%s D1=%02X[%s] | C5=%02X C6=%02X C7=%02X C8=%02X | B9=%02X BA=%02X BB=%02X BC=%02X BD=%02X BE=%02X BF=%02X C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X D0=%02X D2=%02X D3=%02X D4=%02X D5=%02X D6=%02X | 1BC=%02X 1BD=%02X 1C0=%02X 1C1=%02X 1C2=%02X' % (
            ntot, up, ('%3.0f' % tre) if tre is not None else '  -', d1, img(d1),
            s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8],
            s[0x00B9], s[0x00BA], s[0x00BB], s[0x00BC], s[0x00BD], s[0x00BE], s[0x00BF],
            s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4],
            s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
            s[0x00D0], s[0x00D2], s[0x00D3], s[0x00D4], s[0x00D5], s[0x00D6],
            s[0x01BC], s[0x01BD], s[0x01C0], s[0x01C1], s[0x01C2])
        lines.append(row)
        if d1 != prev:
            nch += 1
            prev = d1
            print('>>> ' + row)
        elif ntot % 10 == 0:
            print(row)
        sys.stdout.flush()
        if not sim.alive():
            lines.append('--- simavr завершился (VCD горизонт исчерпан)')
            print(lines[-1])
            stopped = True
            break
    try:
        g.quit()
    except Exception:
        pass
    sim.kill()
    path = os.path.join(L.RDIR, 'p11_%s.txt' % tag)
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('--- ИТОГ %s: остановок %d, смен образа %d, wall %.1f с, файл %s' %
          (tag, ntot, nch, time.time() - t0, path))
    sys.stdout.flush()
    return path


if __name__ == '__main__':
    ks = sys.argv[1:] or ['all', '0', '1', '2', '3']
    for k in ks:
        run(k if k == 'all' else int(k))
