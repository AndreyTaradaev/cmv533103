# -*- coding: utf-8 -*-
"""Диагностика watchpoint-а на 0x01C3: сколько остановок и что отвечает gdb."""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L


def p(*a):
    print(' '.join(str(x) for x in a))
    sys.stdout.flush()


vcd = os.path.join(L.RDIR, 'p8b_all.vcd')
sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p9.simavr.log'))
p('sim start, alive=', sim.alive())
g = L.Gdb()
p('gdb ready')
t0 = time.time()
p('hbreak:', ' '.join(g.hbreak(L.ISR_ENTRY).split())[-60:])
p('ticks3...')
g.ticks(3)
p('  ok wall=%.1f' % (time.time() - t0))
p('watch:', ' '.join(g.cmd('watch *(unsigned char *)0x8001C3').split())[-80:])
p('delete1:', ' '.join(g.cmd('delete 1').split())[-40:])
for i in range(5):
    try:
        txt = g.cmd('continue', timeout=15)
        n = txt.count('atchpoint')
        p('continue#%d ok wall=%.1f hits=%d tail=%s' % (i, time.time() - t0, n, ' '.join(txt.split())[-90:]))
    except RuntimeError as e:
        p('continue#%d TIMEOUT wall=%.1f (%s)' % (i, time.time() - t0, str(e)[:80]))
        break
    try:
        b = g.dump(0x01C0, 8)
        p('   read ok:', ' '.join('%02X' % x for x in b))
    except RuntimeError as e:
        p('   read TIMEOUT (%s)' % str(e)[:60])
        break
g.quit()
sim.kill()
p('done wall=%.1f' % (time.time() - t0))
