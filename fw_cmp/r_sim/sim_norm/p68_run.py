# -*- coding: utf-8 -*-
"""P68: чистый прогон R со стимулом p58_A. Единственная точка останова 0x7C8
(счётчик секунд, 1 раз в секунду). Батчи по DT секунд модели.
Если continue не возвращается за WALL секунд - прерываем цель (Ctrl-C),
снимаем PC/SP/SREG/EECR и 12 инструкций вокруг PC.

Использование: python p68_run.py [batch_sec] [max_sec] [wall_timeout]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

DT = float(sys.argv[1]) if len(sys.argv) > 1 else 300.0
TMAX = float(sys.argv[2]) if len(sys.argv) > 2 else 14400.0
WALL = float(sys.argv[3]) if len(sys.argv) > 3 else 180.0
PORT = 1249
HIT = 0x7C8
VCD = os.path.join(L.RDIR, 'p58_A_in.vcd')
OUT = os.path.join(L.RDIR, 'p68.txt')
SIMLOG = os.path.join(L.RDIR, 'p68.simavr.log')


def main():
    assert os.path.exists(VCD), 'нет %s' % VCD
    f = open(OUT, 'w', encoding='utf-8')
    f.write('# P68: bp 0x%04X, батч %.0f c модели, таймаут %.0f c wall, горизонт %.0f c\n'
            % (HIT, DT, WALL, TMAX))
    f.write('# t_модели | wall | 0x00C0-0x00C8 | 0x00D1 | 0x01A7-0x01AC | примечание\n')
    f.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        g.hbreak(HIT)
        t = 0.0
        while t < TMAX:
            dt = min(DT, TMAX - t)
            if dt > 1:
                g.cmd('ignore 1 %d' % int(dt - 1))
            w0 = time.time()
            try:
                txt = g.cmd('continue', timeout=WALL)
                ok = True
            except RuntimeError as e:
                txt = str(e)
                ok = False
            w = time.time() - w0
            try:
                vals = g.dump(0x00C0, 9)
                d1 = g.dump(0x00D1, 1)
                mn = g.dump(0x01A7, 6)
                s = '%s | %02X | %s' % (' '.join('%02X' % b for b in vals),
                                        d1[0], ' '.join('%02X' % b for b in mn))
            except Exception as e:                                   # noqa: BLE001
                s = '(дамп не удался: %s)' % e
            note = 'ok' if ok else 'НЕТ ВОЗВРАТА continue'
            line = '%8.0f | %5.1f | %s | %s' % (t + dt, w, s, note)
            print('  ' + line)
            sys.stdout.flush()
            f.write(line + '\n')
            if not ok:
                okint = g.interrupt(wait=1.0)
                if okint:
                    reg = g.cmd('printf "R: PC=%x SP=%x SREG=%x\\n", $pc, $sp, $sreg',
                                timeout=15)
                    dis = g.cmd('x/14i $pc', timeout=20)
                    eecr = -1
                    try:
                        eecr = g.dump(0x3C, 1)[0]
                    except Exception:
                        pass
                    f.write('ПРЕРВАНО: %s\nEECR(0x1C)=%02X\n%s\n'
                            % (reg[-200:].replace('\n', ' '), eecr, dis))
                    print(reg[-200:])
                    print(dis)
                    # ещё раз: продолжит ли цель после прерывания?
                    try:
                        txt2 = g.cmd('continue', timeout=30)
                        f.write('после прерывания continue вернулся (значит это была'
                                ' не бесконечность):\n%s\n' % txt2[-500:])
                    except RuntimeError:
                        f.write('после прерывания continue снова не вернулся за 30 c'
                                ' (бесконечный цикл)\n')
                else:
                    f.write('не удалось прервать цель\n')
                f.flush()
                break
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
    print('--- ИТОГ P68: wall %.0f c -> %s' % (time.time() - t0, OUT))


if __name__ == '__main__':
    main()
