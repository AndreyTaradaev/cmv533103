# -*- coding: utf-8 -*-
"""P44: обрезать входной VCD p11_all.vcd до N секунд (для теста/коротких прогонов).

Usage: python p44_trunc_vcd.py <src.vcd> <dst.vcd> <seconds>
"""
import sys

src, dst, sec = sys.argv[1], sys.argv[2], float(sys.argv[3])
lim = int(sec * 1e6)          # timescale 1us
lines = open(src, encoding='utf-8', errors='replace').read().splitlines()
i = lines.index('$enddefinitions $end')
head, body = lines[:i + 1], lines[i + 1:]
out = []
last_t = 0
for ln in body:
    ln = ln.rstrip()
    if not ln or not ln.startswith('#'):
        continue
    t = int(ln[1:ln.index(' ')]) if ' ' in ln else int(ln[1:])
    if t > lim:
        break
    out.append(ln)
    last_t = t
open(dst, 'w', encoding='utf-8', newline='\n').write(
    '\n'.join(head + out) + '\n')
print('%s -> %s: строк %d, последняя метка #%d (%g c)' % (src, dst, len(out), last_t, last_t / 1e6))
