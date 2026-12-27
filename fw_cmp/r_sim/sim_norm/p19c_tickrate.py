# -*- coding: utf-8 -*-
"""P19c: метрология анкера реконструкции.

1) сколько wall-времени занимает 1, 10, 100, 1000 остановов на 0x019E;
2) насколько при этом продвинулось СИМУЛИРОВАННОЕ время реконструкции
   (uptime_lo 0x00DA, tick_100 0x00FB, sec_cnt 0x00FA, min_cnt 0x00F9) --
   так узнаём период анкера в мс модельного времени.
"""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

RECON = os.path.join(L.ROOT, 'main.elf')
ISR = 0x019E
VCD = os.path.join(L.RDIR, 'p11_all.vcd')
PORT = 1243


def cnt(g):
    s = g.sram(0x00D9, 0x04)
    s.update(g.sram(0x00F9, 0x04))
    s.update(g.sram(0x00C4, 0x05))
    return ('uptime=%02X%02X tick100=%02X sec=%02X min=%02X row=%02X seg=%02X '
            'mux=%02X mode=%02X' % (s[0x00D9], s[0x00DA], s[0x00FB], s[0x00FA],
                                    s[0x00F9], s[0x00C6], s[0x00C5], s[0x00C4],
                                    s[0x00C7]))


def main():
    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, hexpath=RECON,
                logpath=os.path.join(L.RDIR, 'p19c.log'), wait=1.5)
    g = L.Gdb(port=PORT, elf=RECON, wait=1.0)
    print('sim alive %s' % sim.alive())
    g.hbreak(ISR)
    print('start : %s' % cnt(g))
    for k in (1, 10, 100, 1000):
        t0 = time.time()
        if k > 1:
            g.cmd('ignore 1 %d' % (k - 1))
        try:
            out = g.cmd('continue', timeout=200)
            hit = 'Breakpoint' in out
        except RuntimeError:
            hit = 'TIMEOUT'
        print('k=%-5d wall %7.2f c  hit=%s  %s'
              % (k, time.time() - t0, hit, cnt(g)))
        sys.stdout.flush()
    g.quit()
    sim.kill()


main()
