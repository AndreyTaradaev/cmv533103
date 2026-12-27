# -*- coding: utf-8 -*-
"""P46: укороченный входной VCD фиксированной длины с ПЛОТНОЙ заглушкой.

simavr, судя по тестам, завершается на «прыжке» времени во входном VCD,
поэтому после реальных строк добиваем пустыми метками через <step_us> мкс,
чтобы прогон дошёл до <span> секунд.

Usage: python p46_make_dense.py <src.vcd> <dst.vcd> <cut_us> <span_s> <step_us>
"""
import sys

src, dst, cut, span, step = (sys.argv[1], sys.argv[2], int(sys.argv[3]),
                             float(sys.argv[4]), int(sys.argv[5]))
lines = open(src, encoding='utf-8', errors='replace').read().splitlines()
i = lines.index('$enddefinitions $end')
head, body = lines[:i + 1], lines[i + 1:]
out, last = [], 0
for ln in body:
    ln = ln.rstrip()
    if ln.startswith('#') and ' ' in ln:
        t = int(ln[1:ln.index(' ')])
        if t > cut:
            break
        last = t
    out.append(ln)
t = last
end = int(span * 1e6)
while t < end:
    t = min(t + step, end)
    out.append('#%d 0%%' % t)
    out.append('#%d 0&' % t)
open(dst, 'w', encoding='utf-8', newline='\n').write('\n'.join(head + out) + '\n')
print('%s -> %s: строк %d, duration=%g c (шаг заглушки %g мс)'
      % (src, dst, len(out), span, step / 1000.0))
