# -*- coding: utf-8 -*-
"""P17: влияние РЕАЛЬНОГО EEPROM на реакцию прошивки R.

Прогон на стимуле p11 (одна рампа датчиков +29 -> -30 C, 480 c) в двух вариантах:
  base  - EEPROM стёрт (как в p12/p13: прошивка сама пишет заводские значения);
  V83   - EEPROM = образ реального блока BEKO Alaska V8.3 (0x0F=0x14, 0x4B=0x01).
Образ засеваем через gdb-перехват eeprom_write (см. p16_seed.py), затем цель
отпускается в свободный прогон с трассировкой PD/PB, и таймлайны сравниваются
тем же diff, что в p13.

Использование: python p17_seeded_trace.py [tag]
"""
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402
import p12_parse as PP     # noqa: E402
import p13_cmp as P13      # noqa: E402

EE_WRITE = 0x2DCC
INIT_DONE = 0x11DE
R_ORDER_ADDR = [0x4B, 0x19, 0x7F, 0x05, 0x41, 0x0F, 0x2D, 0x37]

V83 = {0x05: 0x00, 0x0F: 0x14, 0x19: 0x00, 0x2D: 0x00,
       0x37: 0x00, 0x41: 0x02, 0x4B: 0x01, 0x7F: 0xAA}


def trace_run(tag, image, label, port=1234, timeout=900):
    vcdin = os.path.join(L.RDIR, 'p11_%s.vcd' % tag)
    if not os.path.exists(vcdin):
        P.make_vcd(tag, vcdin)
    vcdout = os.path.join(L.RDIR, 'p17_%s.vcd' % label)
    logp = os.path.join(L.RDIR, 'p17_%s.log' % label)
    cmd = [L.SIMEXE, '-m', 'atmega16', '-f', str(L.F_CPU), '-g', str(port),
           '-i', vcdin, '-o', vcdout,
           '-at', 'PD=trace@0x0032/0xFF', '-at', 'PB=trace@0x0038/0xFF',
           '-v', L.HEX]
    lf = open(logp, 'w')
    t0 = time.time()
    p = subprocess.Popen(cmd, cwd=L.ROOT, stdout=lf, stderr=subprocess.STDOUT)
    time.sleep(1.2)
    g = L.Gdb(port=port, elf=L.ELF, wait=1.0)
    n = 0
    try:
        g.cmd('hbreak *0x%04x' % INIT_DONE)
        if image is not None:
            g.cmd('hbreak *0x%04x' % EE_WRITE)
            for a in R_ORDER_ADDR:
                out = g.cmd('continue', timeout=60)
                if 'Breakpoint 2' not in out:
                    break
                n += 1
                g.cmd('set $r16 = %d' % (a & 0xFF))
                g.cmd('set $r17 = 0')
                g.cmd('set $r18 = %d' % image[a])
            g.cmd('delete 2')
        out = g.cmd('continue', timeout=120)
        if 'Breakpoint 1' not in out:
            print('   %s: НЕ дошли до 0x%04X' % (label, INIT_DONE))
        elif image is not None:
            # на реальном блоке в SRAM 0x01A3 лежит считанная магия 0xAA
            g.cmd('set {unsigned char}0x8001a3 = 0xaa')
        g.cmd('delete')
        if image is not None:
            print('   %s: засеяно записей %d/8' % (label, n))
        g.cmd('continue', timeout=timeout)     # свободный прогон до конца VCD
    finally:
        g.quit()
        try:
            p.wait(timeout=30)
        except Exception:
            p.kill()
        lf.close()
    wall = time.time() - t0
    ch = PP.parse(vcdout)
    os.remove(vcdout)
    out = [(t, pt, v) for (t, pt, v) in ch if pt in PP.PORTS]
    print('   %s: %d изменений портов, wall %.1f c' % (label, len(out), wall))
    sys.stdout.flush()
    return out


def main():
    tag = sys.argv[1] if len(sys.argv) > 1 else 'all'
    a = trace_run(tag, None, 'base', port=1234)
    b = trace_run(tag, V83, 'v83', port=1235)
    txt = P13.diff(a, b, tag + ' (base vs V83-EEPROM)')
    p = os.path.join(L.RDIR, 'p17_base_vs_v83.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write(txt)
    nav = txt.count('R-ТОЛЬКО') + txt.count('РАСХОЖДЕНИЕ')
    print(txt[-1500:])
    print('-> %s' % p)


main()
