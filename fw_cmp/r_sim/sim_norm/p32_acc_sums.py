# -*- coding: utf-8 -*-
"""P32: ПОЧЕМУ датчики R и recon расходятся на 1 код.

Момент снятия -- ОБРАБОТКА ОКНА АЦП (ровно раз на окно = 255 циклов АЦП ~1.04 c):
    R     0x0B36  (ветка "счётчик 0x01AD == 0xFF" в 0xB28)
    recon 0x167C  (ветка "adc_scan_state == 0xFF" -> сброс в 0: точка входа окна;
                   адрес ПЛАВАЕТ при пересборке main.c -- см. adc_scan_state 0x010F
                   в свежем main.asm)
На этом входе накопители adc_acc[4] ещё целы -- снимаем их (по 16 бит LE),
опубликованные sensor_filtered[4], счётчики времени (10 мс) и счётчик окна.

Даёт:  sum_R(i), sum_recon(i) -> val = sum>>8 (то, что видит лимитер ±1),
       и точное модельное время окна -> период окна у обоих.

Запуск: python p32_acc_sums.py [windows=150]
"""
import os
import re
import sys
import subprocess
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402

RECON_ELF = os.path.join(L.ROOT, 'main.elf')
NM = (r'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools'
      r'\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin\avr-nm.exe')


def recon_isr():
    """__vector_4 из СВЕЖЕГО main.elf (адрес плавает при пересборке)."""
    out = subprocess.check_output([NM, '-n', RECON_ELF], text=True)
    for line in out.splitlines():
        if line.endswith('__vector_4'):
            return int(line.split()[0], 16)
    raise RuntimeError('__vector_4 не найден')


RECON_ISR = recon_isr()

# --- точки входа окна и что снимать (адрес данных, длина) ---
SPEC = {
    'R': dict(hex=L.HEX, elf=L.ELF, win=0x0B36,
              # 0x01A3 val | 0x01A4 .. | 0x01AC idx | 0x01AD scan | 0x01AE acc[8]
              d_acc=(0x01A3, 19),
              d_sf=(0x00C5, 4),        # sensor_filtered[4]
              d_t=(0x01A5, 2),         # tick_10, tick_100
              time=lambda b: (b[1] * 100 + b[0]) * 10,   # мс после сброса (грубо)
              acc=lambda b: [b[11 + 2 * i] + 256 * b[12 + 2 * i] for i in range(4)],
              val=lambda b: b[0], scan=lambda b: b[10]),
    'recon': dict(hex=RECON_ELF, elf=RECON_ELF, win=0x167C,
                  d_acc=(0x0105, 11),   # acc[0..7], alarm, temp_val, scan_state
                  d_sf=(0x0101, 4),
                  d_t=(0x00FB, 2),      # tick_100, tick_10
                  time=lambda b: (b[0] * 100 + b[1]) * 10,
                  acc=lambda b: [b[2 * i] + 256 * b[2 * i + 1] for i in range(4)],
                  val=lambda b: b[9], scan=lambda b: b[10]),
}


def run_one(tag, nwin, seed_port):
    spec = SPEC[tag]
    t0 = time.time()
    rows = []
    note = ''
    stats = []
    sim = L.Sim(in_vcd=os.path.join(L.RDIR, 'p11_all.vcd'), port=seed_port,
                verbose=0, hexpath=spec['hex'],
                logpath=os.path.join(L.RDIR, 'p32_%s_simavr.log' % tag))
    try:
        g = L.Gdb(port=seed_port, elf=spec['elf'], wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-200:])
        bp = g.cmd('hbreak *0x%04x' % spec['win'])
        m = re.search(r'[Bb]reakpoint (\d+)', bp)
        bp = int(m.group(1)) if m else 1
        while len(rows) < nwin:
            out = g.cmd('continue', timeout=300)
            if ('Breakpoint %d' % bp) not in out:
                note += ' | останов не на точке окна (%d)' % (len(rows) + 1)
                break
            a = g.dump(*spec['d_acc'])
            sf = g.dump(*spec['d_sf'])
            tt = g.dump(*spec['d_t'])
            rows.append((len(rows) + 1, tt, a, sf))
            if len(rows) % 25 == 0:
                print('   %-5s: окон %d, модельное %.1f c, wall %.0f c'
                      % (tag, len(rows), spec['time'](tt) / 1000.0,
                         time.time() - t0))
                sys.stdout.flush()
        g.quit()
    except Exception as e:                                    # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    out = os.path.join(L.RDIR, 'p32_%s.txt' % tag)
    with open(out, 'w', encoding='utf-8') as f:
        f.write('# %s: win ms | scan | val | acc0..acc3 | sf0..sf3\n' % tag)
        for (i, tt, a, sf) in rows:
            f.write('%4d %6d | %02X | %02X | %s | %s\n'
                    % (i, spec['time'](tt), spec['scan'](a), spec['val'](a),
                       ' '.join('%5d' % v for v in spec['acc'](a)),
                       ' '.join('%02X' % v for v in sf)))
    print('   %-5s: окон %d, wall %.0f c | %s' % (tag, len(rows), time.time() - t0,
                                                  note or 'OK'))
    sys.stdout.flush()
    return rows


def main():
    nwin = int(sys.argv[1]) if len(sys.argv) > 1 else 150
    vcd = os.path.join(L.RDIR, 'p11_all.vcd')
    if not os.path.exists(vcd):
        P.make_vcd('all', vcd)
    print('P32: сумма накопителей на входе окна АЦП, окон=%d' % nwin)
    print('стимул: %s' % vcd)
    a = run_one('R', nwin, 1234)
    b = run_one('recon', nwin, 1235)
    rep = os.path.join(L.RDIR, 'p32_otchet.md')
    n = min(len(a), len(b))
    lines = ['# P32: накопители АЦП на входе окна (R vs recon)', '',
             'Снято в момент обработки окна: R 0x0B36, recon 0x1678.', '']
    lines.append('| окно | t_R,мс | t_rec,мс | dt,мс | sum_R | sum_rec | dsum |'
                 ' sum/255 (код) | d код | val R | val rec | sf R | sf rec |')
    lines.append('|---|---|---|---|---|---|---|---|---|---|---|---|---|')
    dsum_sum = 0
    for i in range(n):
        (ir, tr, ar, sfr) = a[i]
        (ic, tc, ac, sfc) = b[i]
        sr = sum(SPEC['R']['acc'](ar)) / 4.0
        sc = sum(SPEC['recon']['acc'](ac)) / 4.0
        mr = sr / 255.0
        mc = sc / 255.0
        dsum_sum += (sr - sc)
        if i < 12 or i % 10 == 0 or abs(mr - mc) >= 0.5:
            lines.append('| %d | %d | %d | %d | %.0f | %.0f | %.0f | %.3f |'
                         ' %+.3f | %02X | %02X | %s | %s |'
                         % (i + 1, SPEC['R']['time'](tr), SPEC['recon']['time'](tc),
                            SPEC['recon']['time'](tc) - SPEC['R']['time'](tr),
                            sr, sc, sr - sc, mr, mr - mc,
                            SPEC['R']['val'](ar), SPEC['recon']['val'](ac),
                            ' '.join('%02X' % v for v in sfr),
                            ' '.join('%02X' % v for v in sfc)))
    lines += ['', 'Средняя разница сумм (sum_R - sum_rec): %.1f из 255 (%.3f кода)'
              % (dsum_sum / max(1, n), dsum_sum / max(1, n) / 255.0)]
    txt = '\n'.join(lines) + '\n'
    with open(rep, 'w', encoding='utf-8') as f:
        f.write(txt)
    print(txt[-3000:])


if __name__ == '__main__':
    main()
