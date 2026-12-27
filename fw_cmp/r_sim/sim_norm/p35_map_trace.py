# -*- coding: utf-8 -*-
"""P35: точечная трассировка переменных из таблицы MAP по p19_R.txt / p19_recon.txt.

Зачем: p27 показывает СЧЁТЧИК расхождений, но не их динамику. Здесь по каждому
расхождению видно, устойчивое оно (расходится состояние) или однокадровый
фазовый всплеск (расходится момент записи).

Запуск: python p35_map_trace.py [var ...]
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

# R-блоки / recon-блоки дампов: (базовый адрес, смещение блока в строке)
R_BLOCKS = [(0x00B0, 2), (0x01B0, 3), (0x0208, 4)]
C_BLOCKS = [(0x00B0, 2), (0x0100, 3)]

MAP = [
    ('state_flags',     0x00BD, 0x013E),
    ('sensor_status',   0x00C0, 0x013B),
    ('ff_temp_set',     0x00C1, 0x013A),
    ('ff_temp_val',     0x00C2, 0x0139),
    ('frz_temp_set',    0x00C3, 0x0138),
    ('frz_temp_val',    0x00C4, 0x0137),
    ('defrost_retry',   0x00CB, 0x0130),
    ('cfg_val_19',      0x00CC, 0x012F),
    ('defrost_counter', 0x00CD, 0x012E),
    ('mode_state',      0x00CE, 0x00F2),
    ('alarm_flags',     0x00CF, 0x013F),
    ('sensor_c5',       0x00C5, 0x0101),
    ('sensor_c8',       0x00C8, 0x0104),
    ('disp0',           0x00D7, 0x011C),
    ('disp7',           0x00DE, 0x0123),
]
BY_NAME = dict((m[0], (m[1], m[2])) for m in MAP)


def load(path, blocks):
    """-> [(tick, t_s, {addr: byte})] для указанных блоков дампа."""
    rows = []
    with open(path, encoding='utf-8', errors='replace') as f:
        for ln in f:
            if not ln or ln.startswith('#'):
                continue
            parts = ln.split('|')
            if len(parts) < 3 + 1:
                continue
            head = parts[0].split()
            try:
                tick = int(head[0]); ts = float(head[1])
            except (ValueError, IndexError):
                continue
            mem = {}
            for base, bi in blocks:
                if bi >= len(parts):
                    continue
                try:
                    b = [int(x, 16) for x in parts[bi].split()]
                except ValueError:
                    continue
                for i, v in enumerate(b):
                    mem[base + i] = v
            rows.append((tick, ts, mem))
    return rows


def main():
    want = sys.argv[1:] or ['mode_state', 'state_flags']
    R = load(os.path.join(HERE, 'p19_R.txt'), R_BLOCKS)
    C = load(os.path.join(HERE, 'p19_recon.txt'), C_BLOCKS)
    n = min(len(R), len(C))
    print('строк: R %d, recon %d, сравнено %d' % (len(R), len(C), n))
    for name in want:
        if name not in BY_NAME:
            print('нет переменной', name)
            continue
        ar, ac = BY_NAME[name]
        print('\n===== %s  (R 0x%04X <-> recon 0x%04X) =====' % (name, ar, ac))
        diffs = []
        for i in range(n):
            vr, vc = R[i][2].get(ar), C[i][2].get(ac)
            if vr is None or vc is None:
                continue
            if vr != vc:
                diffs.append((i, R[i][0], R[i][1], vr, vc))
        print('  расхождений %d из %d' % (len(diffs), n))
        if diffs:
            idxs = set()
            for d in diffs[:20]:
                idxs.add(d[0])
            lo, hi = min(idxs), max(idxs)
            print('  первые/соседние (с контекстом +-1 проба):')
            show = set()
            for d in diffs[:8]:
                for k in (d[0] - 1, d[0], d[0] + 1):
                    if 0 <= k < n:
                        show.add(k)
            for i in sorted(show):
                mark = '  <<<' if any(d[0] == i for d in diffs) else ''
                print('    #%3d tick %5d t=%8.2f  R=%02X  recon=%02X%s'
                      % (i, R[i][0], R[i][1],
                         R[i][2].get(ar, 0xFF), C[i][2].get(ac, 0xFF), mark))
            if diffs:
                print('  ПОСЛЕДНЕЕ расхождение: #%d tick %d t=%.2f R=%02X recon=%02X'
                      % (diffs[-1][0], diffs[-1][1], diffs[-1][2],
                         diffs[-1][3], diffs[-1][4]))
        # грубая динамика: каждые 20 проб
        ser = []
        for i in range(0, n, 20):
            ser.append('%d:%.0f|%.0f' % (R[i][0], R[i][2].get(ar, 0xFF),
                                         C[i][2].get(ac, 0xFF)))
        print('  динамика (tick: R|recon, каждая 20-я): ' + '  '.join(ser))


main()
