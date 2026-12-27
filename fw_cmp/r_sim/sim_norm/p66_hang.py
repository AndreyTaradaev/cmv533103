# -*- coding: utf-8 -*-
"""P66: ПОЧЕМУ R «зависает» на ~4440 с модельного времени (все длинные прогоны
p57/p58 умерли одинаково).

В прошивке R всего три самозамкнутых цикла:
  0x2DCC: sbic EECR,1 (EEWE) ; rjmp .-4   - ожидание конца записи EEPROM
  0x2DDC: то же (вторая копия)
  0x3ABA: rjmp .-2                        - ловушка while(1) в конце ПЗУ

Скрипт ставит точки останова на все четыре адреса (плюс 0x7C8 - счётчик секунд
R, 1 раз в секунду), идёт батчами по DT секунд и смотрит:
  * какая точка срабатывает;
  * если continue не возвращается - прерывает цель (Ctrl-C) и снимает PC.

Стимул: статический профиль АЦП + двери закрыты (статический низкий PD3/PD4).

Использование: python p66_hang.py [batch_sec] [max_sec]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

DT = float(sys.argv[1]) if len(sys.argv) > 1 else 600.0     # секунд модели в батче
TMAX = float(sys.argv[2]) if len(sys.argv) > 2 else 6000.0
PORT = 1247
HIT = 0x7C8
BPS = {0x2DCC: 'EEPROM-ожидание 1', 0x2DDC: 'EEPROM-ожидание 2',
       0x3ABA: 'ЛОВУШКА while(1)'}

VCD = os.path.join(L.RDIR, 'p66_in.vcd')
OUT = os.path.join(L.RDIR, 'p66.txt')
SIMLOG = os.path.join(L.RDIR, 'p66.simavr.log')

# статические температуры датчиков (как в p58: adc0_3->0x00C7 'FF Air' и т.д.)
STAT = (5.0, -10.0, -16.0, -10.0)          # FF Air, FF Eva, FRZ Air, Defrost


def main():
    ev = [(0.0, {ch: L.mv_for_temp(t) for ch, t in
                 zip(('adc0_3', 'adc0_2', 'adc0_1', 'adc0_0'), STAT)})]
    L.write_vcd(VCD, TMAX + 600.0, ev, door_hz=0, door_level=0, door_open=None)

    f = open(OUT, 'w', encoding='utf-8')
    f.write('# P66: поиск причины зависания R (статические датчики, двери закрыты)\n')
    f.write('# точки останова: 0x%04X (1 c), %s\n'
            % (HIT, ', '.join('0x%04X %s' % (a, n) for a, n in BPS.items())))
    f.write('# батч %.0f c модели, горизонт %.0f c\n' % (DT, TMAX))
    f.write('# откл_с | EECR(0x3C) | PC | событие\n')
    f.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        g.cmd('set confirm off')
        g.hbreak(HIT)
        for a in BPS:
            g.cmd('hbreak *0x%04x' % a)
        # нумерация точек: 1 = 0x7C8, далее в порядке BPS
        ev_txt = []
        t = 0.0
        n = 0
        while t < TMAX:
            n += 1
            dt = min(DT, TMAX - t)
            if dt > 1:
                g.cmd('ignore 1 %d' % int(dt - 1))
            try:
                txt = g.cmd('continue', timeout=420)
            except RuntimeError as e:
                txt = str(e)
                ev_txt.append((t, 'ТАЙМАУТ continue (нет 0x7C8)'))
                ok = g.interrupt()
                pc = '?'
                if ok:
                    reg = g.cmd('printf "PC=%x\\n", $pc', timeout=10)
                    pc = [w for w in reg.replace('\\n', ' ').split() if w.startswith('PC=')]
                    pc = pc[0][3:] if pc else '?'
                    dis = g.cmd('x/8i $pc', timeout=15)
                else:
                    dis = '(не удалось прервать)'
                eecr = -1
                try:
                    eecr = g.dump(0x3C, 1)[0]
                except Exception:
                    pass
                f.write('%7.0f | %02X | %s | ТАЙМАУТ; вокруг PC:\n%s\n'
                        % (t + dt, eecr, pc, dis))
                f.flush()
                print('  ТАЙМАУТ на t=%.0f c, PC=%s EECR=%02X' % (t + dt, pc, eecr))
                print(dis)
                break
            hits = [a for a in BPS if ('%04x' % a) in txt.lower()]
            eecr = -1
            try:
                eecr = g.dump(0x3C, 1)[0]
            except Exception:
                pass
            s = ''
            if hits:
                s = 'СРАБОТАЛА точка: ' + ', '.join('0x%04X %s' % (h, BPS[h]) for h in hits)
                ev_txt.append((t + dt, s))
                f.write('%7.0f | %02X | | %s\n--- вывод gdb ---\n%s\n'
                        % (t + dt, eecr, s, txt[-1500:]))
                f.flush()
                print('  t=%.0f c: %s' % (t + dt, s))
                # продолжаем ещё немного, чтобы увидеть, снимется ли ожидание
                try:
                    txt2 = g.cmd('continue', timeout=120)
                    f.write('  продолжение после точки:\n%s\n' % txt2[-800:])
                    f.flush()
                except RuntimeError as e2:
                    f.write('  продолжение не вернулось (ожидание держится)\n')
                    f.flush()
                    break
            t += dt
            print('  t=%6.0f c  EECR=%02X  wall %.0f c' % (t, eecr, time.time() - t0))
            sys.stdout.flush()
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
    print('--- ИТОГ P66: wall %.0f c, файл %s' % (time.time() - t0, OUT))


if __name__ == '__main__':
    main()
