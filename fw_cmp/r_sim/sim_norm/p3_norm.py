# -*- coding: utf-8 -*-
"""P3: длинный прогон R в «нормальном режиме».

ВХОД (26.12):
  doors CLOSED -> PD3/PD4 статический НОЛЬ (импульсы 50 Гц = дверь ОТКРЫТА);
  4 канала АЦП = разные коды, чтобы опознать роли датчиков:
    adc0_1 (скан-индекс 0) = 0x46 (-18 C)
    adc0_2 (скан-индекс 1) = 0x7F (  0 C)
    adc0_3 (скан-индекс 2) = 0xB8 (+20 C)
    adc0_0 (скан-индекс 3) = 0x8F ( +5 C)

ВЫХОД: p3_report.txt (таблица по секундам + change-log переменных),
       p3_sram.csv, p3_io.csv (полные временные ряды).
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

OUT = os.path.join(L.RDIR, 'p3_report.txt')
lines = []


def rep(s=''):
    try:
        print(s)
    except Exception:
        print(s.encode('ascii', 'replace').decode('ascii'))
    lines.append(s)


CODES = {'adc0_1': 0x46, 'adc0_2': 0x7F, 'adc0_3': 0xB8, 'adc0_0': 0x8F}
HORIZON = 132.0
ACC = (0x01AE, 0x01B0, 0x01B2, 0x01B4)      # 16-битные накопители (LE)
ACC_CH = ('adc0_1', 'adc0_2', 'adc0_3', 'adc0_0')

NAMES = {}
NAMES.update(L.VAR)
NAMES.update({
    0x00B9: 'gate_B9', 0x01A2: 'sample_idx', 0x01A3: 'sample_hi',
    0x01A5: '?A5', 0x01A6: '?A6', 0x01A7: '?A7', 0x01A8: '?A8', 0x01A9: '?A9',
    0x01AD: 'scan_cycles', 0x01BC: 'mode_state', 0x01A4: 'adc_last',
})
SKIP = set(range(0x01AE, 0x01B6))           # накопители — печатаем отдельно


def fmt16(d, a):
    return d[a] | (d[a + 1] << 8)


def relay(port):
    return 'C%d F%d D%d B4_%d B1_%d PD6_%d' % (
        (port >> 5) & 1 ^ 1, (port >> 2) & 1 ^ 1, port & 1 ^ 1,
        (port >> 4) & 1 ^ 1, (port >> 1) & 1 ^ 1, (port >> 6) & 1 ^ 1)


def main():
    vcd = os.path.join(L.RDIR, 'p3_in.vcd')
    feed = {ch: L.mv_for_code(c) for ch, c in CODES.items()}
    L.write_vcd(vcd, HORIZON, [(0.0, feed)], door_hz=None, door_level=0)
    rep('VCD: двери ЗАКРЫТЫ (PD3/PD4 = 0), горизонт %.0f с' % HORIZON)
    rep('АЦП: ' + ', '.join('%s=0x%02X (%+.0f C)' % (c, CODES[c], 0) for c in ACC_CH))
    for i, c in enumerate(ACC_CH):
        rep('    скан-индекс %d -> %s' % (i, c))

    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p3_simavr.log'))
    g = L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died at start')
    g.hbreak(L.ISR_ENTRY)

    prev = {}
    previo = {}
    sram_rows = []
    io_rows = []
    t = 0.0
    ts = []
    while t < HORIZON - 0.001:
        step = 1.0 if t < 20.0 else 2.0
        g.ticks(int(round(step / L.TICK_S)))
        t += step
        ts.append(t)
        s = g.sram(0x00A0, 416)
        s.update(g.sram(0x0260, 32))
        io = g.io()
        sram_rows.append(s)
        io_rows.append(io)

        accs = [fmt16(s, a) for a in ACC]
        line = 't=%6.1f acc=%5d,%5d,%5d,%5d /code=%5.1f,%5.1f,%5.1f,%5.1f A2=%02X A3=%02X AD=%02X B9=%02X' % (
            t, accs[0], accs[1], accs[2], accs[3],
            accs[0] / float(CODES[ACC_CH[0]]), accs[1] / float(CODES[ACC_CH[1]]),
            accs[2] / float(CODES[ACC_CH[2]]), accs[3] / float(CODES[ACC_CH[3]]),
            s[0x01A2], s[0x01A3], s[0x01AD], s[0x00B9])
        rep(line)
        rep('        C0..C6=%02X %02X %02X %02X %02X %02X %02X  CB..CF=%02X %02X %02X %02X %02X  1BC=%02X  1F6=%02X 1F7=%02X' % (
            s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4], s[0x00C5], s[0x00C6],
            s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
            s[0x01BC], s[0x01F6], s[0x01F7]))
        rep('        PORTB=%02X PORTD=%02X PORTC=%02X PINA=%02X  | %s' % (
            io[0x18], io[0x12], io[0x15], io[0x19], relay(io[0x12]) + ' pb:' + relay(io[0x18])))

        for a in sorted(s):
            if a in SKIP:
                continue
            if a in prev and prev[a] != s[a]:
                rep('        CHG 0x%04X %-18s %02X -> %02X' % (a, NAMES.get(a, ''), prev[a], s[a]))
        prev.update(s)
        for a in sorted(io):
            if a in previo and previo[a] != io[a] and a in (0x12, 0x15, 0x18, 0x19, 0x1B):
                rep('        CHG IO 0x%02X %02X -> %02X' % (a, previo[a], io[a]))
        previo.update(io)

    g.quit()
    sim.kill()

    # ---- CSV
    adds = sorted(sram_rows[0])
    with open(os.path.join(L.RDIR, 'p3_sram.csv'), 'w', encoding='ascii') as f:
        f.write('t,' + ','.join('%04X' % a for a in adds) + '\n')
        for i, row in enumerate(sram_rows):
            f.write('%.1f,' % ts[i] + ','.join('%02X' % row[a] for a in adds) + '\n')
    ioadds = sorted(io_rows[0])
    with open(os.path.join(L.RDIR, 'p3_io.csv'), 'w', encoding='ascii') as f:
        f.write('t,' + ','.join('%02X' % a for a in ioadds) + '\n')
        for i, row in enumerate(io_rows):
            f.write('%.1f,' % ts[i] + ','.join('%02X' % row[a] for a in ioadds) + '\n')

    rep('')
    rep('=== изменившиеся за прогон байты SRAM (кандидаты в рабочее состояние) ===')
    chg = []
    for a in sorted(sram_rows[0]):
        vs = [r[a] for r in sram_rows]
        if len(set(vs)) > 1:
            chg.append((a, min(vs), max(vs), len(set(vs))))
    for a, lo, hi, n in chg:
        rep('0x%04X %-18s min=%02X max=%02X distinct=%d' % (a, NAMES.get(a, ''), lo, hi, n))
    rep('всего изменившихся: %d из %d' % (len(chg), len(adds)))

    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('written ' + OUT)


main()
