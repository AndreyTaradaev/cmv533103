# -*- coding: utf-8 -*-
"""P33: сколько тактов TIMER2_OVF приходится на одно окно АЦП (R vs recon).

Окно = обработка накопителя adc_acc[] при счётчике окна == 0xFF:
    R     0x0B36   (после lds 0x01AD / cpi 0xFF / breq)
    recon 0x1678   (после lds 0x010F / cpi 0xFF / brne)
ISR:
    R     0x306C   (цель вектора 4 в образе)
    recon 0x099E   (__vector_4 из свежего main.elf)

Точки ISR ставятся как hbreak с автоприращением $isr и continue, поэтому
на каждое окно получаем ЧИСЛО тактов, а не только состояние. Дополнительно
снимается состояние (scan_state, val, acc[4], sensor_filtered[4], счётчики).

Запуск: python p33_isr_per_window.py [windows=12]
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


def sym_addr(name):
    out = subprocess.check_output([NM, '-n', RECON_ELF], text=True)
    for line in out.splitlines():
        if line.endswith(name):
            return int(line.split()[0], 16)
    raise RuntimeError('%s не найден' % name)


SPEC = {
    'R': dict(hex=L.HEX, elf=L.ELF, isr=0x306C, win=0x0B36,
              d_a=(0x01A3, 19), d_b=(0x00C5, 4),
              # 0x01A3 val | 0x01A4 sample | 0x01A5 tick10 | 0x01A6 tick100
              #   0x01AC idx | 0x01AD scan | 0x01AE.. acc[8]
              show=lambda a, s, t: (
                  'val=%02X sample=%02X tick=%d.%02d idx=%02X scan=%02X '
                  'acc=%s sf=%s'
                  % (a[0], a[1], a[3], a[2], a[9], a[10],
                     ' '.join('%d' % (a[11 + 2 * i] + 256 * a[12 + 2 * i])
                              for i in range(4)),
                     ' '.join('%02X' % v for v in s)))),
    'recon': dict(hex=RECON_ELF, elf=RECON_ELF, isr=sym_addr('__vector_4'),
                  win=0x1678,
                  d_a=(0x0105, 11),   # acc[8] | alarm | val | scan
                  d_b=(0x0101, 4),    # sensor_filtered[4]
                  d_t=(0x00FB, 2),    # tick_100, tick_10
                  d_u=(0x00D9, 2),    # uptime_hi, uptime_lo
                  show=lambda a, s, t: (
                      'val=%02X scan=%02X acc=%s sf=%s'
                      % (a[9], a[10],
                         ' '.join('%d' % (a[2 * i] + 256 * a[2 * i + 1])
                                  for i in range(4)),
                         ' '.join('%02X' % v for v in s)))),
}


def run_one(tag, nwin, port):
    spec = SPEC[tag]
    t0 = time.time()
    rows = []
    note = ''
    sim = L.Sim(in_vcd=os.path.join(L.RDIR, 'p11_all.vcd'), port=port,
                verbose=0, hexpath=spec['hex'],
                logpath=os.path.join(L.RDIR, 'p33_%s_simavr.log' % tag))
    try:
        g = L.Gdb(port=port, elf=spec['elf'], wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-200:])
        # --- ISR: считаем такты ---
        out = g.cmd('hbreak *0x%04x' % spec['isr'])
        m = re.search(r'[Bb]reakpoint (\d+)', out)
        bpi = int(m.group(1)) if m else 1
        g.cmd('set $isr = 0')
        # блок commands вводим через send(): cmd() здесь нельзя (метка SYNC
        # была бы съедена как строка списка команд брейкпоинта)
        g.send('commands %d' % bpi)
        g.send('silent')
        g.send('set $isr = $isr + 1')
        g.send('continue')
        g.send('end')
        time.sleep(0.3)
        g.cmd('printf "CHECK %%d\\n", $isr')
        # --- окно ---
        out = g.cmd('hbreak *0x%04x' % spec['win'])
        m = re.search(r'[Bb]reakpoint (\d+)', out)
        bpw = int(m.group(1)) if m else 2
        print('   %-5s: ISR bp=%d (0x%04x), окно bp=%d (0x%04x)'
              % (tag, bpi, spec['isr'], bpw, spec['win']))
        prev = 0
        while len(rows) < nwin:
            out = g.cmd('continue', timeout=900)
            if ('Breakpoint %d' % bpw) not in out:
                note += ' | не на точке окна на шаге %d' % (len(rows) + 1)
                break
            a = g.dump(*spec['d_a'])
            s = g.dump(*spec['d_b'])
            t = g.dump(*spec['d_t']) if 'd_t' in spec else None
            tick = g.cmd('printf "ISR=%d\\n", $isr')
            n = int(re.search(r'ISR=(\d+)', tick).group(1))
            rows.append((len(rows) + 1, n - prev, a, s, t))
            prev = n
            print('   %-5s окно %2d: тактов ISR %5d | %s'
                  % (tag, len(rows), n - prev, spec['show'](a, s, t or [0, 0])))
            sys.stdout.flush()
        g.quit()
    except Exception as e:                                    # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    print('   %-5s: окон %d, wall %.0f c | %s' % (tag, len(rows),
                                                  time.time() - t0, note or 'OK'))
    sys.stdout.flush()
    return rows


def main():
    nwin = int(sys.argv[1]) if len(sys.argv) > 1 else 12
    print('P33: тактов TIMER2_OVF на окно АЦП, окон=%d' % nwin)
    a = run_one('R', nwin, 1234)
    b = run_one('recon', nwin, 1235)
    rep = os.path.join(L.RDIR, 'p33_otchet.md')
    lines = ['# P33: тактов TIMER2_OVF (ISR) на окно АЦП', '',
             'Снято на входе обработки окна: R 0x0B36, recon 0x1678.', '']
    lines.append('| окно | тактов R | тактов recon | отношение | acc R | acc recon |')
    lines.append('|---|---|---|---|---|---|')
    n = min(len(a), len(b))
    for i in range(n):
        ta, tb = a[i][1], b[i][1]
        accr = ' '.join('%d' % (a[i][2][11 + 2 * k] + 256 * a[i][2][12 + 2 * k])
                        for k in range(4))
        accc = ' '.join('%d' % (b[i][2][2 * k] + 256 * b[i][2][2 * k + 1])
                        for k in range(4))
        lines.append('| %d | %d | %d | %s | %s | %s |'
                     % (i + 1, ta, tb, ('%.2f' % (ta / tb)) if tb else '-',
                        accr, accc))
    txt = '\n'.join(lines) + '\n'
    with open(rep, 'w', encoding='utf-8') as f:
        f.write(txt)
    print()
    print(txt)


if __name__ == '__main__':
    main()
