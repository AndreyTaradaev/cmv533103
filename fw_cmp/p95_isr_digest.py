#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
p95_isr_digest.py — компактный «скелет» обработчика кнопок/панели R (0x306C..0x3870).

Печатает только значимые инструкции:
  * запись в SRAM            (st/sts/std) — что и куда пишется;
  * чтение SRAM 0x01xx/0x02xx (ld/lds/ldd) — какие счётчики/флаги читаются;
  * тесты выводов (sbis/sbic/sbrc/sbrs) — условия;
  * вызовы (call/rcall) и записи в порты (out/sbi/cbi);
  * метки переходов, на которые ссылаются breq/brne/brcs/rjmp (печатаются как цель).

Запуск: python p95_isr_digest.py            (из папки fw_cmp, вход R_full.dis)
        python p95_isr_digest.py 0x306C 0x3870
"""
import re
import sys

PATH = 'R_full.dis'
LO = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0x306C
HI = int(sys.argv[2], 0) if len(sys.argv) > 2 else 0x3870

line_re = re.compile(r'^\s*([0-9a-f]{1,4}):\t(.*)$')

KEEP = ('st', 'sts', 'std', 'ld', 'lds', 'ldd', 'sbis', 'sbic', 'sbrc', 'sbrs',
        'call', 'rcall', 'out', 'sbi', 'cbi', 'ori', 'andi', 'in')

rows = []
for ln in open(PATH, encoding='utf-8', errors='replace'):
    m = line_re.match(ln.rstrip('\n'))
    if not m:
        continue
    a = int(m.group(1), 16)
    rest = m.group(2)
    parts = rest.split('\t')
    if len(parts) < 3:
        continue
    ops = parts[1].strip()
    cm = parts[2].strip()
    tgt = ''
    if cm.startswith(';'):
        cm = cm[1:].strip()
        if re.match(r'^0x[0-9a-f]+$', cm):
            tgt = int(cm, 16)
            cm = ''
    rows.append((a, ops, cm, tgt))

# какие адреса являются целями переходов
targets = set(t for (_, _, _, t) in rows if t)

# восстановить мнемонику: первое слово в ops
for a, ops, cm, tgt in rows:
    if not (LO <= a <= HI):
        continue
    mn = ops.split()[0]
    if mn not in KEEP:
        continue
    keep = False
    # запись в SRAM (st/sts/std) — всегда
    if mn in ('st', 'sts', 'std'):
        keep = True
    # чтение SRAM 0x01xx/0x02xx
    if mn in ('lds', 'ldd') and re.search(r'0x0[12][0-9A-Fa-f]{2}', ops):
        keep = True
    if mn == 'ld':
        keep = True
    if mn in ('sbis', 'sbic', 'sbrc', 'sbrs'):
        keep = True
    if mn in ('call', 'rcall', 'out', 'sbi', 'cbi', 'in'):
        keep = True
    if mn in ('ori', 'andi'):
        keep = True
    if not keep:
        continue
    mark = '* ' if a in targets else '  '
    print('%s%04X: %-26s %s' % (mark, a, ops, cm))
