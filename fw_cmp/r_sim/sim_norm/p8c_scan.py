# -*- coding: utf-8 -*-
"""P8c: скан «роль датчика / порог компрессора».

Стимул (VCD):
  cool: t=0..T0 все датчики тёплые 0xCA; затем t=T0.. подопытный остывает шагом 1 код/RAMP_DT
        до 0x30 (-30 C), держим до горизонта.
  warm: наоборот — все холодные 0x30, затем подопытный греется до 0xCA.
Подопытный k: all | 0 (C5/adc0_1) | 1 (C6/adc0_2) | 2 (C7/adc0_3) | 3 (C8/adc0_0).

Наблюдение: watchpoint на счётчике секунд 0x01C3 -> ровно 1 остановка/модельную секунду,
никаких прерываний. Пишем полный посекундный лог в файл, в stdout — только строки, где
сменился образ выходов 0x00D1, плюс каждая 20-я и последние секунды.

Использование: python p8c_scan.py cool|warm [k=all,0,1,2,3]
"""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

SENS = [('adc0_1', 0x00C5, 'C5/д1'), ('adc0_2', 0x00C6, 'C6/д2'),
        ('adc0_3', 0x00C7, 'C7/д3'), ('adc0_0', 0x00C8, 'C8/д4')]
HOT, COLD = 0xCA, 0x30
T0, RAMP_DT, HORIZON = 60.0, 2.0, 480.0
BITS = [(0, 'COMPR'), (1, 'PB4'), (2, 'PB1'), (3, 'PD6'), (4, 'FAN'), (5, 'DAMP')]


def img(b):
    return ''.join('1' if b & (1 << i) else '.' for i, _n in BITS)


def make_vcd(mode, k, path):
    a, b = (HOT, COLD) if mode == 'cool' else (COLD, HOT)
    ch = None if k == 'all' else SENS[k][0]
    events = [(0.0, {c: L.mv_for_code(a) for c, _ad, _n in SENS})]
    code, t = a, T0
    step = -1 if a > b else 1
    while code != b and t <= HORIZON:
        code += step
        t += RAMP_DT
        if k == 'all':
            events.append((t, {c: L.mv_for_code(code) for c, _ad, _n in SENS}))
        else:
            events.append((t, {ch: L.mv_for_code(code)}))
    L.write_vcd(path, HORIZON, events, door_hz=None, door_level=0)
    return len(events), t


def run(mode, k, elf=None):
    tag = '%s_%s' % (mode, k)
    vcd = os.path.join(L.RDIR, 'p8c_%s.vcd' % tag)
    nv, tend = make_vcd(mode, k, vcd)
    nm = 'ВСЕ' if k == 'all' else SENS[k][2]
    lines = ['===== P8c %s: подопытный %s | VCD событий %d, рампа до t=%.0f, горизонт %.0f =====' % (mode, nm, nv, tend, HORIZON)]

    def out(s):
        lines.append(s)
        print(s)
        sys.stdout.flush()

    out(lines[0])
    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p8c_%s.simavr.log' % tag))
    g = L.Gdb(elf=elf) if elf else L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died')
    g.hbreak(L.ISR_ENTRY)
    g.ticks(3)
    g.cmd('watch *(unsigned char *)0x8001C3')
    g.cmd('delete 1')
    tw = time.time()
    prev, sec, nch = None, 0, 0
    while sec < int(HORIZON):
        try:
            g.cmd('continue', timeout=20)
        except RuntimeError as e:
            out('--- нет остановки за 20 с wall, стоп (%s)' % str(e)[:60])
            break
        sec += 1
        try:
            s = g.sram(0x00B8, 0x40)
            s.update(g.sram(0x01B8, 0x10))
        except RuntimeError as e:
            out('--- чтение не удалось на t=%d (%s)' % (sec, str(e)[:60]))
            break
        d1 = s[0x00D1]
        row = 't=%3d up=%3d D1=%02X[%s] | C5=%02X C6=%02X C7=%02X C8=%02X | B8=%02X B9=%02X BA=%02X BB=%02X BC=%02X BD=%02X BE=%02X BF=%02X C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X D0=%02X D2=%02X D3=%02X D4=%02X D5=%02X D6=%02X | 1BC=%02X 1BD=%02X 1BE=%02X 1BF=%02X 1C0=%02X 1C1=%02X 1C2=%02X 1C3=%02X 1C4=%02X 1C5=%02X' % (
            sec, s[0x01C3], d1, img(d1), s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8],
            s[0x00B8], s[0x00B9], s[0x00BA], s[0x00BB], s[0x00BC], s[0x00BD], s[0x00BE], s[0x00BF],
            s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4],
            s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
            s[0x00D0], s[0x00D2], s[0x00D3], s[0x00D4], s[0x00D5], s[0x00D6],
            s[0x01BC], s[0x01BD], s[0x01BE], s[0x01BF], s[0x01C0], s[0x01C1], s[0x01C2], s[0x01C3], s[0x01C4], s[0x01C5])
        lines.append(row)
        if d1 != prev:
            nch += 1
            out('>>> ' + row)
        elif sec % 20 == 0:
            print(row)
        prev = d1
    g.quit()
    sim.kill()
    path = os.path.join(L.RDIR, 'p8c_%s.txt' % tag)
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    out('--- ИТОГ %s: смен образа %d, wall %.1f с, файл %s' % (tag, nch, time.time() - tw, path))


mode = sys.argv[1]
ks = sys.argv[2:] or ['all', '0', '1', '2', '3']
for k in ks:
    run(mode, k if k == 'all' else int(k))
