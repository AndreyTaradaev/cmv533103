# -*- coding: utf-8 -*-
"""P36: ФАЗОВЫЙ анализ расхождения датчиков (только по данным p32, без simavr).

Гипотеза: окна АЦП у R и recon идут с РАЗНЫМ периодом (R ~1022 тика, recon 1020),
поэтому выборки внутри окна берутся в чуть разные моменты рампы. Тогда:
  sum_R(i) - sum_rec(i) = 255 * slope(t_i) * tau(i),  tau(i) = i*(Trec - TR)
то есть dsum растёт ЛИНЕЙНО по номеру окна, а нормированный сдвиг tau(i)
(в долях окна) должен быть линейной функцией i.

Проверки:
  1) наклон dsum(i) -> tau(i) в мс/окно (ожидание ~ -2 мс/окно);
  2) опубликованные значения (sensor_filtered) должны совпадать ТОЧНО, если
     разрешить сдвиг на одно окно -> расхождение носит характер фазы, не данных.

Запуск: python p36_phase_fit.py
"""
import os

HERE = os.path.dirname(os.path.abspath(__file__))
TICK_MS = 65.0 * 64.0 / 4000.0     # 1.04 мс на тик TIMER2


def load(tag):
    rows = []
    with open(os.path.join(HERE, 'p32_%s.txt' % tag), encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            p = ln.split('|')
            h = p[0].split()
            idx, ms = int(h[0]), int(h[1])
            scan = int(p[1].strip(), 16)
            val = int(p[2].strip(), 16)
            acc = [int(x) for x in p[3].split()]
            sf = [int(x, 16) for x in p[4].split()]
            rows.append(dict(i=idx, ms=ms, scan=scan, val=val,
                             sum=sum(acc) / 4.0, acc=acc, sf=sf))
    return rows


def main():
    R = load('R')
    C = load('recon')
    n = min(len(R), len(C))
    print('P36: фазовый анализ окна АЦП. окон: R %d, recon %d, сравнено %d'
          % (len(R), len(C), n))

    # --- 1. период окна по суммам: sum = 255 * код (проверка кратности) ---
    bad = 0
    for i in range(n):
        for name, r in (('R', R[i]), ('recon', C[i])):
            for ch in range(4):
                if r['acc'][ch] % 255:
                    bad += 1
    print('\n===== 1. КРАТНОСТЬ 255 (число выборок в окне) =====')
    print('  окон с суммой, не делящейся на 255: %d из %d  -> считаем выборки = 255'
          % (bad, 2 * n * 4))
    print('  пример окна 41: R acc=%s  recon acc=%s'
          % (R[40]['acc'], C[40]['acc']))

    # --- 2. tau(i): наклон (в долях окна) ---
    print('\n===== 2. СДВИГ ОКОН tau(i) (в долях окна и в мс) =====')
    w = 5                # полуокно сглаживания наклона
    pts = []
    for i in range(w, n - w):
        dsum = R[i]['sum'] - C[i]['sum']
        slope = (R[i + w]['sum'] - R[i - w]['sum']) / (2.0 * w) / 255.0  # код/окно
        if abs(slope) < 0.15:
            continue
        tau = dsum / (255.0 * slope)          # в долях окна
        pts.append((i, tau))
    print('  точек для фита (наклон рампы > 0.15 код/окно): %d' % len(pts))
    if len(pts) > 3:
        sx = sum(p[0] for p in pts)
        sy = sum(p[1] for p in pts)
        sxx = sum(p[0] * p[0] for p in pts)
        sxy = sum(p[0] * p[1] for p in pts)
        k = len(pts)
        b = (k * sxy - sx * sy) / (k * sxx - sx * sx)     # доля окна на окно
        a = (sy - b * sx) / k
        T = 1020.0 * TICK_MS                              # мс на окно
        print('  фит tau(i) = %+.5f + %+.6f * i   (доли окна)' % (a, b))
        print('  => разница периодов: %+.3f мс/окно (%+.3f %% от %.1f мс)'
              % (b * T, 100 * b, T))
        print('  => накопленный сдвиг за %d окон: %.0f мс' % (n, abs(b) * n * T))
        seq = [pts[0]] + [pts[len(pts) // 4], pts[len(pts) // 2],
                          pts[3 * len(pts) // 4], pts[-1]]
        print('  выборочно tau: ' + '  '.join('#%d %+.3f' % p for p in seq))

    # --- 3. опубликованные значения: совпадение с точностью до сдвига окна ---
    print('\n===== 3. ОПУБЛИКОВАННЫЕ sensor_filtered: сдвиг на 1 окно =====')
    exact = lag1 = unexp = 0
    examples = []
    for i in range(1, n):
        if R[i]['sf'] == C[i]['sf']:
            exact += 1
        elif R[i]['sf'] == C[i - 1]['sf']:
            lag1 += 1
            if len(examples) < 5:
                examples.append('окно %d: rec=%s = R(пред.окно)=%s'
                                % (i + 1, C[i]['sf'], R[i - 1]['sf']))
        else:
            unexp += 1
            if len(examples) < 10:
                examples.append('окно %d: R=%s rec=%s  (не объясняется сдвигом)'
                                % (i + 1, R[i]['sf'], C[i]['sf']))
    tot = exact + lag1 + unexp
    print('  окон сравнено %d: точное совпадение %d (%.1f %%), объяснено сдвигом'
          ' на 1 окно %d (%.1f %%), НЕ объяснено %d (%.1f %%)'
          % (tot, exact, 100.0 * exact / tot, lag1, 100.0 * lag1 / tot,
             unexp, 100.0 * unexp / tot))
    for e in examples:
        print('    ' + e)

    # --- 4. сканирование: при каком сдвиге максимум совпадений ---
    print('\n===== 4. ПОИСК ЛУЧШЕГО СДВИГА окна =====')
    for sh in (-2, -1, 0, 1, 2):
        ok = 0
        cnt = 0
        for i in range(n):
            j = i + sh
            if 0 <= j < n:
                cnt += 1
                if R[i]['sf'] == C[j]['sf']:
                    ok += 1
        print('  сдвиг %+d окно(а): совпадение %d/%d (%.1f %%)'
              % (-sh, ok, cnt, 100.0 * ok / cnt))


main()
