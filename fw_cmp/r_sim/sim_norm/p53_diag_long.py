# -*- coding: utf-8 -*-
"""P53: ДЛИННЫЙ прогон R (часы модельного времени) для временной диаграммы
работы выводов. Точность по времени +- минуты, поэтому шаг сэмпла 60 c
(в 57692 раза больше одного тика TIMER2_OVF = 1.04 мс).

Стимул (VCD, 8 входов: 4 канала АЦП + 2 входа дверей):
  cyc(t) — треугольник 0..1..0 с периодом P (по умолчанию 45 мин):
  0 = «тёплый конец цикла» (компрессор только что включился),
  1 = «холодный конец» (компрессор может остановиться).
    FF Air  (ADC3 -> SRAM 0x00C7) = +6.5 ... +2.0 C   (+6.5 - 4.5*cyc)
    FF Eva  (ADC2 -> SRAM 0x00C6) = -4.0 ...-20.0 C   (-4.0 - 16.0*cyc)
    FRZ Air (ADC1 -> SRAM 0x00C5) = -14.0 ...-20.0 C  (-14.0 - 6.0*cyc)
    Defrost (ADC0 -> SRAM 0x00C8) = -12.0 ...-18.0 C  (-12.0 - 6.0*cyc)
  Двери: ВНЕ окон открытия — статический НИЗКИЙ (0x01F6/0x01F7 -> 0x32+,
  «дверь закрыта»); внутри окна — меандр 25 Гц («дверь открыта»).

Прогон: R (Arcelik ALASKA_V0_R6.bin) на simavr + avr-gdb, останов каждые
dt секунд модельного времени на входе в ISR 0x306C, дамп:
  I/O 0x00..0x3F | SRAM 0x00B0..0x00DF | 0x01A0..0x01FF | 0x0200..0x0213.
Результат: p53_R_long.txt  (строка = сэмпл: t|io|b1|b2|b3 в hex).

Использование: python p53_diag_long.py [hours] [dt] [period_min]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

HOURS = float(sys.argv[1]) if len(sys.argv) > 1 else 6.0
DT = float(sys.argv[2]) if len(sys.argv) > 2 else 60.0
PERIOD = float(sys.argv[3]) if len(sys.argv) > 3 else 45.0     # минуты
PORT = 1237

VCD = os.path.join(L.RDIR, 'p53_long.vcd')
OUT = os.path.join(L.RDIR, 'p53_R_long.txt')
SIMLOG = os.path.join(L.RDIR, 'p53_R_long.simavr.log')

# окна «дверь открыта»: (начало, конец, '1'=PD4/дв.1, '2'=PD3/дв.2)
DOOR_OPEN = [(45 * 60.0, 48 * 60.0, '1'),      # 45 мин — дв.1 на 3 мин
             (150 * 60.0, 152 * 60.0, '2'),    # 150 мин — дв.2 на 2 мин
             (255 * 60.0, 258 * 60.0, '1')]    # 255 мин — дв.1 на 3 мин

# ключ VCD-канала -> (SRAM, имя, t0-выражение)
SENS = [('adc0_3', 0x00C7, 'FF Air (воздух ХК)'),
        ('adc0_2', 0x00C6, 'FF Eva (испаритель ХК)'),
        ('adc0_1', 0x00C5, 'FRZ Air (воздух МК)'),
        ('adc0_0', 0x00C8, 'Defrost (оттайка МК)')]


def cyc(t):
    """Треугольник 0..1..0 с периодом PERIOD минут."""
    p = PERIOD * 60.0
    fr = (t % p) / p
    return 1.0 - abs(2.0 * fr - 1.0)


def temps(t):
    c = cyc(t)
    return (6.5 - 4.5 * c, -4.0 - 16.0 * c, -14.0 - 6.0 * c, -12.0 - 6.0 * c)


def make_vcd(horizon):
    ev = []
    t = 0.0
    while t <= horizon + 0.5:
        tv = temps(t)
        vals = {SENS[i][0]: L.mv_for_temp(tv[i]) for i in range(4)}
        if not ev:
            ev.append((0.0, vals))
        else:
            ev.append((t, vals))
        t += DT
    L.write_vcd(VCD, horizon, ev, door_hz=25.0, door_level=0,
                door_open=DOOR_OPEN)
    return len(ev)


def main():
    horizon = HOURS * 3600.0
    n_ev = make_vcd(horizon)
    nticks = max(1, int(round(DT / L.TICK_S)))
    lines = []
    lines.append('# P53: длинный прогон R: горизонт %.0f c (%.2f ч), сэмпл %.0f c '
                 '= %d тиков TIMER2_OVF, период цикла %.0f мин'
                 % (horizon, HOURS, DT, nticks, PERIOD))
    lines.append('# VCD событий АЦП: %d; окна открытия дверей: %s'
                 % (n_ev, DOOR_OPEN))
    lines.append('# тик | t_с | I/O 0x00..0x3F | SRAM 0x00B0..0x00DF | '
                 '0x01A0..0x01FF | 0x0200..0x0213 (hex)')
    print(lines[-2])
    sys.stdout.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    stop = ''
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-300:])
        g.hbreak(L.ISR_ENTRY)
        n = int(round(horizon / DT)) - 1
        for i in range(1, n + 1):
            try:
                if i > 1:
                    g.cmd('ignore 1 %d' % (nticks - 1))
                g.cmd('continue', timeout=600)
            except RuntimeError as e:
                stop = 'стоп на сэмпле %d: %s' % (i, str(e)[:80])
                break
            io = g.dump(0x20, 64)
            b1 = g.dump(0x00B0, 0x30)
            b2 = g.dump(0x01A0, 0x60)
            b3 = g.dump(0x0200, 0x14)
            lines.append('%5d %7.1f %s %s %s %s'
                         % (i, i * DT, L.hexs(io), L.hexs(b1), L.hexs(b2),
                            L.hexs(b3)))
            if i % 10 == 0 or i == n:
                el = time.time() - t0
                print('   сэмпл %4d / %d (%.1f ч модельного), wall %.0f c, '
                      'ETA %.0f c' % (i, n, i * DT / 3600.0, el,
                                      el / i * (n - i)))
                sys.stdout.flush()
            if not sim.alive():
                stop = 'simavr завершился (VCD исчерпан) на сэмпле %d' % i
                break
        try:
            g.quit()
        except Exception:
            pass
    except Exception as e:                                        # noqa: BLE001
        stop = 'ОШИБКА: %s' % e
    finally:
        sim.kill()
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('--- ИТОГ: сэмплов %d, wall %.0f c, %s\n--- файл %s'
          % (len(lines) - 3, time.time() - t0, stop or 'норма', OUT))
    sys.stdout.flush()


if __name__ == '__main__':
    main()
