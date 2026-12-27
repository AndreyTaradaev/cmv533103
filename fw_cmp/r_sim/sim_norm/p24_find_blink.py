# -*- coding: utf-8 -*-
"""P24: автопоиск водителя мигания битов d[1] (R 0x00D8 / recon 0x011D).

Для каждого адреса из дампа и каждого его бита считаем совпадение с лентой
"бит 0x02 (0x10) байта d[1] снят" -- сегмент горит (активный низкий).
Полярность учитываем: печатаем лучшую.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}
D1 = {'R': 0x00D8, 'recon': 0x011D}

DATA = {}
for tag in ('R', 'recon'):
    rows = []
    with open(os.path.join(L.RDIR, 'p19f_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            rows.append([[int(x, 16) for x in b.split()] for b in parts[1:]])
    idx = {}
    for k, (a, n) in enumerate(SPEC[tag]):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    DATA[tag] = (rows, idx)

N = min(len(DATA['R'][0]), len(DATA['recon'][0]))


def get(tag, i, a):
    k, off = DATA[tag][1][a]
    return DATA[tag][0][i][k][off]


for tag in ('R', 'recon'):
    d1 = D1[tag]
    print('================ %s (d[1] = 0x%04X) ================' % (tag, d1))
    for mask, name in ((0x02, 'бит 0x02'), (0x10, 'бит 0x10')):
        T = [0 if (get(tag, i, d1) & mask) == 0 else 1 for i in range(N)]  # 1 = снят(погашен)
        res = []
        for a in sorted(DATA[tag][1]):
            if a == d1:
                continue
            for b in range(8):
                for pol in (0, 1):
                    eq = sum(1 for i in range(N)
                             if (((get(tag, i, a) >> b) & 1) ^ pol) == T[i])
                    res.append((eq, a, b, pol))
        res.sort(reverse=True)
        print('  цель: %s (снят/погашен).  состояние: вкл %d, выкл %d, переключений %d'
              % (name, T.count(0), T.count(1), sum(1 for i in range(1, N) if T[i] != T[i - 1])))
        seen = set()
        for eq, a, b, pol in res:
            key = a
            if key in seen:
                continue
            seen.add(key)
            if len(seen) > 6:
                break
            print('     %04X бит%d (полярность %d): совпадение %d%%' % (a, b, pol, 100 * eq // N))
    print()
