# -*- coding: utf-8 -*-
"""P60: инвентарь ЗАПИСЕЙ в 0x00D1 (output_state) по дизассемблеру R.

Ищем:
  * sts 0x00D1, rN
  * st Z / std Z+k, rN где Z нацелен на 0x00D1 (ldi r30,0xD1 + ldi r31,0x00)
Для каждой записи печатаем саму инструкцию, вид операции (ori/andi/st) и
предшествующие 18 строк с адресами — чтобы видеть охрану и целевые ветви.
"""
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, 'r_disasm.txt')
OUT = os.path.join(HERE, 'p60_d1_inventory.txt')

LINE = re.compile(r'^\s*([0-9a-f]{4}):\s+((?:[0-9a-f]{2} )+)\s*(\S+)\s*(.*)$')


def parse(path):
    rows = []
    with open(path, encoding='utf-8', errors='replace') as f:
        for ln in f:
            m = LINE.match(ln.rstrip('\n'))
            if m:
                rows.append(dict(addr=int(m.group(1), 16), op=m.group(3),
                                 args=m.group(4).strip(), raw=ln.rstrip('\n')))
    return rows


def main():
    rows = parse(SRC)
    out = []
    z = None
    for i, r in enumerate(rows):
        # отслеживаем загрузку Z
        if r['op'] == 'ldi' and r['args'].startswith('r30,'):
            z = int(r['args'].split(',')[1].strip().split(';')[0].strip(), 16) & 0xFF
        elif r['op'] == 'ldi' and r['args'].startswith('r31,'):
            hi = int(r['args'].split(',')[1].strip().split(';')[0].strip(), 16) & 0xFF
            z = None if hi != 0 else z
        target = None
        if r['op'] == 'sts' and r['args'].startswith('0x00D1'):
            target = 0x00D1
        elif r['op'] in ('st', 'std') and r['args'].startswith('Z') and z == 0xD1:
            target = 0x00D1
        if target is None:
            continue
        # ищем ближайшую предшествующую ldi/ld/and/ori — как формируется значение
        pre = []
        for j in range(max(0, i - 22), i + 3):
            pre.append('      %s' % rows[j]['raw'].strip())
        out.append('=' * 78)
        out.append('ЗАПИСЬ в 0x00D1 @ %04X : %s' % (r['addr'], r['raw'].strip()))
        out.extend(pre)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(out) + '\n')
    print('записей найдено: %d -> %s' % (sum(1 for l in out if l.startswith('ЗАПИСЬ')), OUT))


main()
