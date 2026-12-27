# -*- coding: utf-8 -*-
"""P67: воспроизведение «зависания» p58 (те же стимул и шаг 60 с) с точками
останова на ожиданиях EEPROM и на ловушке + снятие PC по таймауту.

Использование: python p67_hang2.py [batch_sec] [max_sec]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L
import p58_long as P58

DT = float(sys.argv[1]) if len(sys.argv) > 1 else 60.0
TMAX = float(sys.argv[2]) if len(sys.argv) > 2 else 5400.0
PORT = 1248
HIT = 0x7C8
BPS = {0x2DCC: 'EEPROM-ожидание 1', 0x2DDC: 'EEPROM-ожидание 2',
       0x3ABA: 'ЛОВУШКА while(1)', 0x2B82: 'button_mode_update: код 8 (сброс)'}

VCD = os.path.join(L.RDIR, 'p58_A_in.vcd')
OUT = os.path.join(L.RDIR, 'p67.txt')
SIMLOG = os.path.join(L.RDIR, 'p67.simavr.log')

DUMP = [(0x00C5, 4), (0x00D1, 1), (0x01D1, 8), (0x01A7, 6)]


def main():
    assert os.path.exists(VCD), 'нет %s - сначала запустите p58_long.py A' % VCD
    f = open(OUT, 'w', encoding='utf-8')
    f.write('# P67: стимул p58_A (треугольник 45 мин + двери 30-33/90-92/150-153 мин)\n')
    f.write('# точки: 0x%04X(1 c), %s\n' % (HIT, ', '.join(
        '0x%04X %s' % (a, n) for a, n in BPS.items())))
    f.write('# батч %.0f c, горизонт %.0f c\n# t | 0x00C5-8 0x00D1 0x01D1-8 0x01A7 | событие\n'
            % (DT, TMAX))
    f.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        g.hbreak(HIT)
        for a in BPS:
            g.cmd('hbreak *0x%04x' % a)
        t = 0.0
        while t < TMAX:
            dt = min(DT, TMAX - t)
            if dt > 1:
                g.cmd('ignore 1 %d' % int(dt - 1))
            stuck = False
            try:
                txt = g.cmd('continue', timeout=150)
            except RuntimeError as e:
                txt = str(e)
                stuck = True
            eecr = -1
            try:
                eecr = g.dump(0x3C, 1)[0]
            except Exception:
                pass
            vals = ''
            try:
                v = []
                for a, n in DUMP:
                    v += ['%02X' % b for b in g.dump(a, n)]
                vals = ' '.join(v)
            except Exception:
                pass
            hits = [a for a in BPS if ('%04x' % a) in txt.lower()]
            line = '%7.0f | %s | EECR=%02X | %s' % (
                t + dt, vals, eecr,
                ('ТОЧКА ' + ','.join('0x%04X:%s' % (h, BPS[h]) for h in hits)) if hits
                else ('ТАЙМАУТ' if stuck else 'ok'))
            print('  ' + line)
            sys.stdout.flush()
            f.write(line + '\n')
            if hits or stuck:
                g.interrupt()
                reg = g.cmd('printf "PC=%x SP=%x\\n", $pc, $sp', timeout=10)
                dis = g.cmd('x/12i $pc', timeout=15)
                f.write('PC/SP: %s\n%s\n' % (reg[-200:], dis))
                print(reg[-200:])
                print(dis)
                f.flush()
                if stuck:
                    break
                t += dt
                continue
            t += dt
        try:
            g.quit()
        except Exception:
            pass
    except Exception as e:                                          # noqa: BLE001
        print('ОШИБКА: %s' % e)
        f.write('ОШИБКА: %s\n' % e)
    finally:
        sim.kill()
        f.close()
    print('--- ИТОГ P67: wall %.0f c -> %s' % (time.time() - t0, OUT))


if __name__ == '__main__':
    main()
