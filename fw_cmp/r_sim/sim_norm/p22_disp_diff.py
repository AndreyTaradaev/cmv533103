# -*- coding: utf-8 -*-
"""P22: почему disp_seg[1] (R 0x00D8 / recon 0x011D) расходится на части проб.

Обе пробы стоят на одном логическом анкере ("1 секунда" обработчика TIMER2_OVF),
шаг = 1.04 c.  disp_seg[1] активен по нулю, интересны два бита:
    бит 0x02 и бит 0x10 (0x1F = оба погашены, 0x0D = оба горят, 0x0F = только 0x10).
Печатаем ленту изменений и по пробам галочки битов, плюс кандидаты-входы.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

SPEC = {'R': [(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)],
        'recon': [(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50), (0x00C4, 4)]}

R_ = {}
for tag in ('R', 'recon'):
    rows = []
    with open(os.path.join(L.RDIR, 'p19f_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            rows.append([[int(x, 16) for x in b.split()] for b in parts[1:]])
    idx = {}
    for k, (a, n) in enumerate(SPEC[tag]):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    R_[tag] = (rows, idx)


def get(tag, i, a):
    k, off = R_[tag][1][a]
    return R_[tag][0][i][k][off]


N = min(len(R_['R'][0]), len(R_['recon'][0]))
print('проб: R %d, recon %d -> сравнено %d' % (len(R_['R'][0]),
                                               len(R_['recon'][0]), N))

print()
print('===== disp_seg[1]: лента изменений (галочка = бит горит, активный низкий) =====')
for tag, addr in (('R', 0x00D8), ('recon', 0x011D)):
    vals = [get(tag, i, addr) for i in range(N)]
    segs, prev = [], None
    for i, v in enumerate(vals):
        if v != prev:
            segs.append((i, v))
            prev = v
    print('  %-5s %04X: смен %d, период блинка(пробы): %s' % (
        tag, addr, len(segs), [segs[j + 1][0] - segs[j][0] for j in range(min(10, len(segs) - 1))]))
    print('     %s' % ', '.join('t%.2f=%02X(b02=%d,b10=%d)' % (
        i * 1.04, v, 0 if v & 0x02 else 1, 0 if v & 0x10 else 1) for i, v in segs[:32]))

print()
print('===== по пробам: расхождения и кандидаты-входы =====')
print('  t        R.D8  rec.11D | R:BD  D1  C0  C4  C5  C6  C7  C8  CC  CD CF DA | '
      'rec:13E 129 13B 137 101 102 103 104 da 12F 12E 13F')
bad = 0
for i in range(N):
    d8, e1d = get('R', i, 0x00D8), get('recon', i, 0x011D)
    if d8 == e1d:
        continue
    bad += 1
    print('  %6.2f   %02X    %02X    | %02X %02X %02X %02X %02X %02X %02X %02X %02X %02X %02X %02X | '
          '%02X %02X %02X %02X %02X %02X %02X %02X %02X %02X %02X %02X' % (
              i * 1.04, d8, e1d,
              get('R', i, 0x00BD), get('R', i, 0x00D1), get('R', i, 0x00C0),
              get('R', i, 0x00C4), get('R', i, 0x00C5), get('R', i, 0x00C6),
              get('R', i, 0x00C7), get('R', i, 0x00C8), get('R', i, 0x00CC),
              get('R', i, 0x00CD), get('R', i, 0x00CF), get('R', i, 0x00DA),
              get('recon', i, 0x013E), get('recon', i, 0x0129), get('recon', i, 0x013B),
              get('recon', i, 0x0137), get('recon', i, 0x0101), get('recon', i, 0x0102),
              get('recon', i, 0x0103), get('recon', i, 0x0104), get('recon', i, 0x00DA),
              get('recon', i, 0x012F), get('recon', i, 0x012E), get('recon', i, 0x013F)))
print('  всего расхождений: %d из %d' % (bad, N))
