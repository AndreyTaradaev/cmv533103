# -*- coding: utf-8 -*-
"""P2: дифференциальная карта «канал АЦП -> переменные прошивки».

Схема: 5 прогонов по 1.5 с модельного времени, отличающихся только АЦП-входом:
  baseline  — все 4 канала = код 0x7F (таблица прошивки: 0 °C)
  ch c      — канал c = код 0x28 (таблица: -29 °C), остальные 0x7F

Сравниваем дампы SRAM 0x00A0..0x023F и I/O: адреса, отличающиеся от baseline
в прогоне с каналом c, и есть переменные, которые питаются каналом c.
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

OUT = os.path.join(L.RDIR, 'p2_map_report.txt')
lines = []


def rep(s=''):
    try:
        print(s)
    except Exception:
        print(s.encode('ascii', 'replace').decode('ascii'))
    lines.append(s)


ALL = 0x7F          # 0 °C
LOW = 0x28          # -29 °C
HORIZON = 2.0
TICKS = 150         # 1.5 с модельного времени


def one_run(tag, feed_codes):
    """feed_codes: {vcd-канал: код АЦП}. Возвращает (sram_dict, io_dict)."""
    vcd = os.path.join(L.RDIR, 'p2_%s.vcd' % tag)
    feed = {ch: L.mv_for_code(c) for ch, c in feed_codes.items()}
    L.write_vcd(vcd, HORIZON, [(0.0, dict(feed))], door_hz=50.0)
    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p2_%s.log' % tag))
    g = L.Gdb()
    try:
        if not sim.alive():
            raise RuntimeError('simavr died at start (%s)' % tag)
        g.hbreak(L.ISR_ENTRY)
        g.ticks(TICKS)
        sram = g.sram(L.SRAM_LO, L.SRAM_N)
        io = g.io()
    finally:
        g.quit()
        sim.kill()
    return sram, io


runs = {}
base_codes = {ch: ALL for ch in L.ADC_SIG}
rep('=== P2: карта канал АЦП -> переменные (%.1f с модельного, %d тиков) ===' % (HORIZON, TICKS))
rep('baseline: все каналы код 0x%02X (таблица прошивки: 0 C); «испытуемый» канал: 0x%02X (-29 C)'
    % (ALL, LOW))
rep('')
sram0, io0 = one_run('base', base_codes)
runs['base'] = (sram0, io0)
rep('baseline готов')

for ch in ('adc0_0', 'adc0_1', 'adc0_2', 'adc0_3'):
    codes = dict(base_codes)
    codes[ch] = LOW
    sram, io = one_run(ch.replace('_', ''), codes)
    runs[ch] = (sram, io)
    rep('%s готов' % ch)

rep('')
rep('=== отличия от baseline ===')
for ch in ('adc0_0', 'adc0_1', 'adc0_2', 'adc0_3'):
    sram, io = runs[ch]
    dif = [(a, sram0[a], sram[a]) for a in sorted(sram0) if sram0[a] != sram[a]]
    dio = [(a, io0[a], io[a]) for a in sorted(io0) if io0[a] != io[a]]
    rep('')
    rep('--- %s (скан-индекс %d) : %d отличий в SRAM, %d в I/O' %
        (ch, L.IDX_TO_CH.index(ch), len(dif), len(dio)))
    parts = []
    for a, v0, v1 in dif:
        nm = L.VAR.get(a, '')
        parts.append('0x%04X%s: %02X->%02X' % (a, ('(%s)' % nm) if nm else '', v0, v1))
    rep('    SRAM: ' + (', '.join(parts) if parts else 'нет'))
    parts = ['0x%02X: %02X->%02X' % (a, v0, v1) for a, v0, v1 in dio]
    rep('    I/O : ' + (', '.join(parts) if parts else 'нет'))

rep('')
rep('=== ключевые переменные по прогонам ===')
names = [a for a in sorted(L.VAR) if L.VAR[a] not in ('',)]
hdr = 'addr    name              base  ' + '  '.join('%-8s' % ch for ch in
                                                     ('adc0_0', 'adc0_1', 'adc0_2', 'adc0_3'))
rep(hdr)
for a in names:
    row = '0x%04X  %-16s  %02X    ' % (a, L.VAR[a], sram0[a])
    for ch in ('adc0_0', 'adc0_1', 'adc0_2', 'adc0_3'):
        v = runs[ch][0][a]
        row += '%02X%s      ' % (v, '*' if v != sram0[a] else ' ')
    rep(row)

rep('')
rep('=== I/O после прогона (baseline / adc0_0) ===')
rep('port  base  ch0')
for a in sorted(io0):
    rep('0x%02X  0x%02X  0x%02X%s' % (a, io0[a], runs['adc0_0'][1][a],
                                      '  <-- отличие' if io0[a] != runs['adc0_0'][1][a] else ''))

rep('')
rep('=== прочие переменные, изменившиеся в прогоне adc0_0 ===')
rep('(полный список см. выше)')

with open(OUT, 'w', encoding='utf-8') as f:
    f.write('\n'.join(lines) + '\n')
print('written ' + OUT)
