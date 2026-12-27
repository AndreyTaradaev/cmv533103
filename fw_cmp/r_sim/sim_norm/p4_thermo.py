# -*- coding: utf-8 -*-
"""P4: какой датчик управляет компрессором и по какому порогу.

Прогон: ОДИН канал АЦП прогрет до 0xCA (+29 C), остальные — базовые значения,
двери ЗАКРЫТЫ (PD3/PD4 = 0). Ищем моменты вкл/выкл компрессора (PD5, активный низкий)
и значение отфильтрованного датчика в эти моменты (=> порог).

Использование: python p4_thermo.py 0     # прогреть датчик с индексом 0
Скан-индексы: 0->0x00C5(adc0_1), 1->0x00C6(adc0_2), 2->0x00C7(adc0_3), 3->0x00C8(adc0_0)
"""
import os
import re
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

SENSORS = [
    ('adc0_1', 0x00C5, 'sensor1/0xC5'),
    ('adc0_2', 0x00C6, 'sensor2/0xC6'),
    ('adc0_3', 0x00C7, 'sensor3/0xC7'),
    ('adc0_0', 0x00C8, 'sensor4/0xC8'),
]
BASE = {'adc0_1': 0x46, 'adc0_2': 0x7F, 'adc0_3': 0xB8, 'adc0_0': 0x8F}
WARM = 0xCA
HORIZON = 300.0
STEP = 4.0


def batch(g, reqs):
    """Несколько x/Nxb за один round-trip -> dict адрес->байт."""
    g.buf = []
    for addr, n in reqs:
        g.send('x/%dxb 0x%08x' % (n, 0x800000 + addr))
    g.seq += 1
    tok = 'SYNCB%05d' % g.seq
    g.send('printf "%s\\n"' % tok)
    t0 = time.time()
    while tok not in g.text():
        if time.time() - t0 > 60:
            raise RuntimeError('batch timeout')
        time.sleep(0.01)
    out = {}
    for line in g.text().replace('(gdb) ', '').splitlines():
        m = re.match(r'^\s*0x([0-9a-f]{6,8}):(.*)$', line)
        if not m:
            continue
        a = int(m.group(1), 16) & 0xFFFF
        for i, v in enumerate(re.findall(r'0x([0-9a-f]{1,2})(?![0-9a-f])', m.group(2))):
            out[a + i] = int(v, 16)
    return out


def run(k):
    ch, addr, nm = SENSORS[k]
    codes = dict(BASE)
    codes[ch] = WARM
    vcd = os.path.join(L.RDIR, 'p4_w%d.vcd' % k)
    L.write_vcd(vcd, HORIZON, [(0.0, {c: L.mv_for_code(v) for c, v in codes.items()})],
                door_hz=None, door_level=0)
    lines = []
    lines.append('===== ПРОГОН %d: прогрет %s (скан-индекс %d, канал %s) -> 0x%02X =====' % (k, nm, k, ch, WARM))
    lines.append('базовые коды: ' + ', '.join('%s=0x%02X' % (c, codes[c]) for c, _a, _n in SENSORS))

    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p4_w%d.simavr.log' % k))
    g = L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died')
    g.hbreak(L.ISR_ENTRY)
    prev = {}
    prev_comp = None
    on_times, off_times = [], []
    n_on = n_all = 0
    t = 0.0
    while t < HORIZON - 0.001:
        g.ticks(int(round(STEP / L.TICK_S)))
        t += STEP
        s = batch(g, [(0x00B8, 0x28), (0x01B6, 0x20), (0x20, 0x40)])
        sramv = {a: v for a, v in s.items() if a >= 0x60}
        iov = {a - 0x20: v for a, v in s.items() if a < 0x60}   # I/O-адрес = data-0x20
        pb, pd = iov[0x18], iov[0x12]
        comp = 1 if not (pd & 0x20) else 0
        n_all += 1
        n_on += comp
        if prev_comp is not None and comp != prev_comp:
            (on_times if comp else off_times).append(
                (t, sramv[0x00C5], sramv[0x00C6], sramv[0x00C7], sramv[0x00C8],
                 sramv[0x00C0], sramv[0x01BC], sramv[0x00CB], sramv[0x00CC], sramv[0x00CD]))
        prev_comp = comp
        lines.append('t=%5.0f comp=%d fan=%d pb1=%d pb4=%d damp=%d pd6=%d | PB=%02X PD=%02X | C5=%02X C6=%02X C7=%02X C8=%02X | C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X | 1BC=%02X 1BD=%02X 1BE=%02X 1BF=%02X 1C0=%02X 1C1=%02X 1C2=%02X 1C3=%02X' % (
            t, comp, 1 if not (pb & 0x04) else 0, 1 if not (pb & 0x02) else 0,
            1 if not (pb & 0x10) else 0, 1 if not (pb & 0x01) else 0, 1 if not (pd & 0x40) else 0,
            pb, pd, sramv[0x00C5], sramv[0x00C6], sramv[0x00C7], sramv[0x00C8],
            sramv[0x00C0], sramv[0x00C1], sramv[0x00C2], sramv[0x00C3], sramv[0x00C4],
            sramv[0x00CB], sramv[0x00CC], sramv[0x00CD], sramv[0x00CE], sramv[0x00CF],
            sramv[0x01BC], sramv[0x01BD], sramv[0x01BE], sramv[0x01BF], sramv[0x01C0],
            sramv[0x01C1], sramv[0x01C2], sramv[0x01C3]))
        for a in sorted(sramv):
            if 0x00B0 <= a <= 0x00D7 or 0x01B6 <= a <= 0x01D5:
                if a in prev and prev[a] != sramv[a]:
                    lines.append('    CHG 0x%04X %02X -> %02X' % (a, prev[a], sramv[a]))
        prev = dict(sramv)
    g.quit()
    sim.kill()
    lines.append('--- ВКЛ компрессора: ' + ('; '.join('t=%.0f C5=%02X C6=%02X C7=%02X C8=%02X C0=%02X 1BC=%02X CD=%02X' % x for x in on_times) or 'нет'))
    lines.append('--- ВЫКЛ компрессора: ' + ('; '.join('t=%.0f C5=%02X C6=%02X C7=%02X C8=%02X C0=%02X 1BC=%02X CD=%02X' % x for x in off_times) or 'нет'))
    lines.append('--- итог: компрессор включён %d из %d сэмплов' % (n_on, n_all))
    path = os.path.join(L.RDIR, 'p4_r%d.txt' % k)
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('\n'.join(lines[-3:]))
    print('written ' + path)


for a in sys.argv[1:]:
    run(int(a))
