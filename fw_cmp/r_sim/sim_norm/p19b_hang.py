# -*- coding: utf-8 -*-
"""P19b: почему реконструкция залипает на 9-м тике (гонка в p19).

Скрипт запускает recon (корневой main.elf) на том же стимуле, ставит точку на
входе в __vector_4 (0x019E) и делает подряд 12 остановов. Если реконструкция
перестала доходить до обработчика -- Ctrl-C и печатаем PC, регистры процессора и
периферию (EECR/EEDR/EEAR, ADCSRA, TCCR2, SREG, указатель стека).
"""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

RECON = os.path.join(L.ROOT, 'main.elf')
ISR = 0x019E
VCD = os.path.join(L.RDIR, 'p11_all.vcd')
PORT = 1242

IO_NAMES = {0x00: 'PIND', 0x01: 'DDRD', 0x02: 'PORTD', 0x03: 'PINC', 0x04: 'DDRC',
            0x05: 'PORTC', 0x06: 'PINB', 0x07: 'DDRB', 0x08: 'PORTB', 0x09: 'PINA',
            0x0A: 'DDRA', 0x0B: 'PORTA', 0x15: 'TIFR', 0x16: 'TIMSK', 0x25: 'TCCR2',
            0x06 + 0x20: 'ADCSRA', 0x3C: 'EECR', 0x3D: 'EEDR', 0x3E: 'EEARL', 0x3F: 'EEARH'}


def main():
    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, hexpath=RECON,
                logpath=os.path.join(L.RDIR, 'p19b.log'), wait=1.5)
    g = L.Gdb(port=PORT, elf=RECON, wait=1.0)
    print('sim alive: %s' % sim.alive())
    print(g.hbreak(ISR)[-200:])
    t_start = time.time()
    for i in range(12):
        t0 = time.time()
        try:
            out = g.cmd('continue', timeout=15)
            hit = ('Breakpoint' in out)
            print('continue %2d: wall %6.2f c | hit=%s' % (i + 1, time.time() - t0, hit))
        except RuntimeError:
            print('continue %2d: TIMEOUT wall %6.2f c' % (i + 1, time.time() - t0))
            print('  interrupt: %s' % g.interrupt())
            for c in ('p/x $pc', 'p/x $sp', 'p/x $sreg', 'x/i $pc',
                      'x/i $pc-8', 'bt'):
                try:
                    print('  %s -> %s' % (c, ' | '.join(
                        l.strip() for l in g.cmd(c).splitlines() if l.strip())))
                except Exception as e:                       # noqa: BLE001
                    print('  %s -> ERR %s' % (c, e))
            io = g.dump(0x20, 64)
            print('  I/O 0x00..0x3F:')
            for a in range(0, 64, 8):
                print('    %02X: %s' % (a, ' '.join('%02X' % v for v in io[a:a + 8])))
            print('  EECR=%02X EEDR=%02X EEAR=%02X%02X TCCR2=%02X TIMSK=%02X '
                  'TIFR=%02X ADCSRA=%02X SREG=%02X SP=%02X%02X DDRD=%02X PORTD=%02X'
                  % (io[0x3C], io[0x3D], io[0x3F], io[0x3E], io[0x25], io[0x39],
                     io[0x38], io[0x26], 0, io[0x5E], io[0x5D], io[0x01], io[0x02]))
            s = g.sram(0x00B0, 0x50)
            print('  SRAM 0xB0..0xFF: ' + ' '.join('%02X' % s[0xB0 + k] for k in range(0x50)))
            s2 = g.sram(0x0130, 0x14)
            print('  SRAM 0x130..0x143: ' + ' '.join('%02X' % s2[0x130 + k] for k in range(0x14)))
            break
        if not sim.alive():
            print('  simavr завершился: %s' % sim.log()[-300:])
            break
    try:
        g.quit()
    except Exception:
        pass
    sim.kill()
    print('wall total %.1f c' % (time.time() - t_start))


main()
