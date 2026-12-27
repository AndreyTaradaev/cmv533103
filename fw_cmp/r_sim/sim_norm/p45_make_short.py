# -*- coding: utf-8 -*-
"""P45: собрать укороченный входной VCD фиксированной ДЛИТЕЛЬНОСТИ.

Берёт реальные значения из p11_all.vcd до метки <cut> (мкс), затем добавляет
заглушку на конце, чтобы simavr проработал до времени <span> секунд
(simavr выходит по последней метке входного файла).

Usage: python p45_make_short.py <src.vcd> <dst.vcd> <cut_us> <span_s>
"""
import sys

src, dst, cut, span = sys.argv[1], sys.argv[2], int(sys.argv[3]), float(sys.argv[4])
lines = open(src, encoding='utf-8', errors='replace').read().splitlines()
i = lines.index('$enddefinitions $end')
head, body = lines[:i + 1], lines[i + 1:]
out = []
for ln in body:
    ln = ln.rstrip()
    if ln.startswith('#') and ' ' in ln:
        t = int(ln[1:ln.index(' ')])
        if t > cut:
            break
    out.append(ln)
# заглушка: держим последние значения до <span> секунд
out.append('#%d 0%%' % int(span * 1e6))
out.append('#%d 0&' % int(span * 1e6))
open(dst, 'w', encoding='utf-8', newline='\n').write('\n'.join(head + out) + '\n')
print('%s -> %s: реальных строк %d, duration=%g c' % (src, dst, len(out) - 2, span))
