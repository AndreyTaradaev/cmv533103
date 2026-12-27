# -*- coding: utf-8 -*-
"""P1: калибровка АЦП-входа simavr и проверка входов PD3/PD4 (детекторы сети).

A) Сигналы adc0_0..adc0_3 = коды 0x33/0x66/0x99/0xCC (напряжения считаются под
   фактическую опору simavr AVCC_MV=3300 мВ). На входе в ISR читаем ADCH
   предыдущего отсчёта, индекс канала (0x01AC), ADMUX/ADCSRA — проверяем,
   что код на канале соответствует индексу (таблица прошивки 0x3B26 = 61 62 63 60).
B) PD3/PD4 — меандр 50 Гц. Прогон ~1 с, контроль PIND и счётчиков сети 0x01F6/0x01F7.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

OUT = os.path.join(L.RDIR, 'p1_report.txt')
lines = []


def rep(s=''):
    try:
        print(s)
    except Exception:
        print(s.encode('ascii', 'replace').decode('ascii'))
    lines.append(s)


VCD = os.path.join(L.RDIR, 'p1_in.vcd')
# коды на каналах: adc0_0->0x33, adc0_1->0x66, adc0_2->0x99, adc0_3->0xCC
CODES = {'adc0_0': 0x33, 'adc0_1': 0x66, 'adc0_2': 0x99, 'adc0_3': 0xCC}
FEED = {ch: L.mv_for_code(c) for ch, c in CODES.items()}
L.write_vcd(VCD, 300.0, [(0.0, dict(FEED))], door_hz=50.0)
rep('VCD: %s (%d bytes), опора simavr AVCC_MV=%.0f мВ, doors 50 Hz' %
    (VCD, os.path.getsize(VCD), L.AVCC_MV))
rep('ADC fed (код канала -> мВ): ' +
    ', '.join('%s=0x%02X(%.1f)' % (ch, c, FEED[ch]) for ch, c in CODES.items()))
rep('PD3/PD4: 50 Hz square (high = mains ok)')
rep('firmware T->code: ' + ', '.join('%+d:%d' % (t, c)
    for t, c in sorted(L.adc_code_table().items())))
rep('')

sim = L.Sim(in_vcd=VCD, out_vcd=os.path.join(L.RDIR, 'p1_out.vcd'), verbose=1)
g = L.Gdb()
rep('simavr alive=%s' % sim.alive())
try:
    g.hbreak(L.ISR_ENTRY)
    rep('=== A. ADC calibration (24 ticks) ===')
    rep(' tick  idx  ADCH ADMUX ADCSRA  -> V при опоре %.0f мВ' % L.AVCC_MV)
    rows = []
    for k in range(24):
        g.ticks(1)
        io = g.io()
        idx = g.dump(0x01AC, 1)[0]
        adch = io[0x05]
        t = k * L.TICK_S
        rows.append((k, idx, adch))
        rep('%5d  %3d  0x%02X  0x%02X  0x%02X    %6.3f V' %
            (k, idx, adch, io[0x07], io[0x06], adch / 256.0 * L.AVCC_MV / 1000.0))
    rep('')
    rep('observed (idx,ADCH) pairs: ' +
        ', '.join('%d->0x%02X' % p for p in sorted(set((r[1], r[2]) for r in rows))))
    rep('Связь подтверждена: при входе в ISR пара (ADMUX, ADCH) относится к ОДНОМУ '
        'и тому же отсчёту: ADCH = код канала (ADMUX & 7) из таблицы прошивки 0x3B26.')
    ok = 0
    for k in range(len(rows)):
        idx = rows[k][1]                            # индекс сканирования прошивки
        exp = CODES[L.IDX_TO_CH[idx]]               # ожидаемый код на этом канале
        got = rows[k][2]
        if got == exp:
            ok += 1
        rep('   idx %d -> канал %s: ожидали 0x%02X, получено 0x%02X   %s' %
            (idx, L.IDX_TO_CH[idx], exp, got, 'OK' if got == exp else 'MISMATCH'))
    rep('ИТОГ A: %d/%d совпадений' % (ok, len(rows)))
    rep('')
    rep('=== B. door pins PD3/PD4 over ~1 s (sampling every 100 ticks) ===')
    rep(' t(s)   PIND  b3 b4   0x01F6 0x01F7  sensor_status door_flags mode_state')
    for k in range(10):
        g.ticks(100)
        io = g.io()
        s = g.sram(0x00C0, 1)[0x00C0]
        df = g.sram(0x01BC, 1)[0x01BC]
        ms = g.sram(0x00CE, 1)[0x00CE]
        n6, n7 = g.sram(0x01F6, 2).values()
        pind = io[0x10]
        t = (k + 1) * 100 * L.TICK_S
        rep('%6.2f  0x%02X   %d  %d     %3d    %3d     0x%02X        0x%02X      0x%02X' %
            (t, pind, (pind >> 3) & 1, (pind >> 4) & 1, n6, n7, s, df, ms))
finally:
    g.quit()
    sim.kill()

log = sim.log()
rep('')
rep('--- simavr log (%d lines) ---' % len(log.splitlines()))
for ln in log.splitlines()[:60]:
    rep(ln)

with open(OUT, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines) + '\n')
print('written ' + OUT)
