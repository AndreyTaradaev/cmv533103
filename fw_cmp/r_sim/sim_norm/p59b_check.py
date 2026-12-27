# -*- coding: utf-8 -*-
"""P59b: быстрая проверка выравнивания дампа I/O и образа приводов 0x00D1."""
import os

RDIR = os.path.join(os.path.dirname(os.path.abspath(__file__)))

NAMES = [(0x10, 'PIND'), (0x11, 'DDRD'), (0x12, 'PORTD'),
         (0x16, 'PINB'), (0x17, 'DDRB'), (0x18, 'PORTB'),
         (0x13, 'PINC'), (0x14, 'DDRC'), (0x15, 'PORTC'),
         (0x19, 'PINA'), (0x1A, 'DDRA'), (0x1B, 'PORTA')]

rows = []
with open(os.path.join(RDIR, 'p58_A.txt'), encoding='utf-8') as f:
    for line in f:
        if line.startswith('#') or not line.strip():
            continue
        p = line.split()
        if len(p) < 7:
            continue
        rows.append((int(p[0]), float(p[1]), int(p[2]), bytes.fromhex(p[3]),
                     bytes.fromhex(p[4])))

print('сэмплов', len(rows))
for idx in (0, 5, 20, 40, 60, 80):
    if idx >= len(rows):
        break
    i, t, sec, io, b0 = rows[idx]
    img = b0[0x21]          # 0x00D1 = output_state
    s = ' '.join('%s=%02X' % (n, io[a]) for (a, n) in NAMES)
    print('i=%3d t=%7.1f sec=%2d  %s   img(D1)=%02X' % (i, t, sec, s, img))
