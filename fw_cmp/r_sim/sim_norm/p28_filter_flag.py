# -*- coding: utf-8 -*-
"""P28: связь флага R 0x00B9.3 (ветка слив-лимитера) со смещением кодов датчиков."""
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


print('===== R 0x00B9 (весь байт) по времени =====')
vals = [g('R', i, 0x00B9) for i in range(N)]
seg = [(i, v) for i, v in enumerate(vals) if i == 0 or v != vals[i - 1]]
print('  ', ', '.join('t%.2f=%02X' % (t * 1.04, v) for t, v in seg))

print()
print('===== смещение (R.канал0 - recon.канал0) против R 0x00B9.3 =====')
stat = {}
for i in range(N):
    d = g('R', i, 0x00C5) - g('recon', i, 0x0101)
    b = (g('R', i, 0x00B9) >> 3) & 1
    stat.setdefault(b, Counter())[d] += 1
for b in sorted(stat):
    print('  0x00B9.3=%d: %s' % (b, dict(stat[b])))

print()
print('===== первые 40 проб: t | R0.3 Rc C5 C101 .. diff0 | C6 C102' )
for i in range(0, 40):
    print('  %6.2f | %d | %02X %02X  d0=%d | %02X %02X d1=%d' % (
        i * 1.04, (g('R', i, 0x00B9) >> 3) & 1,
        g('R', i, 0x00C5), g('recon', i, 0x0101), g('R', i, 0x00C5) - g('recon', i, 0x0101),
        g('R', i, 0x00C6), g('recon', i, 0x0102), g('R', i, 0x00C6) - g('recon', i, 0x0102)))

print()
print('===== ранги смещений: все 4 канала по времени (t, смещение R-recon) =====')
for i in range(0, N, 1):
    ds = [g('R', i, 0x00C5 + j) - g('recon', i, 0x0101 + j) for j in range(4)]
    if any(x != 0 for x in ds) and i < 60:
        print('  t%6.2f  %s  (R %s | recon %s)' % (
            i * 1.04, ds,
            ' '.join('%02X' % g('R', i, 0x00C5 + j) for j in range(4)),
            ' '.join('%02X' % g('recon', i, 0x0101 + j) for j in range(4))))
