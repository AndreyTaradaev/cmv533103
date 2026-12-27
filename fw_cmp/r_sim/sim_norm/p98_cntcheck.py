# -*- coding: utf-8 -*-
"""P98: анализ уже снятых логов p19_btn_R.txt / p19_btn_recon.txt.

Вопрос: как РАСТУТ счётчики удержания кнопок при нажатии PA4 (окна ВЫСОКОГО
уровня), и что при этом с флагами/режимом.

Спецификация дампов (p93_btn.py, режим 'btn'):
  R:     B0=0x00A0(24) B1=0x00B0(49) B2=0x01B0(56) B3=0x0208(12)
         B4=0x01E8(24) B5=0x0213(32)  <-- СЧЁТЧИКИ КНОПОК 8 x u32
  recon: B0=0x00A0(24) B1=0x00B0(80) B2=0x0100(80) B3=0x0144(32)
         <-- B3: aux2(0..3) aux(4..7) hold[0..5](8..31)

Адреса/символы (avr-nm main.elf):
  recon: 0x00B0 periodic_flags, 0x00C7 mode_code_prev, 0x00C8 mode_code,
         0x012A btn_hold_tick, 0x013B sensor_status, 0x013E state_flags
"""
import os

HERE = os.path.dirname(os.path.abspath(__file__))
WIN = [(5, 8), (15, 18), (25, 30), (40, 43), (60, 64), (80, 82)]
LO, HI = 0.0, 90.0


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
    # R: счётчики удержания = буфер 0x00A0..0x00B7 (6 x u32), он же обнуляется
    # при 0x00CE != 0; блок 0x0213..0x0232 -- другой массив (не счётчики).
    C = [u32(bl[0], 4 * i) for i in range(6)]
    B1, B4 = bl[1], bl[4]
    return dict(cnt=C, pina=io[9], portb=io[8],
                sflags=B1[0x00BD - 0x00B0], sstat=B1[0x00C0 - 0x00B0],
                tset=B1[0x00C1 - 0x00B0], tval=B1[0x00C2 - 0x00B0],
                fset=B1[0x00C3 - 0x00B0], fval=B1[0x00C4 - 0x00B0],
                tick=B1[0x01CF - 0x01B0],
                mprev=B4[0x01F2 - 0x01E8], mcode=B4[0x01F3 - 0x01E8])


def c_val(io, bl):
    B0, B1, B3 = bl[1], bl[2], bl[3]
    hold = [u32(B3, 8 + 4 * j) for j in range(6)]
    return dict(cnt=hold, pina=io[9], portb=io[8],
                sflags=B1[0x013E - 0x0100], sstat=B1[0x013B - 0x0100],
                tick=B1[0x012A - 0x0100], pflags=B1[0],
                mprev=B0[0x00C7 - 0x00B0], mcode=B0[0x00C8 - 0x00B0])


FMT = ' %5d %7.2f  %-34s %02X %02X  %02X %02X  %04X  %02X/%02X  %02X'


def main():
    out = []
    for tag, fn, fv in (('R', 'p19_btn_R.txt', r_val),
                        ('recon', 'p19_btn_recon.txt', c_val)):
        p = os.path.join(HERE, fn)
        rows = parse(p)
        out.append('=== %s (%s): %d проб, горизонт %.1f c ===' %
                   (tag, fn, len(rows), rows[-1][1]))
        out.append('  tick      t   cnt[0..5]            '
                   'PINA PORTB sflags sstat tick  mode/prev  ' + (
                       'tset tval fset fval' if tag == 'R' else 'pflags'))
        prev = None
        for tick, t, io, bl in rows:
            if not (LO <= t <= HI):
                continue
            v = fv(io, bl)
            near = any(a - 0.5 <= t <= b + 0.5 for a, b in WIN)
            if not near and (prev is None or (v['cnt'] == prev['cnt'] and
                                              v['tick'] == prev['tick'] and
                                              v['mcode'] == prev['mcode'])):
                prev = v
                continue
            cnt = ' '.join('%d' % x for x in v['cnt'])
            line = ' %5d %7.2f  %-34s %02X %02X  %02X %02X  %04X  %02X/%02X  %02X' % (
                tick, t, cnt, v['pina'], v['portb'], v['sflags'], v['sstat'],
                v['tick'], v['mcode'], v['mprev'], v.get(
                    'pflags', v.get('tset', 0)))
            if tag == 'R':
                line += ' %02X %02X %02X %02X' % (v['tset'], v['tval'],
                                                  v['fset'], v['fval'])
            out.append(line)
            prev = v
        out.append('  --- окна ---')
        for a, b in WIN:
            sel = [(t, fv(io, bl)) for _tk, t, io, bl in rows if a <= t <= b]
            if len(sel) < 2:
                continue
            t0, v0 = sel[0]
            t1, v1 = sel[-1]
            d = [v1['cnt'][k] - v0['cnt'][k] for k in range(6)]
            rate = [round(x / max(t1 - t0, 1e-6)) for x in d]
            out.append('  %g..%g c: Δcnt=%s (темп %s /с)  tick %02X->%02X '
                       'mode %02X->%02X  sflags %02X->%02X  sstat %02X->%02X'
                       % (a, b, d, rate, v0['tick'], v1['tick'],
                          v0['mcode'], v1['mcode'], v0['sflags'],
                          v1['sflags'], v0['sstat'], v1['sstat']))
        out.append('')
    txt = '\n'.join(out) + '\n'
    open(os.path.join(HERE, 'p98_cntcheck.txt'), 'w',
         encoding='utf-8').write(txt)
    print(txt)


if __name__ == '__main__':
    main()
