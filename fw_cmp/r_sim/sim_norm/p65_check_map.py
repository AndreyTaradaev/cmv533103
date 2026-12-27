# -*- coding: utf-8 -*-
"""P65: какая SRAM-ячейка какому каналу АЦП принадлежит (по данным p58_*.txt).

Для каждого сэмпла считаем коды стимула (function temps из p58_long.py) по всем
4 каналам и сравниваем с наблюдаемыми значениями 0x00C5..0x00C8 при двух
гипотезах о порядке. Печатает среднюю |разницу| в кодах.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

RDIR = os.path.dirname(os.path.abspath(__file__))

# локальная копия профиля стимула из p58_long.py (чтобы не импортировать скрипт)
def _cyc(t, period_min):
    p = period_min * 60.0
    fr = (t % p) / p
    return 1.0 - abs(2.0 * fr - 1.0)


def temps(t, period_min):
    c = _cyc(t, period_min)
    return (6.5 - 4.5 * c, -4.0 - 16.0 * c, -14.0 - 6.0 * c, -12.0 - 6.0 * c)

# канал VCD -> имя (как в p58_long.py)
CH = {'adc0_3': 'FF Air', 'adc0_2': 'FF Eva', 'adc0_1': 'FRZ Air', 'adc0_0': 'Defrost'}
# порядок температур в temps(): (FF Air, FF Eva, FRZ Air, Defrost)
TIDX = {'FF Air': 0, 'FF Eva': 1, 'FRZ Air': 2, 'Defrost': 3}
# наблюдаемый индекс ячейки (0 = 0x00C5) -> канал VCD
H1 = ['adc0_1', 'adc0_2', 'adc0_3', 'adc0_0']      # гипотеза p64
H2 = ['adc0_0', 'adc0_1', 'adc0_2', 'adc0_3']      # гипотеза main.c/p20


def rows(tag):
    with open(os.path.join(RDIR, 'p58_%s.txt' % tag), encoding='utf-8') as f:
        for line in f:
            if line.startswith('#') or not line.strip():
                continue
            p = line.split()
            if len(p) < 7:
                continue
            yield float(p[1]), bytes.fromhex(p[4])


def main(tags):
    for tag in tags:
        acc = {1: [0, 0], 2: [0, 0]}
        n = 0
        for (t, b0) in rows(tag):
            obs = [b0[0x15 + i] for i in range(4)]                 # 0x00C5..C8
            tv = temps(t, 45.0)
            sc = {ch: L.temp_to_code(tv[TIDX[nm]]) for ch, nm in CH.items()}
            for hi, plan in ((1, H1), (2, H2)):
                acc[hi][0] += sum(abs(obs[i] - sc[plan[i]]) for i in range(4))
                acc[hi][1] += 1
            n += 1
        print('прогон %s: n=%d' % (tag, n))
        for hi, plan in ((1, H1), (2, H2)):
            d = acc[hi][0] / (acc[hi][1] * 4.0)
            print('  H%d  %s   средняя |Δ| = %.2f кода' %
                  (hi, ' '.join('%d:%s' % (i + 5, CH[c]) for i, c in enumerate(plan)), d))


if __name__ == '__main__':
    main(sys.argv[1:] or ['A', 'B'])
