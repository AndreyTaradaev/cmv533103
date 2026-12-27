# -*- coding: utf-8 -*-
"""P19F: ОРИГИНАЛ (R) против РЕКОНСТРУКЦИИ в simavr -- симметричные анкеры.

Почему так.  В p19 съём проб у R шёл с входа в обработчик TIMER2_OVF (0x306C),
а каждые 1000 тиков задавались командой `ignore`.  У реконструкции тот же
приём привёл к зависанию (одна невидимая остановка ~0.3-1 c wall), поэтому
анкер заменён на точку, которая САМА исполняется ровно раз на 1000 тиков --
ветку "1 секунда" внутри обработчика:

    R      0x39E8  ldi r30,0xB8   (после sts 0x01A6=0, 0x39DE cpi 0x64)
    recon  0x0CFC  lds r24,0x0143 (после sts 0x00FB=0, 0x0CF2 cpi 0x64)

Обе точки -- одна и та же логическая позиция: "1-секундный счётчик обнулён,
выставляется 1-секундный флаг события".  Один ВИДИМЫЙ останов = 1.04 c
модельного времени, `ignore` не нужен.  Контроль частоты встроен: на каждой
пробе R читает 0x01A6, recon -- 0x00FB, оба обязаны быть 0.

Стимул у обоих один: p11_all.vcd (все 4 датчика +29 C, с 30 c -1 код/с до
-30 C, дверь закрыта), EEPROM пуст (0xFF) -> обе идут веткой заводских.

Запуск: python p19f_anchor_cmp.py [samples=200] [--probe]
"""
import os
import re
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

RECON_ELF = os.path.join(L.ROOT, 'main.elf')
VCD = os.path.join(L.RDIR, 'p11_all.vcd')

BIN = {
    'R': dict(hex=L.HEX, elf=L.ELF, anchor=0x39E8, cnt=0x01A6,
              dumps=[(0x00B0, 49), (0x01A0, 0x60), (0x0208, 12)]),
    'recon': dict(hex=RECON_ELF, elf=RECON_ELF, anchor=0x0CFC, cnt=0x00FB,
                  dumps=[(0x00B0, 49), (0x00E1, 0x1F), (0x0100, 0x50),
                         (0x00C4, 4)]),
}
PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']

# проверенные (по коду) пары: R-адрес <-> адрес реконструкции
PAIRS = [
    ('output_state/образ выходов', 0x00D1, 0x0129),
    ('disp_seg[0]',                0x00D7, 0x011C),
    ('event_flags 1c (бит0)',      0x00B8, 0x0143),
    ('status_flags_2 50тик(бит1)', 0x01BD, 0x00F1),
    ('tick_100 (счётчик 1 c)',     0x01A6, 0x00FB),
    ('state_flags',                0x00BD, 0x013E),
    ('sensor_status',              0x00C0, 0x013B),
    ('ff_temp_set',                0x00C1, 0x013A),
    ('ff_temp_val',                0x00C2, 0x0139),
    ('frz_temp_set',               0x00C3, 0x0138),
    ('frz_temp_val',               0x00C4, 0x0137),
    ('defrost_retry',              0x00CB, 0x0130),
    ('cfg_val_19',                 0x00CC, 0x012F),
    ('defrost_counter',            0x00CD, 0x012E),
    ('mode_state',                 0x00CE, 0x00F2),
    ('alarm_flags',                0x00CF, 0x013F),
    ('панель: строка',             0x0209, 0x00C6),
    ('панель: сегменты',           0x020A, 0x00C5),
]
SENS_R = [(0x00C5, 'R.C5'), (0x00C6, 'R.C6'), (0x00C7, 'R.C7'), (0x00C8, 'R.C8')]
SENS_C = [(0x0101, 'rec.sf0'), (0x0102, 'rec.sf1'), (0x0103, 'rec.sf2'),
          (0x0104, 'rec.sf3')]
# для автоподбора: "интересные" переменные реконструкции
PROBE = [('output_state', 0x0129), ('disp_seg0', 0x011C), ('disp_seg1', 0x011D),
         ('event_flags', 0x0143), ('status_flags_2', 0x00F1), ('tick_100', 0x00FB),
         ('tick_10', 0x00FC), ('sec_cnt', 0x00FA), ('uptime_lo', 0x00DA),
         ('state_flags', 0x013E), ('sensor_status', 0x013B),
         ('ff_temp_set', 0x013A), ('ff_temp_val', 0x0139),
         ('frz_temp_set', 0x0138), ('frz_temp_val', 0x0137),
         ('defrost_retry', 0x0130), ('cfg_val_19', 0x012F),
         ('defrost_counter', 0x012E), ('mode_state', 0x00F2),
         ('alarm_flags', 0x013F), ('comp_flags', 0x00B5),
         ('comp_timer_lo', 0x00CB), ('comp_off_timer', 0x00CC),
         ('comp_run_min', 0x00CD), ('defrost_accum_min', 0x00CF),
         ('defrost_flags', 0x013D), ('defrost_work_state', 0x0114),
         ('door_closed_flag', 0x00EF), ('door1_debounce', 0x00F4),
         ('door2_debounce', 0x00F3), ('btn_state', 0x00BD),
         ('btn_sm_state', 0x00C6), ('btn_adc_mux', 0x00C5),
         ('btn_scan_lo', 0x00C4), ('alarm_blink_idx', 0x00F5),
         ('adc_temp_val', 0x010E), ('sensor_filtered0', 0x0101),
         ('sensor_filtered1', 0x0102)]

IDX = {}


def build_idx():
    IDX.clear()
    for tag, spec in BIN.items():
        m = {}
        for k, (a, n) in enumerate(spec['dumps']):
            for x in range(a, a + n):
                m[x] = (k, x - a)
        IDX[tag] = m
    return IDX


def val(row, tag, addr):
    k, off = IDX[tag][addr]
    return row[2][k][off]


def block(row, tag, addr, n):
    k, off = IDX[tag][addr]
    return row[2][k][off:off + n]


def hexs(b):
    return ' '.join('%02X' % v for v in b)


def hb(g, addr):
    txt = g.cmd('hbreak *0x%04x' % addr)
    m = re.search(r'[Bb]reakpoint (\d+)', txt)
    return int(m.group(1)) if m else None


def run_one(tag, port, ns):
    spec = BIN[tag]
    logp = os.path.join(L.RDIR, 'p19f_%s.log' % tag)
    sim = L.Sim(in_vcd=VCD, out_vcd=None, port=port, verbose=0,
                hexpath=spec['hex'], logpath=logp, wait=1.5)
    rows, note = [], ''
    t0 = time.time()
    try:
        g = L.Gdb(port=port, elf=spec['elf'], wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-200:])
        bp = hb(g, spec['anchor'])
        for i in range(ns):
            try:
                out = g.cmd('continue', timeout=120)
            except RuntimeError:
                note += ' | таймаут continue на пробе %d' % (i + 1)
                break
            if ('Breakpoint %d' % bp) not in out:
                note += ' | останов не на анкере (проба %d)' % (i + 1)
                break
            snap = (i + 1, g.dump(0x30, 12),
                    [g.dump(a, n) for (a, n) in spec['dumps']])
            if val(snap, tag, spec['cnt']) != 0:
                note += ' | ВНИМАНИЕ проба %d: счётчик 1c = %02X (ожидался 0)' \
                        % (i + 1, val(snap, tag, spec['cnt']))
            rows.append(snap)
            if len(rows) % 25 == 0:
                print('   %-5s %3d проб (%.0f c модельного), wall %.0f c'
                      % (tag, len(rows), len(rows) * 1.04, time.time() - t0))
                sys.stdout.flush()
            if len(rows) >= ns:
                break
        g.quit()
    except Exception as e:                                   # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    wall = time.time() - t0
    out = os.path.join(L.RDIR, 'p19f_%s.txt' % tag)
    with open(out, 'w', encoding='utf-8') as f:
        f.write('# %s: анкер 0x%04X, проба = 1000 тиков TIMER2_OVF = 1.04 c\n'
                % (tag, spec['anchor']))
        f.write('# проба t_s | ' + ' '.join(PORTN) + ' | ' +
                ' '.join('%04X(%d)' % (a, n) for (a, n) in spec['dumps']) + '\n')
        for (i, io, bl) in rows:
            f.write('%5d %7.2f | %s | %s\n'
                    % (i, i * 1.04, hexs(io), ' | '.join(hexs(b) for b in bl)))
    print('   %-5s проб %d, модельного %.0f c, wall %.0f c | %s'
          % (tag, len(rows), len(rows) * 1.04, wall, note or 'OK'))
    sys.stdout.flush()
    return rows, note


def load_rows(tag):
    """Чтение ранее записанного p19f_<tag>.txt обратно в строки-сэмплы."""
    p = os.path.join(L.RDIR, 'p19f_%s.txt' % tag)
    rows = []
    with open(p, encoding='utf-8') as f:
        for ln in f:
            if ln.startswith('#') or not ln.strip():
                continue
            head, rest = ln.split('|', 1)
            parts = [x.strip() for x in rest.split('|')]
            io = [int(x, 16) for x in parts[0].split()]
            bl = [[int(x, 16) for x in blk.split()] for blk in parts[1:]]
            rows.append((int(head.split()[0]), io, bl))
    return rows


def actbits(b):
    nm = [(0, 'COMPR(PD5)'), (1, 'ION(PB4)'), (2, 'FAN-MK(PB1)'),
          (3, 'TEN-MK(PD6)'), (4, 'FAN-HK(PB2)'), (5, 'TEN-HK(PB0)'),
          (6, 'b6'), (7, 'b7')]
    return ','.join(n for (i, n) in nm if b & (1 << i)) or '-'


def timeline(vals, ns, lines, tag, name):
    """Сжатая лента изменений одного байта/пары."""
    prev = None
    segs = []
    for i in range(ns):
        v = vals[i]
        if v != prev:
            segs.append((i, v))
            prev = v
    lines.append('  %s %s: смен %d' % (tag, name, len(segs)))
    for (i, v) in segs[:40]:
        lines.append('    t=%7.2f  %02X  %s' % (i * 1.04, v, actbits(v)))
    if len(segs) > 40:
        lines.append('    ... ещё %d смен' % (len(segs) - 40))
    return len(segs)


def best_matches(rows_r, rows_c, ns, probe, topn=3):
    """Для каждой переменной реконструкции -- лучшие адреса R."""
    pool = sorted(IDX['R'].keys())
    # предвычислим колонки R
    colr = {a: [val(rows_r[i], 'R', a) for i in range(ns)] for a in pool}
    changing = {a: len(set(colr[a])) > 1 for a in pool}
    res = []
    for (nm, ca) in probe:
        colc = [val(rows_c[i], 'recon', ca) for i in range(ns)]
        scored = []
        for a in pool:
            if not changing[a] and len(set(colc)) > 1:
                continue
            eq = sum(1 for i in range(ns) if colr[a][i] == colc[i])
            scored.append((eq, a))
        scored.sort(reverse=True)
        res.append((nm, ca, len(set(colc)), scored[:topn], bool(len(set(colc)) > 1)))
    return res, colr


def main():
    probe_only = '--probe' in sys.argv
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    ns = int(args[0]) if args else 200
    build_idx()
    print('P19F: анкеры R 0x%04X / recon 0x%04X, проб %d (окно %.0f c), VCD %s'
          % (BIN['R']['anchor'], BIN['recon']['anchor'], ns, ns * 1.04,
             os.path.basename(VCD)))
    sys.stdout.flush()
    if not probe_only:
        res, notes = {}, {}
        th = []
        for i, tag in enumerate(('R', 'recon')):
            t = threading.Thread(target=lambda tg=tag, p=1300 + i: res.__setitem__(
                tg, run_one(tg, p, ns)[0]))
            t.start()
            th.append(t)
        for t in th:
            t.join()
    else:
        res = {t: load_rows(t) for t in ('R', 'recon')}
    a, b = res['R'], res['recon']
    print('строк: R %d, recon %d' % (len(a), len(b)))
    compare(a, b)


def compare(a, b):
    n = min(len(a), len(b))
    lines = ['# P19F: ОРИГИНАЛ (R) ПРОТИВ РЕКОНСТРУКЦИИ в simavr -- симметричные анкеры',
             '# стимул p11_all.vcd: все 4 датчика +29 C, с 30 c -1 код/с до -30 C, дверь закрыта,',
             '#   EEPROM пуст (0xFF) -> обе прошивки идут "заводской" веткой;',
             '# анкер = вход в ветку "1 секунда" обработчика TIMER2_OVF: R 0x39E8 / recon 0x0CFC,',
             '#   выполняется ровно раз на 1000 тиков (1.04 c) -> один останов = 1.04 c модельного.',
             '# проб R %d, recon %d, сравнено %d (окно %.0f c)' % (len(a), len(b), n, n * 1.04),
             '']
    # ---- 0. контроль частоты анкера
    lines.append('===== 0. КОНТРОЛЬ АНКЕРА (счётчик 1 c обязан быть 0 на каждой пробе) =====')
    for tag, rows in (('R', a), ('recon', b)):
        cnt = BIN[tag]['cnt']
        bad = [i for i in range(min(n, len(rows))) if val(rows[i], tag, cnt) != 0]
        lines.append('  %-5s 0x%04X != 0 на %d пробах из %d%s'
                     % (tag, cnt, len(bad), min(n, len(rows)),
                        '' if not bad else ' (первые %s)' % bad[:5]))
    for tag, rows in (('R', a), ('recon', b)):
        u = 0x00DA if tag == 'recon' else None
        if u:
            vals = [val(rows[i], 'recon', u) for i in range(min(n, len(rows)))]
            d = [vals[i + 1] - vals[i] for i in range(len(vals) - 1)]
            lines.append('  recon uptime_lo 0x00DA: дельта между пробами %s'
                         % sorted(set(d)))
    # ---- 1. образ выходов
    lines.append('')
    lines.append('===== 1. ОБРАЗ ВЫХОДОВ (исполнительные механизмы) =====')
    vr = [val(a[i], 'R', 0x00D1) for i in range(n)]
    vc = [val(b[i], 'recon', 0x0129) for i in range(n)]
    diff = sum(1 for i in range(n) if vr[i] != vc[i])
    first = next((i for i in range(n) if vr[i] != vc[i]), None)
    lines.append('  расхождений: %d из %d%s' % (diff, n, '' if first is None
                 else ' (первое t=%.2f c: R=%02X recon=%02X)' % (first * 1.04, vr[first], vc[first])))
    timeline(vr, n, lines, 'R', '0x00D1')
    timeline(vc, n, lines, 'recon', '0x0129')
    lines.append('')
    lines.append('  пробы с расхождением образа выходов:')
    shown = 0
    for i in range(n):
        if vr[i] != vc[i]:
            lines.append('    t=%7.2f  R %02X [%s]  recon %02X [%s]'
                         % (i * 1.04, vr[i], actbits(vr[i]), vc[i], actbits(vc[i])))
            shown += 1
            if shown >= 30:
                lines.append('    ...')
                break
    # ---- 2. образ индикации
    lines.append('')
    lines.append('===== 2. ОБРАЗ ИНДИКАЦИИ disp_seg (R 0x00D7..0x00DE vs recon 0x011C..0x0123) =====')
    d = 0
    first = None
    for i in range(n):
        x = hexs(block(a[i], 'R', 0x00D7, 8))
        y = hexs(block(b[i], 'recon', 0x011C, 8))
        if x != y:
            d += 1
            if first is None:
                first = i
    lines.append('  расхождений: %d из %d%s' % (d, n, '' if first is None else
                 ' (первое t=%.2f c)' % (first * 1.04)))
    for i in (0, n // 4, n // 2, 3 * n // 4, n - 1):
        lines.append('    t=%7.2f  R[%s]  recon[%s]'
                     % (i * 1.04, hexs(block(a[i], 'R', 0x00D7, 8)),
                        hexs(block(b[i], 'recon', 0x011C, 8))))
    # ---- 3. таблица известных пар
    lines.append('')
    lines.append('===== 3. СОСТОЯНИЕ: проверенные пары (по дизассемблеру) =====')
    for (nm, ra, ca) in PAIRS:
        cnt, first = 0, None
        for i in range(n):
            if val(a[i], 'R', ra) != val(b[i], 'recon', ca):
                cnt += 1
                if first is None:
                    first = i
        extra = ''
        if first is not None:
            extra = ' первое t=%.2f (R=%02X recon=%02X), R[%s] recon[%s]' % (
                first * 1.04, val(a[first], 'R', ra), val(b[first], 'recon', ca),
                hexs([val(a[j], 'R', ra) for j in range(first, min(n, first + 8))]),
                hexs([val(b[j], 'recon', ca) for j in range(first, min(n, first + 8))]))
        else:
            extra = ' значения R[%s]' % hexs(sorted(set(val(a[j], 'R', ra) for j in range(n)))[:8])
        lines.append('  %-28s R@%04X recon@%04X: расхожд %3d из %d |%s'
                     % (nm, ra, ca, cnt, n, extra))
    # ---- 4. датчики + перестановка
    lines.append('')
    lines.append('===== 4. ДАТЧИКИ: R коды 0x00C5..0x00C8 vs recon sensor_filtered 0x0101..0x0104 =====')
    for (ra, rn) in SENS_R:
        vr = [val(a[i], 'R', ra) for i in range(n)]
        lines.append('  %s: старт %02X -> мин %02X макс %02X, смен %d'
                     % (rn, vr[0], min(vr), max(vr), len(set(vr))))
        bst = []
        for (ca, cn) in SENS_C:
            eq = sum(1 for i in range(n) if vr[i] == val(b[i], 'recon', ca))
            bst.append((eq, cn))
        bst.sort(reverse=True)
        lines.append('     лучшие соответствия: %s'
                     % ', '.join('%s %d%%' % (x[1], 100 * x[0] // n) for x in bst))
    for (ca, cn) in SENS_C:
        vc = [val(b[i], 'recon', ca) for i in range(n)]
        lines.append('  %s: старт %02X -> мин %02X макс %02X, смен %d'
                     % (cn, vc[0], min(vc), max(vc), len(set(vc))))
    # ---- 5. автоподбор пар
    lines.append('')
    lines.append('===== 5. АВТОПОДБОР: каждой переменной реконструкции -- лучшие адреса R =====')
    res, _ = best_matches(a, b, n, PROBE)
    for (nm, ca, nvals, top, chg) in res:
        if not chg:
            lines.append('  %-20s recon@%04X: постоянно %02X (все пробы) -- пару не различить'
                         % (nm, ca, val(b[0], 'recon', ca)))
            continue
        lines.append('  %-20s recon@%04X (%d значений): %s' % (
            nm, ca, nvals,
            ', '.join('R@%04X %d%%' % (x[1], 100 * x[0] // n) for x in top)))
    txt = '\n'.join(lines) + '\n'
    p = os.path.join(L.RDIR, 'p19f_otchet.md')
    with open(p, 'w', encoding='utf-8') as f:
        f.write(txt)
    print('отчёт: %s' % p)


main()
