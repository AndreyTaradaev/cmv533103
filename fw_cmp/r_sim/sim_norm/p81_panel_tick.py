# -*- coding: utf-8 -*-
"""P81: тактовое (step=1) сравнение ПАРЫ ПАНЕЛИ (строка/сегменты) у R и recon.

Проверяем гипотезу: расхождение раздела C отчёта p19 -- артефакт алиасинга выборки
(шаг 1000/260 тиков не кратен 9-тактному циклу строк), а не разница поведения.
Здесь берём 48 ПОДРЯД идущих входов в ISR (step=1) сразу после сброса и ищем
постоянный сдвиг фаз, при котором последовательности строк совпадают.

Запуск: python p81_panel_tick.py [ticks=48]
"""
import os
import re
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402

RECON_ELF = os.path.join(L.ROOT, 'main.elf')
VCD_TAG = 'all'
if not os.path.exists(os.path.join(L.RDIR, 'p11_%s.vcd' % VCD_TAG)):
    P.make_vcd(VCD_TAG, os.path.join(L.RDIR, 'p11_%s.vcd' % VCD_TAG))


def recon_isr():
    nm = (r'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools'
          r'\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin\avr-nm.exe')
    import subprocess
    out = subprocess.check_output([nm, '-n', RECON_ELF], text=True)
    for line in out.splitlines():
        if line.endswith('__vector_4'):
            return int(line.split()[0], 16)
    raise RuntimeError('__vector_4 не найден')


BIN = {
    'R': dict(hex=L.HEX, elf=L.ELF, isr=L.ISR_ENTRY,
              dumps=[(0x00B0, 49), (0x01B0, 56), (0x0208, 12)]),
    'recon': dict(hex=RECON_ELF, elf=RECON_ELF, isr=recon_isr(),
                  dumps=[(0x00B0, 80), (0x0100, 80)]),
}
IDX = {}
for tag, spec in BIN.items():
    m = {}
    for k, (a, n) in enumerate(spec['dumps']):
        for x in range(a, a + n):
            m[x] = (k, x - a)
    IDX[tag] = m


def val(row, tag, addr):
    k, off = IDX[tag][addr]
    return row[2][k][off]


def hb(g, addr):
    txt = g.cmd('hbreak *0x%04x' % addr)
    m = re.search(r'[Bb]reakpoint (\d+)', txt)
    return int(m.group(1)) if m else None


def run_one(tag, port, nticks):
    spec = BIN[tag]
    logp = os.path.join(L.RDIR, 'p81_%s.log' % tag)
    sim = L.Sim(in_vcd=os.path.join(L.RDIR, 'p11_%s.vcd' % VCD_TAG), out_vcd=None,
                port=port, verbose=0, hexpath=spec['hex'], logpath=logp, wait=1.5)
    rows = []
    note = ''
    t0 = time.time()
    try:
        g = L.Gdb(port=port, elf=spec['elf'], wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-200:])
        bp = hb(g, spec['isr'])
        for _i in range(nticks):
            out = g.cmd('continue', timeout=60)
            if ('Breakpoint %d' % bp) not in out:
                note += ' | анкер не сработал на тике %d' % (len(rows) + 1)
                break
            io = g.dump(0x30, 12)
            blocks = [g.dump(a, n) for (a, n) in spec['dumps']]
            rows.append((len(rows) + 1, io, blocks))
        g.quit()
    except Exception as e:                                        # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    print('   %-5s: тиков %d, wall %.0f c | %s' % (tag, len(rows), time.time() - t0, note or 'OK'))
    sys.stdout.flush()
    return rows


def seq(rows, tag, addr):
    return [val(r, tag, addr) for r in rows]


def best_shift(a, b):
    """Возвращает список (shift, matches, total) для сдвига recon относительно R."""
    res = []
    n = min(len(a), len(b))
    for sh in range(-12, 13):
        cnt = tot = 0
        for i in range(n):
            j = i + sh
            if 0 <= j < n:
                tot += 1
                if a[i] == b[j]:
                    cnt += 1
        res.append((sh, cnt, tot))
    return res


def main():
    nticks = int(sys.argv[1]) if len(sys.argv) > 1 else 48
    print('P81: тактовый снимок панели, тиков=%d' % nticks)
    res = {}
    th = []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1250 + i:
                             res.__setitem__(tg, run_one(tg, p, nticks)))
        t.start()
        th.append(t)
    for t in th:
        t.join()
    a, b = res['R'], res['recon']

    # адреса: R строка 0x0209, сегменты 0x020A (и байты вокруг), recon строка 0x00C6, сегм 0x00C5
    print('\n== последовательности по тикам ==')
    print('tick |  R row(0209) seg(020A) img0..2 | recon row(00C6) seg(00C5) img0..2')
    for i in range(min(len(a), len(b))):
        print('%4d | %02X %02X  %02X %02X %02X | %02X %02X  %02X %02X %02X'
              % (a[i][0],
                 val(a[i], 'R', 0x0209), val(a[i], 'R', 0x020A),
                 val(a[i], 'R', 0x00D7), val(a[i], 'R', 0x00D8), val(a[i], 'R', 0x00D9),
                 val(b[i], 'recon', 0x00C6), val(b[i], 'recon', 0x00C5),
                 val(b[i], 'recon', 0x011C), val(b[i], 'recon', 0x011D),
                 val(b[i], 'recon', 0x011E)))

    rowsR = seq(a, 'R', 0x0209)
    rowsC = seq(b, 'recon', 0x00C6)
    segR = seq(a, 'R', 0x020A)
    segC = seq(b, 'recon', 0x00C5)

    print('\n== поиск постоянного сдвига ==')
    print(' строки  (R 0209 vs recon 00C6):')
    for sh, c, t in best_shift(rowsR, rowsC):
        if c == t and t > 4:
            print('   shift %+d: %d/%d (точное совпадение)' % (sh, c, t))
    print(' сегменты(R 020A vs recon 00C5):')
    for sh, c, t in best_shift(segR, segC):
        if c == t and t > 4:
            print('   shift %+d: %d/%d (точное совпадение)' % (sh, c, t))
    print(' лучшие (не 100%%):')
    for nm, x, y in (('row', rowsR, rowsC), ('seg', segR, segC)):
        bb = sorted(best_shift(x, y), key=lambda v: -v[1])[:3]
        print('   %s: %s' % (nm, ', '.join('sh%+d %d/%d' % v for v in bb)))

    # согласованность пары: для каждого тика R ищем, какой тик recon даёт ту же строку
    print('\n== пара (строка->сегмент) как отображение ==')
    mr = {}
    for i in range(len(a)):
        mr.setdefault(rowsR[i], []).append(segR[i])
    mc = {}
    for i in range(len(b)):
        mc.setdefault(rowsC[i], []).append(segC[i])
    for k in sorted(set(list(mr.keys()) + list(mc.keys()))):
        print('   row %02X: R seg %-12s | recon seg %s'
              % (k, ' '.join('%02X' % v for v in sorted(set(mr.get(k, [])))) or '-',
                 ' '.join('%02X' % v for v in sorted(set(mc.get(k, [])))) or '-'))


main()
