# -*- coding: utf-8 -*-
"""Проверка быстрого пути: свободный прогон simavr (без gdb) + VCD-трассировка портов.

Цель: измерить скорость и узнать, завершается ли simavr сам по концу входного VCD.
"""
import os
import subprocess
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

T = float(sys.argv[1]) if len(sys.argv) > 1 else 10.0
vcd_in = os.path.join(L.RDIR, 'p5_in.vcd')
vcd_out = os.path.join(L.RDIR, 'p5_out.vcd')
L.write_vcd(vcd_in, T, [(0.0, {c: L.mv_for_code(v) for c, v in
                                (('adc0_1', 0x46), ('adc0_2', 0xCA), ('adc0_3', 0xB8), ('adc0_0', 0x8F))})],
            door_hz=None, door_level=0)
if os.path.exists(vcd_out):
    os.remove(vcd_out)
a = [L.SIMEXE, '-m', 'atmega16', '-f', str(L.F_CPU), '-i', vcd_in, '-o', vcd_out,
     '-at', 'portb=portpin@0x18/0xff', '-at', 'portd=portpin@0x12/0xff',
     '-at', 'portc=portpin@0x15/0xff', L.HEX]
t0 = time.time()
p = subprocess.Popen(a, cwd=L.ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
try:
    out, _ = p.communicate(timeout=max(30.0, T * 3 + 20))
    rc = p.returncode
    done = True
except subprocess.TimeoutExpired:
    p.kill()
    out, _ = p.communicate()
    rc = None
    done = False
wall = time.time() - t0
print('вход T=%.0f с модельного; завершился сам: %s; код=%s; wall=%.2f с; скорость=%.1f x'
      % (T, done, rc, wall, (T / wall) if wall else 0))
print('вывод: ' + (out or '')[:500])
sz = os.path.getsize(vcd_out) if os.path.exists(vcd_out) else -1
print('p5_out.vcd, байт: %d' % sz)
if sz > 0:
    with open(vcd_out, errors='replace') as f:
        lines = f.read().splitlines()
    print('--- строк: %d' % len(lines))
    for ln in lines[:30]:
        print(ln)
    print('--- хвост ---')
    for ln in lines[-8:]:
        print(ln)
