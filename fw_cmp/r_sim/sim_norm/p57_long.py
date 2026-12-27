# -*- coding: utf-8 -*-
"""P57: длинные прогоны R (часы модельного времени) для ВРЕМЕННОЙ ДИАГРАММЫ
работы выводов. Три сценария запускаются ПАРАЛЛЕЛЬНО (разные порты gdb).

Точность по времени +- минуты, поэтому базовый шаг сэмпла 60 c; внутри окон
открытия дверей и +-3 мин вокруг — шаг 20 c (нужно для тревоги/буззера).

Стимул (VCD, 8 входов АЦП + 2 входа дверей), такой же по смыслу, как в p53:
  cyc(t) — треугольник 0..1..0 с периодом P (по умолчанию 45 мин):
    FF Air  (ADC3 -> SRAM 0x00C7) = +6.5 ... +2.0 C   (+6.5 - 4.5*cyc)
    FF Eva  (ADC2 -> SRAM 0x00C6) = -4.0 ...-20.0 C   (-4.0 - 16.0*cyc)
    FRZ Air (ADC1 -> SRAM 0x00C5) = -14.0 ...-20.0 C  (-14.0 - 6.0*cyc)
    Defrost (ADC0 -> SRAM 0x00C8) = -12.0 ...-18.0 C  (-12.0 - 6.0*cyc)
  Двери: PD4 = дверь 1, PD3 = дверь 2; ВНЕ окон — статический НИЗКИЙ
  («закрыто»), ВНУТРИ окна — меандр 25 Гц («открыто»).

Дамп на каждом сэмпле (останов на входе в ISR 0x306C, ignore N):
  I/O 0x00..0x3F | SRAM 0x00B0..0x00DF | 0x01A0..0x01FF | 0x0200..0x0213.

Выход: p57_<TAG>.txt, строки дописываются сразу (частичный прогон пригоден).
Формат: tick t_s | I/O | B0 | B1 | B2 (hex-строки).

Использование: python p57_long.py [A|B|C] [hours]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

TAG = (sys.argv[1] if len(sys.argv) > 1 else 'A').upper()
HOURS = float(sys.argv[2]) if len(sys.argv) > 2 else 3.0
PORT = {'A': 1241, 'B': 1242, 'C': 1243}.get(TAG, 1244)

BASE_DT = 60.0          # базовый шаг сэмпла, с
FINE_DT = 20.0          # шаг внутри окон дверей (+-3 мин), с
FINE_WIN = 180.0
PROF_DT = 30.0          # шаг пересчёта температурного профиля в VCD, с

D_M1 = (30 * 60.0, 33 * 60.0, '1')      # дверь 1 открыта 3 мин
D_M2 = (90 * 60.0, 92 * 60.0, '2')      # дверь 2 открыта 2 мин
D_M3 = (150 * 60.0, 153 * 60.0, '1')
D_LONG = (60 * 60.0, 75 * 60.0, '2')    # дверь 2 оставлена открытой 15 мин

SCEN = {
    'A': dict(name='НОРМАЛЬНЫЙ ЦИКЛ: двери 30-33, 90-92, 150-153 мин',
              period=45.0, doors=[D_M1, D_M2, D_M3], preload=[]),
    'B': dict(name='ТРЕВОГА ДВЕРИ: дверь 2 открыта 60-75 мин, затем 150-153',
              period=45.0, doors=[D_M1, D_LONG, D_M3], preload=[]),
    'C': dict(name='ФОРС. ОТТАЙКА: на старте SRAM 0x01DB<-8 (кандидат счётчика)',
              period=45.0, doors=[D_M1, D_M3], preload=[(0x01DB, 8)]),
}

VCD = os.path.join(L.RDIR, 'p57_%s_in.vcd' % TAG)
OUT = os.path.join(L.RDIR, 'p57_%s.txt' % TAG)
SIMLOG = os.path.join(L.RDIR, 'p57_%s.simavr.log' % TAG)


def cyc(t, period_min):
    p = period_min * 60.0
    fr = (t % p) / p
    return 1.0 - abs(2.0 * fr - 1.0)


def temps(t, period_min):
    c = cyc(t, period_min)
    return (6.5 - 4.5 * c, -4.0 - 16.0 * c, -14.0 - 6.0 * c, -12.0 - 6.0 * c)


# ключ VCD-канала: (канал АЦП -> датчик SRAM)
SENS = [('adc0_3', 'FF Air  -> 0x00C7'),
        ('adc0_2', 'FF Eva  -> 0x00C6'),
        ('adc0_1', 'FRZ Air -> 0x00C5'),
        ('adc0_0', 'Defrost -> 0x00C8')]


def make_vcd(sc, horizon):
    ev = []
    t = 0.0
    while t <= horizon + 0.5:
        tv = temps(t, sc['period'])
        ev.append((t, {SENS[i][0]: L.mv_for_temp(tv[i]) for i in range(4)}))
        t += PROF_DT
    L.write_vcd(VCD, horizon + 120.0, ev, door_hz=25.0, door_level=0,
                door_open=sc['doors'])
    return len(ev)


def schedule(sc, horizon):
    ts = set()
    t = 0.0
    while t <= horizon:
        ts.add(round(t, 3))
        t += BASE_DT
    for (a, b, w) in sc['doors']:
        t = max(0.0, a - FINE_WIN)
        while t <= min(horizon, b + FINE_WIN):
            ts.add(round(t, 3))
            t += FINE_DT
    return sorted(ts)


def main():
    sc = SCEN[TAG]
    horizon = HOURS * 3600.0
    n_ev = make_vcd(sc, horizon)
    ts = schedule(sc, horizon)

    f = open(OUT, 'w', encoding='utf-8')
    f.write('# P57%s: %s\n' % (TAG, sc['name']))
    f.write('# горизонт %.0f c (%.2f ч), сэмпл: база %.0f c, окна дверей %.0f c '
            '(+/-%.0f c); температурный профиль %s, период %.0f мин\n'
            % (horizon, HOURS, BASE_DT, FINE_DT, FINE_WIN,
               'треугольник FF Air +6.5..+2.0 / FF Eva -4..-20 / '
               'FRZ Air -14..-20 / Defrost -12..-18 C', sc['period']))
    f.write('# VCD: %d событий АЦП; двери: %s\n' % (n_ev, sc['doors']))
    if sc['preload']:
        f.write('# предустановка SRAM на первом сэмпле: %s\n'
                % ['0x%04X<-%d' % (a, v) for (a, v) in sc['preload']])
    f.write('# tick | t_с | I/O 0x00..0x3F | SRAM 0x00B0..0x00DF | '
            '0x01A0..0x01FF | 0x0200..0x0213 (hex)\n')
    f.flush()
    print('P57%s старт: %s' % (TAG, sc['name']))
    print('сэмплов %d, модельное время %.1f ч' % (len(ts), HOURS))
    sys.stdout.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    stop = ''
    n_done = 0
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr умер: %s' % sim.log()[-300:])
        g.hbreak(L.ISR_ENTRY)
        prev_t = 0.0
        for i, t in enumerate(ts):
            dt = t - prev_t
            prev_t = t
            nticks = max(1, int(round(dt / L.TICK_S)))
            try:
                if i > 0 and nticks > 1:
                    g.cmd('ignore 1 %d' % (nticks - 1))
                g.cmd('continue', timeout=240)
            except RuntimeError as e:
                stop = 'стоп на сэмпле %d (t=%.0f c): %s' % (i, t, str(e)[:120])
                break
            if not sim.alive():
                stop = ('simavr умер на сэмпле %d (t=%.0f c): %s'
                        % (i, t, sim.log()[-200:].replace('\n', ' ')))
                break
            if i == 0 and sc['preload']:
                for (a, v) in sc['preload']:
                    g.cmd('set {unsigned char}0x%08X = %d' % (0x800000 + a, v))
            io = g.dump(0x20, 64)
            b0 = g.dump(0x00B0, 0x30)
            b1 = g.dump(0x01A0, 0x60)
            b2 = g.dump(0x0200, 0x14)
            f.write('%5d %7.1f %s %s %s %s\n'
                    % (i, t, L.hexs(io), L.hexs(b0), L.hexs(b1), L.hexs(b2)))
            f.flush()
            n_done += 1
            el = time.time() - t0
            print('  сэмпл %3d/%d  t=%7.1f c (%.2f ч)  ticks %6d  wall %.0f c  '
                  'ETA %.0f c' % (i, len(ts), t, t / 3600.0, nticks, el,
                                  (el / (i + 1)) * (len(ts) - 1 - i)))
            sys.stdout.flush()
        try:
            g.quit()
        except Exception:
            pass
    except Exception as e:                                        # noqa: BLE001
        stop = 'ОШИБКА: %s' % e
    finally:
        sim.kill()
        f.close()
    print('--- ИТОГ P57%s: сэмплов %d, wall %.0f c, %s\n--- файл %s'
          % (TAG, n_done, time.time() - t0, stop or 'норма', OUT))
    sys.stdout.flush()


if __name__ == '__main__':
    main()
