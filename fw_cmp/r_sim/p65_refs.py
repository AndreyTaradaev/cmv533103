# -*- coding: utf-8 -*-
"""P65: все обращения к заданным адресам SRAM в дизассемблере R."""
import re
import sys

sys.stdout.reconfigure(encoding='utf-8')
HERE = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim'
LINE = re.compile(r'^\s*([0-9a-f]{4}):')
rows = []
for ln in open(HERE + r'\r_disasm.txt', encoding='utf-8', errors='replace'):
    m = LINE.match(ln)
    if m:
        rows.append((int(m.group(1), 16), ln.strip()))

ADDRS = sys.argv[1:] or ['0x00D4', '0x00D5', '0x00D6', '0x01D9', '0x01DA', '0x01D7',
                         '0x01ED', '0x01D0', '0x01DB', '0x00C1']
for a in ADDRS:
    # варианты записи: lds/sts 0x00D4 ; указатель Z с subi/sbci ; ld/st с предзагрузкой
    low = int(a[2:4], 16)
    hi = int(a[4:6], 16)
    out = []
    for ad, ln in rows:
        if re.search(r'\b(?:lds|sts)\s+' + a, ln):
            out.append((ad, ln))
    # Z-доступ: ldi r30,0x<low> + ldi r31,0x<hi>
    for i, (ad, ln) in enumerate(rows):
        m = re.search(r'ldi\s+r30,\s*0x([0-9A-Fa-f]{2})', ln)
        if m and int(m.group(1), 16) == low:
            for k in range(i + 1, min(len(rows), i + 3)):
                m2 = re.search(r'ldi\s+r31,\s*0x([0-9A-Fa-f]{2})', rows[k][1])
                if m2:
                    if int(m2.group(1), 16) == hi:
                        out.append((rows[k][0], rows[k][1] + '   <<< Z-база ' + a))
                    break
    out.sort()
    print('=== %s : %d' % (a, len(out)))
    for ad, ln in out[:60]:
        print('   %s' % ln[:110])
