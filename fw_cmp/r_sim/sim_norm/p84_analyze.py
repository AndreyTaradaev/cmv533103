# -*- coding: utf-8 -*-
"""P84: точный разбор прогона p19_R.txt / p19_recon.txt:
  (1) структура выборки (тики/шаг времени);
  (2) датчики (код канала 0): картину отличий -- сплошные серии или одиночные;
  (3) образ индикации: число отличий при сдвиге одной серии относительно другой
      (если сдвиг обнуляет отличия -- это фаза, а не поведение);
  (4) длительность событий GPIO.
Разметка (подтверждена p70/p19_otchet):
  R:     B0=0x00B0 (49), B1=0x01B0 (56), B2=0x0208 (12)
  recon: B0=0x00B0 (80), B1=0x0100 (80)
  датчики: R 0x00C5..0x00C8 (B0[0x15:0x19]), recon 0x0101..0x0104 (B1[1:5])
  образ:   R 0x00D7..0x00DE (B0[0x27:0x2F]), recon 0x011C..0x0123 (B1[0x1C:0x24])
Запуск: python p84_analyze.py [p19_R.txt p19_recon.txt]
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


IA = [0x15, 0x19]      # датчики канала 0..3
IMG_R = [0x27, 0x2F]   # R 0x00D7..0x00DE
IMG_C = [0x1C, 0x24]   # recon 0x011C..0x0123


def runs(flags):
    """-> [(start_idx, len)] серий True"""
    out = []
    i = 0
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
    print('P84: R %s (%d строк), recon %s (%d строк), сравниваем %d'
          % (os.path.basename(rp), len(R), os.path.basename(cp), len(C), n))

    print('\n== 1. СТРУКТУРА ВЫБОРКИ ==')
    dt = [R[i]['tick'] - R[i - 1]['tick'] for i in range(1, n)]
    from collections import Counter
    print('  шаг (тики): %s' % ', '.join('%dx%d' % (k, v) for k, v in sorted(Counter(dt).items())))
    print('  окно: тик %d..%d, t=%.2f..%.2f c (%.2f c), поле t меняется %d раз'
          % (R[0]['tick'], R[-1]['tick'], R[0]['t'], R[-1]['t'], R[-1]['t'] - R[0]['t'],
             len(set(x['t'] for x in R))))

    print('\n== 2. ДАТЧИКИ (канал 0) ==')
    sr = [x['blk'][0][IA[0]] for x in R]
    sc = [x['blk'][1][IA[0]] for x in C]
    d = [1 if sr[i] != sc[i] else 0 for i in range(n)]
    print('  отличий %d из %d (%.1f%%); R выше в %d случаях, ниже в %d'
          % (sum(d), n, 100.0 * sum(d) / n,
             sum(1 for i in range(n) if d[i] and sr[i] > sc[i]),
             sum(1 for i in range(n) if d[i] and sr[i] < sc[i])))
    print('  разница значений: %s' % sorted(set(sr[i] - sc[i] for i in range(n))))
    print('  серии отличий (начало, длина, t, R, recon):')
    for st, ln in runs(d):
        print('    #%3d len=%2d t=%.2f R=%02X recon=%02X' % (st, ln, R[st]['t'], sr[st], sc[st]))
    print('  R   %s' % ' '.join('%02X' % v for v in sr[:40]))
    print('  rec %s' % ' '.join('%02X' % v for v in sc[:40]))

    print('\n== 3. ОБРАЗ ИНДИКАЦИИ ==')
    ir = [tuple(x['blk'][0][IMG_R[0]:IMG_R[1]]) for x in R]
    ic = [tuple(x['blk'][1][IMG_C[0]:IMG_C[1]]) for x in C]
    base = sum(1 for i in range(n) if ir[i] != ic[i])
    print('  отличий без сдвига: %d из %d' % (base, n))
    for k in (-3, -2, -1, 0, 1, 2, 3):
        m = 0
        for i in range(n):
            j = i + k
            if 0 <= j < n:
                m += 1 if ir[i] != ic[j] else 0
        print('    сдвиг recon на %+d: отличий %d' % (k, m))

    print('\n== 4. GPIO: длительности расхождений ==')
    io_d = [1 if R[i]['io'][:9] != C[i]['io'][:9] else 0 for i in range(n)]
    for st, ln in runs(io_d):
        en = st + ln - 1
        print('    #%3d..%3d (%d проб) t=%.2f..%.2f: R=%s recon=%s'
              % (st, en, ln, R[st]['t'], R[en]['t'],
                 ' '.join('%02X' % v for v in R[st]['io'][:9]),
                 ' '.join('%02X' % v for v in C[st]['io'][:9])))


if __name__ == '__main__':
    main()
