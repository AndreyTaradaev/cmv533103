# -*- coding: utf-8 -*-
"""Показать участок дизассемблера R по адресам (аргументы: a b [a2 b2 ...] в hex)."""
import re
import sys

path = r'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/r_disasm.txt'
txt = open(path, encoding='utf-8', errors='replace').read().splitlines()
rng = [(int(sys.argv[i], 16), int(sys.argv[i + 1], 16))
       for i in range(1, len(sys.argv) - 1, 2)]
for (a, b) in rng:
    print('=== 0x%04X..0x%04X ===' % (a, b))
    for ln in txt:
        m = re.match(r'\s*([0-9a-fA-F]{2,4}):', ln)
        if m:
            v = int(m.group(1), 16)
            if a <= v <= b:
                print(ln.rstrip())
    print()
