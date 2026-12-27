# -*- coding: utf-8 -*-
"""P56: подбор синтаксиса встроенной трассировки simavr (-at name=portpin@addr/mask)
и проверка, добавляются ли сигналы ($var) в выходной VCD.

Если заработает — можно снять весь 6-часовой прогон I/O без gdb.
"""
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

VCD_IN = os.path.join(L.RDIR, 'p56_in.vcd')
vals = {'adc0_3': L.mv_for_temp(5.0), 'adc0_2': L.mv_for_temp(-10.0),
        'adc0_1': L.mv_for_temp(-18.0), 'adc0_0': L.mv_for_temp(-16.0)}
L.write_vcd(VCD_IN, 0.6, [(0.0, vals)], door_hz=0, door_level=0, door_open=None)

VARIANTS = [
    ('A', 'PB0=portpin@0x42/0x01'),
    ('B', 'PB0=portpin@0x42/0x00'),
    ('C', 'PB0=portpin@0x18/0x01'),
    ('D', 'PB0=portpin@0x18/0x00'),
    ('E', 'PB0=portpin@0x696f6742/0x01'),
    ('F', 'IRQ=irq@0x10/0x00'),
    ('G', 'PC6=portpin@0x696f6742/0x00'),
]
for tag, at in VARIANTS:
    out = os.path.join(L.RDIR, 'p56_%s.vcd' % tag)
    log = os.path.join(L.RDIR, 'p56_%s.log' % tag)
    a = [L.SIMEXE, '-m', 'atmega16', '-f', str(L.F_CPU), '-i', VCD_IN,
         '-o', out, '-at', at, '-v', '-v', L.HEX]
    with open(log, 'w') as f:
        subprocess.run(a, cwd=L.ROOT, stdout=f, stderr=subprocess.STDOUT,
                       timeout=120)
    with open(log, 'r', errors='replace') as f:
        txt = f.read()
    msg = [ln for ln in txt.splitlines()
           if 'trace' in ln.lower() or 'IRQ' in ln or 'invalid' in ln.lower()]
    vars_ = []
    if os.path.exists(out):
        with open(out, 'r', errors='replace') as f:
            vars_ = [ln.strip() for ln in f if ln.startswith('$var')]
    print('--- %s  -at %s' % (tag, at))
    for m in msg[:6]:
        print('    log: ' + m.strip()[:170])
    print('    $var: %s' % (vars_ if vars_ else 'НЕТ'))
