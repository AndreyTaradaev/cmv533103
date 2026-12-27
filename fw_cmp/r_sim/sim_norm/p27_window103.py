# -*- coding: utf-8 -*-
"""P27: окно вокруг t~103 c. Выходной образ, state_flags и коды датчиков R vs recon.
Плюс статистика совпадения 4 каналов датчиков (R 0x00C5..C8 vs recon 0x0101..0104).
"""
import os
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}
D = {}
for tag, spec in SPEC.items():
    rows = []
    with open(os.path.join(L.RDIR, 'p19f_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            rows.append([[int(x, 16) for x in b.split()] for b in parts[1:]])
    idx = {}
    for k, (a, n) in enumerate(spec):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    D[tag] = (rows, idx)

N = len(D['R'][0])


def g(tag, i, a):
    rows, idx = D[tag]
    k, off = idx[a]
    return rows[i][k][off]


print('===== ОКНО t=96..110 c =====')
print('  t     | R.out R.st  Rcodes(C5..C8) | reco.out reco.st recod(0101..0104)')
for i in range(92, 107):
    rc = ' '.join('%02X' % g('R', i, 0x00C5 + j) for j in range(4))
    kc = ' '.join('%02X' % g('recon', i, 0x0101 + j) for j in range(4))
    print('  %6.2f |   %02X    %02X   %s    |    %02X      %02X    %s' % (
        i * 1.04, g('R', i, 0x00D1), g('R', i, 0x00BD), rc,
        g('recon', i, 0x0129), g('recon', i, 0x013E), kc))

print()
print('===== СТАТИСТИКА КАНАЛОВ ДАТЧИКОВ =====')
for j in range(4):
    same = sum(1 for i in range(N)
               if g('R', i, 0x00C5 + j) == g('recon', i, 0x0101 + j))
    d = Counter(g('R', i, 0x00C5 + j) - g('recon', i, 0x0101 + j) for i in range(N))
    print('  канал %d: совпадений %d/%d (%.1f%%), разности R-recon (топ): %s' % (
        j, same, N, 100.0 * same / N, d.most_common(6)))

print()
print('===== МОМЕНТЫ ПЕРЕКЛЮЧЕНИЯ ОБРАЗА ВЫХОДОВ =====')
for tag, a in (('R', 0x00D1), ('recon', 0x0129)):
    vals = [g(tag, i, a) for i in range(N)]
    seg = [(i, v) for i, v in enumerate(vals) if i == 0 or v != vals[i - 1]]
    print('  %-6s %s' % (tag, ', '.join('t%.2f=%02X' % (t * 1.04, v) for t, v in seg)))

print()
print('===== state_flags (R@00BD / recon@013E) биты 3 =====')
for tag, a in (('R', 0x00BD), ('recon', 0x013E)):
    vals = [g(tag, i, a) for i in range(N)]
    seg = [(i, v) for i, v in enumerate(vals) if i == 0 or v != vals[i - 1]]
    print('  %-6s %s' % (tag, ', '.join('t%.2f=%02X' % (t * 1.04, v) for t, v in seg)))
