# -*- coding: utf-8 -*-
"""P58: БЫСТРЫЕ длинные прогоны R для ВРЕМЕННОЙ ДИАГРАММЫ выводов.

Отличие от p57: точка останова ставится не на вход в ISR (0x306C, 961 раз/с),
а на участок счёта СЕКУНД R: 0x7C8 `lds r16, 0x01A7` — этот блок исполняется
ровно 1 раз в секунду модельного времени (0x01A7 = секунды 0..59, при 0x3C
сбрасывается и 0x01A8 «минуты»++). Поэтому:

  * шаг между сэмплами = N секунд модельного времени => `ignore 1 (N-1)`;
  * стоимость gdb ~0.2-0.7 мс на хит, т.е. 10800 хитов за 3 ч — копейки;
  * основное время прогона = скорость simavr (~11x реального времени:
    60 с модели ≈ 5.5 с wall), т.е. 3 ч модели ≈ 18-20 мин wall.

Стимул VCD (8 входов АЦП + 2 входа дверей):
  cyc(t) — треугольник 0..1..0 периодом P (45 мин):
    FF Air  (ADC3 -> 0x00C7) = +6.5 ... +2.0 C
    FF Eva  (ADC2 -> 0x00C6) = -4.0 ...-20.0 C
    FRZ Air (ADC1 -> 0x00C5) = -14.0 ...-20.0 C
    Defrost (ADC0 -> 0x00C8) = -12.0 ...-18.0 C
  Двери: PD4 = дверь 1, PD3 = дверь 2; вне окон — статический низкий
  («закрыто»), внутри окна — меандр 25 Гц («открыто»).

Дамп на сэмпле: I/O 0x00..0x3F | 0x00B0..0x00DF | 0x01A0..0x01FF | 0x0200..0x0213.
Дополнительно печатается 0x01A7 (секунды R) — контроль 1 Гц.

Использование: python p58_long.py [A|B|C] [hours]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

TAG = (sys.argv[1] if len(sys.argv) > 1 else 'A').upper()
HOURS = float(sys.argv[2]) if len(sys.argv) > 2 else 3.0
PORT = {'A': 1241, 'B': 1242, 'C': 1243}.get(TAG, 1244)

HIT = 0x7C8             # lds r16, 0x01A7 — ровно 1 раз в секунду
PROF_DT = 30.0          # шаг пересчёта температур в VCD, с
BASE_DT = 60.0          # базовый шаг сэмпла, с

# --- сценарии -------------------------------------------------------------
# fine: (t_нач, t_кон, шаг) — участки с мелким шагом (с)
SCEN = {
    'A': dict(name='НОРМАЛЬНЫЙ ЦИКЛ: двери 30-33, 90-92, 150-153 мин',
              period=45.0,
              doors=[(30 * 60.0, 33 * 60.0, '1'), (90 * 60.0, 92 * 60.0, '2'),
                     (150 * 60.0, 153 * 60.0, '1')],
              fine=[(28 * 60.0, 35 * 60.0, 20.0), (89 * 60.0, 93 * 60.0, 20.0),
                    (149 * 60.0, 154 * 60.0, 20.0)],
              preload=[]),
    'B': dict(name='ТРЕВОГА ДВЕРИ: дверь 2 открыта 60-75 мин (15 мин!)',
              period=45.0,
              doors=[(30 * 60.0, 33 * 60.0, '1'), (60 * 60.0, 75 * 60.0, '2')],
              fine=[(59 * 60.0, 61.5 * 60.0, 1.0), (61.5 * 60.0, 63 * 60.0, 5.0),
                    (68 * 60.0, 76 * 60.0, 5.0)],
              preload=[]),
    'C': dict(name='ФОРС. ОТТАЙКА: SRAM 0x01DB<-8 на старте (кандидат счётчика)',
              period=45.0,
              doors=[(30 * 60.0, 33 * 60.0, '1')],
              fine=[(28 * 60.0, 35 * 60.0, 20.0)],
              preload=[(0x01DB, 8)]),
}

VCD = os.path.join(L.RDIR, 'p58_%s_in.vcd' % TAG)
OUT = os.path.join(L.RDIR, 'p58_%s.txt' % TAG)
SIMLOG = os.path.join(L.RDIR, 'p58_%s.simavr.log' % TAG)

SENS = [('adc0_3', 'FF Air  -> 0x00C7'), ('adc0_2', 'FF Eva  -> 0x00C6'),
        ('adc0_1', 'FRZ Air -> 0x00C5'), ('adc0_0', 'Defrost -> 0x00C8')]


def cyc(t, period_min):
    p = period_min * 60.0
    fr = (t % p) / p
    return 1.0 - abs(2.0 * fr - 1.0)


def temps(t, period_min):
    c = cyc(t, period_min)
    return (6.5 - 4.5 * c, -4.0 - 16.0 * c, -14.0 - 6.0 * c, -12.0 - 6.0 * c)


def make_vcd(sc, horizon):
    ev = []
    t = 0.0
    while t <= horizon + 0.5:
        tv = temps(t, sc['period'])
        ev.append((t, {SENS[i][0]: L.mv_for_temp(tv[i]) for i in range(4)}))
        t += PROF_DT
    L.write_vcd(VCD, horizon + 180.0, ev, door_hz=25.0, door_level=0,
                door_open=sc['doors'])
    return len(ev)


def schedule(sc, horizon):
    """список (t, шаг_сек) — сэмплы; шаг = сколько секунд модели до след."""
    ts = set()
    t = 0.0
    while t <= horizon:
        ts.add(round(t, 3))
        t += BASE_DT
    for (a, b, st) in sc['fine']:
        t = a
        while t <= min(horizon, b):
            ts.add(round(t, 3))
            t += st
    return sorted(ts)


def main():
    sc = SCEN[TAG]
    horizon = HOURS * 3600.0
    n_ev = make_vcd(sc, horizon)
    ts = schedule(sc, horizon)

    f = open(OUT, 'w', encoding='utf-8')
    f.write('# P58%s: %s\n' % (TAG, sc['name']))
    f.write('# горизонт %.0f c (%.2f ч); точка синхронизации 0x%03X '
            '(1 раз в секунду), базовый шаг %.0f c, мелкий шаг %s\n'
            % (horizon, HOURS, HIT, BASE_DT,
               ' '.join('%g-%g c/%gs' % (a, b, st) for (a, b, st) in sc['fine'])))
    f.write('# температурный профиль: треугольник %.0f мин: FF Air +6.5..+2.0 / '
            'FF Eva -4..-20 / FRZ Air -14..-20 / Defrost -12..-18 C\n'
            % sc['period'])
    f.write('# VCD: %d событий АЦП; двери: %s\n' % (n_ev, sc['doors']))
    if sc['preload']:
        f.write('# предустановка SRAM на первом сэмпле: %s\n'
                % ['0x%04X<-%d' % (a, v) for (a, v) in sc['preload']])
    f.write('# i | t_с | секR 0x01A7 | I/O 0x00..0x3F | 0x00B0..0x00DF | '
            '0x01A0..0x01FF | 0x0200..0x0213 (hex)\n')
    f.flush()
    print('P58%s старт: %s' % (TAG, sc['name']))
    print('сэмплов %d, модельное время %.2f ч' % (len(ts), HOURS))
    sys.stdout.flush()

    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0, logpath=SIMLOG, wait=1.5)
    t0 = time.time()
    stop = ''
    n_done = 0
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr умер: %s' % sim.log()[-300:])
        g.hbreak(HIT)
        prev = 0.0
        for i, t in enumerate(ts):
            nsec = max(1, int(round(t - prev)))     # сэмпл раз в nsec секунд
            prev = t
            try:
                if nsec > 1:
                    g.cmd('ignore 1 %d' % (nsec - 1))
                g.cmd('continue', timeout=600)
            except RuntimeError as e:
                stop = 'стоп на сэмпле %d (t=%.0f c): %s' % (i, t, str(e)[:120])
                break
            if not sim.alive():
                stop = 'simavr умер на сэмпле %d (t=%.0f c)' % (i, t)
                break
            if i == 0 and sc['preload']:
                for (a, v) in sc['preload']:
                    g.cmd('set {unsigned char}0x%08X = %d' % (0x800000 + a, v))
            io = g.dump(0x20, 64)
            b0 = g.dump(0x00B0, 0x30)
            b1 = g.dump(0x01A0, 0x60)
            b2 = g.dump(0x0200, 0x14)
            hio, h0, h1, h2 = L.hexs(io), L.hexs(b0), L.hexs(b1), L.hexs(b2)
            o7 = (0x01A7 - 0x01A0) * 2
            sec = int(h1[o7:o7 + 2], 16)
            f.write('%4d %7.1f %3d %s %s %s %s\n'
                    % (i, t, sec, hio, h0, h1, h2))
            f.flush()
            n_done += 1
            if i % 10 == 0 or i == len(ts) - 1:
                el = time.time() - t0
                print('  сэмпл %4d/%d  t=%7.1f c (%.2f ч)  секR=%2d  шаг %2d c  '
                      'wall %.0f c  ETA %.0f c'
                      % (i, len(ts), t, t / 3600.0, sec, nsec, el,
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
    print('--- ИТОГ P58%s: сэмплов %d, wall %.0f c, %s\n--- файл %s'
          % (TAG, n_done, time.time() - t0, stop or 'норма', OUT))
    sys.stdout.flush()


if __name__ == '__main__':
    main()
