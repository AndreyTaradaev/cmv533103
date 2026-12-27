# -*- coding: utf-8 -*-
"""P61: разбор декомпиляции Ghidra — кто пишет в DAT_mem_00d1 (output_state).

Печатает:
  1) примеры имён RAM-переменных,
  2) все упоминания DAT_mem_00d1, сгруппированные по функциям,
  3) отдельно — места установки бита 0 (компрессор).
"""
import re
import sys
import collections

sys.stdout.reconfigure(encoding='utf-8')
SRC = r'd:\Users\andrey\Documents\Arduino\ghidra_12.2_PUBLIC\project\3\Arcelik ALASKA_V0_R6.hex.c'
lines = open(SRC, encoding='utf-8', errors='replace').read().splitlines()

# 1) примеры имён
print('--- примеры имён RAM ---')
n = 0
for l in lines:
    m = re.search(r'DAT_mem_[0-9a-f]{4}', l)
    if m and n < 8:
        print('   ', l.strip()[:110])
        n += 1

FN = re.compile(r'^(?:void|undefined\d*|uint\d*|int\d*|code|char|byte|bool)\s+'
                r'(FUN_code_[0-9a-f]+|thunk_\w+)\s*\(')
cur = '(вне функции)'
per = collections.defaultdict(list)
for i, l in enumerate(lines):
    m = FN.match(l)
    if m:
        cur = m.group(1)
    if 'DAT_mem_00d1' in l:
        per[cur].append((i + 1, l.strip()))

print('--- записи/чтения DAT_mem_00d1 по функциям ---')
for fn, items in per.items():
    print('== %s : %d' % (fn, len(items)))
    for ln, t in items[:60]:
        print('   %6d: %s' % (ln, t[:120]))

# 2) установка бита 0
print('--- места, где устанавливается бит 0 (| 1) ---')
for i, l in enumerate(lines):
    if 'DAT_mem_00d1' in l and re.search(r'\|\s*1\b', l):
        # найти функцию выше
        j = i
        fname = '?'
        while j >= 0:
            m = FN.match(lines[j])
            if m:
                fname = m.group(1)
                break
            j -= 1
        print('   %6d  [%s] %s' % (i + 1, fname, l.strip()[:110]))
