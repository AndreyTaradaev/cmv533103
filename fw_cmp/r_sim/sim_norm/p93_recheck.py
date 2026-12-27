# -*- coding: utf-8 -*-
"""P93-RECHECK: разбор уже снятых логов p93_btn_R.txt / p93_btn_recon.txt
ПРАВИЛЬНЫМИ адресами (из p93_btn.py):
  R:     счётчики кнопок 0x0213 + i*4 (8 x u32), буфер ввода 0x00A0..0x00B7
  recon: btn_aux2_cnt 0x0144, btn_aux_cnt 0x0148, btn_hold_cnt[0..5] 0x014C..
Только чтение готовых файлов, simavr НЕ запускается.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import p19_R_vs_recon as P  # noqa: E402

P.BIN['R']['dumps'] = [(0x00A0, 24), (0x00B0, 49), (0x01B0, 56),
                       (0x0208, 12), (0x01E8, 24), (0x0213, 32)]
P.BIN['recon']['dumps'] = [(0x00A0, 24), (0x00B0, 80), (0x0100, 80),
                           (0x0144, 32)]
P.IDX.clear()
P.build_idx()


def parse(path):
    rows = []
    for line in open(path, encoding='utf-8'):
        if line.startswith('#') or not line.strip():
            continue
        head, rest = line.split('|', 1)
        parts = rest.split('|')
        io_ = [int(x, 16) for x in parts[0].split()]
        bl = [[int(x, 16) for x in b.split()] for b in parts[1:]]
        rows.append((int(head.split()[0]), io_, bl))
    return rows


def u32(b):
    return int.from_bytes(bytes(b), 'little')


def cnts_R(row):
    b = P.block(row, 'R', 0x0213, 32)
    return [u32(b[4 * i:4 * i + 4]) for i in range(8)]


def cnts_C(row):
    b = P.block(row, 'recon', 0x0144, 32)
    hold = [u32(b[8 + 4 * j:12 + 4 * j]) for j in range(6)]
    return hold + [u32(b[4:8]), u32(b[0:4])]


def f(v):
    return '[%s]' % ' '.join('%d' % x for x in v)


def main():
    a = parse(os.path.join(P.L.RDIR, 'p93_btn_R.txt'))
    b = parse(os.path.join(P.L.RDIR, 'p93_btn_recon.txt'))
    n = min(len(a), len(b))
    out = []
    w = out.append
    w('R проб %d, recon проб %d, шаг %.3f c' % (len(a), len(b), P.L.TICK_S * 1))
    w('')
    w('== 1. R: PA4, PORTB(биты), счётчики 0x0213+i*4, буфер 0x00A0 ==')
    prev = None
    for i in range(n):
        tk = a[i][0]
        io = a[i][1]
        r = cnts_R(a[i])
        c = cnts_C(b[i])
        buf = bytes(P.block(a[i], 'R', 0x00A0, 24))
        key = (io[9] & 0x10, io[8], tuple(r))
        if key != prev:
            w('t=%7.2f PINA4=%d PORTB=%02X PINB=%02X | R %s | C %s | buf0A0=%s'
              % (tk * P.L.TICK_S, 1 if (io[9] & 0x10) else 0, io[8], io[6],
                 f(r), f(c), ' '.join('%02X' % v for v in buf[:8])))
            prev = key
    w('')
    w('== 2. R: только изменения счётчиков (эпизоды) ==')
    prev = None
    for i in range(n):
        io = a[i][1]
        r = cnts_R(a[i])
        if r != prev:
            w('t=%7.2f PA4=%d R %s' % (a[i][0] * P.L.TICK_S,
                                       1 if (io[9] & 0x10) else 0, f(r)))
            prev = r
    w('')
    w('== 3. recon: изменения счётчиков и btn_hold_tick(0x012A) ==')
    prev = None
    for i in range(n):
        io = b[i][1]
        c = cnts_C(b[i])
        ht = P.val(b[i], 'recon', 0x012A)
        if (tuple(c), ht) != prev:
            w('t=%7.2f PA4=%d C %s hold_tick=%d' % (b[i][0] * P.L.TICK_S,
                                                    1 if (io[9] & 0x10) else 0,
                                                    f(c), ht))
            prev = (tuple(c), ht)
    w('')
    w('== 4. состояние: R mode_code(0x01F3)/prev(0x01F2)/edge(0x01F4)/test(0x00CF)'
      ' vs recon mode_code(0x00C8)/prev(0x00C7)/edge(0x00CA)/test_timer(0x012C) ==')
    prev = None
    for i in range(n):
        v = (P.val(a[i], 'R', 0x01F3), P.val(a[i], 'R', 0x01F2),
             P.val(a[i], 'R', 0x01F4), P.val(a[i], 'R', 0x00CF),
             P.val(a[i], 'R', 0x00BD), P.val(a[i], 'R', 0x00BC),
             P.val(b[i], 'recon', 0x00C8), P.val(b[i], 'recon', 0x00C7),
             P.val(b[i], 'recon', 0x00CA), P.val(b[i], 'recon', 0x012C),
             P.val(b[i], 'recon', 0x013E), P.val(b[i], 'recon', 0x013F))
        if v != prev:
            w('t=%7.2f R mc=%02X mcprev=%02X edge=%02X test=%02X sf=%02X al=%02X'
              ' | C mc=%02X prev=%02X edge=%02X test=%02X sf=%02X al=%02X'
              % ((a[i][0] * P.L.TICK_S,) + v))
            prev = v
    p = os.path.join(P.L.RDIR, 'p93_recheck.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print('\n'.join(out[:80]))
    print('... всего строк %d -> %s' % (len(out), p))


if __name__ == '__main__':
    main()
