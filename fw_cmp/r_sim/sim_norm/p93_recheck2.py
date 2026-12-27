# -*- coding: utf-8 -*-
"""P93-RECHECK-2: разбор УЖЕ снятых логов p19_btn_R.txt / p19_btn_recon.txt
(полный дамп из прогона p93) -- без запуска simavr.

Вопросы:
  1) где у R реально лежат счётчики кнопок: 0x00A0..0x00AF и/или 0x0213?
  2) поведение буззера R: 0x01FC(on) 0x01FD(off) 0x01FE 0x01FF repeats=0x0200,
     TCCR0 прочитать нельзя (не в дампе), но видно, живут ли счётчики;
  3) 2-секундная блокировка R 0x00CE и обнуление буфера 0x00A0..0x00B7;
  4) recon: beep_repeats 0x00A8, beep_on/off_cnt 0x00AC/0x00AB, btn_hold_tick 0x012A.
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
        bl = [[int(x, 16) for x in t.split()] for t in parts[1:]]
        rows.append((int(head.split()[0]), io_, bl))
    return rows


def u32(b):
    return int.from_bytes(bytes(b), 'little')


def V(row, tag, addr):
    """Значение байта; -1, если адрес не попал в дамп (не все байты сняты)."""
    try:
        return P.val(row, tag, addr)
    except KeyError:
        return -1


def main():
    a = parse(os.path.join(P.L.RDIR, 'p19_btn_R.txt'))
    b = parse(os.path.join(P.L.RDIR, 'p19_btn_recon.txt'))
    out = []
    w = out.append
    w('== 1. R: 0x00A0..0x00AF (4x u32) ПРОТИВ 0x0213..0x021A (2x u32) ==')
    for i in range(0, len(a), 40):
        r = a[i]
        b_a0 = bytes(P.block(r, 'R', 0x00A0, 16))
        b_21 = bytes(P.block(r, 'R', 0x0213, 16))
        w('t=%7.2f  00A0=%s  0213=%s' % (
            r[0] * P.L.TICK_S,
            ' '.join('%02X' % v for v in b_a0),
            ' '.join('%02X' % v for v in b_21)))
    w('')
    w('== 2. R: буззер/таймеры/блокировка по изменениям ==')
    w('     t     | 00CE | 01FC 01FD 01FE 01FF 0200 | 01F2 01F3 01F4 | 00BC 00BD 00BF | PORTB')
    prev = None
    for r in a:
        v = (V(r, 'R', 0x00CE), V(r, 'R', 0x01FC), V(r, 'R', 0x01FD),
             V(r, 'R', 0x01FE), V(r, 'R', 0x01FF), V(r, 'R', 0x0200),
             V(r, 'R', 0x01F2), V(r, 'R', 0x01F3), V(r, 'R', 0x01F4),
             V(r, 'R', 0x00BC), V(r, 'R', 0x00BD), V(r, 'R', 0x00BF),
             r[1][8])
        if v != prev:
            w('  %7.2f |  %02X  | %02X %02X %02X %02X %02X | %02X %02X %02X | %02X %02X %02X | %02X'
              % ((r[0] * P.L.TICK_S,) + v))
            prev = v
    w('')
    w('== 3. recon: буззер/счётчики по изменениям ==')
    w('     t     | beep: 00A8 reps, 00AB off, 00AC on, 00B1 buzzer_timer | '
      '00AF scan_enable | hold_tick 012A | hold[0..5] 014C | PORTB')
    prev = None
    for r in b:
        hold = [u32(bytes(P.block(r, 'recon', 0x014C + 4 * j, 4)))
                for j in range(6)]
        v = (V(r, 'recon', 0x00A8), V(r, 'recon', 0x00AB),
             V(r, 'recon', 0x00AC), V(r, 'recon', 0x00B1),
             V(r, 'recon', 0x00AF), V(r, 'recon', 0x012A),
             tuple(hold), r[1][8])
        if v != prev:
            w('  %7.2f | reps=%d off=%d on=%d btmr=%d | scanen=%02X | tick=%d | %s | %02X'
              % ((r[0] * P.L.TICK_S,) + v[:4] + (v[4], v[5],
                 ' '.join('%d' % x for x in v[6]), v[7])))
            prev = v
    p = os.path.join(P.L.RDIR, 'p93_recheck2.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    txt = '\n'.join(out)

    def grab(a_, b_, name):
        i0 = txt.index(a_)
        i1 = txt.index(b_) if b_ else len(txt)
        print('\n'.join(txt[i0:i1].splitlines()[:40]))
    grab('== 1.', '== 2.', None)
    grab('== 2.', '== 3.', None)
    grab('== 3.', None, None)
    print('\nвсего строк %d -> %s' % (len(out), p))


if __name__ == '__main__':
    main()
