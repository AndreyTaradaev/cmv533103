# -*- coding: utf-8 -*-
"""P51: термостат компрессора R в плотном прогоне p19_R.txt (1850 проб, 0.26 c, стимул p11_all с охлаждением).

Формат плотного лога: tick t_s | I/O | B0(49: 0x00B0..) B1(56: 0x01B0..) B2(12: 0x0208..)
Биты условий термостата (по дизасму R 0x1400..0x1700):
  g1 = C7 < 01D7          «ХК-воздух ещё не дошёл до cut-out» → держит ON
  g2 = D8 & 1             вторая маска → держит ON
  g3 = C8 < 0x84          «датчик оттайки тёплый» → держит ON
  g4 = 01D2 >= C6         «МК достаточно холодна» → разрешает OFF
  g5 = 01D9 == 0          «минимальное время работы истекло» → разрешает OFF
  g6 = D5 < 01ED          «таймер мин-останова» → OFF-путь
  g7 = D4 < 01D0          «таймер мин-пуска»
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def parse(fn):
    rows = []
    for line in open(os.path.join(HERE, fn), encoding='utf-8', errors='replace'):
        if line.startswith('#'):
            print(line.rstrip())
            continue
        if '|' not in line:
            continue
        parts = [p.strip() for p in line.split('|')]
        head = parts[0].split()
        if len(head) < 2:
            continue
        rows.append((int(head[0]), float(head[1]),
                     [int(x, 16) for x in parts[1].split()],
                     [int(x, 16) for x in parts[2].split()],
                     [int(x, 16) for x in parts[3].split()],
                     [int(x, 16) for x in parts[4].split()]))
    return rows


def main():
    fn = sys.argv[1] if len(sys.argv) > 1 else 'p19_R.txt'
    rows = parse(fn)
    print('\nфайл %s: проб %d, t = %.2f .. %.2f c (шаг %.3f c)' % (
        fn, len(rows), rows[0][1], rows[-1][1], rows[1][1] - rows[0][1]))

    def b0(r, a):
        return r[3][a - 0x00B0]

    def b1(r, a):
        return r[4][a - 0x01B0]

    r = rows[0]
    print('уставки: ff_set=%02X ff_val=%02X frz_set=%02X frz_val=%02X' %
          (b0(r, 0xC1), b0(r, 0xC2), b0(r, 0xC3), b0(r, 0xC4)))

    print('\n--- ТАЙМЛАЙН КОМПРЕССОРА (бит0 0x00D1) ---')
    prev, trans = None, []
    for rr in rows:
        bit = b0(rr, 0xD1) & 1
        if bit != prev:
            trans.append(rr)
            prev = bit
    for rr in trans:
        print('  t=%7.2f c  бит0 -> %d  (D1=%02X D4=%02X D5=%02X 01D9=%02X 01DB=%02X)' %
              (rr[1], b0(rr, 0xD1) & 1, b0(rr, 0xD1), b0(rr, 0xD4), b0(rr, 0xD5),
               b1(rr, 0x01D9), b1(rr, 0x01DB)))
    print('  проб с компрессором ВКЛ: %d из %d' % (sum(1 for x in rows if b0(x, 0xD1) & 1), len(rows)))

    print('\n--- ДАТЧИКИ/ПОРОГИ (каждые 50 проб) ---')
    print('   t     D1  C5 C6 C7 C8 | 01D1 01D2 01D7 01D8 01D9 01DB 01D0 D4 D5 D8')
    for i in range(0, len(rows), 50):
        x = rows[i]
        print('  %6.2f %02X  %02X %02X %02X %02X |  %02X   %02X   %02X   %02X   %02X   %02X   %02X  %02X %02X %02X' % (
            x[1], b0(x, 0xD1), b0(x, 0xC5), b0(x, 0xC6), b0(x, 0xC7), b0(x, 0xC8),
            b1(x, 0x01D1), b1(x, 0x01D2), b1(x, 0x01D7), b1(x, 0x01D8),
            b1(x, 0x01D9), b1(x, 0x01DB), b1(x, 0x01D0), b0(x, 0xD4), b0(x, 0xD5), b0(x, 0xD8)))

    print('\n--- ВЕКТОР УСЛОВИЙ ТЕРМОСТАТА (печать при изменении) ---')
    prevv = None
    for x in rows:
        c7, c8, c6 = b0(x, 0xC7), b0(x, 0xC8), b0(x, 0xC6)
        v = (c7 < b1(x, 0x01D7), bool(b0(x, 0xD8) & 1), c8 < 0x84,
             b1(x, 0x01D2) >= c6, b1(x, 0x01D9) == 0, b0(x, 0xD5) < b1(x, 0x01ED) if False else None)
        v = v[:5]
        if v != prevv:
            print('  t=%7.2f  бит0=%d  C7=%02X<%02X:%d  D8.0=%d  C8=%02X<0x84:%d  01D2=%02X>=C6=%02X:%d  01D9=%02X==0:%d' % (
                x[1], b0(x, 0xD1) & 1, c7, b1(x, 0x01D7), v[0], v[1], c8, v[2],
                b1(x, 0x01D2), c6, v[3], b1(x, 0x01D9), v[4]))
            prevv = v


if __name__ == '__main__':
    main()
