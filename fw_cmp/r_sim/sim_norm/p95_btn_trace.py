# -*- coding: utf-8 -*-
"""P95: ПОТАКТОВАЯ ТРАССИРОВКА кнопочного тракта R против реконструкции.

Зачем: тест p93 показал, что R 0x01CF (btn_hold_tick) в окнах нажатий идёт
FF -> 1C -> 5A -> 99, а у реконструкции стоит 0xFF. Гипотезы:
  (1) разное стартовое значение (R: 0xFF из rom_init_image 0x12F; recon: 0);
  (2) разный момент сброса счётчика (R 0x206C-0x206E при смене mode_code,
      R 0x20C0-0x20CC при >= 0x21 и mode_code НЕ из {2,4,6,8});
  (3) ветка потребителей выполняется не при каждом вызове.
Трасса снимает обе машины в ОДНИ И ТЕ ЖЕ тики и печатает пары байт.

Фазы:
  A) грубая: 12 c, шаг 0.02 c  -- где начинаются расхождения;
  B) тонкая: окно ВОКРУГ ОТПУСКАНИЯ (t=8.0 c), шаг 1 тик;
  C) тонкая: окно ВОКРУГ НАЖАТИЯ   (t=5.0 c), шаг 1 тик.

Запуск: python p95_btn_trace.py        (окна задаются env P95_*)
"""
import os
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L                    # noqa: E402
import p19_R_vs_recon as P           # noqa: E402
import p93_btn as B93                # noqa: E402  (задаёт P.VCD_TAG='btn')

HORIZON = float(os.environ.get('P95_H', '12'))
DT = float(os.environ.get('P95_DT', '0.02'))
CODE = int(os.environ.get('P95_CODE', '0x60'), 0)

# (метка, адрес в R, адрес в recon)
PAIRS = [
    ('mode_code',        0x01F3, 0x00C8),
    ('mode_code_prev',   0x01F2, 0x00C7),
    ('btn_hold_tick',    0x01CF, 0x012A),
    ('btn_edge_flags',   0x01F4, 0x00CA),
    ('btn_latch_flags',  0x01F5, 0x00C9),
    ('service_flags',    0x00BF, 0x013C),
    ('status_flags_2',   0x01BD, 0x00F1),
    ('state_flags',      0x00BD, 0x013E),
    ('alarm_flags',      0x00BC, 0x013F),
    ('test_timer',       0x00CF, 0x012C),
    ('start_delay_15',   0x01C2, 0x00B3),
    ('cmd_flags',        0x00BA, 0x0141),
    ('task_flags',       0x00B9, 0x0142),
    ('mode_flags',       0x00BB, 0x0140),
    ('defrost_tmr3',     0x01EA, 0x00D6),
    ('defrost_tmr5',     0x01EC, 0x00D4),
    ('sensor_status',    0x00C0, 0x013B),
    ('ff_temp_set',      0x00C1, 0x013A),
    ('frz_temp_set',     0x00C3, 0x0138),
    # датчики: R 0x00C5..0x00C8 (коды каналов) против recon sensor*_raw
    # (0x0133..0x0136) и против sensor_filtered[] (0x0101..0x0104)
    ('S1_raw(0xC6)',     0x00C6, 0x0136),
    ('S2_raw(0xC8)',     0x00C8, 0x0135),
    ('S3_raw(0xC7)',     0x00C7, 0x0134),
    ('S4_raw(0xC5)',     0x00C5, 0x0133),
    ('S1_filt',          0x00C6, 0x0102),
    ('S2_filt',          0x00C8, 0x0104),
    ('S3_filt',          0x00C7, 0x0103),
    ('S4_filt',          0x00C5, 0x0101),
]


def cfg_dumps():
    P.BIN['R']['dumps'] = [(0x00B0, 49), (0x01B0, 56), (0x01E8, 24),
                           (0x0208, 12), (0x0213, 32)]
    P.BIN['recon']['dumps'] = [(0x00B0, 80), (0x0100, 80)]
    P.IDX.clear()
    P.build_idx()


def vec(row, tag):
    return [P.val(row, tag, r if tag == 'R' else c) for (_n, r, c) in PAIRS]


def fmt_row(tk, rv, cv):
    d = ''.join('*' if a != b else ' ' for (a, b) in zip(rv, cv))
    rt = ' '.join('%02X' % v for v in rv)
    ct = ' '.join('%02X' % v for v in cv)
    return ('t=%7.3f  R %s | C %s  %s' % (tk * L.TICK_S, rt, ct, d))


def run_phase(name, tag, port, ns, step, start, out):
    rows = P.run_one(tag, port, ns, step, ph0=0, start=start,
                     out_tag='p95_%s_%s' % (name, tag))
    print('  [%s/%s] проб %d' % (name, tag, len(rows)))
    sys.stdout.flush()
    return rows


def dump_phase(lines, name, a, b, only_diff, hdr):
    lines.append('')
    lines.append('===== ФАЗА %s: %s =====' % (name, hdr))
    lines.append('   ' + ' '.join('%-14s' % n for (n, _r, _c) in PAIRS))
    lines.append('   (первая строка -- заголовок пар: R | C по каждой паре;'
                 ' * = расхождение)')
    n = min(len(a), len(b))
    shown = 0
    prev = None
    for i in range(n):
        tk = a[i][0]
        rv = vec(a[i], 'R')
        cv = vec(b[i], 'recon')
        same = (rv == cv)
        key = (tuple(rv), tuple(cv))
        if only_diff and same:
            prev = key
            continue
        if not only_diff and key == prev:
            continue
        prev = key
        lines.append(fmt_row(tk, rv, cv))
        shown += 1
    lines.append('   строк показано: %d из %d' % (shown, n))
    return shown


def main():
    cfg_dumps()
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON + 3, CODE, B93.WINDOWS)
    step = max(1, int(round(DT / L.TICK_S)))
    ns = max(10, int(HORIZON / (step * L.TICK_S)))
    print('P95: VCD %s, фаза A: %.0f c, шаг %d тиков (%.3f c), проб %d;'
          ' TICK_S=%.6f' % (os.path.basename(vcd), HORIZON, step, step * L.TICK_S,
                            ns, L.TICK_S))

    res = {}
    th = []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1350 + i:
                             res.__setitem__(tg, run_phase(
                                 'A', tg, p, ns, step, 0, None)))
        t.start()
        th.append(t)
    for t in th:
        t.join()
    a, b = res.get('R') or [], res.get('recon') or []
    if not a or not b:
        print('НЕТ ДАННЫХ A: R=%d C=%d' % (len(a), len(b)))
        return

    lines = ['# P95: трассировка кнопочного тракта R против реконструкции',
             '# стимул: p11_btn.vcd (кнопка PA4 высоким уровнем в окнах %s c,'
             ' дверь закрыта, датчики 0x%02X статикой)' % (B93.WINDOWS, CODE),
             '# TICK_S = %.6f c (период входа в ISR / анкер)' % L.TICK_S,
             '# анкеры: R 0x%04X | recon 0x%04X'
             % (P.BIN['R']['isr'], P.BIN['recon']['isr']),
             '# пары (метка: адрес R | адрес recon):']
    for (n, r, c) in PAIRS:
        lines.append('#   %-15s 0x%04X | 0x%04X' % (n, r, c))
    lines.append('')

    dump_phase(lines, 'A (только расхождения)', a, b, True,
               'горизонт %.0f c, шаг %.0f мс' % (HORIZON, DT * 1000))
    dump_phase(lines, 'A2 (все изменения)', a, b, False,
               'горизонт %.0f c, шаг %.0f мс' % (HORIZON, DT * 1000))

    # тонкие окна
    for nm, t0, cnt in (('B', 7.90, 320), ('C', 4.95, 240)):
        start = max(1, int(round(t0 / L.TICK_S)))
        res2 = {}
        th2 = []
        for i, tag in enumerate(('R', 'recon')):
            t = threading.Thread(target=lambda tg=tag, p=1360 + i:
                                 res2.__setitem__(tg, run_phase(
                                     nm, tg, p, cnt, 1, start, None)))
            t.start()
            th2.append(t)
        for t in th2:
            t.join()
        dump_phase(lines, nm + ' (тонкая, шаг 1 тик)', res2.get('R') or [],
                   res2.get('recon') or [], False,
                   'окно от t=%.2f c, %d проб по 1 тику' % (t0, cnt))

    p = os.path.join(L.RDIR, 'p95_otchet.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('P95: отчёт %s' % p)


if __name__ == '__main__':
    t0 = time.time()
    main()
    print('wall %.0f c' % (time.time() - t0))
