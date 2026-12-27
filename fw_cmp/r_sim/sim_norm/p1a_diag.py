# -*- coding: utf-8 -*-
"""P1a: диагностика формата вывода gdb x/...ub по I/O-пространству."""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

sim = L.Sim(in_vcd=None, verbose=0)
g = L.Gdb()
print('--- hbreak ---')
print(g.hbreak(L.ISR_ENTRY)[-300:])
print('--- continue до первого ISR ---')
print(g.cmd('continue', timeout=60)[-400:])
for cmd in ('x/48ub 0x800000', 'x/16ub 0x8001a0', 'x/8ub 0x800032',
            'x/48ub 0x0', 'info registers pc'):
    print('=== %s ===' % cmd)
    out = g.cmd(cmd, timeout=60)
    for ln in out.splitlines():
        print('   |' + ln)
g.quit()
sim.kill()
