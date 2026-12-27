# -*- coding: utf-8 -*-
"""P39: разбор 1-тикового (1200 тиков = 1.25 c) прогона p19.

Что делает:
  1) ПОТАКТОВОЕ сравнение 12 байт I/O (PIND..PORTA) -- R против recon;
  2) разбор цикла сканирования панели по строкам: маска строки -> байт сегментов
     (R: 0x0209/0x020A, recon: btn_sm_state 0x00C6 / btn_adc_mux 0x00C5);
  3) ВОССТАНОВЛЕНИЕ ОБРАЗА ПАНЕЛИ: для каждой маски строки берётся МОДА байта
     сегментов (мода = устойчивое значение, транзиенты проглатывания проигрывают)
     и собирается 8-байтный образ по порядку строк 7F,BF,DF,EF,F7,FB,FD,FE;
     образы R и recon сравниваются побайтово;
  4) статистика ряби disp_seg (8 байт) на 1-тиковой сетке.

Запуск: python p39_display_1tick.py
"""
import os
from collections import Counter, OrderedDict

HERE = os.path.dirname(os.path.abspath(__file__))
TICK_S = 1.04
ROWS = [0x7F, 0xBF, 0xDF, 0xEF, 0xF7, 0xFB, 0xFD, 0xFE]   # img[0..7]
IO_NAMES = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
            'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']


def parse(path):
    rows, prev_io = [], None
    cur = None
    with open(path, encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            p = ln.split('|')
            h = p[0].split()
            tick = int(h[0])
            io = [int(v, 16) for v in p[1].split()]
            blocks = [[int(v, 16) for v in blk.split()] for blk in p[2:]]
            rows.append((tick, io, blocks))
    return rows


def getter(bases):
    def g(blocks, addr):
        for b, arr in zip(bases, blocks):
            if b <= addr < b + len(arr):
                return arr[addr - b]
        return None
    return g


def io_cmp(R, C, limit=15):
    print('=' * 74)
    print('1) ПОТАКТОВОЕ СРАВНЕНИЕ I/O (%d тиков, шаг 1 тик)' % min(len(R), len(C)))
    n = min(len(R), len(C))
    bad, badbyte = [], Counter()
    for i in range(n):
        if R[i][1] != C[i][1]:
            bad.append(i)
            for k in range(12):
                if R[i][1][k] != C[i][1][k]:
                    badbyte[IO_NAMES[k]] += 1
    print('   расхождений: %d из %d тиков (%.2f %%)'
          % (len(bad), n, 100.0 * len(bad) / n))
    if badbyte:
        print('   по байтам: ' + ', '.join('%s:%d' % (k, v) for k, v in badbyte.most_common()))
    for i in bad[:limit]:
        d = ['%s %02X/%02X' % (IO_NAMES[k], R[i][1][k], C[i][1][k])
             for k in range(12) if R[i][1][k] != C[i][1][k]]
        print('     тик %5d t=%7.3f c  %s' % (R[i][0], R[i][0] * TICK_S, '; '.join(d)))
    return bad


def scan_cycle(tag, rows, get, row_addr, seg_addr, nticks=48):
    print('\n' + '=' * 74)
    print('2) ЦИКЛ СКАНИРОВАНИЯ ПАНЕЛИ: %s' % tag)
    seq = [(get(b, row_addr), get(b, seg_addr)) for (t, io, b) in rows]
    print('   первые %d тиков (маска/сегмент):' % nticks)
    print('     ' + ' '.join('%02X:%02X' % s for s in seq[:nticks]))
    # периоды смены маски строки
    tr = [seq[i][0] for i in range(len(seq))]
    uniq_first = []
    per = []
    last = None
    for (r, s) in seq:
        if r != last:
            if last is not None:
                per.append(len(uniq_first))
            uniq_first = []
            last = r
        uniq_first.append(r)
    if uniq_first:
        per.append(len(uniq_first))
    print('   смена маски строки: %d раз, длины удержания (тики): %s'
          % (len(per), Counter(per).most_common(6)))
    # какие маски вообще встречались
    cnt = Counter(r for (r, s) in seq)
    print('   встречающиеся маски строк: ' + ', '.join('%02X(%d)' % (k, v) for k, v in cnt.most_common()))
    # карта маска -> распределение сегментов
    m = OrderedDict()
    for (r, s) in seq:
        m.setdefault(r, Counter())[s] += 1
    print('   маска -> байт сегментов (топ-3):')
    for r in sorted(m, key=lambda x: -sum(m[x].values())):
        top = ', '.join('%02X:%d' % (s, c) for s, c in m[r].most_common(3))
        print('      %02X -> %s' % (r, top))
    return seq, m


def build_image(m, tag):
    """Образ 8 байт: для каждой маски строки из ROWS берём моду сегмента."""
    img, miss = [], []
    for r in ROWS:
        if r in m and m[r]:
            img.append(m[r].most_common(1)[0][0])
        else:
            img.append(None)
            miss.append(r)
    print('   образ панели %s (строки 7F,BF,DF,EF,F7,FB,FD,FE): %s%s'
          % (tag, ' '.join('%02X' % v if v is not None else '--' for v in img),
             '   не снято строк: %s' % ', '.join('%02X' % x for x in miss) if miss else ''))
    return img


def disp_churn(tag, rows, get, base):
    print('\n' + '=' * 74)
    print('4) РЯБЬ disp_seg[8] (%s, база 0x%04X) на 1-тиковой сетке:' % (tag, base))
    series = [tuple(get(b, base + i) for i in range(8)) for (t, io, b) in rows]
    cnt = Counter(series)
    runs, cur, last = [], 0, None
    for s in series:
        if s == last:
            cur += 1
        else:
            if last is not None:
                runs.append(cur)
            cur = 1
            last = s
    runs.append(cur)
    print('   уникальных значений: %d из %d тиков' % (len(cnt), len(series)))
    for k, c in cnt.most_common(8):
        print('      %-23s %4d тиков (%.1f %%)'
              % (' '.join('%02X' % v for v in k), c, 100.0 * c / len(series)))
    print('   длина удержания (тики): мин %d, медиана %d, макс %d'
          % (min(runs), sorted(runs)[len(runs) // 2], max(runs)))
    return series


def main():
    R = parse(os.path.join(HERE, 'p19_R.txt'))
    C = parse(os.path.join(HERE, 'p19_recon.txt'))
    gR = getter([0x00B0, 0x01B0, 0x0208])
    gC = getter([0x00B0, 0x0100])
    print('P39: проб R=%d, recon=%d (1 тик = %.3f c)' % (len(R), len(C), TICK_S))
    io_cmp(R, C)

    seqR, mR = scan_cycle('R    (0x0209 маска / 0x020A сегмент)', R, gR, 0x0209, 0x020A)
    seqC, mC = scan_cycle('recon (btn_sm_state 0x00C6 / btn_adc_mux 0x00C5)', C, gC, 0x00C6, 0x00C5)

    print('\n' + '=' * 74)
    print('3) ОБРАЗ ПАНЕЛИ (мода сегмента на каждую строку)')
    imgR = build_image(mR, 'R    ')
    imgC = build_image(mC, 'recon')
    ok = sum(1 for a, b in zip(imgR, imgC) if a is not None and a == b)
    tot = sum(1 for a, b in zip(imgR, imgC) if a is not None and b is not None)
    print('   совпадение строк: %d из %d' % (ok, tot))
    for i, r in enumerate(ROWS):
        mark = 'OK' if imgR[i] == imgC[i] else '<< РАСХОЖДЕНИЕ'
        print('      строка %02X (img[%d]): R %s | recon %s   %s'
              % (r, i,
                 '%02X' % imgR[i] if imgR[i] is not None else '--',
                 '%02X' % imgC[i] if imgC[i] is not None else '--', mark))

    disp_churn('R', R, gR, 0x00D7)
    disp_churn('recon', C, gC, 0x011C)


main()
