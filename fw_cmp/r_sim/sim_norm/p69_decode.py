# -*- coding: utf-8 -*-
# p69: разбор длинных прогонов R (p58_A/B/C) -> лэддеры SRAM, пороги, диаграмма выводов
import os

D = os.path.dirname(os.path.abspath(__file__))
RUNS = ['p58_A.txt', 'p58_B.txt', 'p58_C.txt']

PINS = [(0, 'PD5', 'КОМПРЕССОР'), (1, 'PB4', 'ION'), (2, 'PB1', 'FAN-MK'),
        (3, 'PD6', 'ТЭН-МК'), (4, 'PB2', 'FAN-HK'), (5, 'PB0', 'ТЭН-ХК/заслонка')]

# таблица прошивки: код (прошивка) для T = -30..+29 C (ТЕМПЕРАТУРА_анализ.md §3)
FW = [39, 42, 44, 46, 48, 51, 53, 56, 59, 61, 64, 67, 70, 73, 76, 79, 82, 85, 88, 92,
      95, 98, 101, 105, 108, 111, 114, 118, 121, 124, 127, 131, 134, 137, 140, 143,
      146, 149, 152, 155, 158, 161, 164, 166, 169, 172, 174, 177, 179, 182, 184, 186,
      189, 191, 194, 196, 197, 200, 201, 202]


def c2t(c):
    if c is None:
        return None
    if c < FW[0]:
        return -30.0 - (FW[0] - c) * 0.45
    if c > FW[-1]:
        return 29.0 + (c - FW[-1]) * 0.5
    for i in range(len(FW) - 1):
        a, b = FW[i], FW[i + 1]
        if a <= c <= b:
            if b == a:
                return float(i - 30)
            return (i - 30) + (c - a) / float(b - a)
    return None


def ts(c):
    t = c2t(c)
    return '--' if t is None else '%+6.1f' % t


def parse(path):
    hdr, rows = [], []
    for ln in open(path, encoding='utf-8', errors='replace'):
        s = ln.strip()
        if not s:
            continue
        if s.startswith('#'):
            hdr.append(s)
            continue
        p = s.split()
        if len(p) != 7:
            continue
        try:
            i = int(p[0]); t = float(p[1]); sec = int(p[2])
            bl = [bytes.fromhex(x) for x in p[3:]]
        except ValueError:
            continue
        if [len(b) for b in bl] != [64, 48, 96, 20]:
            continue
        rows.append((i, t, sec, bl))
    return hdr, rows


def run_report(name, out, samples):
    hdr, rows = parse(os.path.join(D, name))
    out.append('=' * 110)
    out.append('=== %s ===' % name)
    for h in hdr:
        out.append('   ' + h)
    if not rows:
        out.append('   НЕТ ДАННЫХ')
        return
    out.append('   сэмплов: %d, окно t = %.0f .. %.0f c (%.2f ч)' %
               (len(rows), rows[0][1], rows[-1][1], (rows[-1][1] - rows[0][1]) / 3600.0))

    B = rows[0][3][1]
    A = rows[0][3][2]

    def gb(a):
        return B[a - 0xB0]

    def ga(a):
        return A[a - 0x1A0]

    out.append('')
    out.append('--- УСТАВКИ / ПОРОГИ (первый сэмпл) ---')
    out.append('  0x00C1 уставка МК=%d   0x00C2=%d   0x00C3=%d   0x00C4 уставка ХК=%d' %
               (gb(0xC1), gb(0xC2), gb(0xC3), gb(0xC4)))
    out.append('  0x00C0 sensor_status=%02X  0x00C5..C8 коды датчиков: %02X %02X %02X %02X -> %s %s %s %s C' %
               (gb(0xC0), gb(0xC5), gb(0xC6), gb(0xC7), gb(0xC8),
                ts(gb(0xC5)), ts(gb(0xC6)), ts(gb(0xC7)), ts(gb(0xC8))))
    out.append('  пороги 0x01D1=%02X(%s C)  0x01D2=%02X(%s C)  0x01D7=%02X(%s C)  0x01D8=%02X(%s C)' %
               (ga(0x1D1), ts(ga(0x1D1)), ga(0x1D2), ts(ga(0x1D2)),
                ga(0x1D7), ts(ga(0x1D7)), ga(0x1D8), ts(ga(0x1D8))))
    out.append('  0x00D1=I/O образ=%02X  0x00D4(счётчик вкл?)=%d 0x00D5(счётчик выкл?)=%d' %
               (gb(0xD1), gb(0xD4), gb(0xD5)))
    out.append('  0x01D0=%d 0x01ED=%d 0x01D9=%d 0x01DA=%d 0x01DB=%d 0x01DC=%d 0x01DF=%02X 0x01E0=%02X' %
               (ga(0x1D0), ga(0x1ED), ga(0x1D9), ga(0x1DA), ga(0x1DB), ga(0x1DC), ga(0x1DF), ga(0x1E0)))
    out.append('  0x00BA=%02X 0x00BD=%02X 0x00BE=%02X mode_state 0x01BC=%02X' %
               (gb(0xBA), gb(0xBD), gb(0xBE), ga(0x1BC)))

    out.append('')
    out.append('--- ПРОВЕРКА ЛЭДДЕРОВ: 0x01A1..0x01E0 vs ожидаемые (по main.c) ---')
    exp = [(0x1A1, [0x49, 0x42, 0x3E, 0x3A, 0x03], 'ff_table      (морозилка)'),
           (0x1A6, [0x48, 0x41, 0x3D, 0x39, 0x05], 'frz_fan_lo_tab(?)'),
           (0x1AB, [0x86] * 5, 'frz_damper    (?)'),
           (0x1B0, [0x88] * 5, 'frz_damper_hi (?)'),
           (0x1B5, [0x9B, 0x95, 0x90, 0x89, 0x03], 'frz_fan_lo_table'),
           (0x1BA, [0x99, 0x93, 0x8E, 0x87, 0x05], 'frz_fan_hi_table')]
    for base, want, nm in exp:
        got = [ga(base + k) for k in range(5)]
        out.append('  0x%04X: %s   ожид %s   %s  %s' % (base, ' '.join('%02X' % x for x in got),
                                                        ' '.join('%02X' % x for x in want), nm,
                                                        'СОВПАЛО' if got == want else '!!!'))
    out.append('  дамп 0x01A0..0x01E0: ' + ' '.join('%02X' % ga(a) for a in range(0x1A0, 0x1E1)))
    out.append('  дамп 0x00A0..0x00E0: ' + ' '.join('%02X' % rows[0][3][2][0] for _ in [0]) if False else '')
    # .data-область 0x00A0..0x00DF из блока B невозможно (блок с 0xB0), берём 0x00B0..0x00DF
    out.append('  дамп 0x00B0..0x00DF: ' + ' '.join('%02X' % gb(a) for a in range(0xB0, 0xE0)))

    # ---- диаграмма выводов из портов ----
    io0 = rows[0][3][0]
    PORTB, PORTD = io0[0x18], io0[0x12]
    out.append('')
    out.append('--- ПОРТЫ на первом сэмпле: DDRB=%02X PORTB=%02X DDRD=%02X PORTD=%02X ---' %
               (io0[0x17], PORTB, io0[0x11], PORTD))
    out.append('  (ON = вывод в 0, т.к. образ 1 -> cbi)')
    out.append('')
    out.append('--- ДИАГРАММА ВЫВОДОВ (смена состояний) ---')
    out.append('  t,c      часы   измен.: пин  ур  [сост. образа 0x00D1, PORTB,PORTD, комп-счётчики D4/D5]')
    prev = None
    events = 0
    for (i, t, sec, bl) in rows:
        io = bl[0]
        b, d = io[0x18], io[0x12]
        mask = []
        for bit, port, nm in PINS:
            if port == 'PD5':
                on = not (d >> 5) & 1
            elif port == 'PB4':
                on = not (b >> 4) & 1
            elif port == 'PB1':
                on = not (b >> 1) & 1
            elif port == 'PD6':
                on = not (d >> 6) & 1
            elif port == 'PB2':
                on = not (b >> 2) & 1
            else:
                on = not (b >> 0) & 1
            mask.append(on)
        mask = tuple(mask)
        if prev is None:
            out.append('  %7.1f  %5.2f  СТАРТ: %s' % (t, t / 3600.0,
                       ' '.join('%s=%s' % (PINS[k][1], 'ВКЛ' if mask[k] else 'выкл') for k in range(6))))
            events += 1
        elif mask != prev:
            ch = ['%s %s' % (PINS[k][1], 'ВКЛ' if mask[k] else 'выкл') for k in range(6) if mask[k] != prev[k]]
            out.append('  %7.1f  %5.2f  %s   [D1=%02X PB=%02X PD=%02X D4=%d D5=%d]' %
                       (t, t / 3600.0, ', '.join(ch), bl[1][0xD1 - 0xB0], b, d,
                        bl[1][0xD4 - 0xB0], bl[1][0xD5 - 0xB0]))
            events += 1
        prev = mask
    out.append('  событий: %d' % events)
    # статистика по каналам
    out.append('')
    out.append('--- СТАТИСТИКА ПО КАНАЛАМ (по сэмплам) ---')
    tmax = rows[-1][1] - rows[0][1]
    for k, port, nm in PINS:
        ons = []
        prev_on = None
        for (i, t, sec, bl) in rows:
            io = bl[0]
            b, d = io[0x18], io[0x12]
            if port == 'PD5':
                on = not (d >> 5) & 1
            elif port == 'PB4':
                on = not (b >> 4) & 1
            elif port == 'PB1':
                on = not (b >> 1) & 1
            elif port == 'PD6':
                on = not (d >> 6) & 1
            elif port == 'PB2':
                on = not (b >> 2) & 1
            else:
                on = not (b >> 0) & 1
            if on and prev_on is not True:
                ons.append([t, None])
            if (not on) and prev_on is True and ons:
                ons[-1][1] = t
            prev_on = on
        if ons and ons[-1][1] is None:
            ons[-1][1] = rows[-1][1]
        durs = [(e - s) / 60.0 for s, e in ons]
        n_samp_on = 0
        for (i, t, sec, bl) in rows:
            io = bl[0]
            b, d = io[0x18], io[0x12]
            if port == 'PD5':
                on = not (d >> 5) & 1
            elif port == 'PB4':
                on = not (b >> 4) & 1
            elif port == 'PB1':
                on = not (b >> 1) & 1
            elif port == 'PD6':
                on = not (d >> 6) & 1
            elif port == 'PB2':
                on = not (b >> 2) & 1
            else:
                on = not (b >> 0) & 1
            n_samp_on += 1 if on else 0
        on_pct = 100.0 * n_samp_on / max(1, len(rows))
        dd = ('%d эпизодов, длит. мин: ' % len(durs)) + (', '.join('%.0f' % x for x in durs) if durs else '-')
        out.append('  %-4s %-18s ВКЛ %5.1f%% окна;  %s' % (port, nm, on_pct, dd))

    # полная таблица сэмплов
    samples.append('=' * 120)
    samples.append('=== %s : полная таблица сэмплов ===' % name)
    samples.append('t,c | t,ч | sec | C1 C4 | пороги D1 D2 D7 D8 | датч C5 C6 C7 C8 (C) | D1 PB PD | D4 D5 | D0 ED D9 DA DB DC | mode BE BA BD | disp 0x020B..')
    for (i, t, sec, bl) in rows:
        io, Bb, Aa, Cc = bl
        samples.append('%7.1f | %5.2f | %3d | %d %d | %02X %02X %02X %02X | %02X %02X %02X %02X (%s,%s,%s,%s) | %02X %02X %02X | %d %d | %d %d %d %d %d %d | %02X %02X %02X %02X | %s' % (
            t, t / 3600.0, sec, Bb[0xC1 - 0xB0], Bb[0xC4 - 0xB0],
            Aa[0x1D1 - 0x1A0], Aa[0x1D2 - 0x1A0], Aa[0x1D7 - 0x1A0], Aa[0x1D8 - 0x1A0],
            Bb[0xC5 - 0xB0], Bb[0xC6 - 0xB0], Bb[0xC7 - 0xB0], Bb[0xC8 - 0xB0],
            ts(Bb[0xC5 - 0xB0]).strip(), ts(Bb[0xC6 - 0xB0]).strip(), ts(Bb[0xC7 - 0xB0]).strip(), ts(Bb[0xC8 - 0xB0]).strip(),
            Bb[0xD1 - 0xB0], io[0x18], io[0x12],
            Bb[0xD4 - 0xB0], Bb[0xD5 - 0xB0],
            Aa[0x1D0 - 0x1A0], Aa[0x1ED - 0x1A0], Aa[0x1D9 - 0x1A0], Aa[0x1DA - 0x1A0], Aa[0x1DB - 0x1A0], Aa[0x1DC - 0x1A0],
            Aa[0x1BC - 0x1A0], Bb[0xBE - 0xB0], Bb[0xBA - 0xB0], Bb[0xBD - 0xB0],
            ' '.join('%02X' % Cc[k] for k in range(0x0B, 0x13))))


def main():
    out, samples = [], []
    for nm in RUNS:
        p = os.path.join(D, nm)
        if not os.path.exists(p):
            out.append('нет файла ' + nm)
            continue
        run_report(nm, out, samples)
    open(os.path.join(D, 'p69_out.txt'), 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    open(os.path.join(D, 'p69_samples.txt'), 'w', encoding='utf-8').write('\n'.join(samples) + '\n')
    print('\n'.join(out))


main()
