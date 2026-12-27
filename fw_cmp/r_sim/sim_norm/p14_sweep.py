# -*- coding: utf-8 -*-
"""P14: ступенчатый скан порогов — по одному каналу АЦП за прогон.

Все 4 датчика стартуют «горячими» (0xCA), затем ОДИН канал ступенчато
опускается (0xC2, 0xBA, ... 0x30) с выдержкой HOLD секунд на ступень.
По трассе портов определяем, при каком удержанном коде включается/выключается
каждый выход -> пороги конкретного датчика.

Использование: python p14_sweep.py [--fw <путь>] [--label ИМЯ] [0 1 2 3]
"""
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L          # noqa: E402
import p12_parse as PP     # noqa: E402

HOT = 0xCA
CODES = [0xC2, 0xBA, 0xB2, 0xAA, 0xA2, 0x9A, 0x92, 0x8A, 0x82, 0x7A, 0x72,
         0x6A, 0x62, 0x5A, 0x52, 0x4A, 0x42, 0x3A, 0x32, 0x30]
HOLD = 30.0
T_START = 60.0
CH = {0: 'adc0_1', 1: 'adc0_2', 2: 'adc0_3', 3: 'adc0_0'}
VAR = {0: '0x00C5', 1: '0x00C6', 2: '0x00C7', 3: '0x00C8'}


def code_held(t, k):
    """Код, удерживаемый в канале k в момент t."""
    if t < T_START:
        return HOT
    i = int((t - T_START) / HOLD)
    return CODES[i] if i < len(CODES) else CODES[-1]


def make_vcd(k, path):
    horizon = T_START + HOLD * len(CODES) + 60
    ev = [(0.0, {ch: L.mv_for_code(HOT) for ch in L.ADC_SIG})]
    for i, c in enumerate(CODES):
        ev.append((T_START + i * HOLD, {CH[k]: L.mv_for_code(c)}))
    L.write_vcd(path, horizon, ev, door_hz=None, door_level=0)
    return horizon


def name_bit(port, old, new):
    nm, bits = PP.PORTS[port]
    txt = []
    for b, bn in sorted(bits.items()):
        if (old ^ new) & (1 << b):
            txt.append('%s %s' % (bn, 'ВКЛ' if not (new & (1 << b)) else 'выкл'))
    return ', '.join(txt)


def one(k, fw, label, outdir=L.RDIR):
    vcdin = os.path.join(outdir, 'p14_in_%s_%d.vcd' % (label, k))
    vcdout = os.path.join(outdir, 'p14_out_%s_%d.vcd' % (label, k))
    logp = os.path.join(outdir, 'p14_%s_%d.log' % (label, k))
    horizon = make_vcd(k, vcdin)
    cmd = [L.SIMEXE, '-m', 'atmega16', '-f', '4000000', '-i', vcdin, '-o', vcdout,
           '-at', 'PD=trace@0x0032/0xFF', '-at', 'PB=trace@0x0038/0xFF', fw]
    t0 = time.time()
    with open(logp, 'w') as f:
        subprocess.run(cmd, cwd=L.ROOT, stdout=f, stderr=subprocess.STDOUT)
    wall = time.time() - t0
    ch = PP.parse(vcdout)
    os.remove(vcdout)
    os.remove(vcdin)
    lines = ['===== P14: скан канала %d (%s -> SRAM %s), прошивка %s ====='
             % (k, CH[k], VAR[k], label),
             'стимул: старт 0x%02X у всех, затем канал %s ступенями по 8 кодов,'
             ' выдержка %.0f c' % (HOT, CH[k], HOLD),
             'горизонт %.0f c, wall %.1f c' % (horizon, wall), '',
             '%-9s %-6s %-5s %-7s %-9s %s' % ('время,с', 'порт', 'байт', 'код',
                                               'T', 'изменение')]
    prev = {}
    for t, port, v in ch:
        if port not in PP.PORTS:
            continue
        old = prev.get(port, 0xFF)
        prev[port] = v
        c = code_held(t, k)
        lines.append('%-9.2f %-6s %02X    %3d  %+4dC      %s' %
                     (t, port, v, c, PP.code_to_temp(c), name_bit(port, old, v)))
    out = os.path.join(outdir, 'p14_%s_%d.txt' % (label, k))
    with open(out, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('--- канал %d (%s): %d изменений портов, wall %.1f c -> %s'
          % (k, CH[k], len(ch), wall, os.path.basename(out)))
    sys.stdout.flush()
    return out


if __name__ == '__main__':
    args = sys.argv[1:]
    fw, label, ks = L.HEX, 'R', []
    if '--fw' in args:
        i = args.index('--fw')
        fw = args[i + 1]
        args = args[:i] + args[i + 2:]
    if '--label' in args:
        i = args.index('--label')
        label = args[i + 1]
        args = args[:i] + args[i + 2:]
    ks = [int(a) for a in args] or [0, 1, 2, 3]
    for k in ks:
        one(k, fw, label)
    print('=== P14 (%s) завершён ===' % label)
