# -*- coding: utf-8 -*-
"""P93: КНОПОЧНЫЙ тракт -- ОРИГИНАЛ (R) против РЕКОНСТРУКЦИИ в simavr.

Стимул (входной VCD): 4 датчика -- статика, дверь ЗАКРЫТА (статич. низкий),
кнопка PA4 (сигнал iogA_4) подаётся окнами ВЫСОКОГО уровня.

Полярность подтверждена дизассемблером R: 0x3106 `sbis 0x19,4` -> переход на
счётчик, т.е. ВЫСОКИЙ уровень = "нажато" (в реконструкции `(PINA & 0x10) != 0`).

Что проверяем:
  * GPIO (PIND/PINC/PINB/PINA + DDR/PORT) -- раздел A;
  * образ индикации и панель -- разделы B/C;
  * состояние (state_flags, mode_code/prev, btn_edge_flags, cfg_val_19, ...) -- D;
  * СЧЁТЧИКИ КНОПОК: R 0x0213..0x0232 (8 x u32, по одному на строку клавиатуры)
    против recon btn_hold_cnt[0..5] 0x014C + btn_aux_cnt 0x0148 + btn_aux2_cnt 0x0144;
  * буфер R 0x00A0..0x00B7 (24 байта), который R обнуляет при 0x00CE != 0
    (2-секундная блокировка) -- ОТКРЫТЫЙ ПУНКТ; в recon по этим адресам лежит
    блок протокола/UART, поэтому сравнение -- информационное.

Запуск:  python p93_btn.py            (горизонт и шаг -- переменные среды P93_H, P93_DT)
"""
import os
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L                    # noqa: E402
import p19_R_vs_recon as P           # noqa: E402

TAG = 'btn'
P.VCD_TAG = TAG

HORIZON = float(os.environ.get('P93_H', '120'))     # модельные секунды
DT = float(os.environ.get('P93_DT', '0.26'))        # шаг выборки, с модельного времени
CODE = int(os.environ.get('P93_CODE', '0x60'), 0)   # код АЦП всех 4 датчиков
WINDOWS = [(5, 8), (15, 18), (25, 30), (40, 43), (60, 64), (80, 82)]

BTN_ID = '@'
ADC_IDS = dict(zip(L.ADC_SIG, 'abcdefgh'))

# R: счётчики кнопок 0x0213..0x0232 (8 строк x 4 байта)
CNT_R = 0x0213
# recon: btn_aux2_cnt 0x0144, btn_aux_cnt 0x0148, btn_hold_cnt[0..5] 0x014C
CNT_C = 0x0144


def make_vcd(path, horizon, code, windows):
    """Входной VCD: 4 датчика статикой, дверь закрыта, кнопка PA4 -- окна."""
    mv = L.mv_for_code(code)
    ev = []
    for ch in L.ADC_SIG:
        ev.append((0.0, 'r%.1f' % mv, ADC_IDS[ch]))
    for nm in ('iogD_3', 'iogD_4'):
        ev.append((0.0, '0', L.WIRE_IDS[nm]))
    ev.append((0.0, '0', BTN_ID))
    for (a, b) in windows:
        ev.append((a, '1', BTN_ID))
        ev.append((b, '0', BTN_ID))
    t_end = int(horizon * 1e6)
    ev.append((horizon, '0', BTN_ID))
    ev.append((horizon, '0', L.WIRE_IDS['iogD_3']))
    ev.append((horizon, '0', L.WIRE_IDS['iogD_4']))
    ev.sort(key=lambda x: x[0])
    with open(path, 'w', newline='\n', encoding='ascii') as f:
        f.write('$timescale 1us $end\n$scope module logic $end\n')
        for nm in L.MAINS:
            f.write('$var wire 1 %s %s $end\n' % (L.WIRE_IDS[nm], nm))
        f.write('$var wire 1 %s iogA_4 $end\n' % BTN_ID)
        for ch in L.ADC_SIG:
            f.write('$var real 32 %s %s $end\n' % (ADC_IDS[ch], ch))
        f.write('$upscope $end\n$enddefinitions $end\n')
        buf = []
        last = None
        for (t, v, sid) in ev:
            ts = int(round(t * 1e6))
            if ts != last:
                buf.append('#%d\n' % ts)
                last = ts
            buf.append('%s%s\n' % (v, sid))
        buf.append('#%d\n0%s\n' % (t_end + 1, BTN_ID))
        f.write(''.join(buf))
    return path


def u32(b):
    return int.from_bytes(bytes(b), 'little')


def cnts_R(row):
    b = P.block(row, 'R', CNT_R, 32)
    return [u32(b[4 * i:4 * i + 4]) for i in range(8)]


def cnts_C(row):
    """Порядок как в main.c: btn_hold_cnt[0..5], btn_aux_cnt, btn_aux2_cnt."""
    b = P.block(row, 'recon', CNT_C, 32)
    hold = [u32(b[8 + 4 * j:12 + 4 * j]) for j in range(6)]
    return hold + [u32(b[4:8]), u32(b[0:4])]


def fmt_cnt(v):
    return '[%s]' % ' '.join('%d' % x for x in v)


def cmp_counters(a, b, lines):
    lines.append('----- E2. СЧЁТЧИКИ КНОПОК (u32): R 0x%04X+i*4 против recon '
                 'hold0..5/aux/aux2 -----' % CNT_R)
    n = min(len(a), len(b))
    bad = 0
    shown = 0
    for i in range(n):
        r = cnts_R(a[i])
        c = cnts_C(b[i])
        if r != c:
            bad += 1
            if shown < 30:
                lines.append('  t=%7.2f  R %-34s C %-34s %s'
                             % (a[i][0] * L.TICK_S, fmt_cnt(r), fmt_cnt(c),
                                '<-- РАСХОЖДЕНИЕ' if any(
                                    r[k] != c[k] for k in range(8)) else ''))
                shown += 1
    lines.append('  проб с расхождением счётчиков (в порядке hold0..5/aux/aux2):'
                 ' %d из %d' % (bad, n))
    if bad:
        # ищем ЛУЧШЕЕ соответствие строк R <-> recon (возможно другое нумерование)
        best = None
        for sh in range(8):
            d = 0
            for i in range(n):
                r = cnts_R(a[i])
                c = cnts_C(b[i])
                for k in range(8):
                    if r[k] != c[(k + sh) % 8]:
                        d += 1
            lines.append('    сдвиг строк на %d: расхождений %d' % (sh, d))
            if best is None or d < best[1]:
                best = (sh, d)
        lines.append('    лучшее: сдвиг %d, расхождений %d' % best)
    # эпизоды нажатий (ненулевые счётчики)
    lines.append('  эпизоды (ненулевые счётчики, изменения):')
    prev = None
    ep = 0
    for i in range(n):
        r = cnts_R(a[i])
        c = cnts_C(b[i])
        if r != prev:
            if any(r) or any(c):
                ep += 1
                if ep <= 40:
                    lines.append('    t=%7.2f R %-34s C %-34s'
                                 % (a[i][0] * L.TICK_S, fmt_cnt(r), fmt_cnt(c)))
            prev = r
    lines.append('    эпизодов показано: %d' % ep)
    return bad


# ПАРЫ (метка, адрес в R, адрес в recon) -- семантика из R (p97/p101):
# ключи 0x00A4 (шаг 0xBF -> idx0) и 0x00A0 (шаг 0x7F -> idx7) ведут
# «счётчик режима» R 0x0217 / R 0x0213 == recon btn_mode_cnt_a4 / _a0
# (0x0144 / 0x0148); набор A 0x00A0..0x00B4 -- обычные счётчики ключей ==
# recon btn_hold_cnt[0..5] (0x014C..0x0160).
CNT_PAIRS = [
    ('R 0x0213 (ключ 0x00A0, режим)', 0x0213, 0x0148),
    ('R 0x0217 (ключ 0x00A4, режим)', 0x0217, 0x0144),
    ('R 0x00A0 (ключ idx7)',          0x00A0, 0x014C),
    ('R 0x00A4 (ключ idx0)',          0x00A4, 0x0150),
    ('R 0x00A8 (ключ idx2)',          0x00A8, 0x0154),
    ('R 0x00AC (ключ idx1)',          0x00AC, 0x0158),
    ('R 0x00B0 (ключ idx2)',          0x00B0, 0x015C),
    ('R 0x00B4 (ключ idx1)',          0x00B4, 0x0160),
]


def cnt_at(row, tag, addr):
    return u32(P.block(row, tag, addr, 4))


def cmp_counters_v2(a, b, lines):
    n = min(len(a), len(b))
    lines.append('----- E2. СЧЁТЧИКИ КНОПОК (u32, по парам R <-> recon) -----')
    total_bad = 0
    for (lbl, ra, ca) in CNT_PAIRS:
        bad = 0
        shown = 0
        for i in range(n):
            r = cnt_at(a[i], 'R', ra)
            c = cnt_at(b[i], 'recon', ca)
            if r != c:
                bad += 1
                total_bad += 1
                if shown < 10:
                    lines.append('  %-30s t=%7.2f R=%d C=%d'
                                 % (lbl, a[i][0] * L.TICK_S, r, c))
                    shown += 1
        lines.append('  %-30s расхождений %d из %d' % (lbl, bad, n))
    lines.append('  эпизоды (изменение любого счётчика R):')
    prev = None
    ep = 0
    for i in range(n):
        rv = [cnt_at(a[i], 'R', ra) for (_, ra, _) in CNT_PAIRS]
        cv = [cnt_at(b[i], 'recon', ca) for (_, _, ca) in CNT_PAIRS]
        if rv != prev:
            if any(rv) or any(cv):
                ep += 1
                if ep <= 40:
                    lines.append('    t=%7.2f R [%s]'
                                 % (a[i][0] * L.TICK_S,
                                    ' '.join(str(x) for x in rv)))
                    lines.append('           C [%s]'
                                 % ' '.join(str(x) for x in cv))
            prev = rv
    lines.append('    эпизодов: %d' % ep)
    return total_bad


def cmp_inputbuf(a, b, lines):
    lines.append('----- E3. буфер R 0x00A0..0x00B7 (24 байта) и его обнуление при '
                 '0x00CE!=0 -----')
    n = min(len(a), len(b))
    nz = 0
    prev = None
    for i in range(n):
        r = bytes(P.block(a[i], 'R', 0x00A0, 24))
        c = bytes(P.block(b[i], 'recon', 0x00A0, 24))
        if r != prev:
            if any(r) and nz < 25:
                nz += 1
                lines.append('    t=%7.2f R[:24]=%s | C[:24]=%s'
                             % (a[i][0] * L.TICK_S,
                                ' '.join('%02X' % v for v in r),
                                ' '.join('%02X' % v for v in c)))
            prev = r
    lines.append('    кадров с ненулевым буфером R: %d (показаны первые)' % nz)
    same = sum(1 for i in range(n)
               if bytes(P.block(a[i], 'R', 0x00A0, 24))
               == bytes(P.block(b[i], 'recon', 0x00A0, 24)))
    lines.append('    побайтово совпадает R[:24] == recon[:24]: %d из %d'
                 ' (адреса НЕ сопоставлены: у recon 0x00A0.. это блок'
                 ' протокола/UART; реальные счётчики -- см. E2, они в 0x0144+)'
                 % (same, n))
    return n - same


def cmp_btn_line(a, b, lines):
    lines.append('----- E1. линия кнопки PA4 (PINA, индекс 9 в дампе I/O) -----')
    n = min(len(a), len(b))
    ra = [1 if (a[i][1][9] & 0x10) else 0 for i in range(n)]
    rc = [1 if (b[i][1][9] & 0x10) else 0 for i in range(n)]
    diff = sum(1 for i in range(n) if ra[i] != rc[i])
    lines.append('  расхождений уровня PA4: %d из %d' % (diff, n))
    prev = None
    for i in range(n):
        if ra[i] != prev:
            lines.append('    t=%7.2f PINA: R %02X (bit4=%d) | recon %02X (bit4=%d)'
                         % (a[i][0] * L.TICK_S, a[i][1][9], ra[i],
                            b[i][1][9], rc[i]))
            prev = ra[i]
    lines.append('  окон нажатия в стимуле: %s' % (WINDOWS,))
    return diff


def main():
    step = max(1, int(round(DT / L.TICK_S)))
    ns = int(HORIZON / (step * L.TICK_S))
    vcd = os.path.join(L.RDIR, 'p11_%s.vcd' % TAG)
    make_vcd(vcd, HORIZON + 3, CODE, WINDOWS)
    print('P93: стимул %s (окна %s), код датчиков 0x%02X, samples=%d step=%d '
          '(%.3f c), окно %.0f c'
          % (os.path.basename(vcd), WINDOWS, CODE, ns, step, step * L.TICK_S,
             ns * step * L.TICK_S))
    sys.stdout.flush()

    # расширенный дамп: буфер 0x00A0..0x00B7 + счётчики кнопок
    P.BIN['R']['dumps'] = [(0x00A0, 24), (0x00B0, 49), (0x01B0, 56),
                           (0x0208, 12), (0x01E8, 24), (0x0213, 32)]
    P.BIN['recon']['dumps'] = [(0x00A0, 24), (0x00B0, 80), (0x0100, 80),
                               (0x0144, 32)]
    P.IDX.clear()
    P.build_idx()

    res = {}
    th = []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1340 + i:
                             res.__setitem__(tg, P.run_one(
                                 tg, p, ns, step, out_tag='btn_%s' % tg)))
        t.start()
        th.append(t)
    for t in th:
        t.join()
    a, b = res.get('R') or [], res.get('recon') or []
    if not a or not b:
        print('НЕТ ДАННЫХ: R=%d recon=%d' % (len(a), len(b)))
        return
    n = min(len(a), len(b))

    lines = ['# P93: КНОПОЧНЫЙ тракт -- ОРИГИНАЛ (R) против РЕКОНСТРУКЦИИ (simavr)',
             '# стимул: 4 датчика статикой (код 0x%02X), дверь ЗАКРЫТА, кнопка PA4'
             ' ВЫСОКИМ уровнем в окнах %s c' % (CODE, WINDOWS),
             '# выборка каждые %d тиков TIMER2_OVF = %.3f c, проб %d, окно %.0f c'
             % (step, step * L.TICK_S, n, n * step * L.TICK_S),
             '# анкеры: R 0x%04X | recon 0x%04X'
             % (P.BIN['R']['isr'], P.BIN['recon']['isr']),
             '']
    lines.append('===== ФАЗА 0: первые 8 тиков =====')
    for tag in ('R', 'recon'):
        for row in res[tag][:4]:
            io = row[1]
            lines.append('  %-5s tick %3d DDRD=%02X PORTD=%02X PORTC=%02X PORTB=%02X'
                         ' PINA=%02X PORTA=%02X'
                         % (tag, row[0], io[1], io[2], io[5], io[8], io[9], io[11]))
    lines.append('')

    d1 = cmp_btn_line(a, b, lines)
    lines.append('')
    d2 = P.cmp_timeline(a, b, lines)
    lines.append('')
    d3 = P.cmp_disp(a, b, lines)
    lines.append('')
    d4 = P.cmp_disp_panel(a, b, lines)
    lines.append('')
    P.cmp_vars(a, b, lines)
    lines.append('')
    d5 = cmp_counters_v2(a, b, lines)
    lines.append('')
    d6 = cmp_inputbuf(a, b, lines)
    lines.append('')
    lines.append('===== ВЕРДИКТ (кнопочный тракт) =====')
    lines.append('  уровень PA4: расхождений %d из %d' % (d1, n))
    lines.append('  GPIO: расхождений %d из %d' % (d2, n))
    lines.append('  образ индикации (копия): %d из %d' % (d3, n))
    lines.append('  панель (чужие пары строка/сегменты): %d' % d4)
    lines.append('  счётчики кнопок: расхождений %d из %d' % (d5, n))
    lines.append('  блок 0x00A0..0x00B7: несовпадений %d из %d' % (d6, n))
    p = os.path.join(L.RDIR, 'p93_otchet.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('P93: PA4 %d/%d, GPIO %d/%d, image %d/%d, cnt %d/%d -> %s'
          % (d1, n, d2, n, d3, n, d5, n, p))


if __name__ == '__main__':
    t0 = time.time()
    main()
    print('wall %.0f c' % (time.time() - t0))
