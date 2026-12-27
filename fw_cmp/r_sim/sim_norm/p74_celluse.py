# -*- coding: utf-8 -*-
"""P74: для каждой ячейки датчика (0x00C5..0x00C8) найти сравнения/пороги.

Идея: идём по дизассемблеру R, помечаем регистр, куда сделан `lds rX, 0x00Cx`,
и печатаем ближайшие сравнения (cpi/cp/subi/andi/sbrc/sbrs/...), пока значение
живо (регистр не перезаписан).
"""
import re

F = r'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/r_disasm.txt'
CELLS = {'0x00C5': 5, '0x00C6': 6, '0x00C7': 7, '0x00C8': 8}

reg_re = re.compile(r'r(\d+)')
ar = re.compile(r'^\s*([0-9a-f]+):')

WRITERS = set('ldi mov movw lds ld ldd in add adc sub sbc subi sbci and andi or ori eor com neg '
              'inc dec lsl lsr asr rol ror swap mul muls mulsu fmul clr ser pop sbiw adiw lpm '
              'elpm lat'.split())

CMP = set('cpi cp cpc cpse subi sbci andi and or ori tst sbrc sbrs'.split())


def regs(s):
    return [int(x) for x in reg_re.findall(s)]


def main():
    tag = {}
    out = []
    for l in open(F, encoding='utf-8', errors='replace'):
        m = ar.match(l)
        if not m:
            continue
        s = l.split('\t')
        if len(s) < 3:
            continue
        op = s[2].strip()
        body = s[3].strip() if len(s) > 3 else ''
        addr = m.group(1)

        mm = re.search(r'lds\s+r(\d+),\s*(0x00C[5-8])', l)
        if mm:
            tag[int(mm.group(1))] = (CELLS[mm.group(2)], addr)
            continue

        if op in CMP:
            for r in regs(body):
                if r in tag:
                    cell, src = tag[r]
                    out.append((addr, cell, src, op, body))
                    break

        if op in WRITERS:
            rs = regs(body)
            if rs:
                d = rs[0]
                if op == 'movw':
                    for r in (d, d + 1):
                        tag.pop(r, None)
                else:
                    tag.pop(d, None)

    for addr, cell, src, op, x in out:
        print('0x%s  C%d (lds@0x%s)  %-5s %s' % (addr, cell, src, op, x))
    print('---- всего:', len(out))


main()
