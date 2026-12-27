# -*- coding: utf-8 -*-
"""P86: проверить маску мигания.

R (0x4E0): r16 = [0x00BC]; [0x01A2] = r16; if (r16 == 0) ret;
           blink_masks (SRAM 0x013F+idx) & [0x01A2] -> бит2 0x01BD (бланк).
Реконструкция (main.c:1819): alarm_mask_copy = alarm_flags (адрес 0x013F).
Здесь сравниваем по дампам: R 0x00BC  <->  recon 0x013F (alarm_flags),
                               R 0x00CF  <->  recon 0x013F,
                               R 0x00BD (state_flags) <-> recon 0x013E.
Разметка: R B0 = 0x00B0..0x00E0, recon B0 = 0x00B0..0x00FF, B1 = 0x0100..0x014F.

Запуск: python p86_blink_mask.py [p19_R.txt p19_recon.txt]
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
            rows.append({'tick': int(hd[0]), 't': float(hd[1]),
                         'io': [int(x, 16) for x in p[1].split()],
                         'blk': [[int(x, 16) for x in b.split()] for b in p[2:]]})
    return rows


def main():
    rp = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'p19_R.txt')
    cp = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'p19_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))

    def rv(i, blk, off):
        return R[i]['blk'][blk][off]

    def cv(i, blk, off):
        return C[i]['blk'][blk][off]

    pairs = [
        ('R 0x00BC (маска мигания в R) vs recon 0x013F alarm_flags', lambda i: rv(i, 0, 0x0C), lambda i: cv(i, 1, 0x3F)),
        ('R 0x00CF (alarm_flags в R)  vs recon 0x013F alarm_flags', lambda i: rv(i, 0, 0x1F), lambda i: cv(i, 1, 0x3F)),
        ('R 0x00BD state_flags        vs recon 0x013E', lambda i: rv(i, 0, 0x0D), lambda i: cv(i, 1, 0x3E)),
        ('R 0x00B8 event_flags        vs recon 0x013D', lambda i: rv(i, 0, 0x08), lambda i: cv(i, 1, 0x3D)),
    ]
    print('P86: %d проб' % n)
    for name, fa, fb in pairs:
        sa = [fa(i) for i in range(n)]
        sb = [fb(i) for i in range(n)]
        d = [i for i in range(n) if sa[i] != sb[i]]
        print('\n-- %s' % name)
        print('   R   %s' % ' '.join('%02X' % v for v in sa))
        print('   rec %s' % ' '.join('%02X' % v for v in sb))
        print('   отличий %d/%d%s' % (len(d), n,
              '' if not d else '; первые: ' + ', '.join('t=%.2f %02X/%02X' % (R[i]['t'], sa[i], sb[i]) for i in d[:12])))

    # скважности: доля проб с ненулевым значением
    print('\n-- скважность (доля проб != 0)')
    for name, fa, fb in pairs:
        sa = [fa(i) for i in range(n)]
        sb = [fb(i) for i in range(n)]
        print('   %-52s R %3d/%d  rec %3d/%d'
              % (name[:52], sum(1 for v in sa if v), n, sum(1 for v in sb if v), n))


if __name__ == '__main__':
    main()
