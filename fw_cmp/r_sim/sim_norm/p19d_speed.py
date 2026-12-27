# -*- coding: utf-8 -*-
"""P19d (ред. 2): почему съём проб у реконструкции тормозит.

Тест 1 : без точек останова, 15 c wall -> сколько модельного времени прошло
         (по VCD-датчику sensor_filtered + по счётчикам самой прошивки).
Тест 1b: 40 подряд идущих остановов на входе __vector_4 (0x019E) с полной
         телеметрией: tick_10/tick_100/sec/min/uptime, строка панели, PORTB/D.
         Проверяет, действительно ли 1 останов = 1 тик 1.04 мс.
Тест 2 : механизм остановов (ignore 999 + continue, таймаут 60 c):
         a) hbreak + file main.elf    b) break + file main.elf
         c) break + file main_wrap.hex (без карты памяти, как у R)
"""
import os
import re
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

ELF = os.path.join(L.ROOT, 'main.elf')
HEXW = os.path.join(L.RDIR, 'main_wrap.hex')
VCD = os.path.join(L.RDIR, 'p11_all.vcd')
ISR = 0x019E
C = [0x00C4, 0x00C5, 0x00C6, 0x00C7, 0x00C8]        # mux/seg/row/mode


def tele(g):
    """Телеметрия recon: счётчики времени + строка панели + порты."""
    s = g.sram(0x00D7, 0x38)          # 0x00D7..0x010E (uptime/счётчики/adc_temp_val)
    sv = g.sram(0x0101, 0x04)         # sensor_filtered
    p = g.sram(0x00C4, 0x05)
    io = g.dump(0x30, 12)             # PIND..PORTC, PINB..PORTB
    return ('uptime=%02X%02X sec=%02X min=%02X tick100=%02X tick10=%02X | '
            'adc=%02X filt=%s | c4..c8=%s | PORTD=%02X PORTB=%02X'
            % (s[0x00D9], s[0x00DA], s[0x00FA], s[0x00F9], s[0x00FB], s[0x00FC],
               s[0x010E], ' '.join('%02X' % sv[0x0101 + i] for i in range(4)),
               ' '.join('%02X' % p[a] for a in C), io[2], io[8]))


def test1(secs=15.0):
    print('=== Тест 1: скорость симуляции recon БЕЗ точек останова (%.0f c wall) ===' % secs)
    sim = L.Sim(in_vcd=VCD, port=1250, verbose=0, hexpath=ELF,
                logpath=os.path.join(L.RDIR, 'p19d_t1.log'), wait=1.5)
    g = L.Gdb(port=1250, elf=ELF, wait=1.0)
    print('  старт: %s' % tele(g))
    th = threading.Thread(target=lambda: g.cmd('continue', timeout=120))
    th.start()
    t0 = time.time()
    time.sleep(secs)
    ok = g.interrupt()
    print('  через %.1f c wall (Ctrl-C %s):\n    %s' % (time.time() - t0, ok, tele(g)))
    try:
        g.quit()
    except Exception:
        pass
    sim.kill()
    sys.stdout.flush()


def test1b(n=40):
    print('=== Тест 1b: %d подряд идущих остановов на 0x%04X ===' % (n, ISR))
    sim = L.Sim(in_vcd=VCD, port=1252, verbose=0, hexpath=ELF,
                logpath=os.path.join(L.RDIR, 'p19d_t1b.log'), wait=1.5)
    g = L.Gdb(port=1252, elf=ELF, wait=1.0)
    out = g.cmd('hbreak *0x%04x' % ISR)
    m = re.search(r'[Bb]reakpoint (\d+)', out)
    bp = int(m.group(1)) if m else 1
    print('  точка %d, тип: %s' % (bp, [l.strip() for l in
          g.cmd('info breakpoints').splitlines() if 'breakpoint' in l.lower()]))
    t0 = time.time()
    for i in range(1, n + 1):
        o = g.cmd('continue', timeout=60)
        hit = ('Breakpoint %d' % bp) in o
        if i <= 5 or i % 5 == 0 or not hit:
            print('  #%-3d wall %6.2f c hit=%s | %s' % (i, time.time() - t0, hit, tele(g)))
        if not hit:
            print('  СТОП: останов не на анкере, вывод:\n%s' % o[-400:])
            break
    print('  итого %d остановов за %.1f c wall' % (n, time.time() - t0))
    try:
        g.quit()
    except Exception:
        pass
    sim.kill()
    sys.stdout.flush()


def test2(variant, simfile, gdbfile, use_hbreak, budget=60):
    print('=== Тест 2%s: %s, sim=%s gdb=%s ==='
          % (variant, 'hbreak' if use_hbreak else 'break',
             os.path.basename(simfile), os.path.basename(gdbfile)))
    port = 1260 + (ord(variant) - ord('a'))
    sim = L.Sim(in_vcd=VCD, port=port, verbose=0, hexpath=simfile,
                logpath=os.path.join(L.RDIR, 'p19d_t2%s.log' % variant), wait=1.5)
    g = L.Gdb(port=port, elf=gdbfile, wait=1.0)
    out = g.cmd('hbreak *0x%04x' % ISR) if use_hbreak else g.cmd('break *0x%04x' % ISR)
    ln = [l.strip() for l in out.splitlines() if 'breakpoint' in l.lower()]
    print('  установка: %s' % (ln[-1][:120] if ln else out[-120:]))
    m = re.search(r'[Bb]reakpoint (\d+)', out)
    bp = int(m.group(1)) if m else 1
    print('  тип: %s' % [l.strip() for l in g.cmd('info breakpoints').splitlines()
                         if 'breakpoint' in l.lower()])
    try:
        g.cmd('ignore %d 999' % bp)
        t0 = time.time()
        try:
            o = g.cmd('continue', timeout=budget)
            hit = ('Breakpoint %d' % bp) in o
            print('  ignore 999: wall %6.2f c hit=%s' % (time.time() - t0, hit))
        except RuntimeError:
            print('  ignore 999: wall %6.2f c ТАЙМАУТ' % (time.time() - t0))
            g.interrupt()
        print('  после: %s' % tele(g))
    finally:
        try:
            g.quit()
        except Exception:
            pass
        sim.kill()
        sys.stdout.flush()


if not os.path.exists(HEXW):
    import subprocess
    objcopy = (r'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools'
               r'\avr-gcc\avr-gcc-8.5.0-2-x64-windows\bin\avr-objcopy.exe')
    subprocess.run([objcopy, '-O', 'ihex', ELF, HEXW], check=True, cwd=L.ROOT)
    print('собран %s' % HEXW)

what = sys.argv[1] if len(sys.argv) > 1 else 'all'
if what in ('all', '1'):
    test1()
if what in ('all', '1b'):
    test1b()
if what in ('all', '2'):
    test2('a', ELF, ELF, True)
    test2('b', ELF, ELF, False)
    test2('c', HEXW, HEXW, False)
print('готово')
