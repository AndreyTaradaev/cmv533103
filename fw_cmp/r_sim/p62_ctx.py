# -*- coding: utf-8 -*-
"""P62: контекст вокруг выбранных адресов дизассемблера R (по 30 строк до)."""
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
idx = {a: i for i, (a, _) in enumerate(rows)}

WANT = sys.argv[1:] or ['14fa', '158e', '183a', '1844', '1848']
for w in WANT:
    a = int(w, 16)
    i = idx.get(a)
    if i is None:
        print('!! нет адреса %04X' % a)
        continue
    print('#' * 72)
    print('### контекст до %04X' % a)
    for j in range(max(0, i - 34), i + 3):
        print('   ' + rows[j][1].strip())
