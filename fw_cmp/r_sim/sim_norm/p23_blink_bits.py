# -*- coding: utf-8 -*-
"""P23: разложение disp_seg[1] (R 0x00D8 / recon 0x011D) на биты.

Биты активны по нулю: b0x02 и b0x10.  Печатаем для каждого бита ленту
"включён/выключен" с временами и интервалами -- так видно, мигает ли бит,
с каким периодом и совпадает ли фаза у R и реконструкции.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}

R_ = {}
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
    R_[tag] = (rows, idx)


def get(tag, i, a):
    k, off = R_[tag][1][a]
    return R_[tag][0][i][k][off]


N = min(len(R_['R'][0]), len(R_['recon'][0]))
print('проб: %d (шаг 1.04 c)\n' % N)

BITS = [(0x02, 'b02'), (0x10, 'b10')]
for tag, addr in (('R', 0x00D8), ('recon', 0x011D)):
    print('===== %s %04X =====' % (tag, addr))
    vals = [get(tag, i, addr) for i in range(N)]
    for mask, name in BITS:
        st = [0 if (v & mask) == 0 else 1 for v in vals]   # 1 = сегмент горит
        segs, prev = [], None
        for i, v in enumerate(st):
            if v != prev:
                segs.append((i, v))
                prev = v
        ivals = [segs[j + 1][0] - segs[j][0] for j in range(len(segs) - 1)]
        print('  %s: переключений %d, интервалы (в пробах): %s'
              % (name, len(segs) - 1, ivals[:40]))
        print('     %s' % ', '.join('t%.2f=%d' % (t * 1.04, v) for t, v in segs[:28]))
    print()


def bits(tag):
    return [[0 if (get(tag, i, a) & m) == 0 else 1 for m, _ in BITS]
            for i, a in ((i, 0x00D8 if tag == 'R' else 0x011D) for i in range(N))]


br, bc = bits('R'), bits('recon')
for j, (mask, name) in enumerate(BITS):
    d = sum(1 for i in range(N) if br[i][j] != bc[i][j])
    # фаза: минимальный сдвиг, при котором бит совпадает
    best = None
    for sh in range(-6, 7):
        eq = 0
        for i in range(N):
            k = i + sh
            if 0 <= k < N and br[i][j] == bc[k][j]:
                eq += 1
        if best is None or eq > best[1]:
            best = (sh, eq)
    print('%s: расхождение R/rec %d из %d | лучший сдвиг rec на %+d проб (%.2f c) -> совпадение %d%%'
          % (name, d, N, best[0], best[0] * 1.04, 100 * best[1] // N))
