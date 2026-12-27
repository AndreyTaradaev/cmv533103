# -*- coding: utf-8 -*-
"""P80: разбор расхождения по 'панели' (R 0x0209/0x020A против recon 0x00C6/0x00C5).

Читает уже готовые дампы p19_R.txt / p19_recon.txt (без перезапуска simavr),
печатает последовательности и пробует выравнивание по сдвигу фазы.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R_TXT = os.path.join(HERE, 'p19_R.txt')
C_TXT = os.path.join(HERE, 'p19_recon.txt')

# адреса -> (номер блока, смещение) для каждого дампа (как в p19_R_vs_recon.py)
LAYOUT = {
    'R': [(0x00B0, 49), (0x01B0, 56), (0x0208, 12)],
    'recon': [(0x00B0, 80), (0x0100, 80)],
}
IDX = {}
for tag, blocks in LAYOUT.items():
    m = {}
    for k, (a, n) in enumerate(blocks):
        for x in range(a, a + n):
            m[x] = (k, x - a)
    IDX[tag] = m


def load(path, tag):
    rows = []
    with open(path, 'r', encoding='utf-8', errors='replace') as f:
        for line in f:
            if line.startswith('#') or not line.strip():
                continue
            parts = line.split('|')
            if len(parts) < 3:
                continue
            head = parts[0].split()
            tick = int(head[0])
            t = float(head[1])
            data = []
            for grp in parts[2:]:
                data.append([int(v, 16) for v in grp.split()])
            rows.append((tick, t, data))
    return rows


def val(row, tag, addr):
    k, off = IDX[tag][addr]
    return row[2][k][off]


def main():
    r = load(R_TXT, 'R')
    c = load(C_TXT, 'recon')
    n = min(len(r), len(c))
    print('строк: R=%d recon=%d, сравниваем %d' % (len(r), len(c), n))

    print('\n== построчно (первые 24) ==')
    print('tick  t      | R 0209 020A 020B img[0..2] | recon C5 C6 img[0..2]')
    for i in range(min(24, n)):
        rt, tt, _ = r[i]
        ct, _, _ = c[i]
        print('%4d %6.2f | R %02X %02X %02X  %02X %02X %02X | recon %02X %02X %02X  %02X %02X %02X'
              % (rt, tt,
                 val(r[i], 'R', 0x0209), val(r[i], 'R', 0x020A), val(r[i], 'R', 0x020B),
                 val(r[i], 'R', 0x00D7), val(r[i], 'R', 0x00D8), val(r[i], 'R', 0x00D9),
                 val(c[i], 'recon', 0x00C5), val(c[i], 'recon', 0x00C6),
                 val(c[i], 'recon', 0x011C),
                 val(c[i], 'recon', 0x011C), val(c[i], 'recon', 0x011D),
                 val(c[i], 'recon', 0x011E)))

    # гистограммы значений
    print('\n== множество значений ==')
    for nm, rows, tag, addr in [('R 0209', r, 'R', 0x0209), ('R 020A', r, 'R', 0x020A),
                                ('recon C5', c, 'recon', 0x00C5),
                                ('recon C6', c, 'recon', 0x00C6)]:
        vals = sorted({val(rows[i], tag, addr) for i in range(n)})
        print('  %-9s %s' % (nm, ' '.join('%02X' % v for v in vals)))

    # попытка выравнивания: сколько совпадений при сдвиге recon на lag
    print('\n== совпадения R 0209 == recon 00C6 при сдвиге (lag=recon позже) ==')
    for lag in range(-4, 5):
        same = 0
        tot = 0
        for i in range(n):
            j = i + lag
            if 0 <= j < n:
                tot += 1
                if val(r[i], 'R', 0x0209) == val(c[j], 'recon', 0x00C6):
                    same += 1
        print('  lag %+d: %d/%d' % (lag, same, tot))

    print('\n== совпадения R 020A == recon 00C5 при сдвиге ==')
    for lag in range(-4, 5):
        same = 0
        tot = 0
        for i in range(n):
            j = i + lag
            if 0 <= j < n:
                tot += 1
                if val(r[i], 'R', 0x020A) == val(c[j], 'recon', 0x00C5):
                    same += 1
        print('  lag %+d: %d/%d' % (lag, same, tot))

    print('\n== совпадения R 020A == recon 00C5 (сдвиг recon на +2) ==')
    # предварительная проверка гипотезы «сдвиг фазы 2»
    for i in range(min(20, n)):
        j = i + 2
        if j < n:
            print('  tick %3d R seg=%02X row=%02X | recon(C5)=%02X (C6)=%02X'
                  % (r[i][0], val(r[i], 'R', 0x020A), val(r[i], 'R', 0x0209),
                     val(c[j], 'recon', 0x00C5), val(c[j], 'recon', 0x00C6)))


main()
