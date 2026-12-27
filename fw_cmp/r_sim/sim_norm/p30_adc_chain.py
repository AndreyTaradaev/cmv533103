# -*- coding: utf-8 -*-
"""P30: ПОЧЕМУ +1 НА КАНАЛЕ 0 -- разбор ЦЕПОЧКИ АЦП по дампам p19f.

Читает p19f_R.txt и p19f_recon.txt (те же прогоны, что в p19f_otchet.md)
и печатает рядом: сырую выборку, накопитель, счётчики и итоговые значения.

R     (словарь адресов см. otchet):
  0x00C5..0x00C8 sensor[0..3]   (итог фильтра, = цель сравнения с recon 0x0101..)
  0x01A4          сырая выборка ADCH последнего прерывания
  0x01A2/0x01A3   индексы фильтра
  0x01AC          индекс канала (0..4)
  0x01AD          счётчик раундов (0xFF -> фильтр)
  0x01AE..0x01B5  накопители 4 каналов (16 бит LE)
  0x01B8..0x01BB  второе 4-байтовое поле (из 0x01A3)

recon (символы из main.elf через avr-nm):
  0x0101..0x0104  sensor_filtered[0..3]
  0x0105..0x010C  adc_acc[0..3] (16 бит LE)
  0x010E          adc_temp_val
  0x010F          adc_scan_state
  0x0110          adc_ch_prev   (сырая выборка)
  0x0111          adc_ch_idx
  0x0133..0x0136  sensor1_raw..sensor4_raw
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

# --- диапазоны дампов (заголовки файлов p19f) ---
RBLK = [(0x00B0, 49), (0x01A0, 96), (0x0208, 12)]
CBLK = [(0x00B0, 49), (0x00E1, 31), (0x0100, 80), (0x00C4, 4)]


def load(path, blk):
    idx = {}
    for k, (a, n) in enumerate(blk):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    rows = []
    for line in open(path, encoding='utf-8', errors='replace'):
        line = line.rstrip('\n')
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        p = line.split('|')
        if len(p) < 3:
            continue
        head = p[0].split()
        try:
            n = int(head[0]); t = float(head[1])
        except Exception:
            continue
        blocks = [list(map(lambda s: int(s, 16), b.split())) for b in p[2:]]
        rows.append((n, t, blocks))
    return idx, rows


def V(idx, blocks, addr):
    k, off = idx[addr]
    return blocks[k][off]


def W(idx, blocks, addr):
    return V(idx, blocks, addr) | (V(idx, blocks, addr + 1) << 8)


ri, R = load(os.path.join(HERE, 'p19f_R.txt'), RBLK)
ci, C = load(os.path.join(HERE, 'p19f_recon.txt'), CBLK)
N = min(len(R), len(C))
n0 = int(sys.argv[1]) if len(sys.argv) > 1 else 0
n1 = int(sys.argv[2]) if len(sys.argv) > 2 else 40

print('=== R: накопители/сырая выборка vs recon: adc_acc/adc_ch_prev ===')
hdr = ('  i   t_s | R:слот0..3      raw0x1A4 ch rnd acc0..acc3                         '
       '| rec:sf0..3        raw      idx st acc0..acc3 |   diff')
print(hdr)
for i in range(n0, min(n1, N)):
    n, t, rb = R[i]
    _, _, cb = C[i]
    rs = [V(ri, rb, a) for a in range(0x00C5, 0x00C9)]
    rraw = V(ri, rb, 0x01A4)
    rch = V(ri, rb, 0x01AC)
    rrnd = V(ri, rb, 0x01AD)
    racc = [W(ri, rb, 0x01AE + 2 * k) for k in range(4)]
    cs = [V(ci, cb, a) for a in range(0x0101, 0x0105)]
    craw = V(ci, cb, 0x0110)
    cidx = V(ci, cb, 0x0111)
    cst = V(ci, cb, 0x010F)
    cacc = [W(ci, cb, 0x0105 + 2 * k) for k in range(4)]
    d = [cs[k] - rs[k] for k in range(4)]
    print('%3d %6.2f | %s %3d %2d %3d %s | %s %3d %2d %3d %s | %s'
          % (n, t,
             ' '.join('%02X' % v for v in rs), rraw, rch, rrnd,
             ' '.join('%5d' % v for v in racc),
             ' '.join('%02X' % v for v in cs), craw, cidx, cst,
             ' '.join('%5d' % v for v in cacc),
             ' '.join('%+d' % v for v in d)))

# --- статистика по "полке" (t < 30 c) и по рампе (t > 32 c) ---
def stats(lo, hi, label):
    tot = 0
    hist = [dict() for _ in range(4)]
    vals = [dict() for _ in range(4)]
    for i in range(N):
        n, t, rb = R[i]
        _, _, cb = C[i]
        if not (lo <= t <= hi):
            continue
        tot += 1
        for k in range(4):
            a = V(ri, rb, 0x00C5 + k)
            b = V(ci, cb, 0x0101 + k)
            hist[k][b - a] = hist[k].get(b - a, 0) + 1
            vals[k][a] = vals[k].get(a, 0) + 1
    print('%-24s проб %4d' % (label, tot))
    for k in range(4):
        h = ', '.join('%+d x%d' % (d, hist[k][d]) for d in sorted(hist[k]))
        vs = ', '.join('%d x%d' % (v, vals[k][v]) for v in sorted(vals[k]))
        print('   слот %d: R-значение: %s | diff: %s' % (k, vs, h))


stats(0, 30, 'ПОЛКА (+29 C)')
stats(32, 120, 'РАМПА (падает)')
stats(120, 200, 'ХВОСТ (низ/пол)')

# где именно коды расходятся на полке: первые 30 проб
print()
print('=== сырые выборки по всем пробам (проверка идентичности АЦП) ===')
bad = 0
for i in range(N):
    n, t, rb = R[i]
    _, _, cb = C[i]
    a = V(ri, rb, 0x01A4)
    b = V(ci, cb, 0x0110)
    if a != b:
        bad += 1
print('сырая выборка (R 0x01A4 vs rec adc_ch_prev): расхождений %d из %d' % (bad, N))
