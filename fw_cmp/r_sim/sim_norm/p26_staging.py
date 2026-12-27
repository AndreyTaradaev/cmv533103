# -*- coding: utf-8 -*-
"""P26: проверка гипотезы 'мигание = снимок середины построителя'.

1) распределение значений каждого байта образа;
2) в пробах, где d[1] != окончательного значения, смотрим остальные байты:
   если это середина прохода -- другие байты тоже на промежуточных стадиях.
"""
import os
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': ([(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)], 0x00D7),
        'recon': ([(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)], 0x011C)}

for tag in ('R', 'recon'):
    spec, base = SPEC[tag]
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
    N = len(rows)

    def g(i, a):
        k, off = idx[a]
        return rows[i][k][off]

    print('================ %s ================' % tag)
    print('-- распределение значений байтов образа (0x%04X..0x%04X):' % (base, base + 7))
    for j in range(8):
        c = Counter(g(i, base + j) for i in range(N))
        print('   d[%d] %04X: %s' % (j, base + j,
              ', '.join('%02X x%d' % (v, n) for v, n in c.most_common(6))))

    # окончательные значения = самые частые
    fin = {j: Counter(g(i, base + j) for i in range(N)).most_common(1)[0][0] for j in range(8)}
    bad = [i for i in range(N) if any(g(i, base + j) != fin[j] for j in range(8))]
    print('-- проб с отклонением хоть одного байта от самого частого: %d из %d' % (len(bad), N))
    print('-- отклонения по байтам:',
          {j: sum(1 for i in range(N) if g(i, base + j) != fin[j]) for j in range(8)})
    print('-- первые 20 таких проб (t, d[0..7]):')
    for i in bad[:20]:
        print('   t%6.2f  %s' % (i * 1.04, ' '.join('%02X' % g(i, base + j) for j in range(8))))
    print()
