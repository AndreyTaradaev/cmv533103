# -*- coding: utf-8 -*-
"""P55: разведка трассировки simavr (-t) — можно ли получить PC-поток,
чтобы найти адрес кода, исполняемый редко (1 раз в секунду и т.п.).

Пишем VCD на H секунд, гоняем simavr с -t (полная трассировка декодера),
смотрим формат и размер.
"""
import os
import sys
import subprocess

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

H = float(sys.argv[1]) if len(sys.argv) > 1 else 1.0
VCD = os.path.join(L.RDIR, 'p55_t1.vcd')
TRC = os.path.join(L.RDIR, 'p55_trace.log')

vals = {'adc0_3': L.mv_for_temp(5.0), 'adc0_2': L.mv_for_temp(-10.0),
        'adc0_1': L.mv_for_temp(-18.0), 'adc0_0': L.mv_for_temp(-16.0)}
L.write_vcd(VCD, H, [(0.0, vals)], door_hz=0, door_level=0, door_open=None)

a = [L.SIMEXE, '-m', 'atmega16', '-f', str(L.F_CPU), '-t', '-i', VCD, L.HEX]
print('cmd:', ' '.join(a))
with open(TRC, 'w') as f:
    r = subprocess.run(a, cwd=L.ROOT, stdout=f, stderr=subprocess.STDOUT,
                       timeout=300)
print('rc =', r.returncode, ' размер трассы %d байт' % os.path.getsize(TRC))
with open(TRC, 'r', errors='replace') as f:
    for i in range(6):
        print(f.readline().rstrip()[:200])
