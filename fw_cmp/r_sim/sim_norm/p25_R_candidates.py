# -*- coding: utf-8 -*-
"""P25: ленты R по кандидатам-входам образа индикации (все адреса -- в дампе R)."""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)]}

rows = []
with open(os.path.join(L.RDIR, 'p19f_R.txt'), encoding='utf-8') as f:
    for ln in f:
        if ln.startswith('#') or not ln.strip():
            continue
        head, rest = ln.split('|', 1)
        parts = [x.strip() for x in rest.split('|')]
        rows.append([[int(x, 16) for x in b.split()] for b in parts[1:]])
idx = {}
for k, (a, n) in enumerate(SPEC['R']):
    for x in range(a, a + n):
        idx[x] = (k, x - a)
N = len(rows)


def g(i, a, sub=None):
    k, off = idx[a]
    return rows[i][k][off]


CAND = [('D8 d[1]', 0x00D8), ('D7 d[0]', 0x00D7), ('D9 d[2]', 0x00D9),
        ('D0 ?режим', 0x00D0), ('BC авария', 0x00BC), ('BD state_flags', 0x00BD),
        ('DF blink_ph', 0x00DF), ('BE ?', 0x00BE), ('E0 ?', 0x00E0),
        ('1BC mode_state', 0x01BC), ('1BD flags2', 0x01BD), ('1BE ?', 0x01BE),
        ('1D9 min-off', 0x01D9), ('1E9 ?', 0x01E9), ('1EA ?', 0x01EA),
        ('1EB defr_tmr4', 0x01EB), ('1EC ?', 0x01EC), ('1EC? 1E8', 0x01E8),
        ('1C6 ?', 0x01C6), ('1DA ?', 0x01DA), ('1DC ?', 0x01DC), ('1DD', 0x01DD),
        ('1E1', 0x01E1), ('1E3', 0x01E3), ('1E4', 0x01E4), ('1E7', 0x01E7)]

print('===== ЛЕНТЫ ИЗМЕНЕНИЙ (R) =====')
for nm, a in CAND:
    vals = [g(i, a) for i in range(N)]
    segs, prev = [], None
    for i, v in enumerate(vals):
        if v != prev:
            segs.append((i, v))
            prev = v
    print('  %-14s %04X: смен %3d | %s' % (nm, a, len(segs) - 0,
          ', '.join('t%.2f=%02X' % (t * 1.04, v) for t, v in segs[:22])
          + (' ...' if len(segs) > 22 else '')))

print()
print('===== d[1] бит 0x02/0x10 вместе с кандидатами (пробы 0..60) =====')
hdr = '  t     D8 b02 b10 | ' + ' '.join('%02X' % a for _, a in CAND[3:])
print(hdr)
for i in range(min(60, N)):
    v = g(i, 0x00D8)
    print('  %5.2f %02X  %d   %d  | %s' % (
        i * 1.04, v, 0 if v & 0x02 else 1, 0 if v & 0x10 else 1,
        '  '.join('%02X' % g(i, a) for _, a in CAND[3:])))
