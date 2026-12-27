# -*- coding: utf-8 -*-
"""P97: разбор кнопочного тракта R -- какие счётчики и под какими условиями
инкрементирует каждая из 8 ветвей сканирования.

В R диспетчер ISR (0x30CE) по значению 0x0209 (строка) уходит в 8 копий кода:
  0xBF -> 0x32B6, 0xDF -> 0x3470, 0xEF -> 0x362A, 0xF7 -> 0x37DC,
  0xFB -> 0x37E8, 0xFD -> 0x37F4, 0xFE -> 0x30FA, 0x7F -> 0x3106.

Скрипт печатает для каждой ветви список обращений к двух наборам u32-счётчиков
  набор A: 0x00A0..0x00BF (его читает button_mode_update R 0x2B88/0x2C2E/...)
  набор B: 0x0213..0x0232
вместе с 12 предшествующими инструкциями (условия-гейты).

Запуск: python p97_slotcnt.py
"""
import os
import re
import sys

ROOT = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
DIS = os.path.join(ROOT, 'fw_cmp', 'R_full.dis')
OUT = os.path.join(ROOT, 'fw_cmp', 'r_sim', 'sim_norm', 'p97_slotcnt.txt')

DIS_RE = re.compile(r'^\s*([0-9a-fA-F]{4}):\s+(\S+ \S+)\s+(.*)$')
BRANCHES = [(0xBF, 0x32B6), (0xDF, 0x3470), (0xEF, 0x362A), (0xF7, 0x37DC),
            (0xFB, 0x37E8), (0xFD, 0x37F4), (0xFE, 0x30FA), (0x7F, 0x3106)]
LIMIT = [(0x32B6, 0x3470), (0x3470, 0x362A), (0x362A, 0x37DC), (0x37DC, 0x37E8),
         (0x37E8, 0x37F4), (0x37F4, 0x30FA), (0x30FA, 0x3106), (0x3106, 0x3230)]


def load():
    rows = []
    with open(DIS, 'r', errors='replace', encoding='utf-8') as f:
        for line in f:
            m = DIS_RE.match(line)
            if m:
                rows.append((int(m.group(1), 16), m.group(2),
                             m.group(3).strip()))
    rows.sort(key=lambda r: r[0])
    return rows


def is_cnt(addr):
    if 0x00A0 <= addr <= 0x00BF:
        return 'A', (addr - 0x00A0) // 4, addr
    if 0x0213 <= addr <= 0x0232:
        return 'B', (addr - 0x0213) // 4, addr
    return None, None, addr


def main():
    rows = load()
    byaddr = {r[0]: r for r in rows}
    out = ['# P97: счётчики кнопок в R по ветвям сканирования',
           '# набор A (0x00A0..0x00BF) -- читает button_mode_update R 0x2B88+',
           '# набор B (0x0213..0x0232)', '']
    for (strobe, base), (lo, hi) in zip(BRANCHES, LIMIT):
        out.append('===== ветвь 0x%02X: код с 0x%04X (до 0x%04X) ====='
                   % (strobe, base, hi))
        # все обращения к счётчикам в диапазоне
        for a in range(lo, hi):
            r = byaddr.get(a)
            if not r:
                continue
            txt = r[2]
            m = re.search(r'ldi\s+r30, 0x([0-9A-F]{1,2})', txt)
            if m and byaddr.get(a + 2):
                t2 = byaddr[a + 2][2]
                if t2.startswith('ldi\tr31'):
                    setn, idx, addr = is_cnt(int(m.group(1), 16))
                    if setn:
                        out.append('  -- счётчик %s[%d] (0x%04X) на 0x%04X:'
                                   % (setn, idx, addr, a))
                        for k in range(max(lo, a - 22), a + 1):
                            rr = byaddr.get(k)
                            if rr:
                                out.append('       0x%04X: %s' % (k, rr[2]))
                        out.append('')
        out.append('')
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(out) + '\n')
    print('P97: %s (строк %d)' % (OUT, len(out)))


if __name__ == '__main__':
    main()
