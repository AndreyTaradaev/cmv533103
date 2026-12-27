# -*- coding: utf-8 -*-
"""P100: разбор уже сохранённых дампов p19_btn_R.txt / p19_btn_recon.txt —
флаги, гейтящие счётчики удержания кнопок.

Вопрос: почему у R растут 0x00A0..0x00AC (idx 0..3), а у recon — idx 4/5.

Гейт (main.c button_scan_poll, R 0x31E0..0x32AA):
    flg = (state_flags & 0x02) || (sensor_status & 0x08)
    idx<4: инкремент при !flg ; idx>=4: при flg
  R   : state_flags = R 0x00BD, sensor_status = R 0x00C0
  recon: state_flags = 0x013E, sensor_status = 0x013B

Плюс печатаем:
  R 0x00BF (service_flags) — в R edge-хендлер 0x2522 ИНВЕРТИРУЕТ 0x00BD.1
      только если 0x00BF.0 == 0 (R 0x2548: sbrc 0x00BF,0 -> прыжок мимо инверсии);
  R 0x01F4 (edge-флаги кнопок) / R 0x0221 (periodic: бит2 гейтит «пик»);
  recon 0x013C (service_flags), 0x00CA (btn_edge_flags), 0x00B0 (periodic_flags),
  0x00C9 (btn_latch_flags), 0x00B3 (start_delay_15).
"""
import os
import sys

try:
    sys.stdout.reconfigure(encoding='utf-8', errors='replace')
except Exception:                                            # noqa: BLE001
    pass

HERE = os.path.dirname(os.path.abspath(__file__))

R_BLOCKS = [(0x00A0, 24), (0x00B0, 49), (0x01B0, 56), (0x0208, 12),
            (0x01E8, 24), (0x0213, 32)]
C_BLOCKS = [(0x00A0, 24), (0x00B0, 80), (0x0100, 80), (0x0144, 32)]
R_HOLD = [0x00A0 + 4 * i for i in range(6)]
C_HOLD = [0x014C + 4 * i for i in range(6)]


def u32(b):
    return int.from_bytes(bytes(b), 'little')


def load(path, blocks):
    idx = {}
    for k, (a, n) in enumerate(blocks):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    rows = []
    for ln in open(path, encoding='utf-8'):
        if ln.startswith('#') or not ln.strip():
            continue
        p = ln.split('|')
        h = p[0].split()
        io = [int(x, 16) for x in p[1].split()]
        bl = [[int(x, 16) for x in q.split()] for q in p[2:]]
        rows.append((int(h[0]), float(h[1]), io, bl))
    return rows, idx


def g(row, idx, a, n=1):
    k, off = idx[a]
    return row[3][k][off:off + n]


def v(row, idx, a):
    return g(row, idx, a, 1)[0]


def h32(row, idx, base, i):
    return u32(g(row, idx, base[i], 4))


def main():
    r, ri = load(os.path.join(HERE, 'p19_btn_R.txt'), R_BLOCKS)
    c, ci = load(os.path.join(HERE, 'p19_btn_recon.txt'), C_BLOCKS)
    n = min(len(r), len(c))

    out = []
    out.append('=== A. ФЛАГИ-ГЕЙТЫ (окна нажатий PA4) ===')
    out.append('  t    | R: BF 0x01F4 0221 BD CE | C: BF(013C) 013E 013B CA B0 C9 B3 '
               '|    R cnt0 cnt4 |    C cnt0 cnt4')
    for i in range(n):
        t = r[i][1]
        if not (4.4 <= t <= 8.9 or 14.3 <= t <= 17.6 or 24.3 <= t <= 26.6
                or 39.4 <= t <= 42.0):
            continue
        rf = (v(r[i], ri, 0x00BF), v(r[i], ri, 0x01F4), v(r[i], ri, 0x0221),
              v(r[i], ri, 0x00BD), v(r[i], ri, 0x00CE))
        cf = (v(c[i], ci, 0x013C), v(c[i], ci, 0x013E), v(c[i], ci, 0x013B),
              v(c[i], ci, 0x00CA), v(c[i], ci, 0x00B0), v(c[i], ci, 0x00C9),
              v(c[i], ci, 0x00B3))
        out.append('  %5.2f | R %02X %02X %02X %02X %02X | C %02X %02X %02X %02X '
                   '%02X %02X %02X | %6d %6d | %6d %6d'
                   % (t, rf[0], rf[1], rf[2], rf[3], rf[4],
                      cf[0], cf[1], cf[2], cf[3], cf[4], cf[5], cf[6],
                      h32(r[i], ri, R_HOLD, 0), h32(r[i], ri, R_HOLD, 4),
                      h32(c[i], ci, C_HOLD, 0), h32(c[i], ci, C_HOLD, 4)))

    out.append('')
    out.append('=== B. ЧТО МЕНЯЛОСЬ У R (все отличия подряд, окно 4..9 c) ===')
    prev = None
    for i in range(n):
        t = r[i][1]
        if not (4.0 <= t <= 9.2):
            continue
        cur = (v(r[i], ri, 0x00BF), v(r[i], ri, 0x01F4), v(r[i], ri, 0x0221),
               v(r[i], ri, 0x00BD), v(r[i], ri, 0x00CE), r[i][2][8])
        if cur != prev:
            out.append('  %5.2f  BF=%02X 01F4=%02X 0221=%02X BD=%02X CE=%02X PORTB=%02X'
                       % (t, cur[0], cur[1], cur[2], cur[3], cur[4], cur[5]))
            prev = cur

    out.append('')
    out.append('=== C. ЧТО МЕНЯЛОСЬ У recon (окно 4..9 c) ===')
    prev = None
    for i in range(n):
        t = r[i][1]
        if not (4.0 <= t <= 9.2):
            continue
        cur = (v(c[i], ci, 0x013C), v(c[i], ci, 0x013E), v(c[i], ci, 0x013B),
               v(c[i], ci, 0x00CA), v(c[i], ci, 0x00B0), v(c[i], ci, 0x00B3),
               c[i][2][8])
        if cur != prev:
            out.append('  %5.2f  BF=%02X 013E=%02X 013B=%02X CA=%02X B0=%02X B3=%02X PORTB=%02X'
                       % (t, cur[0], cur[1], cur[2], cur[3], cur[4], cur[5], cur[6]))
            prev = cur

    txt = '\n'.join(out)
    print(txt)
    with open(os.path.join(HERE, 'p100_flags.txt'), 'w', encoding='utf-8') as f:
        f.write(txt + '\n')
    print('\n-> p100_flags.txt')


if __name__ == '__main__':
    main()
