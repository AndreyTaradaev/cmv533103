# -*- coding: utf-8 -*-
"""P61: проверка длинных прогонов — флаги дверей, коды датчиков, таймеры.

Читает p58_A/B.txt, печатает по минутам: sec, mode_state (0x01BC), sensor1..4
(0x00C4..0x00C7), defrost_flags (0x00BE), timer_16_c/d (0x01DF/0x01E1),
frz_temp_val (0x00C2), и состояние 6 нагрузок.
"""
import os

RDIR = os.path.dirname(os.path.abspath(__file__))

LOADS = [('Co', 'PORTD', 5), ('rE', 'PORTD', 6), ('FF', 'PORTB', 2),
         ('rF', 'PORTB', 1), ('Io', 'PORTB', 4), ('FO', 'PORTB', 0)]
IO_PIN = {'PORTB': 0x18, 'PORTD': 0x12}


def load_rows(tag):
    rows = []
    with open(os.path.join(RDIR, 'p58_%s.txt' % tag), encoding='utf-8') as f:
        for line in f:
            if line.startswith('#') or not line.strip():
                continue
            p = line.split()
            if len(p) < 7:
                continue
            rows.append((float(p[1]), int(p[2]), bytes.fromhex(p[3]),
                         bytes.fromhex(p[4]), bytes.fromhex(p[5])))
    return rows


def show(tag, lo_min=0, hi_min=10 ** 9):
    rows = load_rows(tag)
    print('=== прогон %s: %d сэмплов, до %.1f мин ===' % (tag, len(rows),
                                                          rows[-1][0] / 60))
    print(' t_мин  mode  defr  s1 s2 s3 s4  frzT  t16c  t16d  Co rE FF rF Io FO')
    for (t, sec, io, b0, b1) in rows:
        m = t / 60.0
        if not (lo_min <= m <= hi_min):
            continue
        ms = b1[0x1C]
        df = b0[0x0E]                       # 0x00BE
        s = [b0[0x14 + i] for i in range(4)]  # 0x00C4..0x00C7
        frz = b0[0x12]                      # 0x00C2
        t16c = b1[0x3F]                     # 0x01DF
        t16d = b1[0x41]                     # 0x01E1
        st = ''.join('1' if not (io[IO_PIN[p]] >> b) & 1 else '0'
                     for (_, p, b) in LOADS)
        print('%6.1f  %02X   %02X   %02X %02X %02X %02X  %02X   %02X    %02X   %s'
              % (m, ms, df, s[0], s[1], s[2], s[3], frz, t16c, t16d,
                 ' '.join(st)))


if __name__ == '__main__':
    show('A', 27, 36)
    print()
    show('B', 55, 68)
