# -*- coding: utf-8 -*-
"""P62: что меняется в SRAM во время окна «дверь открыта» (прогон A, 30-33 мин).

Печатает по каждому сэмплу окна список изменившихся байт блоков A (0x01A0..)
и B (0x00B0..) с адресами — так видно, реагирует ли R на стимул двери вообще.
"""
import os
import sys

RDIR = os.path.dirname(os.path.abspath(__file__))
tag = sys.argv[1] if len(sys.argv) > 1 else 'A'
lo = float(sys.argv[2]) if len(sys.argv) > 2 else 28.0
hi = float(sys.argv[3]) if len(sys.argv) > 3 else 36.0

rows = []
with open(os.path.join(RDIR, 'p58_%s.txt' % tag), encoding='utf-8') as f:
    for line in f:
        if line.startswith('#') or not line.strip():
            continue
        p = line.split()
        if len(p) < 7:
            continue
        rows.append((float(p[1]), int(p[2]), bytes.fromhex(p[3]),
                     bytes.fromhex(p[4]), bytes.fromhex(p[5])))

prev = None
for (t, sec, io, b0, b1) in rows:
    m = t / 60.0
    if not (lo <= m <= hi):
        prev = (io, b0, b1)
        continue
    if prev is None:
        prev = (io, b0, b1)
        continue
    diffs = []
    for nm, base, arr, cur in (('io', 0x00, prev[0], io), ('B', 0x00B0, prev[1], b0),
                               ('A', 0x01A0, prev[2], b1)):
        for k in range(len(cur)):
            if cur[k] != arr[k]:
                diffs.append('%s.%04X %02X>%02X' % (nm, base + k, arr[k], cur[k]))
    if diffs:
        print('t=%6.1f мин sec=%2d  %s' % (m, sec, ' | '.join(diffs)))
    prev = (io, b0, b1)
