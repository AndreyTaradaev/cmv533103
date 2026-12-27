# -*- coding: utf-8 -*-
"""P105: ЧТО расходится ДО ветки выбора уставки FRZ (R 0x275C..0x27E2)?

Из P104: у R итоговый образ 0x00D7 = EF (бит4 СБРОШЕН, ветка R 0x27CC =
«0x00C3==3 И [0x00D7]==0»), у recon disp_seg[0] = FF (ветка else main.c:2624).
Значит расходится либо 0x00C3 (уставка FRZ), либо 0x00D7 (источник образа)
ДО этой ветки.

Снимаем в том же окне (после отпускания кнопки PA4):
  R     : 0x00C3 (уставка), 0x00D7..0x00DE (источник), 0x00BF..0x00C2 (флаги),
          0x00CE (2-с блокировка ввода), 0x0221 (periodic_flags)
  recon : 0x0138 frz_temp_set, 0x011C disp_seg, 0x013B..0x0140 (флаги/состояние),
          0x00C8 mode_code, 0x00B0 periodic_flags
Сравниваем МНОЖЕСТВА значений (устойчиво к транзиентам и фазе).
"""
import os, sys, threading, time
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import librn as L
import p19_R_vs_recon as P
import p93_btn as B93

HORIZON = float(os.environ.get('P105_H', '9.0'))
START   = int(os.environ.get('P105_START', '7620'))
NSAMP   = int(os.environ.get('P105_NS', '220'))

R_FIELDS = [('BF..C2 флаги', 0x00BF, 4),
            ('C3 уставка FRZ', 0x00C3, 1),
            ('CE блок.ввода', 0x00CE, 1),
            ('D7..DE источник', 0x00D7, 8),
            ('0221 periodic', 0x0221, 1)]
C_FIELDS = [('0138 frz_temp_set', 0x0138, 1), ('011C disp_seg', 0x011C, 8),
            ('013B..013F флаги', 0x013B, 5), ('0137 frz_temp_val', 0x0137, 1),
            ('00C8 mode_code', 0x00C8, 1), ('00B0 periodic', 0x00B0, 1),
            ('00C6 sm_state', 0x00C6, 1)]


def rng(r, tag, base, n):
    return tuple(P.block(r, tag, base, n))


def sethist(vals, label, lines):
    c = {}
    for v in vals:
        c.setdefault(v, 0); c[v] += 1
    lines.append('  %-22s уникальных %d:' % (label, len(c)))
    for v, k in sorted(c.items(), key=lambda kv: -kv[1])[:12]:
        lines.append('      %-28s x%d' % (' '.join('%02X' % x for x in v), k))


def main():
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON + 2, 0x60, [(5, 8)])
    P.BIN['R']['dumps'] = [(0x00BF, 0x15), (0x00D7, 8), (0x0221, 1)]
    P.BIN['recon']['dumps'] = [(0x0137, 9), (0x00B0, 1), (0x00C6, 3), (0x011C, 8)]
    P.IDX.clear(); P.build_idx()
    res, th = {}, []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1360 + i:
                             res.__setitem__(tg, P.run_one(tg, p, NSAMP, 1, start=START)))
        t.start(); th.append(t)
    for t in th:
        t.join()
    a, b = res.get('R') or [], res.get('recon') or []
    print('P105: проб R=%d C=%d, окно t=%.3f..%.3f c' % (len(a), len(b),
          START * L.TICK_S, (START + NSAMP - 1) * L.TICK_S))
    if not a or not b:
        return
    lines = ['# P105: предыстория ветки уставки FRZ (R 0x275C..0x27E2), стимул PA4 высок 5..8 c',
             '# окно тики %d..%d (t=%.3f..%.3f c)' % (START, START + NSAMP - 1,
                                                       START * L.TICK_S, (START + NSAMP - 1) * L.TICK_S),
             '',
             '===== МНОЖЕСТВА ЗНАЧЕНИЙ =====']
    for name, base, n in R_FIELDS:
        sethist([rng(r, 'R', base, n) for r in a], 'R ' + name, lines)
    lines.append('')
    for name, base, n in C_FIELDS:
        sethist([rng(r, 'recon', base, n) for r in b], 'C ' + name, lines)

    lines.append('')
    lines.append('===== ПОТАКТОВО (первые 40 тиков окна) =====')
    for i in range(min(40, len(a), len(b))):
        ra, rb = a[i], b[i]
        lines.append('  t=%7.4f | R уст=%02X src=%s CE=%02X 0221=%02X | C уст=%02X ds=%s mode=%02X per=%02X sm=%02X' % (
            ra[0] * L.TICK_S,
            rng(ra, 'R', 0x00C3, 1)[0], ' '.join('%02X' % x for x in rng(ra, 'R', 0x00D7, 8)),
            rng(ra, 'R', 0x00CE, 1)[0], rng(ra, 'R', 0x0221, 1)[0],
            rng(rb, 'recon', 0x0138, 1)[0], ' '.join('%02X' % x for x in rng(rb, 'recon', 0x011C, 8)),
            rng(rb, 'recon', 0x00C8, 1)[0], rng(rb, 'recon', 0x00B0, 1)[0],
            rng(rb, 'recon', 0x00C6, 1)[0]))
    p = os.path.join(L.RDIR, 'p105_frz_probe.txt')
    open(p, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print('->', p)


if __name__ == '__main__':
    t0 = time.time(); main(); print('wall %.0f c' % (time.time() - t0))
