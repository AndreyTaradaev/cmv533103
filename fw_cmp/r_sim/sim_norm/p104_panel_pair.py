# -*- coding: utf-8 -*-
"""P104: наборное сравнение ОБРАЗА ИНДИКАЦИИ с правильным сопоставлением буферов.

R     : 0x0209 = текущая строка, 0x020B..0x0212 = копия для ISR панели,
        0x00D7..0x00DE = рабочий источник (перезаписывается в ISR развёртки).
recon : 0x00C6 = btn_sm_state (строка), копия для ISR = [0x00C4 lo, 0x00C3 hi,
        0x00BD..0x00C2 btn_state[0..5]], источник = disp_seg @0x011C
        (main.c:2507..2514 — тот же порядок, что в R 0x2B46..).

Тест: собираем МНОЖЕСТВО наблюдаемых пар (строка, 8 байт) у R и у recon.
Если множества совпадают — все расхождения не более чем фазовый сдвиг
развёртки; если у recon есть пара, которой у R нет, — реальное расхождение
содержимого образа.
"""
import os, sys, threading, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import librn as L
import p19_R_vs_recon as P
import p93_btn as B93

HORIZON = float(os.environ.get('P104_H', '9.0'))
START   = int(os.environ.get('P104_START', '7620'))
NSAMP   = int(os.environ.get('P104_NS', '220'))


def main():
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON + 2, 0x60, [(5, 8)])
    P.BIN['R']['dumps'] = [(0x0208, 12), (0x00D7, 8)]
    P.BIN['recon']['dumps'] = [(0x00BD, 10), (0x011C, 8)]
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
    print('P104: проб R=%d C=%d, старт тик %d (t=%.3f c)' % (len(a), len(b), START, START * L.TICK_S))
    if not a or not b:
        return
    # R: 0x0208 -> строка в +1 (0x0209), копия +3..+10 (0x020B..0x0212), src после этого
    rset, rsrcset, rseq = {}, {}, []
    for r in a:
        row = P.block(r, 'R', 0x0209, 1)[0]
        cp = tuple(P.block(r, 'R', 0x020B, 8))
        src = tuple(P.block(r, 'R', 0x00D7, 8))
        rset.setdefault(cp, 0); rset[cp] += 1
        rsrcset.setdefault(src, 0); rsrcset[src] += 1
        rseq.append((r[0], row, cp, src))
    cset, csrcset, cseq = {}, {}, []
    for r in b:
        sm = P.block(r, 'recon', 0x00C6, 1)[0]
        lo = P.block(r, 'recon', 0x00C4, 1)[0]
        hi = P.block(r, 'recon', 0x00C3, 1)[0]
        st = list(P.block(r, 'recon', 0x00BD, 6))
        cp = tuple([lo, hi] + st)
        src = tuple(P.block(r, 'recon', 0x011C, 8))
        cset.setdefault(cp, 0); cset[cp] += 1
        csrcset.setdefault(src, 0); csrcset[src] += 1
        cseq.append((r[0], sm, cp, src))

    def fmt(t8):
        return ' '.join('%02X' % x for x in t8)

    lines = ['# P104: наборное сравнение образа индикации (стимул: PA4 высок 5..8 c)',
             '# R: строка 0x0209; копия для ISR 0x020B..0x0212; источник 0x00D7..0x00DE',
             '# recon: строка btn_sm_state 0x00C6; копия [0x00C4,0x00C3,0x00BD..0x00C2]; источник disp_seg 0x011C',
             '# окно: тики %d..%d (t=%.3f..%.3f c)' % (START, START + NSAMP - 1,
                                                       START * L.TICK_S, (START + NSAMP - 1) * L.TICK_S), '']
    lines.append('----- СТРОКИ (последовательность 0x0209 / btn_sm_state) -----')
    rrows = ''.join('%02X ' % r[1] for r in rseq)
    crows = ''.join('%02X ' % c[1] for c in cseq)
    lines.append('  R : ' + rrows)
    lines.append('  C : ' + crows)

    for tag, rs, cs in (('КОПИЯ для ISR', rset, cset), ('ИСТОЧНИК', rsrcset, csrcset)):
        lines.append('')
        lines.append('----- %s: уникальных 8-байтных значений R=%d, recon=%d -----' % (tag, len(rs), len(cs)))
        only_r = [k for k in rs if k not in cs]
        only_c = [k for k in cs if k not in rs]
        lines.append('  только у R (%d):' % len(only_r))
        for k in only_r:
            lines.append('    %s   x%d' % (fmt(k), rs[k]))
        lines.append('  только у recon (%d):' % len(only_c))
        for k in only_c:
            lines.append('    %s   x%d' % (fmt(k), cs[k]))
        common = [k for k in rs if k in cs]
        lines.append('  общих значений: %d' % len(common))
        for k in common[:8]:
            lines.append('    %s   R x%d / C x%d' % (fmt(k), rs[k], cs[k]))

    # Сдвиг по тикам: ищем смещение o, при котором копии совпадают чаще всего
    lines.append('')
    lines.append('----- ПОИСК ФАЗОВОГО СДВИГА по тикам (копия для ISR) -----')
    for o in range(-6, 7):
        m = tot = 0
        for i in range(max(0, -o), min(len(rseq), len(cseq) - o)):
            tot += 1
            if rseq[i][2] == cseq[i + o][2]:
                m += 1
        lines.append('  смещение %+d: совпало %d из %d' % (o, m, tot))

    # Первые 12 тиков, где копия расходится при выравнивании по строке
    lines.append('')
    lines.append('----- РАСХОЖДЕНИЯ КОПИИ при выравнивании по строке (первые 20) -----')
    shown = 0
    for i in range(len(rseq)):
        tk, rrow, rcp, rsrc = rseq[i]
        # ищем recon-тик с той же строкой в окне +-10 тиков
        best = None
        for j in range(max(0, i - 10), min(len(cseq), i + 11)):
            if cseq[j][1] == rrow:
                if best is None or abs(j - i) < abs(best - i):
                    best = j
        if best is None:
            continue
        if cseq[best][2] != rcp:
            shown += 1
            if shown <= 20:
                lines.append('  тик %5d t=%7.4f стр %02X: R %s | C %s' %
                             (tk, tk * L.TICK_S, rrow, fmt(rcp), fmt(cseq[best][2])))
    lines.append('  всего расхождений копии при выравнивании по строке: %d из %d' % (shown, len(rseq)))

    p = os.path.join(L.RDIR, 'p104_panel_pair.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print('->', p)


if __name__ == '__main__':
    t0 = time.time(); main(); print('wall %.0f c' % (time.time() - t0))
