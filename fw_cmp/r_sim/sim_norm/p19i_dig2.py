# -*- coding: utf-8 -*-
"""P19I: разбор свежих p19f_R.txt / p19f_recon.txt.

Печатает полные ленты изменений по выбранным адресам (время = проба*1.04 c)
и таблицу "по пробам" вокруг интересных моментов (заслонка ~103 c, PB1 ~166 c).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}

WATCH = {
    'R': [0x00D1, 0x00BD, 0x00D7, 0x00D8, 0x00D9, 0x00C5, 0x00C7, 0x00DA,
          0x00CD, 0x00CE, 0x00CF, 0x01BD, 0x01BC, 0x01D3, 0x01D4, 0x01E1,
          0x01E2, 0x01E6, 0x01A7, 0x01D9, 0x01F1, 0x00BE, 0x00C4],
    'recon': [0x0129, 0x013E, 0x011C, 0x011D, 0x011E, 0x0101, 0x0103, 0x00DA,
              0x00F1, 0x00F2, 0x0119, 0x0118, 0x0116, 0x0117, 0x011A, 0x011B,
              0x013D, 0x0114, 0x0137, 0x00EF, 0x0133, 0x0134, 0x0135, 0x0136,
              0x0143, 0x0140, 0x0141, 0x0142, 0x012E, 0x0130, 0x0131,
              0x0132, 0x012A, 0x012B, 0x012C, 0x00FA, 0x00FB, 0x00FC, 0x00F3,
              0x00F4, 0x00F5, 0x0115, 0x011A, 0x011B],
}


def load(tag):
    rows = []
    with open(os.path.join(L.RDIR, 'p19f_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            bl = [[int(x, 16) for x in b.split()] for b in parts[1:]]
            rows.append((int(head.split()[0]), bl))
    idx = {}
    for k, (a, n) in enumerate(SPEC[tag]):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    return rows, idx


R_ = {}
for t in ('R', 'recon'):
    R_[t] = load(t)


def get(tag, i, a):
    k, off = R_[tag][1][a]
    return R_[tag][0][i][1][k][off]


N = min(len(R_['R'][0]), len(R_['recon'][0]))
print('проб: R %d, recon %d -> сравнено %d' % (len(R_['R'][0]),
                                               len(R_['recon'][0]), N))
print()
print('===== ЛЕНТЫ ИЗМЕНЕНИЙ =====')
for t in ('R', 'recon'):
    for a in WATCH[t]:
        vals = [get(t, i, a) for i in range(N)]
        prev, segs = None, []
        for i, v in enumerate(vals):
            if v != prev:
                segs.append((i + 1, v))
                prev = v
        print('  %-5s %04X: смен %3d | %s' % (
            t, a, len(segs),
            ', '.join('t%.2f=%02X' % (s[0] * 1.04, s[1]) for s in segs[:40])
            + (' ...' if len(segs) > 40 else '')))

print()
print('===== ПО ПРОБАМ: 96..110 c (заслонка) =====')
for i in range(92, 110):
    print('t=%6.2f  R: D1=%02X BD=%02X C7=%02X 1D3=%02X 1D4=%02X 1E1=%02X '
          '1E2=%02X | rec: 0129=%02X 013E=%02X 0103=%02X 0119=%02X 0118=%02X '
          '013D=%02X 0114=%02X' % (
              (i + 1) * 1.04, get('R', i, 0x00D1), get('R', i, 0x00BD),
              get('R', i, 0x00C7), get('R', i, 0x01D3), get('R', i, 0x01D4),
              get('R', i, 0x01E1), get('R', i, 0x01E2),
              get('recon', i, 0x0129), get('recon', i, 0x013E),
              get('recon', i, 0x0103), get('recon', i, 0x0119),
              get('recon', i, 0x0118), get('recon', i, 0x013D),
              get('recon', i, 0x0114)))

print()
print('===== ПО ПРОБАМ: 158..180 c (PB1) =====')
for i in range(150, 176):
    print('t=%6.2f  R: D1=%02X C5=%02X C7=%02X DA=%02X BE=%02X 1E1=%02X 1A7=%02X '
          '| rec: 0129=%02X 0133=%02X 0134=%02X 013D=%02X 0114=%02X 00DA=%02X' % (
              (i + 1) * 1.04, get('R', i, 0x00D1), get('R', i, 0x00C5),
              get('R', i, 0x00C7), get('R', i, 0x00DA), get('R', i, 0x00BE),
              get('R', i, 0x01E1), get('R', i, 0x01A7),
              get('recon', i, 0x0129), get('recon', i, 0x0133),
              get('recon', i, 0x0134), get('recon', i, 0x013D),
              get('recon', i, 0x0114), get('recon', i, 0x00DA)))

print()
print('===== ИНДИКАЦИЯ: disp_seg[1] по пробам =====')
for i in range(N):
    d8 = get('R', i, 0x00D8)
    e8 = get('recon', i, 0x011D)
    mark = '' if d8 == e8 else '   <<< расхождение'
    if i < 70 or mark:
        print('t=%7.2f  R 00D8=%02X  rec 011D=%02X%s' % ((i + 1) * 1.04, d8, e8, mark))
