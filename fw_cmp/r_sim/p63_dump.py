# -*- coding: utf-8 -*-
"""P63: вывод дизассемблера R в диапазоне адресов.  usage: p63_dump.py A B [A2 B2 ...]"""
import re
import sys

sys.stdout.reconfigure(encoding='utf-8')
HERE = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim'
LINE = re.compile(r'^\s*([0-9a-f]{4}):')
rows = []
for ln in open(HERE + r'\r_disasm.txt', encoding='utf-8', errors='replace'):
    m = LINE.match(ln)
    if m:
        rows.append((int(m.group(1), 16), ln.rstrip('\n')))

args = [int(x, 16) for x in sys.argv[1:]]
for k in range(0, len(args), 2):
    a, b = args[k], args[k + 1]
    print('=' * 72)
    print('### %04X .. %04X' % (a, b))
    for ad, ln in rows:
        if a <= ad <= b:
            print(ln.strip())
