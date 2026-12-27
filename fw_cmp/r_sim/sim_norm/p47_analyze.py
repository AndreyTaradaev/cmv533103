# -*- coding: utf-8 -*-
"""P47: разбор ПЛОТНОГО прогона p19 (весь стимул, step=250) — R против реконструкции.

Читает p19_R.txt / p19_recon.txt (сетка тиков одна и та же), считает:
  A. I/O: сколько проб расходятся, какие биты (с именами нагрузок), первые случаи.
  B. Скважность (доля проб с битом 1) всех каналов и служебных линий у R и recon.
  C. Таймлайн PB0 (канал 6, TEN-HK/заслонка): непрерывные серии в R и в recon отдельно.
  D. Датчики (4 канала): распределение расхождений (R - recon) в кодах АЦП.
  E. Переменные MAP: число расхождений и первое расхождение.

Запуск: python p47_analyze.py [файл_R] [файл_recon]
По умолчанию: p19_R.txt / p19_recon.txt
"""
import io
import sys

TICK_S = 65.0 * 64.0 / 4000000.0

PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']
DUMP = {'R': [(0x00B0, 49), (0x01B0, 56), (0x0208, 12)],
        'recon': [(0x00B0, 80), (0x0100, 80)]}
MAP = [
    ('state_flags',     0x00BD, 0x013E),
    ('sensor_status',   0x00C0, 0x013B),
    ('ff_temp_set',     0x00C1, 0x013A),
    ('ff_temp_val',     0x00C2, 0x0139),
    ('frz_temp_set',    0x00C3, 0x0138),
    ('frz_temp_val',    0x00C4, 0x0137),
    ('defrost_retry',   0x00CB, 0x0130),
    ('cfg_val_19',      0x00CC, 0x012F),
    ('defrost_counter', 0x00CD, 0x012E),
    ('mode_state',      0x00CE, 0x00F2),
    ('alarm_flags',     0x00CF, 0x013F),
]
SENS = [('sensor_c5', 0x00C5, 0x0101), ('sensor_c6', 0x00C6, 0x0102),
        ('sensor_c7', 0x00C7, 0x0103), ('sensor_c8', 0x00C8, 0x0104)]
# битовые линии: (имя, индекс байта в io, маска)
ACT = [('PIND.PD5 компрессор', 0, 0x20), ('PIND.PD6 ТЭН-МК', 0, 0x40),
       ('PINB.PB0 канал6(ТЭН-ХК)', 6, 0x01), ('PINB.PB1 FAN-MK', 6, 0x02),
       ('PINB.PB2 FAN-HK', 6, 0x04), ('PINB.PB3', 6, 0x08),
       ('PINB.PB4 ION', 6, 0x10), ('PINC.PC6 строб', 3, 0x40),
       ('PINC.PC7', 3, 0x80), ('PORTD', 2, 0xFF), ('PORTB', 8, 0xFF),
       ('PORTC', 5, 0xFF)]


def idx(tag):
    m = {}
    for k, (a, n) in enumerate(DUMP[tag]):
        for x in range(a, a + n):
            m[x] = (k, x - a)
    return m


IDX = {t: idx(t) for t in DUMP}


def load(path, tag):
    rows = []
    with io.open(path, encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            p = ln.split('|')
            tick = int(p[0].split()[0])
            io_b = [int(x, 16) for x in p[1].split()]
            dumps = [[int(x, 16) for x in g.split()] for g in p[2:]]
            rows.append((tick, io_b, dumps))
    return rows


def bval(row, tag, addr):
    k, off = IDX[tag][addr]
    return row[2][k][off]


def rng(ticks):
    out = []
    for t in ticks:
        if out and t == out[-1][1] + 1:
            out[-1][1] = t
        else:
            out.append([t, t])
    return out


def main():
    fr = sys.argv[1] if len(sys.argv) > 1 else 'p19_R.txt'
    fc = sys.argv[2] if len(sys.argv) > 2 else 'p19_recon.txt'
    R, C = load(fr, 'R'), load(fc, 'recon')
    out = []

    def P(s=''):
        out.append(s)
        print(s)

    P('P47: плотный прогон R против реконструкции')
    P('R     : проб %d, тики %d..%d (%.1f..%.1f c)' %
      (len(R), R[0][0], R[-1][0], R[0][0] * TICK_S, R[-1][0] * TICK_S))
    P('recon : проб %d, тики %d..%d (%.1f..%.1f c)' %
      (len(C), C[0][0], C[-1][0], C[0][0] * TICK_S, C[-1][0] * TICK_S))
    n = min(len(R), len(C))
    same_grid = all(R[i][0] == C[i][0] for i in range(n))
    P('сетка тиков совпадает: %s' % ('ДА' if same_grid else 'НЕТ -> сравнение по номеру пробы'))
    P()

    # ---------- A. I/O ----------
    P('=== A. РАСХОЖДЕНИЯ ПО ФИЗИЧЕСКИМ ВЫВОДАМ (I/O) ===')
    dp = [i for i in range(n) if R[i][1] != C[i][1]]
    P('проб с расхождением I/O: %d из %d (%.2f %%)' % (len(dp), n, 100.0 * len(dp) / n))
    if dp:
        bits = {}
        for i in dp:
            for nm, bi, mask in ACT:
                if mask == 0xFF:
                    continue
                if (R[i][1][bi] ^ C[i][1][bi]) & mask:
                    d = 'R1/c0' if (R[i][1][bi] & mask) else 'R0/c1'
                    bits[(nm, d)] = bits.get((nm, d), 0) + 1
        P('по линиям (линия, направление -> число проб):')
        for k in sorted(bits):
            P('   %-26s %s : %d' % (k[0], k[1], bits[k]))
        P('первые 6 случаев:')
        for i in dp[:6]:
            tg = R[i][0]
            P('   тик %d (%.2f c): R %s' % (tg, tg * TICK_S, ' '.join('%02X' % v for v in R[i][1])))
            P('   %s        recon %s' % (' ' * (len('тик %d (%.2f c):' % (tg, tg * TICK_S))), ' '.join('%02X' % v for v in C[i][1])))
        last = dp[-1]
        P('последний случай: тик %d (%.2f c)' % (R[last][0], R[last][0] * TICK_S))
    P()

    # ---------- B. скважность ----------
    P('=== B. СКВАЖНОСТЬ КАНАЛОВ (доля проб, где линия активна) ===')
    P('%-28s %8s %8s %8s' % ('линия', 'R', 'recon', 'разница'))
    for nm, bi, mask in ACT:
        if mask == 0xFF:
            continue
        dr = sum(1 for i in range(n) if R[i][1][bi] & mask) / float(n)
        dc = sum(1 for i in range(n) if C[i][1][bi] & mask) / float(n)
        P('%-28s %7.1f%% %7.1f%% %+7.1f%%' % (nm, 100 * dr, 100 * dc, 100 * (dr - dc)))
    for nm, bi, mask in ACT:
        if mask != 0xFF:
            continue
        dr = sum(1 for i in range(n) if R[i][1][bi]) / float(n)
        dc = sum(1 for i in range(n) if C[i][1][bi]) / float(n)
        P('%-28s %7.1f%% %7.1f%% %+7.1f%%  (любой бит)' % (nm, 100 * dr, 100 * dc, 100 * (dr - dc)))
    P()

    # ---------- C. таймлайн PB0 ----------
    P('=== C. ТАЙМЛАЙН КАНАЛА 6 (PB0, ТЭН-ХК/заслонка) ===')
    for tag, rows in (('R', R), ('recon', C)):
        st = (rows[1][0] - rows[0][0]) if len(rows) > 1 else 1
        on = [rows[i][0] for i in range(n) if rows[i][1][6] & 0x01]
        P('%s: активен в %d пробах (%.1f %%), шаг сетки %d тик (%.1f мс)'
          % (tag, len(on), 100.0 * len(on) / n, st, st * TICK_S * 1000))
        rr = rng(on)
        P('   серий: %d' % len(rr))
        for a, b in rr[:14]:
            P('      тик %d..%d (%.1f..%.1f c, >= %.0f мс)' %
              (a, b, a * TICK_S, b * TICK_S, (b - a + 1) * st * TICK_S * 1000))
        if len(rr) > 14:
            P('      ... всего серий %d' % len(rr))
    P()

    # ---------- D. датчики ----------
    P('=== D. ДАТЧИКИ: расхождения кодов ===')
    for nm, ar, ac in SENS:
        d = [(R[i][0], bval(R[i], 'R', ar) - bval(C[i], 'recon', ac)) for i in range(n)]
        bad = [x for x in d if x[1]]
        hist = {}
        for _t, x in bad:
            hist[x] = hist.get(x, 0) + 1
        P('%-10s расхождений %d из %d, первое %.1f c; гистограмма (R-recon): %s'
          % (nm, len(bad), n, (bad[0][0] * TICK_S) if bad else -1,
             ', '.join('%+d: %d' % (k, hist[k]) for k in sorted(hist))))
    P()

    # ---------- E. переменные ----------
    P('=== E. ПЕРЕМЕННЫЕ (MAP) ===')
    for nm, ar, ac in MAP:
        bad = [(R[i][0], bval(R[i], 'R', ar), bval(C[i], 'recon', ac))
               for i in range(n)
               if bval(R[i], 'R', ar) != bval(C[i], 'recon', ac)]
        if bad:
            h = {}
            for _t, a, b in bad:
                h[(a, b)] = h.get((a, b), 0) + 1
            P('%-16s расхождений %d из %d, первое %.1f c; пары (R,recon): %s'
              % (nm, len(bad), n, bad[0][0] * TICK_S,
                 ', '.join('%02X/%02X:%d' % (k[0], k[1], h[k]) for k in sorted(h, key=lambda z: -h[z])[:6])))
        else:
            P('%-16s расхождений нет' % nm)

    with io.open('p47_otchet.txt', 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(out) + '\n')
    print('\nотчёт: p47_otchet.txt')


main()
