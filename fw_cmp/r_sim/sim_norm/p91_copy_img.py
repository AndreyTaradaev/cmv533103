# -*- coding: utf-8 -*-
"""P91: сравнение КОПИЙ образа индикации (то, что читает ISR панели), а не рабочего массива.

R     : копия писалась 8 sts в конце формирователя: 0x020B..0x0212 = img[0..7]
recon : btn_scan_lo(0x00C4)=img[0], btn_scan_hi(0x00C3)=img[1],
        btn_state[0..5](0x00BD..0x00C2)=img[2..7]   (main.c:2507-2514)

Мотив: рабочий массив (R 0x00D7.. / recon disp_seg 0x011C..) ловится дампом
в промежуточном состоянии (гонка с ISR), поэтому различия долей вариантов --
артефакт. Копии же пишутся 8 подряд инструкциями -> стабильны.

Запуск: python p91_copy_img.py [p19_w2_R.txt p19_w2_recon.txt] [-v]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R_COPY = [0x020B + k for k in range(8)]          # R: img[0..7]
C_COPY = [0x00C4, 0x00C3, 0x00BD, 0x00BE, 0x00BF, 0x00C0, 0x00C1, 0x00C2]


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
            rows.append({'tick': int(hd[0]), 't': float(hd[1]),
                         'blk': [[int(x, 16) for x in b.split()] for b in p[2:]]})
    return rows


def rr(row, a):
    if 0x00B0 <= a <= 0x00E0:
        return row['blk'][0][a - 0x00B0]
    if 0x01B0 <= a <= 0x01E7:
        return row['blk'][1][a - 0x01B0]
    if 0x0208 <= a <= 0x0213:
        return row['blk'][2][a - 0x0208]
    return None


def cr(row, a):
    if 0x00B0 <= a <= 0x00FF:
        return row['blk'][0][a - 0x00B0]
    if 0x0100 <= a <= 0x014F:
        return row['blk'][1][a - 0x0100]
    return None


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('-')]
    verbose = '-v' in sys.argv
    rp = args[0] if args else os.path.join(HERE, 'p19_w2_R.txt')
    cp = args[1] if len(args) > 1 else os.path.join(HERE, 'p19_w2_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))
    print('P91: копии образа | R %s | recon %s | проб %d' % (
        os.path.basename(rp), os.path.basename(cp), n))
    print('%3s %7s  %-23s %-23s' % ('i', 't_s', 'R copy 0x020B..12', 'C copy(lo,hi,st[0..5])'))
    bad = 0
    rb_stat, cb_stat = {}, {}
    for i in range(n):
        x = [rr(R[i], a) for a in R_COPY]
        y = [cr(C[i], a) for a in C_COPY]
        rb_stat[tuple(x)] = rb_stat.get(tuple(x), 0) + 1
        cb_stat[tuple(y)] = cb_stat.get(tuple(y), 0) + 1
        d = [k for k in range(8) if x[k] != y[k]]
        if d:
            bad += 1
            print('%3d %7.2f  %-23s %-23s  DIFF d=%s' % (
                i, R[i]['t'], ' '.join('%02X' % v for v in x),
                ' '.join('%02X' % v for v in y), ','.join(map(str, d))))
        elif verbose:
            print('%3d %7.2f  %-23s %-23s' % (
                i, R[i]['t'], ' '.join('%02X' % v for v in x),
                ' '.join('%02X' % v for v in y)))
    print('ИТОГО: расхождений копий %d/%d (%.1f%%)' % (bad, n, 100.0 * bad / n))
    print('Репертуар R    (%d вариантов):' % len(rb_stat))
    for k, v in sorted(rb_stat.items(), key=lambda z: -z[1]):
        print('   %-23s %4d (%.0f%%)' % (' '.join('%02X' % z for z in k), v, 100.0 * v / n))
    print('Репертуар recon(%d вариантов):' % len(cb_stat))
    for k, v in sorted(cb_stat.items(), key=lambda z: -z[1]):
        print('   %-23s %4d (%.0f%%)' % (' '.join('%02X' % z for z in k), v, 100.0 * v / n))


if __name__ == '__main__':
    main()
