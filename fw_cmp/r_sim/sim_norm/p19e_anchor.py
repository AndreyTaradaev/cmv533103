# -*- coding: utf-8 -*-
"""P19e: съём проб у реконструкции по анкеру "1 секунда" (без ignore).

В обработчике recon ветка 1-секундного события:
    0x0CF8  sts tick_100,0      (tick_100 >= 100 -> 1000 входов в ISR)
    0x0CFC  lds r24,0x0143      <-- АНКЕР: ровно 1 раз на 1000 тиков = 1.04 c
    0x0D00  ori r24,0x01
    0x0D02  sts 0x0143,r24
Поэтому один ВИДИМЫЙ останов = одна модельная секунда: ни `ignore`, ни
дорогих "невидимых" остановов не нужно.

Этап 1 (--probe N): N остановов, печать wall-времени каждого -> понять
стоимость остановa и скорость симуляции.
Этап 2 (--run N): полный прогон, запись сэмплов в p19e_recon.txt (тот же
формат блоков, что у R в p19_R.txt).
"""
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

ELF = os.path.join(L.ROOT, 'main.elf')
VCD = os.path.join(L.RDIR, 'p11_all.vcd')
ANCHOR = 0x0CFC
DUMPS = [(0x00B0, 49), (0x0100, 80), (0x00C4, 8)]
PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']


def T(g, c, timeout=20):
    return g.cmd(c, timeout=timeout)


def tele(g):
    s = g.sram(0x00D7, 0x38)
    p = g.sram(0x00C4, 0x08)
    io = g.dump(0x30, 12)
    return ('uptime=%02X%02X sec=%02X min=%02X tick100=%02X tick10=%02X '
            'adc=%02X filt=%s row=%02X seg=%02X mux=%02X | PORTD=%02X PORTB=%02X'
            % (s[0x00D9], s[0x00DA], s[0x00FA], s[0x00F9], s[0x00FB], s[0x00FC],
               s[0x010E], ' '.join('%02X' % s[0x0101 + i] for i in range(4)),
               p[0x00C6], p[0x00C5], p[0x00C4], io[2], io[8]))


def main():
    stage = sys.argv[1] if len(sys.argv) > 1 else '--probe'
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 20
    port = 1270
    sim = L.Sim(in_vcd=VCD, port=port, verbose=0, hexpath=ELF,
                logpath=os.path.join(L.RDIR, 'p19e.log'), wait=1.5)
    g = L.Gdb(port=port, elf=ELF, wait=1.0)
    out = T(g, 'hbreak *0x%04x' % ANCHOR)
    m = re.search(r'[Bb]reakpoint (\d+)', out)
    bp = int(m.group(1)) if m else 1
    print('анкер 0x%04X, точка %d: %s' % (ANCHOR, bp, [l.strip() for l in
          T(g, 'info breakpoints').splitlines() if 'breakpoint' in l.lower()]))
    rows = []
    t0 = time.time()
    for i in range(1, n + 1):
        tw = time.time()
        try:
            o = T(g, 'continue', timeout=120)
        except RuntimeError as e:
            print('#%-3d ТАЙМАУТ: %s' % (i, str(e)[-300:]))
            g.interrupt()
            break
        hit = ('Breakpoint %d' % bp) in o
        if not hit:
            print('#%-3d останов не на анкере:\n%s' % (i, o[-400:]))
            break
        io = g.dump(0x30, 12)
        blocks = [g.dump(a, cnt) for (a, cnt) in DUMPS]
        rows.append((i * 1040, io, blocks))
        if stage == '--probe':
            print('#%-3d wall %6.2f c (тик-в-тик %5.2f c) | %s'
                  % (i, time.time() - t0, time.time() - tw, tele(g)))
        else:
            if i % 25 == 0:
                print('  %d проб, модельного %.0f c, wall %.0f c'
                      % (i, i * 1.04, time.time() - t0))
                sys.stdout.flush()
    if stage == '--run':
        p = os.path.join(L.RDIR, 'p19e_recon.txt')
        with open(p, 'w', encoding='utf-8') as f:
            f.write('# recon (анкер 1-с тик 0x%04X): tick t_s | %s | A B C (hex)\n'
                    % (ANCHOR, ' '.join(PORTN)))
            for (tk, io, bl) in rows:
                f.write('%6d %7.2f | %s | %s | %s | %s\n'
                        % (tk, tk * L.TICK_S, ' '.join('%02X' % v for v in io),
                           ' '.join('%02X' % v for v in bl[0]),
                           ' '.join('%02X' % v for v in bl[1]),
                           ' '.join('%02X' % v for v in bl[2])))
        print('записано %d проб -> %s' % (len(rows), p))
    print('итого %d проб за %.1f c wall' % (len(rows), time.time() - t0))
    try:
        g.quit()
    except Exception:
        pass
    sim.kill()


main()
