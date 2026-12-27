# -*- coding: utf-8 -*-
"""P73: печать участка дизассемблера R по адресам.

Использование: python p73_region.py 12e0 1420 [0x1500 0x1610 ...]
"""
import re
import sys

F = r'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/r_disasm.txt'
lines = open(F, encoding='utf-8', errors='replace').read().splitlines()
addr_re = re.compile(r'^\s*([0-9a-f]+):')

args = sys.argv[1:]
if not args:
    args = ['12e0', '1420']
for k in range(0, len(args), 2):
    a = int(args[k], 16)
    b = int(args[k + 1], 16)
    print('#' * 70)
    print('# R 0x%04X .. 0x%04X' % (a, b))
    for l in lines:
        m = addr_re.match(l)
        if not m:
            continue
        x = int(m.group(1), 16)
        if a <= x < b:
            s = l.split('\t')
            op = s[2].strip() if len(s) > 2 else l.strip()
            body = '\t'.join(s[3:]).strip() if len(s) > 3 else ''
            print('  %04x: %-28s %s' % (x, op, body[:60]))
