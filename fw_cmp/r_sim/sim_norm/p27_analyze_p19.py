# -*- coding: utf-8 -*-
"""P27: разбор результатов p19 (R против реконструкции в simavr).

Читает p19_R.txt / p19_recon.txt (новый формат: заголовок + строки
"tick t_s | IOx12 | B0 | B1 [| B2]") и печатает:
  A. точную битовую картину расхождений GPIO (какие биты каких портов);
  B. поканально датчики (R 0x00C5..0x00C8 <-> recon 0x0101..0x0104);
  C. образ индикации (R 0x00D7..0x00DE <-> recon 0x011C..0x0123);
  D. панельную пару (R 0x0209/0x020A <-> recon 0x00C6/0x00C5);
  E. прочие переменные по таблице MAP.
Только ASCII в выводе (PowerShell-консоль).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RDIR = os.path.dirname(HERE) if os.path.basename(HERE) != 'sim_norm' else HERE
RDIR = os.path.join(r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12',
                    'fw_cmp', 'r_sim', 'sim_norm')

PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']
TICK_S = 65.0 * 64.0 / 4000000.0            # 1.04 мс


def load(path):
    rows = []
    with open(path, encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith('#'):
                continue
            parts = [p.strip() for p in line.split('|')]
            tick = int(parts[0].split()[0])
            io = [int(x, 16) for x in parts[1].split()]
            blocks = [[int(x, 16) for x in b.split()] for b in parts[2:]]
            rows.append((tick, io, blocks))
    return rows


# базы блоков дампа (как в p19)
BASE = {'R': [0x00B0, 0x01B0, 0x0208], 'recon': [0x00B0, 0x0100]}


def rd(row, tag, addr):
    for k, b in enumerate(BASE[tag]):
        if addr < b or addr >= b + len(row[2][k]):
            continue
        return row[2][k][addr - b]
    return None


def rdb(row, tag, addr, n):
    return [rd(row, tag, addr + i) for i in range(n)]


VARS = [('sensor_c5', 0x00C5, 0x0101), ('sensor_c6', 0x00C6, 0x0102),
        ('sensor_c7', 0x00C7, 0x0103), ('sensor_c8', 0x00C8, 0x0104),
        ('state_flags', 0x00BD, 0x013E), ('sensor_status', 0x00C0, 0x013B),
        ('ff_temp_set', 0x00C1, 0x013A), ('ff_temp_val', 0x00C2, 0x0139),
        ('frz_temp_set', 0x00C3, 0x0138), ('frz_temp_val', 0x00C4, 0x0137),
        ('defrost_retry', 0x00CB, 0x0130), ('cfg_val_19', 0x00CC, 0x012F),
        ('defrost_cnt', 0x00CD, 0x012E), ('mode_state', 0x00CE, 0x00F2),
        ('alarm_flags', 0x00CF, 0x013F)]


def hx(v):
    return '--' if v is None else '%02X' % v


def main():
    a = load(os.path.join(RDIR, 'p19_R.txt'))
    b = load(os.path.join(RDIR, 'p19_recon.txt'))
    n = min(len(a), len(b))
    out = []
    out.append('P27: разбор p19. R строк %d, recon строк %d, сравнено %d '
               '(окно %.0f c)' % (len(a), len(b), n, n * 1000 * TICK_S))

    # ---------------- A. GPIO по битам ----------------
    out.append('')
    out.append('===== A. GPIO: ЧТО именно расходится (по битам) =====')
    bitcnt = {}
    badio = 0
    for i in range(n):
        diff = [x ^ y for x, y in zip(a[i][1], b[i][1])]
        if any(diff):
            badio += 1
            for k, d in enumerate(diff):
                if d:
                    for bit in range(8):
                        if d & (1 << bit):
                            bitcnt[(PORTN[k], bit)] = bitcnt.get((PORTN[k], bit), 0) + 1
    out.append('  проб с расхождением GPIO: %d из %d' % (badio, n))
    for (port, bit), c in sorted(bitcnt.items()):
        out.append('    %-6s бит %d (маска 0x%02X): %d проб' % (port, bit, 1 << bit, c))
    # первый и последний случай
    first = next((i for i in range(n) if a[i][1] != b[i][1]), None)
    if first is not None:
        out.append('  первое расхождение: t=%.2f c  R[%s] recon[%s]'
                   % (a[first][0] * TICK_S,
                      ' '.join('%02X' % v for v in a[first][1]),
                      ' '.join('%02X' % v for v in b[first][1])))

    # ---------------- B. датчики ----------------
    out.append('')
    out.append('===== B. ДАТЧИКИ (R 0x00C5..C8 <-> recon 0x0101..0104) =====')
    for nm, ra, ca in VARS[:4]:
        cnt = 0
        f = None
        for i in range(n):
            if rd(a[i], 'R', ra) != rd(b[i], 'recon', ca):
                cnt += 1
                if f is None:
                    f = i
        s = '  %-9s R@%04X recon@%04X: расхождений %3d из %d' % (nm, ra, ca, cnt, n)
        if f is not None:
            s += ' | первое t=%.2f c (R=%s recon=%s)' % (
                a[f][0] * TICK_S, hx(rd(a[f], 'R', ra)), hx(rd(b[f], 'recon', ca)))
        out.append(s)
    out.append('  динамика (каждая 10-я проба, R|recon):')
    for i in range(0, n, 10):
        out.append('    t=%7.2f  d1 %s|%s  d2 %s|%s  d3 %s|%s  d4 %s|%s'
                   % (a[i][0] * TICK_S,
                      hx(rd(a[i], 'R', 0xC5)), hx(rd(b[i], 'recon', 0x101)),
                      hx(rd(a[i], 'R', 0xC6)), hx(rd(b[i], 'recon', 0x102)),
                      hx(rd(a[i], 'R', 0xC7)), hx(rd(b[i], 'recon', 0x103)),
                      hx(rd(a[i], 'R', 0xC8)), hx(rd(b[i], 'recon', 0x104))))

    # ---------------- C. образ индикации ----------------
    out.append('')
    out.append('===== C. ОБРАЗ ИНДИКАЦИИ (R 0x00D7..DE <-> recon 0x011C..23) =====')
    cnt = 0
    f = None
    for i in range(n):
        if rdb(a[i], 'R', 0x00D7, 8) != rdb(b[i], 'recon', 0x011C, 8):
            cnt += 1
            if f is None:
                f = i
    out.append('  расхождений %d из %d%s' % (cnt, n,
               '' if f is None else ' | первое t=%.2f c' % (a[f][0] * TICK_S)))
    out.append('  смена образа у R:')
    prev = None
    for i in range(n):
        cur = rdb(a[i], 'R', 0x00D7, 8)
        if cur != prev:
            out.append('    t=%7.2f  R  %s   recon %s'
                       % (a[i][0] * TICK_S, ' '.join(hx(v) for v in cur),
                          ' '.join(hx(v) for v in rdb(b[i], 'recon', 0x011C, 8))))
            prev = cur

    # ---------------- D. панельная пара ----------------
    out.append('')
    out.append('===== D. ПАНЕЛЬ: R(0x0209,0x020A) <-> recon(0x00C6,0x00C5) =====')
    cnt = 0
    f = None
    for i in range(n):
        pa = (rd(a[i], 'R', 0x0209), rd(a[i], 'R', 0x020A))
        pb = (rd(b[i], 'recon', 0x00C6), rd(b[i], 'recon', 0x00C5))
        if pa != pb:
            cnt += 1
            if f is None:
                f = i
    out.append('  расхождений %d из %d%s' % (cnt, n,
               '' if f is None else ' | первое t=%.2f c' % (a[f][0] * TICK_S)))

    # ---------------- E. переменные ----------------
    out.append('')
    out.append('===== E. ПЕРЕМЕННЫЕ (таблица MAP) =====')
    for nm, ra, ca in VARS[4:]:
        cnt = 0
        f = None
        for i in range(n):
            if rd(a[i], 'R', ra) != rd(b[i], 'recon', ca):
                cnt += 1
                if f is None:
                    f = i
        s = '  %-14s R@%04X recon@%04X: расхождений %3d из %d' % (nm, ra, ca, cnt, n)
        if f is not None:
            s += ' | первое t=%.2f c (R=%s recon=%s)' % (
                a[f][0] * TICK_S, hx(rd(a[f], 'R', ra)), hx(rd(b[f], 'recon', ca)))
        out.append(s)

    txt = '\n'.join(out) + '\n'
    p = os.path.join(RDIR, 'p27_ANALIZ_p19.txt')
    with open(p, 'w', encoding='utf-8') as f2:
        f2.write(txt)
    print(txt.encode('ascii', 'replace').decode('ascii'))
    print('-> %s' % p)


main()
