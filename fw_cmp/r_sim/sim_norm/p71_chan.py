# -*- coding: utf-8 -*-
"""P71: ПРЯМОЙ замер привязки "VCD-сигнал adc0_N -> канал ADMUX -> адрес SRAM".

Зачем. p20 (коды 0x11/0x22/0x33/0x44) и p58 (профили) дали формально разные
картины из-за двух допущений: (а) как VCD-имя adc0_N ложится на физический
канал ADC N; (б) есть ли систематический сдвиг кода на +-1.

Метод (без допущений). Вкачиваем каждому входу СВОЙ постоянный код, далеко
разнесённый по шкале:
    adc0_0 = 0x30   adc0_1 = 0x60   adc0_2 = 0x90   adc0_3 = 0xC0
Затем много раз останавливаемся на анкере (участок чтения ADCH у R) и на
каждом останове читаем: ADMUX (I/O 0x07), ADCH (I/O 0x05), счётчик слота
0x01A2, "номер канала" 0x01AC, копию ADCH 0x01A4 и 4 накопителя 0x01AE..0x01B5.
Пара (ADMUX -> ADCH) прямо показывает, какое напряжение видит каждый канал,
т.е. как имя adc0_N ложится на канал. После 30 с модели читаем 4 фильтрованных
значения R (0x00C5..0x00C8) -> какой КАНАЛ в каком АДРЕСЕ.

Запуск: python p71_chan.py [tag]  (tag: R|recon|both)
"""
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L          # noqa: E402

TAG = (sys.argv[1] if len(sys.argv) > 1 else 'both').lower()
VCD = os.path.join(L.RDIR, 'p71_chan.vcd')
CODES = [0x30, 0x60, 0x90, 0xC0]        # на adc0_0, adc0_1, adc0_2, adc0_3
NS = 26                                 # стопов на анкере
T_SYNC = 30.0                           # модельных секунд до чтения фильтров

BIN = {
    'r': dict(elf=L.HEX, port=1281, log='p71_R.log', nstop=NS),
    'recon': dict(elf=os.path.join(L.ROOT, 'main.elf'), port=1282,
                  log='p71_recon.log', nstop=NS),
}


def make_vcd():
    ev = []
    t = 0.0
    while t <= T_SYNC + 60.0:                    # события каждые 2 с (как p58)
        ev.append((t, {'adc0_%d' % i: L.mv_for_code(CODES[i]) for i in range(4)}))
        t += 2.0
    L.write_vcd(VCD, T_SYNC + 60.0, ev, door_hz=25.0, door_level=0)
    print('стимул %s: adc0_i = код %s (мВ %s)'
          % (VCD, ' '.join('0x%02X' % c for c in CODES),
             ' '.join('%.0f' % L.mv_for_code(c) for c in CODES)))


def nm_path():
    """avr-nm лежит НЕ в avrocd-tools (там только gdb/simavr), а в avr-gcc 7.3.0."""
    cands = [os.path.join(getattr(L, 'GCCBIN', '') or '', 'avr-nm.exe'),
             os.path.join(os.path.dirname(L.GDBEXE), 'avr-nm.exe'),
             os.path.join(os.path.dirname(L.GDBEXE), 'bin', 'avr-nm.exe'),
             (r'D:\Users\andrey\AppData\Local\Arduino15\packages\arduino\tools'
              r'\avr-gcc\7.3.0-atmel3.6.1-arduino7\bin\avr-nm.exe')]
    for c in cands:
        if c and os.path.exists(c):
            return c
    raise RuntimeError('avr-nm.exe не найден; проверены: %s' % cands)


def symbols(elf):
    """{имя: адрес} по avr-nm -n."""
    out = L.subprocess.run([nm_path(), '-n', elf], capture_output=True, text=True).stdout
    sym = {}
    for ln in out.splitlines():
        p = ln.split()
        if len(p) == 3:
            try:
                sym[p[2]] = int(p[0], 16)
            except ValueError:
                pass
    return sym


def find_anchor(tag, elf):
    """Анкер — адрес, где видна работа АЦП: у R 0x39E8 (как в p20),
    у recon — process_adc_filters, иначе вектор ADC-завершения, иначе таймерный
    (в recon опрос АЦП идёт внутри таймерного ISR)."""
    if tag == 'r':
        return 0x39E8, 'R 0x39E8 (тело ADC-блока)'
    sym = symbols(elf)
    for nm in ('process_adc_filters', '__vector_14', '__vector_4'):
        if nm in sym:
            return sym[nm], 'recon %s (0x%04X)' % (nm, sym[nm])
    return None, 'анкер не найден'


def match_chan(code, codes):
    """Какой код канала ближе всего (учёт ±1 кода квантования)."""
    if code is None:
        return '?'
    best = min(range(len(codes)), key=lambda i: abs(codes[i] - code))
    d = abs(codes[best] - code)
    return 'ADC%d(%+d)' % (best, code - codes[best]) if d > 3 else 'ADC%d' % best


def run(tag):
    b = BIN[tag]
    anc, why = find_anchor(tag, b['elf'])
    if anc is None:
        print('%s: %s' % (tag, why))
        return
    print('--- %s: анкер 0x%04X (%s) ---' % (tag, anc, why))
    sim = L.Sim(in_vcd=VCD, port=b['port'], verbose=0, hexpath=b['elf'],
                logpath=os.path.join(L.RDIR, b['log']), wait=1.5)
    g = L.Gdb(port=b['port'], elf=b['elf'], wait=1.0)
    out = g.cmd('hbreak *0x%04x' % anc, timeout=30)
    m = re.search(r'[Bb]reakpoint (\d+)', out)
    bp = int(m.group(1)) if m else 1
    rows = []
    t0 = time.time()
    for i in range(b['nstop']):
        try:
            o = g.cmd('continue', timeout=120)
        except RuntimeError as e:
            print('  стоп на пробе %d: %s' % (i, str(e)[-160:]))
            g.interrupt()
            break
        if ('Breakpoint %d' % bp) not in o:
            print('  останов не на анкере: %s' % o[-200:])
            break
        io = g.dump(0x20, 64)                    # I/O 0x00..0x3F
        sr = g.dump(0x01A2, 1) + g.dump(0x01AC, 1) + g.dump(0x01A4, 1) + \
             g.dump(0x01AE, 8)
        rows.append((io[7], io[5], sr[0], sr[1], sr[2], sr[3:]))
    # после NS стопов читаем отфильтрованные значения (слот -> код)
    syms = symbols(b['elf']) if tag == 'recon' else {}
    if tag == 'recon' and 'sensor_filtered' in syms:
        cells = [(0x00C5 + i, syms['sensor_filtered'] + i) for i in range(4)]
    else:
        cells = [(0x00C5 + i, 0x00C5 + i) for i in range(4)]
    vals = []
    for nm_, a_ in cells:
        try:
            vals.append((nm_, a_, g.dump(a_, 1)[0]))
        except Exception:                                        # noqa: BLE001
            vals.append((nm_, a_, None))
    g.quit()
    sim.kill()
    print('  стопов %d, wall %.1f c' % (len(rows), time.time() - t0))
    print('  i | ADMUX | ADCH | 0x01A2 слот | 0x01AC канал | 0x01A4 | накопители(0x01AE..B5)')
    seen = {}
    for i, (mux, adch, slot, ch, last, acc) in enumerate(rows):
        print('  %2d |  %02X   | %02X   |    %02X       |     %02X      |  %02X   | %s'
              % (i, mux, adch, slot, ch, last,
                 ' '.join('%02X' % x for x in acc)))
        seen.setdefault(mux & 0x0F, {})[adch] = seen.setdefault(mux & 0x0F, {}).get(adch, 0) + 1
    print('  ИТОГ (канал ADMUX -> какие коды ADCH наблюдались):')
    for k in sorted(seen):
        print('    канал %d (0x%02X): %s' % (k, k,
              ', '.join('0x%02X x%d' % (c, n) for c, n in sorted(seen[k].items()))))
    print('  ФИЛЬТРЫ (логический слот -> адрес = код): %s'
          % ' '.join('%s:%02X' % (nm_, v) for nm_, a_, v in vals))
    print('  стимул: канал ADC0=0x30 ADC1=0x60 ADC2=0x90 ADC3=0xC0')
    print('  привязка прочитанного кода к каналу: %s'
          % ' '.join('слот%d->канал%s' % (i, match_chan(v, CODES))
                     for i, (nm_, a_, v) in enumerate(vals)))


def main():
    make_vcd()
    todo = ['r', 'recon'] if TAG == 'both' else [TAG]
    for t in todo:
        if t in BIN:
            run(t)


main()
