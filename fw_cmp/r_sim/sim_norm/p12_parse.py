# -*- coding: utf-8 -*-
"""Разбор выходного VCD simavr (трасса портов PD/PB) -> таймлайн срабатываний
реле и перевод моментов в «поданную» температуру рампы.

Утилита: python p12_parse.py <out.vcd> <k>
"""
import os
import re
import sys

HOT, COLD = 0xCA, 0x30
T0, RAMP_DT = 30.0, 1.0
# PORTD / PORTB: бит -> имя (в скобках — смысл активного уровня: НИЗКИЙ = включено)
PORTS = {'PD': ('PORTD', {5: 'КОМПРЕССОР', 6: 'РЕЛЕ_PD6'}),
         'PB': ('PORTB', {0: 'ЗАСЛОНКА_PB0', 1: 'РЕЛЕ_PB1', 2: 'ВЕНТ_ИСП_PB2',
                          3: 'БУЗЕР_PB3', 4: 'РЕЛЕ_PB4'})}
TABLE = {-30: 39, -29: 42, -28: 44, -27: 46, -26: 48, -25: 51, -24: 53, -23: 56,
         -22: 59, -21: 61, -20: 64, -19: 67, -18: 70, -17: 73, -16: 76, -15: 79,
         -14: 82, -13: 85, -12: 88, -11: 92, -10: 95, -9: 98, -8: 101, -7: 105,
         -6: 108, -5: 111, -4: 114, -3: 118, -2: 121, -1: 124, 0: 127, 1: 131,
         2: 134, 3: 137, 4: 140, 5: 143, 6: 146, 7: 149, 8: 152, 9: 155, 10: 158,
         11: 161, 12: 164, 13: 166, 14: 169, 15: 172, 16: 174, 17: 177, 18: 179,
         19: 182, 20: 184, 21: 186, 22: 189, 23: 191, 24: 194, 25: 196, 26: 197,
         27: 200, 28: 201, 29: 202}


def code_at(t):
    """Поданный код рампового датчика в момент t (сек) для одиночного датчика."""
    if t <= T0:
        return HOT
    return max(COLD, HOT - (t - T0) / RAMP_DT)


def code_to_temp(code):
    """Обратный перевод кода в температуру (по таблице прошивки)."""
    best = min(TABLE.items(), key=lambda kv: abs(kv[1] - code))
    return best[0]


def parse(path):
    sym_port, last, changes = {}, {}, []
    t = 0
    pat_t = re.compile(r'^#(\d+)$')
    pat_v = re.compile(r'^b([01xz]+)\s+(\S+)$', re.I)
    pat_s = re.compile(r'^([01xz])(\S+)$', re.I)
    with open(path, 'r', errors='replace') as f:
        head = True
        for line in f:
            line = line.strip()
            if head:
                if line.startswith('$var'):
                    p = line.split()
                    sym_port[p[3]] = p[4]
                elif line.startswith('$enddefinitions'):
                    head = False
                continue
            if not line:
                continue
            if line[0] == '#':
                m = pat_t.match(line)
                if m:
                    t = int(m.group(1)) * 1e-8
                continue
            m = pat_v.match(line)
            if m:
                val, sym = m.group(1), m.group(2)
            else:
                m = pat_s.match(line)
                if not m:
                    continue
                val, sym = m.group(1), m.group(2)
            if 'x' in val.lower():
                continue
            v = int(val, 2)
            if last.get(sym) == v:
                continue
            last[sym] = v
            changes.append((t, sym_port.get(sym, '?'), v))
    return changes


def report(path, k):
    ch = parse(path)
    nm = 'ВСЕ' if k == 'all' else 'датчик %d' % k
    out = ['===== таймлайн выходов R: подопытный %s, файл %s =====' % (nm, os.path.basename(path)),
           'рампа подана 0x%02X(+29C) -> 0x%02X(-30C), t=%.0f..%.0f c, шаг %.1f c' %
           (HOT, COLD, T0, T0 + (HOT - COLD) * RAMP_DT, RAMP_DT),
           'входных событий в трассе: %d' % len(ch), '',
           '%-10s %-6s %-5s %-7s %s' % ('время,с', 'порт', 'байт', 'код(T)', 'изменение')]
    prev, compr = {}, []
    for t, port, v in ch:
        if port not in PORTS:
            continue
        name, bits = PORTS[port]
        old = prev.get(port, 0xFF)
        diff = old ^ v
        what = []
        for b, bn in sorted(bits.items()):
            if diff & (1 << b):
                act = (v & (1 << b)) == 0
                what.append('%s %s' % (bn, 'ВКЛ' if act else 'выкл'))
                if bn == 'КОМПРЕССОР':
                    compr.append((t, act, code_at(t)))
        prev[port] = v
        c = code_at(t)
        out.append('%-10.2f %-6s %02X    %3d(%+3dC) %s' %
                   (t, name, v, c, code_to_temp(c), ', '.join(what)))
    out.append('')
    if compr:
        out.append('СРАБАТЫВАНИЯ КОМПРЕССОРА (код поданого датчика / температура):')
        for t, act, c in compr:
            out.append('  t=%8.2f c  %s  код=0x%02X(%d) T=%+dC' %
                       (t, 'ВКЛ ' if act else 'ОТКЛ', c, c, code_to_temp(c)))
    else:
        out.append('КОМПРЕССОР В ТРАССЕ НЕ ПЕРЕКЛЮЧАЛСЯ')
    return '\n'.join(out) + '\n'


if __name__ == '__main__':
    print(report(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else 'all'))
