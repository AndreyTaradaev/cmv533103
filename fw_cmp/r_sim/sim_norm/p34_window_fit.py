# -*- coding: utf-8 -*-
"""P34: точный период и фаза окна АЦП у R и recon (по суммам накопителей).

Вход: p32_R.txt / p32_recon.txt (строка = одно окно: sum/255 = средний код
входа на интервале окна; при постоянном входе сумма ровно 255*код, смещения нет).

Стимул p11_all.vcd: код(t) = 202 при t<31 c; 232 - floor(t) при 31<=t<184;
48 при t>=184 (ступенька -1 код/с).

Модель окна: t_i = t0 + i*P (i=1..N), окно длится W, средний код =
(1/W) * int_{t_i}^{t_i+W} код(t) dt. Подгоняем (t0, P, W) по МНК отдельно для
R и recon и сравниваем -> дрейф фазы и разница периода окон.

Запуск: python p34_window_fit.py
"""
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402


def code_at(t):
    if t < 31.0:
        return 202.0
    if t < 184.0:
        return 232.0 - math.floor(t)
    return 48.0


DT = 0.001
_T = None


def _table(tmax=260.0):
    global _T
    if _T is None:
        n = int(tmax / DT) + 2
        acc = [0.0] * n
        s = 0.0
        old = code_at(-1e9)
        for k in range(1, n):
            t = k * DT
            new = code_at(t)
            s += old * DT          # значение, действующее на [k-1,k)
            acc[k] = s
            old = new
        _T = acc
    return _T


def code_mean(t, w):
    """Средний код на [t, t+w] по таблице интеграла (шаг 1 мс)."""
    if w <= 0:
        return code_at(t)
    I = _table()
    n = len(I) - 1

    def interp(x):
        u = x / DT
        i = int(u)
        if i < 0:
            return 0.0
        if i >= n:
            return I[n] + code_at(x) * (x - n * DT)
        return I[i] + (I[i + 1] - I[i]) * (u - i)

    return (interp(t + w) - interp(t)) / w


def load(tag):
    path = os.path.join(L.RDIR, 'p32_%s.txt' % tag)
    out = []
    with open(path, encoding='utf-8') as f:
        for line in f:
            if line.startswith('#') or '|' not in line:
                continue
            p = [x.strip() for x in line.split('|')]
            acc = [float(x) for x in p[3].split()]
            out.append(sum(acc) / 4.0 / 255.0)
    return out


def err(params, cs):
    t0, P, W = params
    e = 0.0
    for k, c in enumerate(cs):
        m = code_mean(t0 + (k + 1) * P, W)
        e += (m - c) ** 2
    return e


def fit(cs, t0, P, W):
    best = err((t0, P, W), cs)
    step = [2.0, 0.02, 0.02]
    for _ in range(60):
        improved = False
        for j in range(3):
            for s in (+1, -1):
                cand = list((t0, P, W))
                cand[j] += s * step[j]
                if cand[2] <= 0.05:
                    continue
                e = err(cand, cs)
                if e < best - 1e-12:
                    t0, P, W = cand
                    best = e
                    improved = True
        if not improved:
            step = [x / 2 for x in step]
            if max(step) < 1e-4:
                break
    return (t0, P, W), best


def main():
    res = {}
    for tag in ('R', 'recon'):
        cs = load(tag)
        # старт: 1-е окно кончается на 1020..1022 такта ~ 1.06 c
        (t0, P, W), e = fit(cs, 0.0, 1.06, 1.06)
        rms = math.sqrt(e / len(cs))
        res[tag] = (t0, P, W, rms, cs)
        print('%-5s: окон %3d | t0=%.3f c  период P=%.5f c  окно W=%.5f c'
              ' | СКО=%.4f кода' % (tag, len(cs), t0, P, W, rms))
        print('       тактов: P=%.1f  W=%.1f (при 1.04 мс/такт)'
              % (P / L.TICK_S, W / L.TICK_S))
    tr, pr, wr, _, cr = res['R']
    tc, pc, wc, _, cc = res['recon']
    print()
    print('РАЗНИЦА R - recon: t0 %+.3f c | период %+.5f c (%+.2f такта) |'
          ' окно %+.5f c (%+.2f такта)'
          % (tr - tc, pr - pc, (pr - pc) / L.TICK_S, wr - wc, (wr - wc) / L.TICK_S))
    print('Дрейф за 220 окон: %.3f c (%.1f такта)'
          % ((pr - pc) * 220, (pr - pc) * 220 / L.TICK_S))
    print()
    print('| окно | c_R | c_rec | c_R-c_rec (код) |=(мс смещения) | модель R | модель rec |')
    print('|---|---|---|---|---|---|---|')
    for i in (10, 30, 50, 70, 90, 110, 130, 150, 170, 190, 210):
        if i - 1 >= min(len(cr), len(cc)):
            continue
        mr = code_mean(tr + i * pr, wr)
        mc = code_mean(tc + i * pc, wc)
        print('| %d | %.3f | %.3f | %+.3f | %+.0f | %.3f | %.3f |'
              % (i, cr[i - 1], cc[i - 1], cr[i - 1] - cc[i - 1],
                 (cr[i - 1] - cc[i - 1]) * 1000, mr, mc))
    # публикуемое значение (val = sum>>8) и его расхождения
    bad = 0
    for i in range(min(len(cr), len(cc))):
        vr = int(cr[i] * 255) >> 8
        vc = int(cc[i] * 255) >> 8
        if vr != vc:
            bad += 1
    print()
    print('Окон, где ПУБЛИКУЕМОЕ val=sum>>8 расходится: %d из %d'
          % (bad, min(len(cr), len(cc))))


if __name__ == '__main__':
    main()
