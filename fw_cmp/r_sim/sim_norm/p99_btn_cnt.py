# -*- coding: utf-8 -*-
"""P99: разбор СОХРАНЁННЫХ дампов p93 (кнопочный тракт) -- счётчики кнопок.

Правда об адресах (уточнено 27.12.2026):
  * R: счётчики удержания = 0x00A0..0x00B7 (6 x u32: A0/A4/A8/AC/B0/B4);
    именно этот блок R обнуляет при 0x00CE != 0 (2-секундная блокировка).
    В p93_btn.py CNT_R=0x0213 -- ОШИБКА: там 0x00 00 01 00 01 (битовая маска), не счётчики.
  * recon: btn_hold_cnt[0..5] = 0x014C..0x0163, btn_aux_cnt 0x0148, btn_aux2_cnt 0x0144.

Запуск: python p99_btn_cnt.py
"""
import os
import sys

try:
    sys.stdout.reconfigure(encoding='utf-8', errors='replace')
except Exception:                                            # noqa: BLE001
    pass

HERE = os.path.dirname(os.path.abspath(__file__))

# блоки дампа ровно такие, как их задал p93_btn.py перед прогоном
R_BLOCKS = [(0x00A0, 24), (0x00B0, 49), (0x01B0, 56), (0x0208, 12),
            (0x01E8, 24), (0x0213, 32)]
C_BLOCKS = [(0x00A0, 24), (0x00B0, 80), (0x0100, 80), (0x0144, 32)]

R_HOLD = [0x00A0 + 4 * i for i in range(6)]
C_HOLD = [0x014C + 4 * i for i in range(6)]
R_CNT_OLD = 0x0213                       # то, что сравнивал p93 (ошибочно)

PORTS = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']


def u32(b):
    return int.from_bytes(bytes(b), 'little')


def load(path, blocks):
    idx = {}
    for k, (a, n) in enumerate(blocks):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    rows = []
    with open(path, encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            p = ln.split('|')
            h = p[0].split()
            io = [int(x, 16) for x in p[1].split()]
            bl = [[int(x, 16) for x in q.split()] for q in p[2:]]
            rows.append((int(h[0]), float(h[1]), io, bl))
    return rows, idx


def bget(row, idx, a, n=1):
    k, off = idx[a]
    return row[3][k][off:off + n]


def vget(row, idx, a):
    return bget(row, idx, a, 1)[0]


def hold(row, idx, base, i):
    k, off = idx[base[i]]
    return u32(row[3][k][off:off + 4])


def main():
    r, ri = load(os.path.join(HERE, 'p19_btn_R.txt'), R_BLOCKS)
    c, ci = load(os.path.join(HERE, 'p19_btn_recon.txt'), C_BLOCKS)
    n = min(len(r), len(c))
    print('проб R=%d recon=%d, общих %d, шаг %.2f c'
          % (len(r), len(c), n, (r[1][1] - r[0][1]) if len(r) > 1 else 0))

    out = []
    out.append('=== 1. РАЗБОР ОКОН НАЖАТИЯ (PA4: 5-8, 15-18, 25-30, ...) ===')
    out.append('  t     |R sflg sstat lock| C sflg sstat    | R hold[0..5]          '
               '              | C hold[0..5]                        | PB3 R/C | PINA R/C')
    for i in range(n):
        t = r[i][1]
        if not (4.4 <= t <= 8.8 or 14.4 <= t <= 16.0 or 24.4 <= t <= 26.5
                or 39.4 <= t <= 42.0):
            continue
        rh = [hold(r[i], ri, R_HOLD, k) for k in range(6)]
        ch = [hold(c[i], ci, C_HOLD, k) for k in range(6)]
        pb3 = '%d/%d' % ((r[i][2][8] >> 3) & 1, (c[i][2][8] >> 3) & 1)
        pa = '%02X/%02X' % (r[i][2][9], c[i][2][9])
        out.append('  %5.2f | %02X %02X %02X | %02X %02X | %-38s | %-38s | %-7s | %s'
                   % (t,
                      vget(r[i], ri, 0x00BD), vget(r[i], ri, 0x00C0),
                      vget(r[i], ri, 0x00CE),
                      vget(c[i], ci, 0x013E), vget(c[i], ci, 0x013B),
                      '[' + ' '.join('%5d' % x for x in rh) + ']',
                      '[' + ' '.join('%5d' % x for x in ch) + ']',
                      pb3, pa))

    out.append('')
    out.append('=== 2. СКОРОСТЬ СЧЁТА (шаг между сэмплами) ===')
    for name, rows, idx, base in (('R 0x00A0+0', r, ri, R_HOLD),
                                  ('C 0x014C+0', c, ci, C_HOLD)):
        prev = None
        seg = []
        for i in range(n):
            val = hold(rows[i], idx, base, 0)
            t = rows[i][1]
            if prev is not None and val > prev[1] and 4.4 <= t <= 31.0:
                seg.append((t, val - prev[1], (t - prev[0])))
            prev = (t, val)
        if seg:
            dts = [x[2] for x in seg]
            dvs = [x[1] for x in seg]
            out.append('  %s: нарастаний %d, суммарно %d тиков за %.2f c -> %.1f тик/c'
                       % (name, len(seg), sum(dvs), sum(dts), sum(dvs) / sum(dts)))
        else:
            out.append('  %s: счёт не растёт' % name)

    out.append('')
    out.append('=== 3. ПОПАРНОЕ СОВПАДЕНИЕ счётчиков R 0x00A0+4i <-> C 0x014C+4i ===')
    for k in range(6):
        eq = sum(1 for i in range(n) if hold(r[i], ri, R_HOLD, k) == hold(c[i], ci, C_HOLD, k))
        rmax = max(hold(r[i], ri, R_HOLD, k) for i in range(n))
        cmax = max(hold(c[i], ci, C_HOLD, k) for i in range(n))
        rnz = sum(1 for i in range(n) if hold(r[i], ri, R_HOLD, k))
        cnz = sum(1 for i in range(n) if hold(c[i], ci, C_HOLD, k))
        out.append('  idx %d: равно %3d/%d | R max %6d (ненул. %3d) | C max %6d (ненул. %3d)'
                   % (k, eq, n, rmax, rnz, cmax, cnz))
    out.append('  R aux 0x00B8, 0x00BC: max %d, %d | C aux 0x0148 max %d, aux2 0x0144 max %d'
               % (max(u32(bget(r[i], ri, 0x00B8, 4)) for i in range(n)),
                  max(u32(bget(r[i], ri, 0x00BC, 4)) for i in range(n)),
                  max(u32(bget(c[i], ci, 0x0148, 4)) for i in range(n)),
                  max(u32(bget(c[i], ci, 0x0144, 4)) for i in range(n))))

    out.append('')
    out.append('=== 4. ЧТО ЛЕЖИТ В R 0x0213..0x0232 (старый CNT_R=p93) ===')
    seen = set()
    for i in range(n):
        v = bget(r[i], ri, R_CNT_OLD, 32)
        seen.add(bytes(v))
    out.append('  уникальных состояний блока: %d' % len(seen))
    for s in list(seen)[:8]:
        out.append('    %s' % ' '.join('%02X' % x for x in s))
    out.append('  R 0x0221 (биты события кнопки): %s'
               % ' '.join('%02X' % vget(r[i], ri, 0x0221) for i in range(0, min(n, 40), 4)))

    out.append('')
    out.append('=== 5. ИНДИКАЦИЯ: R 0x020B..0x0212 против recon (0x00C4,0x00C3,0x00BD..0x00C2) ===')
    ct = 0
    firstt = None
    for i in range(n):
        rr = bget(r[i], ri, 0x020B, 8)
        cc = [vget(c[i], ci, 0x00C4), vget(c[i], ci, 0x00C3)] + bget(c[i], ci, 0x00BD, 6)
        if bytes(rr) != bytes(cc):
            ct += 1
            if firstt is None:
                firstt = r[i][1]
    out.append('  расхождений %d/%d, первое t=%s' % (ct, n, firstt))

    txt = '\n'.join(out)
    print(txt)
    with open(os.path.join(HERE, 'p99_otchet.txt'), 'w', encoding='utf-8') as f:
        f.write(txt + '\n')
    print('\n-> p99_otchet.txt')


if __name__ == '__main__':
    main()
