# -*- coding: utf-8 -*-
"""P88: привязка "бланков" образа индикации к изменяющимся байтам SRAM.

Наблюдение (p83): репертуар образа у R и recon одинаков, но доля "покоя"
R 91% против recon 80%; байты d[1] (0x00D8), d[2] (0x00D9), d[7] (0x00DE)
иногда равны 0x1F (бланк). В кадре перехода печатаем:
  - образ R и recon (d[0..7]);
  - какие байты SRAM изменились с прошлой пробы: у R блок 0x00B0..0x00E0,
    у recon 0x00B0..0x014F;
  - значения важных переменных recon (адреса из avr-nm main.elf):
    status_flags_2 0x00F1, mode_state 0x00F2, alarm_blink_idx 0x00F5,
    sec_cnt 0x00FA, alarm_mask_copy 0x010D, alarm_blink_toggle 0x0112,
    alarm_blink_phase 0x0113, alarm_flags 0x013F, event_flags 0x0143;
    у R: 0x00BC, 0x00BD, 0x00B8, 0x00CE.

Запуск: python p88_img_events.py [p19_R.txt p19_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

R_B0, R_B1, R_B2 = (0, 0x00B0), (1, 0x01B0), (2, 0x0208)
C_B0, C_B1 = (0, 0x00B0), (1, 0x0100)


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


def rb(row, addr):
    if 0x00B0 <= addr <= 0x00E0:
        return row['blk'][R_B0[0]][addr - R_B0[1]]
    if 0x01B0 <= addr <= 0x01E7:
        return row['blk'][R_B1[0]][addr - R_B1[1]]
    if 0x0208 <= addr <= 0x0213:
        return row['blk'][R_B2[0]][addr - R_B2[1]]
    return None


def cb(row, addr):
    if 0x00B0 <= addr <= 0x00FF:
        return row['blk'][C_B0[0]][addr - C_B0[1]]
    if 0x0100 <= addr <= 0x014F:
        return row['blk'][C_B1[0]][addr - C_B1[1]]
    return None


def rimg(row):
    return [rb(row, 0x00D7 + i) for i in range(8)]


def cimg(row):
    return [cb(row, 0x011C + i) for i in range(8)]


RCONST = [(0x00BC, 'alarm.BC'), (0x00BD, 'state_flags'), (0x00B8, 'event_flags'),
          (0x00CE, 'mode_state'), (0x00CF, 'test_timer'),
          (0x00C1, 'ff_set'), (0x00C2, 'ff_val'), (0x00C3, 'frz_set'), (0x00C4, 'frz_val')]
CCONST = [(0x00F1, 'status2'), (0x00F2, 'mode_state'), (0x00F5, 'blink_idx'),
          (0x00FA, 'sec_cnt'), (0x010D, 'mask_copy'), (0x0112, 'blink_tog'),
          (0x0113, 'blink_ph'), (0x013F, 'alarm_flags'), (0x0143, 'event_flags'),
          (0x013E, 'state_flags')]


def fmtv(row, addr, fn):
    v = fn(row, addr)
    return '%02X' % v if v is not None else '--'


def main():
    rp = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'p19_R.txt')
    cp = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'p19_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))
    print('P88: %d проб, шаг %.2f c' % (n, (R[1]['t'] - R[0]['t']) if n > 1 else 0))
    hdr = ['  i', '   t  ', 'образ R        ', 'образ recon    ',
           ' | R: ' + ' '.join('%02X' % a for a, _ in RCONST),
           ' | rec: ' + ' '.join('%02X' % a for a, _ in CCONST)]
    print(''.join(hdr))
    prev_r, prev_c = None, None
    for i in range(n):
        ir, ic = rimg(R[i]), cimg(C[i])
        if i and ir == prev_r and ic == prev_c:
            continue
        chg = []
        if prev_r is not None:
            for a in range(0x00B0, 0x00E1):
                if rb(R[i], a) != rb(R[i - 1], a):
                    chg.append('R%02X:%02X>%02X' % (a, rb(R[i - 1], a) or 0, rb(R[i], a) or 0))
            for a in range(0x00B0, 0x0150):
                if cb(C[i], a) != cb(C[i - 1], a):
                    chg.append('c%02X:%02X>%02X' % (a, cb(C[i - 1], a) or 0, cb(C[i], a) or 0))
        print('%3d %7.2f %s %s | R: %s | rec: %s | %s'
              % (i, R[i]['t'],
                 ' '.join('%02X' % v for v in ir), ' '.join('%02X' % v for v in ic),
                 ' '.join(fmtv(R[i], a, rb) for a, _ in RCONST),
                 ' '.join(fmtv(C[i], a, cb) for a, _ in CCONST),
                 ' '.join(chg)))
        prev_r, prev_c = ir, ic


if __name__ == '__main__':
    main()
