# -*- coding: utf-8 -*-
"""P83: статистика по образам индикации и паре панели из УЖЕ СНЯТЫХ дампов p19
(перезапуск симуляций не нужен).

Зачем. Потактовое сравнение образа в p19 дало 60/200 расхождений, но каждое --
это переключение ОДНОГО бита (d[1]: 0D <-> 0F <-> 1F, d[2]: 1E <-> 1F), т.е.
переходное состояние пересборки образа. Здесь проверяем строго:
  (1) репертуар: какие ЗНАЧЕНИЯ вообще встречаются в каждом байте у R и у recon;
  (2) распределение (доли) значений -- различает "мигание с иной скважностью";
  (3) сравнение ЦЕЛЫХ образов как строк: сколько строк recon не встречается
      в репертуаре R и наоборот (это и есть "расхождение по существу").

Разметка дампов (подтверждена p70):
  R:     B0 = 0x00B0..0x00E0 (49), B1 = 0x01B0..0x01E7 (56), B2 = 0x0208..0x0213 (12)
  recon: B0 = 0x00B0..0x00FF (80), B1 = 0x0100..0x014F (80)
  образ: R 0x00D7..0x00DE, recon 0x011C..0x0123
  панель: R (строка 0x0209, сегменты 0x020A), recon (btn_sm_state 0x00C6, btn_adc_mux 0x00C5)

Запуск: python p83_img_stats.py [p19_R.txt p19_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RDIR = HERE


def parse(path):
    """-> [(tick, t_s, io[12], blocks[[..],..])]"""
    rows = []
    with open(path, encoding='utf-8') as f:
        for ln in f:
            ln = ln.strip()
            if not ln or ln.startswith('#'):
                continue
            parts = [p.strip() for p in ln.split('|')]
            if len(parts) < 3:
                continue
            hd = parts[0].split()
            tick, ts = int(hd[0]), float(hd[1])
            io = [int(x, 16) for x in parts[1].split()]
            blocks = [[int(x, 16) for x in b.split()] for b in parts[2:]]
            rows.append((tick, ts, io, blocks))
    return rows


def get(row, cells):
    """cells: список (block_index, offset) -> байты."""
    return tuple(row[3][k][o] for (k, o) in cells)


IMG_R = [(0, 0x27 + i) for i in range(8)]                    # 0x00D7..0x00DE
IMG_C = [(1, 0x1C + i) for i in range(8)]                    # 0x011C..0x0123
ROW_R, SEG_R = (2, 1), (2, 2)                                # 0x0209, 0x020A
ROW_C, SEG_C = (0, 0x16), (0, 0x15)                          # 0x00C6, 0x00C5


def main():
    fa = sys.argv[1] if len(sys.argv) > 1 else os.path.join(RDIR, 'p19_R.txt')
    fb = sys.argv[2] if len(sys.argv) > 2 else os.path.join(RDIR, 'p19_recon.txt')
    a, b = parse(fa), parse(fb)
    n = min(len(a), len(b))
    print('P83: R %s (%d строк) vs recon %s (%d строк), сравниваем %d'
          % (os.path.basename(fa), len(a), os.path.basename(fb), len(b), n))

    img_a = [get(r, IMG_R) for r in a[:n]]
    img_b = [get(r, IMG_C) for r in b[:n]]

    print('\n== 1/2. ПОБАЙТОВО: репертуар и доли (R | recon) ==')
    bad = 0
    for i in range(8):
        ca, cb = {}, {}
        for s in img_a:
            ca[s[i]] = ca.get(s[i], 0) + 1
        for s in img_b:
            cb[s[i]] = cb.get(s[i], 0) + 1
        extra = sorted(set(cb) - set(ca))
        if extra:
            bad += 1
        fa_ = ' '.join('%02X:%d(%.0f%%)' % (v, c, 100.0 * c / n)
                       for v, c in sorted(ca.items(), key=lambda kv: -kv[1]))
        fb_ = ' '.join('%02X:%d(%.0f%%)' % (v, c, 100.0 * c / n)
                       for v, c in sorted(cb.items(), key=lambda kv: -kv[1]))
        print('  d[%d] R %-46s | recon %-46s %s'
              % (i, fa_, fb_, '<-- значения нет у R: %s'
                 % ' '.join('%02X' % v for v in extra) if extra else ''))
    print('  байтов с чужим значением у recon: %d из 8' % bad)

    print('\n== 3. ЦЕЛЫЕ ОБРАЗЫ как строки ==')
    sa = {}
    for s in img_a:
        sa[s] = sa.get(s, 0) + 1
    sb = {}
    for s in img_b:
        sb[s] = sb.get(s, 0) + 1
    print('  уникальных образов: R %d, recon %d, общих %d'
          % (len(sa), len(sb), len(set(sa) & set(sb))))
    only_b = [s for s in sb if s not in sa]
    only_a = [s for s in sa if s not in sb]
    cnt_b = sum(sb[s] for s in only_b)
    cnt_a = sum(sa[s] for s in only_a)
    print('  образы recon, которых нет у R: %d (проб %d из %d)'
          % (len(only_b), cnt_b, n))
    for s in sorted(only_b, key=lambda x: -sb[x])[:6]:
        print('     recon %s  x%d' % (' '.join('%02X' % v for v in s), sb[s]))
    print('  образы R, которых нет у recon: %d (проб %d из %d)'
          % (len(only_a), cnt_a, n))
    for s in sorted(only_a, key=lambda x: -sa[x])[:6]:
        print('     R     %s  x%d' % (' '.join('%02X' % v for v in s), sa[s]))
    # самый частый ("покой") у обоих
    top_a = max(sa.items(), key=lambda kv: kv[1])
    top_b = max(sb.items(), key=lambda kv: kv[1])
    print('  самый частый: R %s x%d (%.0f%%) | recon %s x%d (%.0f%%)'
          % (' '.join('%02X' % v for v in top_a[0]), top_a[1], 100.0 * top_a[1] / n,
             ' '.join('%02X' % v for v in top_b[0]), top_b[1], 100.0 * top_b[1] / n))
    print('  (доля "покоя": R %.0f%%, recon %.0f%%)'
          % (100.0 * top_a[1] / n, 100.0 * top_b[1] / n))

    print('\n== 4. ПАРА ПАНЕЛИ (строка -> сегменты): репертуар ==')
    ra, ra_seg, rb, rb_seg = {}, {}, {}, {}
    for r in a[:n]:
        k = get(r, [ROW_R])[0]
        ra[k] = ra.get(k, 0) + 1
        ra_seg.setdefault(k, set()).add(get(r, [SEG_R])[0])
    for r in b[:n]:
        k = get(r, [ROW_C])[0]
        rb[k] = rb.get(k, 0) + 1
        rb_seg.setdefault(k, set()).add(get(r, [SEG_C])[0])
    print('  строки R:     %s' % ' '.join('%02X:%d' % (k, v) for k, v in sorted(ra.items())))
    print('  строки recon: %s' % ' '.join('%02X:%d' % (k, v) for k, v in sorted(rb.items())))
    bad_pair = 0
    for k in sorted(set(list(ra_seg) + list(rb_seg))):
        xs = ' '.join('%02X' % v for v in sorted(ra_seg.get(k, ()))) or '-'
        ys = ' '.join('%02X' % v for v in sorted(rb_seg.get(k, ()))) or '-'
        extra = sorted(rb_seg.get(k, set()) - ra_seg.get(k, set()))
        if extra:
            bad_pair += 1
        print('    строка %02X: R сегменты %-8s | recon сегменты %-8s %s'
              % (k, xs, ys, ('ЛИШНий: ' + ' '.join('%02X' % v for v in extra)) if extra else ''))
    print('  строк с чужим сегментов у recon: %d' % bad_pair)

    print('\n== ИТОГ ==')
    print('  байтов образа с чужим значением: %d/8; строк панели с чужим сегментом: %d'
          % (bad, bad_pair))
    print('  образы: приведено к общей части -- R %.0f%%, recon %.0f%%'
          % (100.0 * sum(sa[s] for s in set(sa) & set(sb)) / n,
             100.0 * sum(sb[s] for s in set(sa) & set(sb)) / n))


main()
