# -*- coding: utf-8 -*-
"""P102: ПОТАКТОВАЯ трассировка счётчиков кнопок вокруг НАЖАТИЯ (t=5 c).
Быстрый прогон до START тика (gdb ignore), затем плотная выборка каждый тик.
"""
import os, sys, threading, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import librn as L
import p19_R_vs_recon as P
import p93_btn as B93

HORIZON = float(os.environ.get('P102_H', '6.0'))
START   = int(os.environ.get('P102_START', '4840'))
NSAMP   = int(os.environ.get('P102_NS', '300'))
# (метка, адрес R, адрес recon)
PAIRS = [
    ('R0213/a0', 0x0213, 0x0148),
    ('R0217/a4', 0x0217, 0x0144),
    ('R00A0/h0', 0x00A0, 0x014C),
    ('R00A4/h1', 0x00A4, 0x0150),
    ('R00A8/h2', 0x00A8, 0x0154),
    ('R00AC/h3', 0x00AC, 0x0158),
    ('R00B0/h4', 0x00B0, 0x015C),
    ('R00B4/h5', 0x00B4, 0x0160),
]

def u32(b):
    return int.from_bytes(bytes(b), 'little')

def val(row, tag, addr):
    return u32(P.block(row, tag, addr, 4))

def main():
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON + 3, 0x60, [(5, 8)])
    P.BIN['R']['dumps'] = [(0x00A0, 24), (0x00B8, 16), (0x0213, 32)]
    P.BIN['recon']['dumps'] = [(0x00BD, 16), (0x0144, 32), (0x00A0, 24)]
    P.IDX.clear(); P.build_idx()
    res = {}
    th = []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1360 + i:
                             res.__setitem__(tg, P.run_one(tg, p, NSAMP, 1,
                                                           start=START)))
        t.start(); th.append(t)
    for t in th:
        t.join()
    a, b = res.get('R') or [], res.get('recon') or []
    print('P102: TICK_S=%.6f, проб R=%d C=%d, старт тик %d' % (L.TICK_S, len(a), len(b), START))
    if not a or not b: return
    lines = ['# P102: счётчики кнопок потактово (R против recon), стимул p11_btn.vcd',
             '# TICK_S = %.6f c; быстрый пропуск до тика %d (t=%.3f c), затем каждый тик'
             % (L.TICK_S, START, START * L.TICK_S),
             '# кнопка PA4 = ВЫСОКИЙ уровень с 5.000 c (модель)', '']
    prev = None
    for i in range(min(len(a), len(b))):
        tk = a[i][0]
        pina4 = (a[i][1][9] >> 4) & 1
        rv = [val(a[i], 'R', r) for (_, r, _) in PAIRS]
        cv = [val(b[i], 'recon', c) for (_, _, c) in PAIRS]
        # состояния: R 0x00BD | recon btn_state 0x00BD, sm_state 0x00C6, mode_code 0x00C8
        rb = (P.block(a[i], 'R', 0x00BD, 1))[0]
        cb = (P.block(b[i], 'recon', 0x00BD, 1))[0]
        csm = (P.block(b[i], 'recon', 0x00C6, 1))[0]
        cmc = (P.block(b[i], 'recon', 0x00C8, 1))[0]
        st = (pina4, rb, cb, csm, cmc, tuple(rv))
        mark = ''
        if prev is not None and st != prev:
            d = []
            if pina4 != prev[0]: d.append('PINA4 %d->%d' % (prev[0], pina4))
            if rb != prev[1]: d.append('R00BD %02X->%02X' % (prev[1], rb))
            if cb != prev[2]: d.append('C.btn_state %02X->%02X' % (prev[2], cb))
            if csm != prev[3]: d.append('C.sm %02X->%02X' % (prev[3], csm))
            if cmc != prev[4]: d.append('C.mode %02X->%02X' % (prev[4], cmc))
            for k in range(len(PAIRS)):
                if rv[k] != prev[5][k]:
                    d.append('%s %d->%d' % (PAIRS[k][0], prev[5][k], rv[k]))
            mark = '  << ' + '; '.join(d)
        prev = st
        lines.append('  тик %5d t=%7.4f PINA4=%d R00BD=%02X | R %s | C btn=%02X sm=%02X mc=%02X '
                     'cnt %s%s' % (tk, tk * L.TICK_S, pina4, rb,
                                   ' '.join('%4d' % x for x in rv), cb, csm, cmc,
                                   ' '.join('%4d' % x for x in cv), mark))
    p = os.path.join(L.RDIR, 'p102_cnt_tick.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print('->', p)

if __name__ == '__main__':
    t0 = time.time(); main(); print('wall %.0f c' % (time.time() - t0))
