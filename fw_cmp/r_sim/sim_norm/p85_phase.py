# -*- coding: utf-8 -*-
"""P85: (1) датчики -- корректные адреса для R и recon, серии +1 кода;
       (2) образ индикации -- сравнение на ОБЩЕЙ тактовой сетке со сдвигом
           времени (ищем, объясняется ли расхождение фазовой задержкой recon).

Адреса (см. p70/p19_otchet):
  датчики канала 0:  R 0x00C5 = B0[0x15],      recon 0x0101 = B1[1]
  образ 0x00D7..DE:  R B0[0x27:0x2F],          recon B1[0x1C:0x24] (0x011C..0x0123)
Запуск: python p85_phase.py [p19_R.txt p19_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def parse(path):
    rows = []
    with open(path, encoding='utf-8') as f:
        for ln in f:
            ln = ln.strip()
            if not ln or ln.startswith('#'):
                continue
            p = [x.strip() for x in ln.split('|')]
            if len(p) < 3:
                continue
            hd = p[0].split()
            rows.append({
                'tick': int(hd[0]), 't': float(hd[1]),
                'io': [int(x, 16) for x in p[1].split()],
                'blk': [[int(x, 16) for x in b.split()] for b in p[2:]],
            })
    return rows


def runs(flags):
    out, i = [], 0
    while i < len(flags):
        if flags[i]:
            j = i
            while j < len(flags) and flags[j]:
                j += 1
            out.append((i, j - i))
            i = j
        else:
            i += 1
    return out


def main():
    rp = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'p19_R.txt')
    cp = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'p19_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))

    print('== 1. ДАТЧИК КАНАЛА 0 ==')
    sr = [x['blk'][0][0x15] for x in R]
    sc = [x['blk'][1][1] for x in C]
    d = [1 if sr[i] != sc[i] else 0 for i in range(n)]
    print('  R   %s' % ' '.join('%02X' % v for v in sr))
    print('  rec %s' % ' '.join('%02X' % v for v in sc))
    dd = sorted(set(sr[i] - sc[i] for i in range(n)))
    print('  отличий %d из %d (%.1f%%); разница R-recon: %s'
          % (sum(d), n, 100.0 * sum(d) / n, dd))
    print('  серии отличий: %s' % ', '.join('#%d len=%d(t=%.2f R=%02X rec=%02X)'
          % (st, ln, R[st]['t'], sr[st], sc[st]) for st, ln in runs(d)))

    print('\n== 2. ОБРАЗ ИНДИКАЦИИ НА ОБЩЕЙ ТАКТОВОЙ СЕТКЕ ==')
    ir = [tuple(x['blk'][0][0x27:0x2F]) for x in R]
    ic = [tuple(x['blk'][1][0x1C:0x24]) for x in C]
    step = 5
    t0, t1 = R[0]['tick'], R[-1]['tick']
    grid = list(range(t0, t1 + 1, step))
    # значение держится до следующего сэмпла (ступенчатая экстраполяция)
    def build(rows, series):
        out, k = [], 0
        for g in grid:
            while k + 1 < len(rows) and rows[k + 1]['tick'] <= g:
                k += 1
            out.append(series[k])
        return out
    ar = build(R, ir)
    ac = build(C, ic)
    base = sum(1 for i in range(len(grid)) if ar[i] != ac[i])
    print('  точек сетки %d (шаг %d такта); отличий без сдвига: %d (%.1f%%)'
          % (len(grid), step, base, 100.0 * base / len(grid)))
    best = None
    for s in range(-600, 601, 5):
        m = 0
        for i in range(len(grid)):
            j = i + s // step
            if 0 <= j < len(grid):
                m += 1 if ar[i] != ac[j] else 0
        if best is None or m < best[1]:
            best = (s, m)
    print('  сдвиг recon (такты -> отличий): %s'
          % ', '.join('%+d:%d' % (s, m) for s, m in
                      [(-40, sum(1 for i in range(len(grid)) if 0 <= i + (-40) // step < len(grid)
                                 and ar[i] != ac[i + (-40) // step])),
                       (0, base)]))
    print('  минимум отличий при сдвиге recon на %+d такта: %d из %d (%.1f%%)'
          % (best[0], best[1], len(grid), 100.0 * best[1] / len(grid)))
    # покадрово, какие байты меняются и когда
    print('\n  переходы по байтам (номер пробы: старое->новое) для R | recon:')
    for b in range(8):
        tr = ['%d:%02X>%02X' % (i, ir[i - 1][b], ir[i][b]) for i in range(1, n) if ir[i][b] != ir[i - 1][b]]
        tc = ['%d:%02X>%02X' % (i, ic[i - 1][b], ic[i][b]) for i in range(1, n) if ic[i][b] != ic[i - 1][b]]
        if tr or tc:
            print('    d[%d] R(%d): %s' % (b, len(tr), ' '.join(tr[:14])))
            print('         rec(%d): %s' % (len(tc), ' '.join(tc[:14])))

    print('\n== 3. GPIO (PIND/DDRD/PORTD PINC/DDRC/PORTC PINB/DDRB/PORTB) ==')
    io_d = [1 if R[i]['io'][:9] != C[i]['io'][:9] else 0 for i in range(n)]
    for st, ln in runs(io_d):
        en = st + ln - 1
        dR = [R[i]['io'][6] for i in range(st, en + 1)]
        dC = [C[i]['io'][6] for i in range(st, en + 1)]
        print('    #%d..%d (%d проб, t=%.2f..%.2f): PORTB R=%s recon=%s'
              % (st, en, ln, R[st]['t'], R[en]['t'],
                 '/'.join('%02X' % v for v in dR), '/'.join('%02X' % v for v in dC)))
        # что в линиях до и после
        if en + 1 < n:
            print('      первую пробу ПОСЛЕ (t=%.2f): PORTB R=%02X recon=%02X'
                  % (R[en + 1]['t'], R[en + 1]['io'][6], C[en + 1]['io'][6]))


if __name__ == '__main__':
    main()
