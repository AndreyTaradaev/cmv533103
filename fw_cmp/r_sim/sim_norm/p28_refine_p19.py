# -*- coding: utf-8 -*-
"""P28: уточнённый разбор p19.

1. Датчики: точный список проб с однокодовым расхождением (кто кого опережает).
2. Панель: сравнение НЕ по моменту, а по содержимому: для каждой строки (row)
   какой байт сегментов с ней сопоставлен у R и у recon (row -> set(seg)).
3. Образ индикации: наборы значений 8 байт у R и recon, и "стабильные" образы.
4. Одиночная проба с расхождением PORTB/PINB бит 0.
ASCII-only вывод.
"""
import os

RDIR = os.path.join(r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12',
                    'fw_cmp', 'r_sim', 'sim_norm')
PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']
TICK_S = 65.0 * 64.0 / 4000000.0
BASE = {'R': [0x00B0, 0x01B0, 0x0208], 'recon': [0x00B0, 0x0100]}


def load(path):
    rows = []
    with open(path, encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            parts = [p.strip() for p in line.split('|')]
            rows.append((int(parts[0].split()[0]),
                         [int(x, 16) for x in parts[1].split()],
                         [[int(x, 16) for x in b.split()] for b in parts[2:]]))
    return rows


def rd(row, tag, addr):
    for k, b in enumerate(BASE[tag]):
        if b <= addr < b + len(row[2][k]):
            return row[2][k][addr - b]
    return None


def hx(v):
    return '--' if v is None else '%02X' % v


a = load(os.path.join(RDIR, 'p19_R.txt'))
b = load(os.path.join(RDIR, 'p19_recon.txt'))
n = min(len(a), len(b))
out = []

out.append('===== 1. ДАТЧИКИ: все пробы с расхождением =====')
for nm, ra, ca in [('d1', 0x00C5, 0x0101), ('d2', 0x00C6, 0x0102),
                   ('d3', 0x00C7, 0x0103), ('d4', 0x00C8, 0x0104)]:
    lst = [(a[i][0], rd(a[i], 'R', ra), rd(b[i], 'recon', ca))
           for i in range(n) if rd(a[i], 'R', ra) != rd(b[i], 'recon', ca)]
    out.append('  %s: %d проб; R-1 (R меньше) = %d, recon-1 = %d' % (
        nm, len(lst),
        sum(1 for _t, x, y in lst if x < y), sum(1 for _t, x, y in lst if y < x)))
    out.append('    ' + ', '.join('%d:%s|%s' % (t, hx(x), hx(y)) for t, x, y in lst[:40]))

out.append('')
out.append('===== 2. ПАНЕЛЬ по содержимому: row -> seg =====')
for tag, rr, rs in (('R', 0x0209, 0x020A), ('recon', 0x00C6, 0x00C5)):
    m = {}
    for i in range(n):
        r = rd(a[i], tag, rr) if tag == 'R' else rd(b[i], tag, rr)
        s = rd(a[i], tag, rs) if tag == 'R' else rd(b[i], tag, rs)
        if r is None:
            continue
        m.setdefault(r, {})
        m[r][s] = m.get(r, {}).get(s, 0) + 1
    out.append('  %s:' % tag)
    for r in sorted(m, reverse=True):
        out.append('    row=%02X -> %s' % (r, '  '.join(
            '%02X x%d' % (s, c) for s, c in sorted(m[r].items()))))
# сравнение
mR, mC = {}, {}
for i in range(n):
    mR.setdefault(rd(a[i], 'R', 0x0209), set()).add(rd(a[i], 'R', 0x020A))
    mC.setdefault(rd(b[i], 'recon', 0x00C6), set()).add(rd(b[i], 'recon', 0x00C5))
out.append('  согласие row->seg:')
oksame = []
for r in sorted(set(mR) | set(mC), reverse=True):
    sR = sorted(x for x in mR.get(r, ()) if x is not None)
    sC = sorted(x for x in mC.get(r, ()) if x is not None)
    ok = (sR == sC)
    oksame.append(ok)
    out.append('    row=%02X  R=%s  recon=%s  %s' % (
        r, ' '.join(hx(x) for x in sR), ' '.join(hx(x) for x in sC),
        'OK' if ok else 'DIFF'))
out.append('  строк с полным совпадением набора seg: %d из %d'
           % (sum(oksame), len(oksame)))

out.append('')
out.append('===== 3. ОБРАЗ ИНДИКАЦИИ (R 0xD7..DE / recon 0x11C..23) =====')
setR, setC = {}, {}
for i in range(n):
    tR = tuple(rd(a[i], 'R', 0x00D7 + j) for j in range(8))
    tC = tuple(rd(b[i], 'recon', 0x011C + j) for j in range(8))
    setR[tR] = setR.get(tR, 0) + 1
    setC[tC] = setC.get(tC, 0) + 1
out.append('  уникальных образов: R %d, recon %d' % (len(setR), len(setC)))
out.append('  образы R (кол-во проб):')
for t, c in sorted(setR.items(), key=lambda x: -x[1]):
    out.append('    %s  x%d' % (' '.join(hx(v) for v in t), c))
out.append('  образы recon (кол-во проб):')
for t, c in sorted(setC.items(), key=lambda x: -x[1]):
    out.append('    %s  x%d' % (' '.join(hx(v) for v in t), c))
onlyR = [t for t in setR if t not in setC]
onlyC = [t for t in setC if t not in setR]
out.append('  образов только у R: %d, только у recon: %d' % (len(onlyR), len(onlyC)))
for t in onlyR[:10]:
    out.append('    R-only   %s x%d' % (' '.join(hx(v) for v in t), setR[t]))
for t in onlyC[:10]:
    out.append('    recon-only %s x%d' % (' '.join(hx(v) for v in t), setC[t]))

out.append('')
out.append('===== 4. Единичная проба с расхождением PORTB bit0 =====')
for i in range(n):
    d = [x ^ y for x, y in zip(a[i][1], b[i][1])]
    if any(d[k] for k in (6, 7, 8)):
        out.append('  tick %d t=%.2f  R[%s] recon[%s]' % (
            a[i][0], a[i][0] * TICK_S,
            ' '.join('%02X' % v for v in a[i][1]),
            ' '.join('%02X' % v for v in b[i][1])))
        for k in (6, 7, 8):
            if d[k]:
                out.append('      %s XOR=%02X' % (PORTN[k], d[k]))

txt = '\n'.join(out) + '\n'
p = os.path.join(RDIR, 'p28_RAZBOR_p19.txt')
open(p, 'w', encoding='utf-8').write(txt)
print(txt.encode('ascii', 'replace').decode('ascii'))
print('-> %s' % p)
