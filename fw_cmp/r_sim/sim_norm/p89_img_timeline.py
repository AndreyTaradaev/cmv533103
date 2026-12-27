# -*- coding: utf-8 -*-
"""P89: временная развёртка "нештатных" состояний образа индикации.

Опора (p83): репертуар образа у R и recon одинаков, различие в ДОЛЯХ.
Здесь печатаем по пробам, какие байты образа отличаются от "покоя"
(1F 0D 1E 1F 1F 1F 1F 0F), в виде одной строки-таймлайна, чтобы были видны
длительности и период "бланков", плюс те же поля у recon и флаг
status_flags_2 (recon 0x00F1; в R это 0x01BD, в дамп p19 не попадает).

Запуск: python p89_img_timeline.py [p19_R.txt p19_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REST_R = [0x1F, 0x0D, 0x1E, 0x1F, 0x1F, 0x1F, 0x1F, 0x0F]
REST_C = [0x1F, 0x0D, 0x1E, 0x1F, 0x1F, 0x1F, 0x1F, 0x0F]


def parse(path):
    rows = []
    with open(path, encoding='utf-8') as f:
        for ln in f:
            ln = ln.strip()
            if not ln or ln.startswith('#'):
                continue
            p = [x.strip() for x in ln.split('|')]
            if len(p) < 3:
                continue
            hd = p[0].split()
            rows.append({'tick': int(hd[0]), 't': float(hd[1]),
                         'io': [int(x, 16) for x in p[1].split()],
                         'blk': [[int(x, 16) for x in b.split()] for b in p[2:]]})
    return rows


def rb(row, a):
    if 0x00B0 <= a <= 0x00E0:
        return row['blk'][0][a - 0x00B0]
    if 0x01B0 <= a <= 0x01E7:
        return row['blk'][1][a - 0x01B0]
    if 0x0208 <= a <= 0x0213:
        return row['blk'][2][a - 0x0208]
    return None


def cb(row, a):
    if 0x00B0 <= a <= 0x00FF:
        return row['blk'][0][a - 0x00B0]
    if 0x0100 <= a <= 0x014F:
        return row['blk'][1][a - 0x0100]
    return None


def cell(vals, rest):
    d = ['%d=%02X' % (i, v) for i, v in enumerate(vals) if v != rest[i]]
    return ','.join(d) if d else '.'


def main():
    rp = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'p19_R.txt')
    cp = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'p19_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))
    print('P89: %d проб, шаг %.2f c, покой R %s / recon %s'
          % (n, (R[1]['t'] - R[0]['t']) if n > 1 else 0,
             ' '.join('%02X' % v for v in REST_R),
             ' '.join('%02X' % v for v in REST_C)))
    print('\nлегенда: "i=VV" = байт i образа равен VV (не покой); "." = покой')
    print('колонки: i t_s | R | recon | запись R | запись recon')
    runs_r = runs_c = 0
    prev_r = prev_c = '.'
    for i in range(n):
        sr = cell([rb(R[i], 0x00D7 + k) for k in range(8)], REST_R)
        sc = cell([cb(C[i], 0x011C + k) for k in range(8)], REST_C)
        if sr != '.' and prev_r == '.':
            runs_r += 1
        if sc != '.' and prev_c == '.':
            runs_c += 1
        prev_r, prev_c = sr, sc
        if sr != '.' or sc != '.' or i < 3:
            print('%3d %7.2f | %-30s | %-30s | F1=%02X FB=%02X FC=%02X | C5=%02X C4=%02X'
                  % (i, R[i]['t'], sr, sc,
                     cb(C[i], 0x00F1), cb(C[i], 0x00FB), cb(C[i], 0x00FC),
                     cb(C[i], 0x00C5), cb(C[i], 0x00C4)))
    print('\nвсего "непокойных" серий: R %d, recon %d' % (runs_r, runs_c))


if __name__ == '__main__':
    main()
