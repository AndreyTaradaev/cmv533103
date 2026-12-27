# -*- coding: utf-8 -*-
"""P37: разбор МИГАНИЯ иконок в disp_seg (быстрый прогон p19 с шагом 10 тиков).

Проверяет:
  1) период переключения бит disp_seg[1] у R и recon (мигание);
  2) полный набор образов disp_seg, встречающийся у каждого;
  3) панель: множество пар (строка -> байт сегментов) у R (0x0209,0x020A) и
     recon (btn_sm_state 0x00C6, btn_adc_mux 0x00C5) -- должно совпадать как
     МНОЖЕСТВО пар, даже если на одном и том же такте строка разная (фаза цикла).

Запуск: python p37_blink_series.py
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TICK_S = 1.04


def parse(path):
    rows = []
    with open(path, encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            p = [x for x in ln.split('|')]
            h = p[0].split()
            tick = int(h[0])
            blocks = [[int(v, 16) for v in blk.split()] for blk in p[2:]]
            rows.append((tick, blocks))
    return rows


def byte(blocks, base, addr):
    """Байт по адресу данных addr, зная раскладку блоков [(base,...)]."""
    for b, arr in blocks:
        if b <= addr < b + len(arr):
            return arr[addr - b]
    return None


def mk(base_addrs):
    def get(blocks, addr):
        for b, arr in zip(base_addrs, blocks):
            if b <= addr < b + len(arr):
                return arr[addr - b]
        return None
    return get


def image(get, blocks, base, n=8):
    return [get(blocks, base + i) for i in range(n)]


def show_series(tag, rows, get, disp_base, panel_row, panel_seg):
    print('\n================ %s ================' % tag)
    imgs = {}
    prev = None
    toggles = {}
    print('  смена образа disp_seg (8 байт) и пары панели:')
    for (tick, blocks) in rows:
        img = image(get, blocks, disp_base)
        row = get(blocks, panel_row)
        seg = get(blocks, panel_seg)
        key = tuple(img)
        imgs[key] = imgs.get(key, 0) + 1
        if key != prev:
            if prev is not None:
                d = ['%02X->%02X' % (prev[i], img[i]) for i in range(8)
                     if prev[i] != img[i]]
                print('    tick %5d t=%6.3f c  %s   (изм: %s)  панель row=%02X seg=%02X'
                      % (tick, tick * TICK_S,
                         ' '.join('%02X' % v for v in img), ', '.join(d), row, seg))
            prev = key
        # события по битам байта 1
        for bit in range(8):
            v = (img[1] >> bit) & 1
            st = toggles.setdefault(bit, [])
            if not st or st[-1][0] != v:
                st.append((v, tick))
    print('\n  уникальных образов: %d' % len(imgs))
    for k, c in sorted(imgs.items(), key=lambda x: -x[1])[:12]:
        print('    %-23s  проб %d' % (' '.join('%02X' % v for v in k), c))
    print('\n  переключения бит disp_seg[1] (период в тиках):')
    for bit in range(8):
        st = toggles.get(bit, [])
        if len(st) < 3:
            continue
        per = [st[i + 1][1] - st[i][1] for i in range(len(st) - 1)]
        print('    бит %d (маска %02X): переключений %d, интервалы: %s'
              % (bit, 1 << bit, len(st) - 1,
                 ' '.join(str(x) for x in per[:24])))


def panel_pairs(rows, get, row_a, seg_a):
    from collections import Counter
    c = Counter()
    order = []
    for (tick, blocks) in rows:
        r = get(blocks, row_a)
        s = get(blocks, seg_a)
        c[(r, s)] += 1
    return c


def main():
    R = parse(os.path.join(HERE, 'p19_R.txt'))
    C = parse(os.path.join(HERE, 'p19_recon.txt'))
    # R блоки: 0x00B0(49), 0x01B0(56), 0x0208(12)
    gR = mk([0x00B0, 0x01B0, 0x0208])
    # recon блоки: 0x00B0(80), 0x0100(80)
    gC = mk([0x00B0, 0x0100])
    print('P37: проб R %d, recon %d, шаг выборки 10 тиков = 10.4 мс'
          % (len(R), len(C)))
    show_series('R', R, gR, 0x00D7, 0x0209, 0x020A)
    show_series('recon', C, gC, 0x011C, 0x00C6, 0x00C5)

    # панель как МНОЖЕСТВО пар
    pr = panel_pairs(R, gR, 0x0209, 0x020A)
    pc = panel_pairs(C, gC, 0x00C6, 0x00C5)
    print('\n================ ПАНЕЛЬ: пары (строка, сегменты) ================')
    print('  R: уникальных пар %d; recon: %d; общих %d'
          % (len(pr), len(pc), len(set(pr) & set(pc))))
    print('  пары R (строка->сегм), по встречаемости:')
    for (r, s), n in sorted(pr.items(), key=lambda x: -x[1]):
        print('    row=%02X seg=%02X   проб %3d   %s'
              % (r, s, n, 'есть у recon' if (r, s) in pc else '<< ТОЛЬКО У R'))
    print('  пары recon, отсутствующие у R:')
    miss = [(k, n) for k, n in pc.items() if k not in pr]
    for (r, s), n in sorted(miss, key=lambda x: -x[1])[:12]:
        print('    row=%02X seg=%02X   проб %d' % (r, s, n))
    if not miss:
        print('    (нет)')
    # фаза цикла строк
    print('\n  фаза цикла строк (что видно на каждом такте, шаг 10 тиков):')
    print('    R    : ' + ' '.join('%02X' % gR(b, 0x0209) for (t, b) in R[:40]))
    print('    recon: ' + ' '.join('%02X' % gC(b, 0x00C6) for (t, b) in C[:40]))


main()
