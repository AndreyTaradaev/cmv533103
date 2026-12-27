# -*- coding: utf-8 -*-
"""P90: сравнение ВХОДОВ формирователя образа (R vs recon) на тех же пробах.

Мотив: репертуар образа совпадает (p83), расходятся ДОЛИ вариантов ->
подозрение на расхождение входных переменных (мигание/алгоритм 0x021F,
ff_temp_val, frz_temp_set, state_flags, alarm_flags, sensor_status, mode_state).

Адреса (nm main.elf / карта R):
  R     : alarm 0x00BC  state 0x00BD  sensor 0x00C0  ff_temp 0x00C2
          frz_set 0x00C3  svc 0x00BF  mode 0x01BC  defrost_tmr4 0x01EB
          buzzer_timer 0x021F (в дамп p19 НЕ входит)
  recon : alarm 0x013F  state 0x013E  sensor 0x013B  ff_temp 0x0139
          frz_set 0x0138  svc 0x013C  mode 0x00F2  defrost_tmr4 0x00D5
          buzzer_timer 0x00B1

Запуск: python p90_inputs.py [p19_R.txt p19_recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REST = [0x1F, 0x0D, 0x1E, 0x1F, 0x1F, 0x1F, 0x1F, 0x0F]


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
                         'blk': [[int(x, 16) for x in b.split()] for b in p[2:]]})
    return rows


def rr(row, a):                      # R: блоки 0x00B0(49), 0x01B0(56), 0x0208(12)
    if 0x00B0 <= a <= 0x00E0:
        return row['blk'][0][a - 0x00B0]
    if 0x01B0 <= a <= 0x01E7:
        return row['blk'][1][a - 0x01B0]
    if 0x0208 <= a <= 0x0213:
        return row['blk'][2][a - 0x0208]
    return None


def cr(row, a):                      # recon: блоки 0x00B0(80), 0x0100(80)
    if 0x00B0 <= a <= 0x00FF:
        return row['blk'][0][a - 0x00B0]
    if 0x0100 <= a <= 0x014F:
        return row['blk'][1][a - 0x0100]
    return None


R_IN = [('alarm', 0x00BC), ('state', 0x00BD), ('svc', 0x00BF), ('sens', 0x00C0),
        ('ffT', 0x00C2), ('frzS', 0x00C3), ('mode', 0x01BC), ('dtmr4', 0x01EB)]
C_IN = [('alarm', 0x013F), ('state', 0x013E), ('svc', 0x013C), ('sens', 0x013B),
        ('ffT', 0x0139), ('frzS', 0x0138), ('mode', 0x00F2), ('dtmr4', 0x00D5),
        ('btmr', 0x00B1)]


def main():
    rp = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'p19_w2_R.txt')
    cp = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'p19_w2_recon.txt')
    R, C = parse(rp), parse(cp)
    n = min(len(R), len(C))
    hdr = ['%3s %7s' % ('i', 't_s'), ' образR  ', ' образC  ']
    for nm, _ in R_IN:
        hdr.append('R.' + nm)
    for nm, _ in C_IN:
        hdr.append('C.' + nm)
    print('P90: %d проб | R %s | recon %s' % (n, os.path.basename(rp), os.path.basename(cp)))
    print(''.join('%9s' % x for x in hdr))
    for i in range(n):
        imgR = ' '.join('%02X' % rr(R[i], 0x00D7 + k) for k in range(8))
        imgC = ' '.join('%02X' % cr(C[i], 0x011C + k) for k in range(8))
        out = ['%3d %7.2f' % (i, R[i]['t']), ' %s' % imgR, ' %s' % imgC]
        for nm, a in R_IN:
            out.append('%02X' % (rr(R[i], a) if rr(R[i], a) is not None else 0xFF))
        for nm, a in C_IN:
            out.append('%02X' % (cr(C[i], a) if cr(C[i], a) is not None else 0xFF))
        print(''.join('%9s' % x for x in out))


if __name__ == '__main__':
    main()
