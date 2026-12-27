# -*- coding: utf-8 -*-
"""P12: батч «один датчик остывает» свободным прогоном simavr с трассой портов.

Для k in all,0,1,2,3: строит VCD (p11_probe.make_vcd), гоняет R в simavr без gdb
(~27x реального времени) с трассой PORTD/PORTB, разбирает таймлайн и удаляет
большой выходной VCD.

Использование: python p12_batch.py [all,0,1,2,3]
"""
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402
import p12_parse as PP     # noqa: E402


def one(k):
    tag = 'all' if k == 'all' else str(k)
    vcdin = os.path.join(L.RDIR, 'p11_%s.vcd' % tag)
    vcdout = os.path.join(L.RDIR, 'p12r_%s.vcd' % tag)
    logp = os.path.join(L.RDIR, 'p12r_%s.simavr.log' % tag)
    nv, tend = P.make_vcd(k, vcdin)
    cmd = [L.SIMEXE, '-m', 'atmega16', '-f', '4000000', '-i', vcdin, '-o', vcdout,
           '-at', 'PD=trace@0x0032/0xFF', '-at', 'PB=trace@0x0038/0xFF', L.HEX]
    t0 = time.time()
    with open(logp, 'w') as f:
        subprocess.run(cmd, cwd=L.ROOT, stdout=f, stderr=subprocess.STDOUT)
    wall = time.time() - t0
    try:
        txt = PP.report(vcdout, k)
    finally:
        if os.path.exists(vcdout):
            os.remove(vcdout)
    out = os.path.join(L.RDIR, 'p12_tl_%s.txt' % tag)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(txt)
    ncomp = txt.count('  t=')
    print('--- %s: рампа до %.0f c, вход %d событий, wall %.1f c, срабатываний компрессора %d -> %s'
          % (tag, tend, nv, wall, ncomp, os.path.basename(out)))
    sys.stdout.flush()
    return out


if __name__ == '__main__':
    ks = sys.argv[1:] or ['all', '0', '1', '2', '3']
    for k in ks:
        one(k if k == 'all' else int(k))
    print('=== P12 завершён ===')
