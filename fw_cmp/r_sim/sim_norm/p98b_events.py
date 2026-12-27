# -*- coding: utf-8 -*-
"""P98b: событийная выжимка из p19_btn_R.txt / p19_btn_recon.txt.

Печатаем только строки, где изменилось что-то значимое:
  PORTB (буззер PB3), режим/предыдущий, btn_hold_tick, счётчики удержания,
  state_flags/sensor_status, PINA.

Раскладка (p93_btn.py):
  R:     B0=0x00A0(24)  B1=0x00B0(49)  B2=0x01B0(56)  B3=0x0208(12)
         B4=0x01E8(24)  B5=0x0213(32)
  recon: B0=0x00A0(24)  B1=0x00B0(80)  B2=0x0100(80)  B3=0x0144(32)
"""
import os

HERE = os.path.dirname(os.path.abspath(__file__))


def u32(b, o):
    return int.from_bytes(bytes(b[o:o + 4]), 'little')


def parse(path):
    rows = []
    for line in open(path, encoding='utf-8'):
        if line.startswith('#') or not line.strip():
            continue
        head, rest = line.split('|', 1)
        p = head.split()
        io = [int(x, 16) for x in rest.split('|')[0].split()]
        bl = [[int(x, 16) for x in b.split()] for b in rest.split('|')[1:]]
        rows.append((int(p[0]), float(p[1]), io, bl))
    return rows


def r_val(io, bl):
    return dict(cnt=[u32(bl[0], 4 * i) for i in range(6)], pina=io[9],
                portb=io[8], portc=io[5],
                sflags=bl[1][0x00BD - 0x00B0], sstat=bl[1][0x00C0 - 0x00B0],
                tick=bl[2][0x01CF - 0x01B0],
                mprev=bl[4][0x01F2 - 0x01E8], mcode=bl[4][0x01F3 - 0x01E8])


def c_val(io, bl):
    return dict(cnt=[u32(bl[3], 8 + 4 * j) for j in range(6)], pina=io[9],
                portb=io[8], portc=io[5],
                sflags=bl[2][0x013E - 0x0100], sstat=bl[2][0x013B - 0x0100],
                tick=bl[2][0x012A - 0x0100],
                mprev=bl[1][0x00C7 - 0x00B0], mcode=bl[1][0x00C8 - 0x00B0])


KEYS = ('portb', 'mcode', 'mprev', 'tick', 'cnt', 'sflags', 'sstat', 'pina')


def main():
    out = []
    for tag, fn, fv in (('R', 'p19_btn_R.txt', r_val),
                        ('recon', 'p19_btn_recon.txt', c_val)):
        rows = parse(os.path.join(HERE, fn))
        out.append('=== %s: %d проб (шаг %.3f c), горизонт %.1f c ===' %
                   (tag, len(rows), rows[1][1] - rows[0][1], rows[-1][1]))
        out.append('  tick      t   PORTB PINA  mode/prev tick  sflags sstat '
                   'cnt[0..5]')
        prev = None
        shown = 0
        for tk, t, io, bl in rows:
            v = fv(io, bl)
            if prev is not None and all(v[k] == prev[k] for k in KEYS):
                continue
            shown += 1
            if shown <= 120:
                out.append('  %5d %7.2f   %02X    %02X   %02X/%02X   %04X  '
                           '%02X     %02X    %s' % (
                               tk, t, v['portb'], v['pina'], v['mcode'],
                               v['mprev'], v['tick'], v['sflags'], v['sstat'],
                               ' '.join('%d' % x for x in v['cnt'])))
            prev = v
        out.append('  событий: %d' % shown)
        out.append('')
    txt = '\n'.join(out) + '\n'
    open(os.path.join(HERE, 'p98b_events.txt'), 'w',
         encoding='utf-8').write(txt)
    print(txt)


if __name__ == '__main__':
    main()
