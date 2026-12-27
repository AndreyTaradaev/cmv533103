# -*- coding: utf-8 -*-
"""P92: цепочка заслонки (control_damper_or_second_zone) R vs recon по дампам p19.

R     : sensor3_raw 0x00C7 | lo 0x01D3 | hi 0x01D4 | state_flags 0x00BD | out 0x00D1
recon : sensor3_raw 0x0134 | lo 0x0119 | hi 0x0118 | state_flags 0x013E | out 0x0129
        (в реконструкции таблицы константны: lo = 0x86, hi = 0x88)

Мотив: p90 показал единственное устойчивое расхождение переменных -- state_flags
(R 0x00 / recon 0x08). Бит 0x08 ставится/снимается в блоке заслонки.

Запуск: python p92_damper.py [p19_w2_R.txt p19_w2_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PAIRS = [('s3raw', 0x00C7, 0x0134), ('damp_lo', 0x01D3, 0x0119), ('damp_hi', 0x01D4, 0x0118),
         ('st_flg', 0x00BD, 0x013E), ('outst', 0x00D1, 0x0129), ('frzVal', 0x00C4, 0x0137),
         ('frzSet', 0x00C3, 0x0138), ('mode', 0x01BC, 0x00F2)]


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
            rows.append({'t': float(hd[1]),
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
    rp = args[0] if args else os.path.join(HERE, 'p19_w2_R.txt')
    cp = args[1] if len(args) > 1 else os.path.join(HERE, 'p19_w2_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))
    print('P92: заслонка | проб %d' % n)
    print('%3s %7s' % ('i', 't_s') + ''.join('%18s' % (nm + ' R/C') for nm, _, _ in PAIRS))
    differ = {nm: 0 for nm, _, _ in PAIRS}
    for i in range(n):
        out = ['%3d %7.2f' % (i, R[i]['t'])]
        hit = []
        for nm, ar, ac in PAIRS:
            x, y = rr(R[i], ar), cr(C[i], ac)
            out.append('%s %02X/%s' % (nm, x, '%02X' % y if y is not None else '--'))
            if x != y:
                differ[nm] += 1
                hit.append(nm)
        print(''.join('%18s' % s for s in out) + ('   <== ' + ','.join(hit) if hit else ''))
    print('ИТОГО расхождений по полям:')
    for nm, _, _ in PAIRS:
        print('   %-8s %d/%d' % (nm, differ[nm], n))


if __name__ == '__main__':
    main()
