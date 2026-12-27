# -*- coding: utf-8 -*-
"""P103: тактовый разбор ОБРАЗА ИНДИКАЦИИ после ОТПУСКАНИЯ кнопки (t=8 c).
Сравниваем R 0x020B..0x0212 и R 0x00D7..0x00DE c recon disp_seg[0..7] (0x011C).
"""
import os, sys, threading, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import librn as L
import p19_R_vs_recon as P
import p93_btn as B93

HORIZON = float(os.environ.get('P103_H', '9.0'))
START   = int(os.environ.get('P103_START', '7640'))
NSAMP   = int(os.environ.get('P103_NS', '180'))
ROWS = {0x7F:'R00', 0xBF:'RBF', 0xDF:'RDF', 0xEF:'REF', 0xF7:'RF7',
        0xFB:'RFB', 0xFD:'RFD', 0xFE:'RFE', 0x00:'R00+'}

def main():
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON + 2, 0x60, [(5, 8)])
    P.BIN['R']['dumps'] = [(0x0208, 12), (0x00D7, 8), (0x00BD, 16)]
    P.BIN['recon']['dumps'] = [(0x011C, 8), (0x00BD, 10)]
    P.IDX.clear(); P.build_idx()
    res, th = {}, []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1360 + i:
                             res.__setitem__(tg, P.run_one(tg, p, NSAMP, 1,
                                                           start=START)))
        t.start(); th.append(t)
    for t in th:
        t.join()
    a, b = res.get('R') or [], res.get('recon') or []
    print('P103: проб R=%d C=%d, старт тик %d (t=%.3f c)' % (len(a), len(b), START, START * L.TICK_S))
    if not a or not b: return
    lines = ['# P103: образ индикации после ОТПУСКАНИЯ (стимул: PA4 высок в 5..8 c)',
             '# R: 0x0209=строка, 0x020B..0x0212=образ, 0x00D7..0x00DE=источник',
             '# recon: disp_seg[0..7] @0x011C, btn_scan_lo/hi @0x00C4/0x00C3, btn_state @0x00BD..', '']
    prev = None
    for i in range(min(len(a), len(b))):
        tk = a[i][0]
        rrow = P.block(a[i], 'R', 0x0209, 1)[0]
        rimg = list(P.block(a[i], 'R', 0x020B, 8))
        rsrc = list(P.block(a[i], 'R', 0x00D7, 8))
        cds = list(P.block(b[i], 'recon', 0x011C, 8))
        clo = P.block(b[i], 'recon', 0x00C4, 1)[0]
        chi = P.block(b[i], 'recon', 0x00C3, 1)[0]
        cst = list(P.block(b[i], 'recon', 0x00BD, 6))
        st = (rrow, tuple(rimg), tuple(rsrc), tuple(cds), clo, chi, tuple(cst))
        mark = ''
        if prev is not None and st != prev:
            d = []
            if rrow != prev[0]: d.append('строка %02X->%02X' % (prev[0], rrow))
            for k in range(8):
                if rimg[k] != prev[1][k]: d.append('IMG%d %02X->%02X' % (k, prev[1][k], rimg[k]))
            for k in range(8):
                if rsrc[k] != prev[2][k]: d.append('SRC%d %02X->%02X' % (k, prev[2][k], rsrc[k]))
            for k in range(8):
                if cds[k] != prev[3][k]: d.append('C.ds%d %02X->%02X' % (k, prev[3][k], cds[k]))
            if clo != prev[4]: d.append('C.lo %02X->%02X' % (prev[4], clo))
            if chi != prev[5]: d.append('C.hi %02X->%02X' % (prev[5], chi))
            mark = '  << ' + '; '.join(d[:14])
        prev = st
        if mark or i < 4:
            lines.append('  тик %5d t=%7.4f стр=%02X R %s | R.src %s | C.ds %s | C b7=%s hi=%02X lo=%02X%s'
                         % (tk, tk * L.TICK_S, rrow,
                            ' '.join('%02X' % x for x in rimg),
                            ' '.join('%02X' % x for x in rsrc),
                            ' '.join('%02X' % x for x in cds),
                            ' '.join('%02X' % x for x in cst), chi, clo, mark))
    p = os.path.join(L.RDIR, 'p103_panel_post.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print('->', p)

if __name__ == '__main__':
    t0 = time.time(); main(); print('wall %.0f c' % (time.time() - t0))
