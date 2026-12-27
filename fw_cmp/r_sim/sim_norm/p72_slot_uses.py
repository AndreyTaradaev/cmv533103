# -*- coding: utf-8 -*-
"""P72: где R читает адреса 0x00C5..0x00C8 и какие константы сравнивает.

Печатает для каждого места чтения адрес и 9 следующих инструкций — по ним
видно порог (cpi/ldi/subi) и куда идёт результат (sbi/cbi/andi/or).
"""
import re
import sys

F = r'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/r_disasm.txt'
lines = open(F, encoding='utf-8', errors='replace').read().splitlines()
hit = re.compile(r'^\s*([0-9a-f]+):.*lds\s+r\d+, 0x00C([5678])')
res = {}
for i, l in enumerate(lines):
    m = hit.match(l)
    if m:
        res.setdefault('0x00C' + m.group(2), []).append((m.group(1), i))

for a in sorted(res):
    print('=' * 76)
    print('ЧТЕНИЯ %s — %d мест' % (a, len(res[a])))
    for addr, i in res[a]:
        seg = []
        for l in lines[i:i + 9]:
            s = l.split('\t')
            op = s[2] if len(s) > 2 else l.strip()
            seg.append(op.strip())
        print('  @%s: %s' % (addr, ' | '.join(seg)))
