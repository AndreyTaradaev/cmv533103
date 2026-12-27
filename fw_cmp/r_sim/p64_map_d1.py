# -*- coding: utf-8 -*-
"""P64: сжатая карта всех записей в SRAM 0x00D1 (output_state) в R.

Для каждой записи печатает адрес, режим записи (OR/AND/ сразу значение) и
предшествующие инструкции (до 6), чтобы видеть, какой бит ставится/снимается.
"""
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

# ищем все записи в 0x00D1: по метке 'ldi r30, 0xD1' + 'ldi r31, 0x00' рядом либо sts 0x00D1
sites = []
for i, (ad, ln) in enumerate(rows):
    if 'sts\t0x00D1' in ln.replace('  ', '\t') or re.search(r'\bsts\s+0x00D1', ln):
        sites.append((ad, i, 'sts'))
        continue
    m = re.search(r'^([0-9a-f]{4}):\s+(?:[0-9a-f]{2} )+\s+st\s+Z', ln)
    if m:
        # проверить, что Z загружен как 0x00D1 в пределах 8 инструкций
        ok = False
        for j in range(max(0, i - 8), i):
            if re.search(r'ldi\s+r30,\s*0xD1', rows[j][1]) and any(
                    re.search(r'ldi\s+r31,\s*0x00', rows[k][1]) for k in range(max(0, j - 2), min(len(rows), j + 3))):
                ok = True
                break
        if ok:
            sites.append((ad, i, 'st Z'))

print('всего записей 0x00D1: %d' % len(sites))
for ad, i, kind in sites:
    prev = [rows[j][1] for j in range(max(0, i - 5), i)]
    # режим
    mode = '?'
    for p in reversed(prev):
        if re.search(r'\bori\s+r16,\s*0x([0-9A-Fa-f]{2})', p):
            mode = 'OR 0x' + re.search(r'\bori\s+r16,\s*0x([0-9A-Fa-f]{2})', p).group(1)
            break
        if re.search(r'\bandi\s+r16,\s*0x([0-9A-Fa-f]{2})', p):
            mode = 'AND 0x' + re.search(r'\bandi\s+r16,\s*0x([0-9A-Fa-f]{2})', p).group(1)
            break
        if re.search(r'\bcbr\s', p):
            mode = 'CBR ' + p.split()[-1]
            break
        if re.search(r'\b(ldi|lds)\s+r16,\s*0x([0-9A-Fa-f]{2})\b', p):
            mode = 'VAL 0x' + re.search(r'\b(?:ldi|lds)\s+r16,\s*0x([0-9A-Fa-f]{2})\b', p).group(1)
            break
    print('%04X  %-10s  %s' % (ad, mode, ' | '.join(x.split('\t')[-1][:26] for x in prev[-3:])))
