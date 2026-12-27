# -*- coding: utf-8 -*-
"""P64: фронты нагрузок R с температурами датчиков.

Читает p58_<TAG>.txt, переводит коды АЦП в °C (таблица librn) и печатает:
  * по каждому сэмплу: t, 4 температуры, флаги, 6 нагрузок;
  * отдельно СПИСОК ФРОНТОВ каждой нагрузки с температурами в этот момент.

Нагрузка «ON» = бит образа выставлен = cbi = вывод в НОЛЬ (активный низкий).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

RDIR = os.path.dirname(os.path.abspath(__file__))

# имя, блок, смещение в блоке B (база 0x00B0)
SENS = [('FRZair', 0x15), ('FFEva', 0x16), ('FFair', 0x17), ('Defr', 0x18)]
LOADS = [('Co', 'PORTD', 5), ('rE', 'PORTD', 6), ('FF', 'PORTB', 2),
         ('rF', 'PORTB', 1), ('Io', 'PORTB', 4), ('FO', 'PORTB', 0)]
IO_PIN = {'PORTB': 0x18, 'PORTD': 0x12}


def code2t(c):
    try:
        return L.code_to_temp(c)
    except Exception:
        return None


def rows_of(tag):
    out = []
    with open(os.path.join(RDIR, 'p58_%s.txt' % tag), encoding='utf-8') as f:
        for line in f:
            if line.startswith('#') or not line.strip():
                continue
            p = line.split()
            if len(p) < 7:
                continue
            out.append((float(p[1]), int(p[2]), bytes.fromhex(p[3]),
                        bytes.fromhex(p[4]), bytes.fromhex(p[5])))
    return out


def state_of(io):
    st = {}
    for (nm, port, bit) in LOADS:
        st[nm] = 0 if (io[IO_PIN[port]] >> bit) & 1 else 1
    return st


def main(tag):
    rows = rows_of(tag)
    print('=== прогон %s (%d сэмплов, до %.1f мин) ===' % (tag, len(rows),
                                                           rows[-1][0] / 60))
    prev = None
    edges = []
    for (t, sec, io, b0, b1) in rows:
        s = [b0[0x15 + i] for i in range(4)]     # 0x00C5..0x00C8
        st = state_of(io)
        if prev:
            for nm, _, _ in LOADS:
                if st[nm] != prev[1][nm]:
                    edges.append((t, nm, st[nm], prev[0]))
        prev = (s, st)
    print('--- ФРОНТЫ НАГРУЗОК (t_мин, нагрузка, ВКЛ/ВЫКЛ, температуры датчиков в этот момент) ---')
    for (t, nm, v, s) in edges:
        tt = ' '.join('%s=%s' % (SENS[i][0], ('%.1f' % code2t(s[i])) if code2t(s[i]) is not None else '??')
                      for i in range(4))
        print('  %6.1f мин  %-3s -> %s   %s   (коды %s)' %
              (t / 60.0, nm, 'ВКЛ' if v else 'ВЫКЛ', tt,
               ' '.join('%02X' % x for x in s[:4])))
    print()
    print('--- ПОДРОБНО (каждые ~5 мин) ---')
    print(' t_мин  FRZair FFEva  FFair  Defr  | rsv-05 t16c t16d | Co rE FF rF Io FO')
    last = -999
    for (t, sec, io, b0, b1) in rows:
        m = t / 60.0
        if m - last < 4.5 and m < rows[-1][0] / 60.0 - 0.1:
            continue
        last = m
        s = [b0[0x15 + i] for i in range(4)]
        st = state_of(io)
        tstr = ' '.join('%5.1f' % code2t(s[i]) if code2t(s[i]) is not None else '  ?? '
                        for i in range(4))
        print('%6.1f  %s | %02X   %02X   %02X | %s' %
              (m, tstr, b0[0x11], b1[0x3F], b1[0x41],
               ' '.join('%d' % st[nm] for nm, _, _ in LOADS)))


if __name__ == '__main__':
    for tg in (sys.argv[1:] or ['A']):
        main(tg)
