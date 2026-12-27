# -*- coding: utf-8 -*-
"""Разбор p19f_R.txt / p19f_recon.txt: печать выбранных адресов по времени."""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}


def load(tag):
    rows = []
    with open(os.path.join(L.RDIR, 'p19f_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            io = [int(x, 16) for x in parts[0].split()]
            bl = [[int(x, 16) for x in b.split()] for b in parts[1:]]
            rows.append((int(head.split()[0]), io, bl))
    idx = {}
    for k, (a, n) in enumerate(SPEC[tag]):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    return rows, idx


ROWS = {}
for t in ('R', 'recon'):
    ROWS[t] = load(t)

ADDR = {
    'R': [0x00B8, 0x00BD, 0x00C0, 0x00C1, 0x00C2, 0x00C3, 0x00C4, 0x00C5,
          0x00C6, 0x00C7, 0x00C8, 0x00CB, 0x00CC, 0x00CD, 0x00CE, 0x00CF,
          0x00D1, 0x00D7, 0x00D8, 0x01A3, 0x01A6, 0x01A7, 0x01BC, 0x01BD,
          0x01C3, 0x01F6, 0x01F7],
    'recon': [0x00B5, 0x00BD, 0x00C4, 0x00C5, 0x00C6, 0x00CB, 0x00CC, 0x00CD,
              0x00CF, 0x00D9, 0x00DA, 0x00EF, 0x00F1, 0x00F2, 0x00F3, 0x00F4,
              0x00FA, 0x00FB, 0x00FC, 0x0101, 0x0102, 0x0103, 0x0104, 0x010E,
              0x011C, 0x0129, 0x012E, 0x0137, 0x0138, 0x0139, 0x013A, 0x013B,
              0x013D, 0x013E, 0x013F, 0x0143],
}


def get(tag, i, a):
    k, off = ROWS[tag][1][a]
    return ROWS[tag][0][i][2][k][off]


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else 'tab'
    if mode == 'tab':
        print('=== ПО ВРЕМЕНИ: выбранные пробы ===')
        for i in (0, 1, 2, 3, 5, 7, 9, 11, 13, 14, 16, 20, 40, 60, 80, 100,
                  120, 140, 160, 180, 199):
            print('--- проба %d, t=%.2f c ---' % (i + 1, (i + 1) * 1.04))
            for t in ('R', 'recon'):
                print('   %-5s %s' % (t, ' '.join(
                    '%04X=%02X' % (a, get(t, i, a)) for a in ADDR[t])))
        print()
        print('=== ПО АДРЕСУ: полные ленты изменений (все пробы) ===')
        for t in ('R', 'recon'):
            for a in ADDR[t]:
                vals = [get(t, i, a) for i in range(200)]
                prev, segs = None, []
                for i, v in enumerate(vals):
                    if v != prev:
                        segs.append((i + 1, v))
                        prev = v
                print('  %-5s 0x%04X: смен %2d | %s' % (
                    t, a, len(segs),
                    ', '.join('t%.2f=%02X' % (s[0] * 1.04, s[1]) for s in segs[:26])
                    + (' ...' if len(segs) > 26 else '')))
    elif mode == 'io':
        print('=== I/O по времени ===')
        for i in (0, 5, 9, 11, 14, 20, 60, 100, 160, 199):
            print('--- t=%.2f c ---' % ((i + 1) * 1.04))
            for t in ('R', 'recon'):
                io = ROWS[t][0][i][1]
                print('   %-5s %s' % (t, ' '.join(
                    '%s=%02X' % (n, v) for n, v in zip(
                        ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
                         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA'], io))))


main()
