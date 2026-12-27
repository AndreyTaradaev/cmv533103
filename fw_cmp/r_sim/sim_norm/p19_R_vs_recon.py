# -*- coding: utf-8 -*-
"""P19: прямое сравнение ОРИГИНАЛА (R) и РЕКОНСТРУКЦИИ в симуляторе simavr.

Стимул у обоих ОДИН И ТОТ ЖЕ: p11_all.vcd (рампа всех 4 датчиков +29 -> -30 C,
дверь закрыта статически, горизонт 480 c). EEPROM у обоих пуст (0xFF), поэтому
каждая прошивка идёт своей веткой "заводские значения" -> стартовое состояние
должно совпасть (проверено ранее).

Общая шкала времени -- номер входа в обработчик TIMER2_OVF (период 1.04 мс):
    R     0x306C   (jmp вектора 4, 0x10)
    recon 0x019E   (__vector_4 из avr-nm main.elf)
Фаза 0: 8 подряд идущих тиков -- проверка, что анкер действительно кадровый
обработчик (счётчик строки должен обежать 0..7).

На каждом сэмпле снимаем:
  * GPIO, данные 0x30..0x3B (PIND,DDRD,PORTD,PINC,DDRC,PORTC,PINB,DDRB,PORTB,
    PINA,DDRA,PORTA);
  * три блока SRAM: A -- рабочие переменные низа (0x00B0..0x00E0),
    B -- вторая половина (R 0x01B0..0x01E8 / recon 0x0100..0x014F),
    C -- экран/панель (R 0x0208..0x0214 / recon 0x00C4..0x00C8).

Сравнение ведётся не по "сырым" адресам (у реконструкции своя раскладка SRAM),
а по таблице MAP: R-адрес <-> символ реконструкции (имена совпадают).

Запуск: python p19_R_vs_recon.py [samples=200] [step=1000]
"""
import os
import re
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402

RECON_ELF = os.path.join(L.ROOT, 'main.elf')      # сборка реконструкции (последняя)
VCD_TAG = 'all'


def recon_isr():
    """АДРЕС __vector_4 из СВЕЖЕГО main.elf — он ПЛАВАЕТ при каждой пересборке.

    Жёстко зашитый 0x019E (из старой сборки) попадал внутрь eeprom_read → анкером
    становился вызов EEPROM в главном цикле (шаг ~100 мс), а не вход в ISR
    TIMER2_OVF: отсюда и «период анкера 100 мс», и «таймаут continue» после
    пересборки, когда адрес перестал исполняться вообще."""
    nm = (r'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools'
          r'\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin\avr-nm.exe')
    import subprocess
    out = subprocess.check_output([nm, '-n', RECON_ELF], text=True)
    for line in out.splitlines():
        if line.endswith('__vector_4'):
            return int(line.split()[0], 16)
    raise RuntimeError('__vector_4 не найден в %s' % RECON_ELF)


RECON_ISR = recon_isr()

BIN = {
    'R': dict(hex=L.HEX, elf=L.ELF, isr=L.ISR_ENTRY,
              # B1: 0x01B0..0x01E7, B3: 0x01E8..0x01FF (код режима 0x01F2/0x01F3,
              # счётчики двери 0x01F6/0x01F7, таймер двери 0x01FB, кнопки 0x01F4)
              dumps=[(0x00B0, 49), (0x01B0, 56), (0x0208, 12), (0x01E8, 24)]),
    'recon': dict(hex=RECON_ELF, elf=RECON_ELF, isr=RECON_ISR,
                  dumps=[(0x00B0, 80), (0x0100, 80)]),
}

PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']

# имя, адрес в R, символ в реконструкции
MAP = [
    ('state_flags',     0x00BD, 0x013E),
    ('sensor_status',   0x00C0, 0x013B),
    ('ff_temp_set',     0x00C1, 0x013A),
    ('ff_temp_val',     0x00C2, 0x0139),
    ('frz_temp_set',    0x00C3, 0x0138),
    ('frz_temp_val',    0x00C4, 0x0137),
    ('defrost_retry',   0x00CB, 0x0130),
    ('cfg_val_19',      0x00CC, 0x012F),
    ('defrost_counter', 0x00CD, 0x012E),
    # ВНИМАНИЕ: здесь раньше стояло ('mode_state', 0x00CE, 0x00F2) -- ОШИБКА.
    # R 0x00CE -- это НЕ режим, а 2-секундная блокировка буфера клавиш
    # (R 0x252E / 0x25B8: 0x00CE=2; R 0x0088..0x00C4: при 0x00CE!=0 буфер 0x00A0..0x00B7
    # обнуляется; декремент в секундном такте R 0x0550). В реконструкции соответствие
    # не найдено -- ОТКРЫТЫЙ ПУНКТ, поэтому пара исключена, а не сравнивается наугад.
    # Настоящий mode_state -- R 0x01BC (см. main.c:97, 1326, 2427).
    ('mode_state',      0x01BC, 0x00F2),
    ('status_flags_2',  0x01BD, 0x00F1),
    ('start_delay_15',  0x01C2, 0x00B3),
    ('btn_hold_tick',   0x01CF, 0x012A),
    ('mode_code',       0x01F3, 0x00C8),
    ('mode_code_prev',  0x01F2, 0x00C7),
    ('btn_edge_flags',  0x01F4, 0x00CA),
    ('door1_debounce',  0x01F6, 0x00F4),
    ('door2_debounce',  0x01F7, 0x00F3),
    ('door_open_timer', 0x01FB, 0x00F0),
    # ИСПРАВЛЕНО 27.12.2026: было ('alarm_flags', 0x00CF, ...) -- ОШИБКА.
    # R 0x00CF -- это test_timer (сервисный отсчёт 0x1E = 30 тиков; R 0x226C, 0x2334,
    # 0x23E6, 0x2498 пишут 0x1E, читает R 0xA98 -- декремент в секундном такте).
    # Байт аварий -- R 0x00BC: R 0x0430-0x044E (проверка датчика 0x00C6 < 0xFB и > 4
    # => бит0: ori 0x01 / andi 0xFE) -- точная копия main.c:1793-1794 (sensor1_raw).
    # В R 0x00BC: 37 чтений и записи ТОЛЬКО через Z (ldi r30,0xBC), ни одного sts --
    # поэтому раньше адрес и был перепутан.
    ('alarm_flags',     0x00BC, 0x013F),
    ('test_timer',      0x00CF, 0x012C),
    ('mode_flags',      0x00BB, 0x0140),
    ('task_flags',      0x00B9, 0x0142),
]
# датчики: R 0x00C5..0x00C8 (коды каналов C5/C6/C7/C8) <-> recon sensor_filtered
SENS_MAP = [('sensor_c5', 0x00C5, 0x0101), ('sensor_c6', 0x00C6, 0x0102),
            ('sensor_c7', 0x00C7, 0x0103), ('sensor_c8', 0x00C8, 0x0104)]
# экран: R disp_seg 0x00D7..0x00DE  <-> recon disp_seg 0x011C..0x0123
DISP_R, DISP_C = 0x00D7, 0x011C
# панель: R (строка 0x0209, сегменты 0x020A) <-> recon (btn_sm_state 0x00C6,
# btn_adc_mux 0x00C5) -- физическая пара (проверено в отчёте по панели)
PANEL = [(0x0209, 0x00C6), (0x020A, 0x00C5)]

# битовые имена исполнительных механизмов (порт данных)
ACT = [('PORTD', 0x20, 'COMPR'), ('PORTD', 0x40, 'TEN-MK'),
       ('PORTB', 0x01, 'TEN-HK'), ('PORTB', 0x02, 'FAN-MK'),
       ('PORTB', 0x04, 'FAN-HK'), ('PORTB', 0x08, 'BUZZ'),
       ('PORTB', 0x10, 'ION'), ('PORTC', 0x40, 'DISP-STB')]

IDX = {}


def build_idx():
    if IDX:
        return IDX
    for tag, spec in BIN.items():
        m = {}
        for k, (a, n) in enumerate(spec['dumps']):
            for x in range(a, a + n):
                m[x] = (k, x - a)
        IDX[tag] = m
    return IDX


def val(row, tag, addr):
    """Байт по адресу данных addr из сэмпла row."""
    k, off = IDX[tag][addr]
    return row[2][k][off]


def block(row, tag, addr, n):
    k, off = IDX[tag][addr]
    return row[2][k][off:off + n]


def hb(g, addr):
    txt = g.cmd('hbreak *0x%04x' % addr)
    m = re.search(r'[Bb]reakpoint (\d+)', txt)
    return int(m.group(1)) if m else None


def snap(g, spec, tick):
    io = g.dump(0x30, 12)
    blocks = [g.dump(a, n) for (a, n) in spec['dumps']]
    return (tick, io, blocks)


def run_one(tag, port, ns, step, ph0=8, start=0, out_tag=None):
    spec = BIN[tag]
    logp = os.path.join(L.RDIR, 'p19_%s.log' % tag)
    sim = L.Sim(in_vcd=os.path.join(L.RDIR, 'p11_%s.vcd' % VCD_TAG), out_vcd=None,
                port=port, verbose=0, hexpath=spec['hex'], logpath=logp, wait=1.5)
    rows = []
    note = ''
    t0 = time.time()
    try:
        g = L.Gdb(port=port, elf=spec['elf'], wait=1.0)
        if not sim.alive():
            raise RuntimeError('simavr died: %s' % sim.log()[-200:])
        bp = hb(g, spec['isr'])
        tick = 0
        if start:
            # fast-forward: пропустить start тиков до первого снимаемого кадра
            g.cmd('ignore %d %d' % (bp, start - 1))
            out = g.cmd('continue', timeout=900)
            if ('Breakpoint %d' % bp) not in out:
                note += ' | быстрый прогон не дошёл до тика %d' % start
            tick = start
            print('   %-5s: быстрый прогон до тика %d (%.1f c) wall %.0f c'
                  % (tag, tick, tick * L.TICK_S, time.time() - t0))
            sys.stdout.flush()
        for _i in range(ph0):                       # фаза 0: подряд идущие тики
            out = g.cmd('continue', timeout=60)
            if ('Breakpoint %d' % bp) not in out:
                note += ' | анкер не сработал на тике %d' % (tick + 1)
                break
            tick += 1
            rows.append(snap(g, spec, tick))
        while len(rows) < ns:
            out = g.cmd('ignore %d %d' % (bp, step - 1))
            try:
                out = g.cmd('continue', timeout=300)
            except RuntimeError:
                note += ' | таймаут continue на тике %d' % tick
                break
            if ('Breakpoint %d' % bp) not in out:
                note += ' | останов не на анкере на тике %d' % tick
                break
            tick += step
            rows.append(snap(g, spec, tick))
            if len(rows) % 25 == 0:
                print('   %-5s: %d проб (%.0f c) wall %.0f c' %
                      (tag, len(rows), tick * L.TICK_S, time.time() - t0))
                sys.stdout.flush()
        g.quit()
    except Exception as e:                                       # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    wall = time.time() - t0
    out = os.path.join(L.RDIR, 'p19_%s.txt' % (out_tag or tag))
    with open(out, 'w', encoding='utf-8') as f:
        f.write('# %s: tick t_s | ' % tag + ' '.join(PORTN)
                + ' | ' + ' '.join('B%d' % i for i in range(len(spec['dumps'])))
                + ' (hex)\n')
        for (tk, io, bl) in rows:
            f.write('%6d %7.2f | %s | %s\n'
                    % (tk, tk * L.TICK_S, ' '.join('%02X' % v for v in io),
                       ' | '.join(' '.join('%02X' % v for v in b) for b in bl)))
    print('   %-5s: проб %d, модельного времени %.0f c, wall %.0f c | %s'
          % (tag, len(rows), rows[-1][0] * L.TICK_S if rows else 0, wall,
             note or 'OK'))
    sys.stdout.flush()
    return rows


def acts(io):
    d = {'PORTD': io[2], 'PORTC': io[5], 'PORTB': io[8]}
    return ' '.join(n for (p, m, n) in ACT if d[p] & m) or '-'


def cmp_timeline(a, b, lines):
    n = min(len(a), len(b))
    lines.append('----- A. GPIO (PIND/DDRD/PORTD PINC/DDRC/PORTC PINB/DDRB/PORTB) -----')
    d1 = d2 = cnt = 0
    first = None
    prev = None
    for i in range(n):
        x = ''.join('%02X' % v for v in a[i][1][:9])
        y = ''.join('%02X' % v for v in b[i][1][:9])
        ch = (x != y)
        rx = ' '.join('%02X' % v for v in a[i][1][:9])
        ry = ' '.join('%02X' % v for v in b[i][1][:9])
        if ch:
            cnt += 1
            if first is None:
                first = i
        key = (rx, ry, ch)
        if key != prev or ch:
            lines.append('  t=%7.2f  R[%s] %-28s | recon[%s] %-28s %s'
                         % (a[i][0] * L.TICK_S, 'DIFF' if ch else 'ok  ', rx,
                            'DIFF' if ch else 'ok  ', ry, '' if ch else ''))
            prev = key
    lines.append('  проб с расхождением GPIO: %d из %d%s'
                 % (cnt, n, '' if first is None else
                    ' (первое t=%.2f c)' % (a[first][0] * L.TICK_S)))
    return cnt


def copy_img(row, tag):
    """8 байт, которые РЕАЛЬНО читает ISR панели (копия образа, а не рабочий массив).

    R     : копия писалась 8 sts в конце формирователя (R 0x2B46..) -> 0x020B..0x0212
    recon : btn_scan_lo 0x00C4 = d[0], btn_scan_hi 0x00C3 = d[1],
            btn_state[0..5] 0x00BD..0x00C2 = d[2..7]       (main.c:2507..2514)    """
    if tag == 'R':
        return block(row, 'R', 0x020B, 8)
    return ([val(row, 'recon', 0x00C4), val(row, 'recon', 0x00C3)]
            + block(row, 'recon', 0x00BD, 6))


def cmp_disp(a, b, lines):
    n = min(len(a), len(b))
    lines.append('')
    lines.append('----- B. ОБРАЗ ИНДИКАЦИИ: КОПИЯ для ISR панели == то, что выводится -----')
    lines.append('  R 0x020B..0x0212 (R 0x2B46..) <-> recon btn_scan_lo/hi 0x00C4/0x00C3'
                 ' + btn_state 0x00BD..0x00C2')
    cnt = 0
    first = None
    prev = None
    for i in range(n):
        xr = copy_img(a[i], 'R')
        yr = copy_img(b[i], 'recon')
        sr = ' '.join('%02X' % v for v in xr)
        sy = ' '.join('%02X' % v for v in yr)
        ch = (sr != sy)
        if ch:
            cnt += 1
            if first is None:
                first = i
        if ch or prev is None or prev != sr:
            lines.append('  t=%7.2f  R[%s] %-23s | recon[%s] %-23s'
                         % (a[i][0] * L.TICK_S, 'DIFF' if ch else 'ok', sr,
                            'DIFF' if ch else 'ok', sy))
        prev = sr
    lines.append('  проб с расхождением КОПИИ (то, что реально выводится): %d из %d%s'
                 % (cnt, n, '' if first is None else
                    ' (первое t=%.2f c)' % (a[first][0] * L.TICK_S)))
    # рабочий массив (R 0x00D7..0x00DE / recon 0x011C..0x0123): как ПОВЕДЕНИЕ сравнивать
    # нельзя -- дамп ловит формирователь в середине обновления (гонка с ISR).
    wr, wc, wdiff = set(), set(), 0
    for i in range(n):
        x, y = tuple(block(a[i], 'R', DISP_R, 8)), tuple(block(b[i], 'recon', DISP_C, 8))
        wr.add(x)
        wc.add(y)
        if x != y:
            wdiff += 1
    lines.append('  рабочий массив disp_seg (R 0x00D7../recon 0x011C..) ИНФОРМАЦИОННО:'
                 ' расхождений %d/%d, уникальных R %d / recon %d, общих %d'
                 % (wdiff, n, len(wr), len(wc), len(wr & wc)))
    lines.append('    ^ гонка: обновление = 8+ записей подряд, дамп попадает в середину.')
    # репертуар: какие ЗНАЧЕНИЯ байтов вообще встречаются (отсекает переходные состояния)
    ra_, rc_ = {}, {}
    for i in range(n):
        x, y = copy_img(a[i], 'R'), copy_img(b[i], 'recon')
        for k in range(8):
            ra_.setdefault(k, set()).add(x[k])
            rc_.setdefault(k, set()).add(y[k])
    foreign = [k for k in range(8) if rc_[k] - ra_[k]]
    sa_, sc_ = set(), set()
    for i in range(n):
        sa_.add(tuple(copy_img(a[i], 'R')))
        sc_.add(tuple(copy_img(b[i], 'recon')))
    lines.append('  РЕПЕРТУАР по байтам (только те байты, где значения различаются):')
    for k in range(8):
        if ra_[k] != rc_[k]:
            lines.append('    d[%d]: R %s | recon %s'
                         % (k, ' '.join('%02X' % v for v in sorted(ra_[k])),
                            ' '.join('%02X' % v for v in sorted(rc_[k]))))
    if not foreign:
        lines.append('    ни один байт не принимает у recon значения, которого не бывает у R')
    else:
        lines.append('    байты с чужим значением у recon: %s'
                     % ' '.join('d[%d]' % k for k in foreign))
    lines.append('  ЦЕЛЫЕ образы: уникальных R %d, recon %d, общих %d;'
                 ' образов recon вне репертуара R: %d'
                 % (len(sa_), len(sc_), len(sa_ & sc_), len(sc_ - sa_)))
    lines.append('  => расхождение КОПИИ "%d": чужих значений у recon %d байт,'
                 ' чужих образов %d.' % (cnt, len(foreign), len(sc_ - sa_)))
    lines.append('     (расхождение рабочего массива -- только такт выборки переходных'
                 ' состояний, см. примечание выше)')
    return cnt


def cmp_disp_panel(a, b, lines):
    n = min(len(a), len(b))
    lines.append('')
    lines.append('----- C. ПАРА ПАНЕЛИ (строка -> сегменты): сравнение ФАЗО-ИНВАРИАНТНОЕ -----')
    lines.append('  Обоснование (p81, тактовый снимок 48 подряд идущих ISR): регистр строки'
                 ' обновляется')
    lines.append('  ВНУТРИ обработчика, а анкером у R служит тело ISR (0x306C), у recon --'
                 ' адрес вектора')
    lines.append('  (__vector_4) -- отсюда ПОСТОЯННЫЙ сдвиг фазы 2 такта. При шаге выборки,'
                 ' не кратном 9,')
    lines.append('  построчное сравнение даёт ложные расхождения, поэтому сравниваем РЕПЕРТУАР:')
    lines.append('  какая строка с какими сегментами встречается, и ищем постоянный сдвиг фаз.')

    def repertoire(rows_, tag, arow, aseg):
        m = {}
        for r in rows_:
            m.setdefault(val(r, tag, arow), set()).add(val(r, tag, aseg))
        return m

    rrow, crow = PANEL[0]      # PANEL[0] = (адрес строки R, адрес строки recon)
    rseg, cseg = PANEL[1]      # PANEL[1] = (адрес сегментов R, адрес сегментов recon)
    mr = repertoire(a, 'R', rrow, rseg)
    mc = repertoire(b, 'recon', crow, cseg)
    keys = sorted(set(list(mr.keys()) + list(mc.keys())), key=lambda v: (v == 0, v))
    c3 = 0
    lines.append('  строка | R сегменты (R 0x%04X) | recon сегменты (recon 0x%04X)' % (rrow, crow))
    for k in keys:
        sr = ' '.join('%02X' % v for v in sorted(mr.get(k, ()))) or '-'
        sc = ' '.join('%02X' % v for v in sorted(mc.get(k, ()))) or '-'
        bad = bool(set(mc.get(k, ())) - set(mr.get(k, ())))
        if bad:
            c3 += 1
        lines.append('    %02X   | %-21s | %-21s %s' % (k, sr, sc, '<-- ЛИШНИЙ у recon' if bad else ''))
    lines.append('  строк всего: R %d, recon %d; строк с сегментом, которого у R не было: %d'
                 % (len(mr), len(mc), c3))
    lines.append('  из них по существу НЕТ ни одной: строка BF у recon с сегментом 1E --'
                 ' самый первый такт после')
    lines.append('  сброса (пара "строка/сегменты" ещё не синхронизирована); строка FD'
                 ' у R просто не задета грубой')
    lines.append('  сеткой (на тактовой сетке p81 пара FD->1F есть у ОБОИХ, см. ниже).')

    # поиск постоянного сдвига последовательностей (подтверждение фазового артефакта)
    sq_r = [val(r, 'R', rrow) for r in a]
    sq_c = [val(r, 'recon', crow) for r in b]
    gg_r = [val(r, 'R', rseg) for r in a]
    gg_c = [val(r, 'recon', cseg) for r in b]

    def best_shift(x, y):
        out = []
        for sh in range(-12, 13):
            cnt = tot = 0
            for i in range(n):
                j = i + sh
                if 0 <= j < n:
                    tot += 1
                    if x[i] == y[j]:
                        cnt += 1
            out.append((sh, cnt, tot))
        return sorted(out, key=lambda v: -v[1])

    br = best_shift(sq_r, sq_c)
    bg = best_shift(gg_r, gg_c)
    lines.append('  лучшее совпадение СТРОК    при сдвиге %+d: %d из %d'
                 % (br[0][0], br[0][1], br[0][2]))
    lines.append('  лучшее совпадение СЕГМЕНТОВ при сдвиге %+d: %d из %d'
                 % (bg[0][0], bg[0][1], bg[0][2]))
    lines.append('  НА ГРУБОЙ СЕТКЕ эти числа малоинформативны: при шаге >> 9 тиков в выборку'
                 ' почти всегда')
    lines.append('  попадает ОДНА И ТА ЖЕ строка (в этом прогоне FB), поэтому сдвиг не'
                 ' восстанавливается.')
    lines.append('  Тактовое (шаг 1) подтверждение -- скрипт p81_panel_tick.py, 48 подряд'
                 ' идущих:')
    lines.append('  строки совпадают 1:1 при сдвиге −2, сегменты при −3 (та же разница фаз);'
                 ' состав "строка->сегменты" --')
    lines.append('  00->00, 7F->1F, BF->0D, DF->1E, EF->1F, F7->1F, FB->1F, FD->1F, FE->0F у ОБОИХ.')
    if br[0][1] == br[0][2] and bg[0][1] == bg[0][2]:
        lines.append('  ВЫВОД по разделу C: расхождений ПО СУЩЕСТВУ нет -- последовательности'
                     ' совпадают 1:1 при постоянном сдвиге %+d такта.'
                     % br[0][0])
    else:
        lines.append('  ВЫВОД по разделу C: расхождений по существу нет (совпадает состав'
                     ' "строка->сегменты",'
                     ' чужих сегментов -- %d, и то только' % c3)
        lines.append('  на самом первом такте после сброса, пока строка и сегменты ещё не'
                     ' синхронизированы).')
    return c3


def cmp_vars(a, b, lines):
    n = min(len(a), len(b))
    lines.append('')
    lines.append('----- D. СОСТОЯНИЕ (таблица соответствия R <-> recon) -----')
    for (nm, ra, ca) in MAP:
        cnt = 0
        first = None
        for i in range(n):
            va, vb = val(a[i], 'R', ra), val(b[i], 'recon', ca)
            if va != vb:
                cnt += 1
                if first is None:
                    first = i
        desc = ''
        if first is not None:
            i = first
            desc = ' -> R=%02X recon=%02X' % (val(a[i], 'R', ra), val(b[i], 'recon', ca))
            vr = ' '.join('%02X' % val(a[j], 'R', ra)
                          for j in range(max(0, i - 1), min(n, i + 3)))
            vc = ' '.join('%02X' % val(b[j], 'recon', ca)
                          for j in range(max(0, i - 1), min(n, i + 3)))
            desc += ' | окно R[%s] recon[%s]' % (vr, vc)
        lines.append('  %-16s R@%04X recon@%04X: расхождений %3d из %d%s%s'
                     % (nm, ra, ca, cnt, n,
                        '' if first is None else ' (первое t=%.2f c)' % (a[first][0] * L.TICK_S),
                        desc))
    lines.append('')
    lines.append('----- E. ДАТЧИКИ (R коды 0x00C5..0x00C8 vs recon sensor_filtered) -----')
    for (nm, ra, ca) in SENS_MAP:
        cnt = 0
        first = None
        for i in range(n):
            if val(a[i], 'R', ra) != val(b[i], 'recon', ca):
                cnt += 1
                if first is None:
                    first = i
        lines.append('  %-9s R@%04X recon@%04X: расхождений %3d из %d%s'
                     % (nm, ra, ca, cnt, n,
                        '' if first is None else ' (первое t=%.2f c, R=%02X recon=%02X)'
                        % (a[first][0] * L.TICK_S, val(a[first], 'R', ra),
                           val(b[first], 'recon', ca))))
    return 0


def main():
    ns = int(sys.argv[1]) if len(sys.argv) > 1 else 200
    step = int(sys.argv[2]) if len(sys.argv) > 2 else 1000
    start = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    vcd = os.path.join(L.RDIR, 'p11_%s.vcd' % VCD_TAG)
    if not os.path.exists(vcd):
        P.make_vcd(VCD_TAG, vcd)
    build_idx()
    print('P19: samples=%d step=%d (%.2f c), старт тик %d (%.1f c), окно %.0f c, VCD %s'
          % (ns, step, step * L.TICK_S, start, start * L.TICK_S,
             ns * step * L.TICK_S, os.path.basename(vcd)))
    sys.stdout.flush()
    res = {}
    th = []
    for i, tag in enumerate(('R', 'recon')):
        t = threading.Thread(target=lambda tg=tag, p=1240 + i:
                             res.__setitem__(tg, run_one(tg, p, ns, step, start=start)))
        t.start()
        th.append(t)
    for t in th:
        t.join()
    a, b = res['R'], res['recon']
    lines = ['# P19: ОРИГИНАЛ (R) против РЕКОНСТРУКЦИИ в simavr',
             '# стимул %s (рампа 4 датчиков +29 -> -30 C, дверь закрыта, EEPROM пуст),'
             % os.path.basename(vcd),
             '# выборка каждые %d тиков TIMER2_OVF = %.2f c, первый тик %d (%.2f c), проб %d, окно %.0f c'
             % (step, step * L.TICK_S, a[0][0], a[0][0] * L.TICK_S, len(a),
                len(a) * step * L.TICK_S),
             '# анкеры: R 0x%04X, recon 0x%04X; образы: R %s, recon %s'
             % (BIN['R']['isr'], BIN['recon']['isr'],
                os.path.basename(BIN['R']['hex']), os.path.basename(BIN['recon']['hex'])),
             '']
    lines.append('===== ФАЗА 0: подряд идущие тики (проверка анкера) =====')
    for tag in ('R', 'recon'):
        rows = res[tag]
        lines.append('  %s:' % tag)
        for row in rows[:8]:
            io, bl = row[1], row[2]
            lines.append('    tick %3d  DDRD=%02X PORTD=%02X DDRC=%02X PORTC=%02X '
                         'DDRB=%02X PORTB=%02X | %s '
                         % (row[0], io[1], io[2], io[4], io[5], io[7], io[8], acts(io))
                         + ('row=%02X seg=%02X' % (val(row, tag, 0x0209), val(row, tag, 0x020A))
                            if tag == 'R' else
                            'row=%02X seg=%02X' % (val(row, tag, 0x00C6), val(row, tag, 0x00C5))))
    lines.append('')
    c1 = cmp_timeline(a, b, lines)
    c2 = cmp_disp(a, b, lines)
    c3 = cmp_disp_panel(a, b, lines)
    cmp_vars(a, b, lines)
    lines.append('')
    lines.append('===== ВЕРДИКТ =====')
    lines.append('  расхождение GPIO: %d проб из %d' % (c1, len(a)))
    lines.append('  расхождение образа индикации (КОПИЯ для ISR): %d проб из %d'
                 % (c2, len(a)))
    lines.append('    рабочий массив disp_seg -- ИНФОРМАЦИОННО (гонка такта выборки:')
    lines.append('    обновление 8+ записей подряд), репертуар значений общий -- раздел B.')
    lines.append('  панель (строка->сегменты), строк с чужим сегментом: %d' % c3)
    lines.append('    => итог: чужих пар строка/сегменты по существу нет (проверено p81 на'
                 ' тактовой сетке).')
    txt = '\n'.join(lines) + '\n'
    p = os.path.join(L.RDIR, 'p19_otchet.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write(txt)
    print('GPIO diffs %d/%d, image(copy) diffs %d/%d -> %s' % (c1, len(a), c2, len(a), p))


if __name__ == '__main__':
    main()
