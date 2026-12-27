# -*- coding: utf-8 -*-
"""P50: разбор термостата компрессора R по логу p19f_R.txt (200 проб, 1.04 c, рампа p11_all 30..184 c).

Блоки: 00B0(49) = SRAM 0x00B0+i, 01A0(96) = SRAM 0x01A0+i, 0208(12) = SRAM 0x0208+i.
Адреса R (по дизасму 0x1400..0x1700):
  0x00C1 ff_temp_set, 0x00C2 ff_temp_val, 0x00C3 frz_temp_set, 0x00C4 frz_temp_val
  0x00C5..0x00C8 коды датчиков 1..4 (36/35/34/37 = МК воздух / исп.ХК / ХК воздух / оттайка МК)
  0x00D1 образ приводов (бит0 = компрессор), 0x00D4/0x00D5 таймеры, 0x00D8 вторая маска
  0x01D0 мин-пуск, 0x01D1/0x01D2 пороги МК (морозилка), 0x01D7/0x01D8 пороги ХК (компрессор),
  0x01D9 латч мин-пуска (10), 0x01DB латч мин-останова (6), 0x01ED мин-останов
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
B0 = 0x00B0
BA = 0x01A0


def parse(fn):
    rows = []
    for line in open(os.path.join(HERE, fn), encoding='utf-8', errors='replace'):
        if line.startswith('#') or '|' not in line:
            print(line.rstrip()) if line.startswith('#') else None
            continue
        parts = [p.strip() for p in line.split('|')]
        head = parts[0].split()
        if len(head) < 2:
            continue
        rows.append((int(head[0]), float(head[1]),
                     [int(x, 16) for x in parts[1].split()],
                     [int(x, 16) for x in parts[2].split()],
                     [int(x, 16) for x in parts[3].split()]))
    return rows


def bB(r, a):
    return r[3][a - B0]


def bA(r, a):
    return r[4][a - BA]


def main():
    fn = sys.argv[1] if len(sys.argv) > 1 else 'p19f_R.txt'
    rows = parse(fn)
    print('\nфайл %s: проб %d,  t = %.1f .. %.1f c' % (fn, len(rows), rows[0][1], rows[-1][1]))
    r = rows[0]
    print('уставки при старте: ff_set(00C1)=%02X ff_val(00C2)=%02X frz_set(00C3)=%02X frz_val(00C4)=%02X'
          % (bB(r, 0xC1), bB(r, 0xC2), bB(r, 0xC3), bB(r, 0xC4)))

    print('\n--- ПОРОГИ В SRAM R (в течение всего прогона) ---')
    for name, a, src in (('01D1 порог МК-1', 0x01D1, bA), ('01D2 порог МК-2', 0x01D2, bA),
                         ('01D7 порог ХК-off', 0x01D7, bA), ('01D8 порог ХК-on', 0x01D8, bA)):
        v = [src(x, a) for x in rows]
        print('  %-18s = %02X .. %02X  %s' % (name, min(v), max(v), 'ПОСТОЯННЫЙ' if min(v) == max(v) else 'меняется'))

    print('\n--- ДАТЧИКИ: минимум/максимум за прогон (рампа 30..184 c) ---')
    for name, f in (('00C5 д1 МК-воздух(pin36)', 0xC5), ('00C6 д2 исп.ХК(pin35)', 0xC6),
                    ('00C7 д3 ХК-воздух(pin34)', 0xC7), ('00C8 д4 оттайка(pin37)', 0xC8)):
        v = [bB(x, f) for x in rows]
        print('  %-22s %02X .. %02X' % (name, min(v), max(v)))

    print('\n--- ТАЙМЛАЙН КОМПРЕССОРА (бит0 0x00D1) ---')
    prev, trans = None, []
    for r in rows:
        bit = bB(r, 0xD1) & 1
        if bit != prev:
            trans.append((r, bit))
            prev = bit
    for r, bit in trans:
        print('  t=%7.2f c  бит0 -> %d   (D1=%02X D4=%02X D5=%02X 01D9=%02X 01DB=%02X)' %
              (r[1], bit, bB(r, 0xD1), bB(r, 0xD4), bB(r, 0xD5), bA(r, 0x01D9), bA(r, 0x01DB)))
    onn = sum(1 for r in rows if bB(r, 0xD1) & 1)
    print('  проб с компрессором ВКЛ: %d из %d' % (onn, len(rows)))

    for r, bit in trans:
        i = rows.index(r)
        print('\n--- окно вокруг t=%.2f (бит0 -> %d) ---' % (r[1], bit))
        print('   t     D1 D4 D5 C5 C6 C7 C8 | 01D1 01D2 01D7 01D8 01D9 01DB 01D0 01ED  D8')
        for k in range(max(0, i - 5), min(len(rows), i + 6)):
            x = rows[k]
            print('  %6.2f %02X %02X %02X %02X %02X %02X %02X |  %02X   %02X   %02X   %02X   %02X   %02X   %02X   %02X  %02X' % (
                x[1], bB(x, 0xD1), bB(x, 0xD4), bB(x, 0xD5), bB(x, 0xC5), bB(x, 0xC6), bB(x, 0xC7), bB(x, 0xC8),
                bA(x, 0x01D1), bA(x, 0x01D2), bA(x, 0x01D7), bA(x, 0x01D8),
                bA(x, 0x01D9), bA(x, 0x01DB), bA(x, 0x01D0), bA(x, 0x01ED), bB(x, 0xD8)))


if __name__ == '__main__':
    main()
