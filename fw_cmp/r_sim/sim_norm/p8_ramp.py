# -*- coding: utf-8 -*-
"""P8: роль каждого датчика и пороги компрессора (watchpoint на образ выходов 0x00D1).

Схема прогона (горизонт 900 с модельного времени):
  t = 0..420:  ВСЕ четыре датчика тёплые (0xCA, ~+29 C) -> ждём, что компрессор включится
               и продержится (минимальное время простоя должно истечь);
  t = 420..880: ОДИН датчик (или все четыре) медленно остывает 0xCA -> 0x30 (-30 C),
               шаг 1 код / 3 с.
Следим watchpoint-ом за 0x00D1; в каждом событии читаем РЕАЛЬНЫЕ значения датчиков
(0x00C5..0x00C8), поэтому порог виден прямо в кодах, без гаданий о времени.

Биты 0x00D1: 0 -> PD5 компрессор, 1 -> PB4, 2 -> PB1, 3 -> PD6, 4 -> PB2 (вентилятор),
             5 -> PB0 (демпфер).

Использование: python p8_ramp.py all 0 1 2 3
"""
import os
import sys
import time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

SENS = [('adc0_1', 0x00C5, 'C5/датчик1'), ('adc0_2', 0x00C6, 'C6/датчик2'),
        ('adc0_3', 0x00C7, 'C7/датчик3'), ('adc0_0', 0x00C8, 'C8/датчик4')]
WARM, COLD = 0xCA, 0x30
T_SPLIT = 420.0
HORIZON = 900.0
RAMP_DT = 3.0
TMO = 12.0          # wall-таймаут одной порции continue

BITS = [(0, 'COMPR'), (1, 'PB4'), (2, 'PB1'), (3, 'PD6'), (4, 'FAN'), (5, 'DAMPER')]


def img(b):
    return ' '.join('%s=%d' % (n, 1 if b & (1 << i) else 0) for i, n in BITS)


def state(g):
    s = g.sram(0x00B8, 0x28)
    s.update(g.sram(0x01B6, 0x20))
    return s


def run(k):
    if k == 'all':
        ch, addr, nm = None, None, 'ВСЕ ЧЕТЫРЕ'
    else:
        ch, addr, nm = SENS[k]
    events = [(0.0, {c: L.mv_for_code(WARM) for c, _a, _n in SENS})]
    code = WARM
    t = T_SPLIT
    while code > COLD and t <= HORIZON:
        code -= 1
        t += RAMP_DT
        if k == 'all':
            events.append((t, {c: L.mv_for_code(code) for c, _a, _n in SENS}))
        else:
            events.append((t, {ch: L.mv_for_code(code)}))
    tag = 'all' if k == 'all' else str(k)
    vcd = os.path.join(L.RDIR, 'p8_r%s.vcd' % tag)
    L.write_vcd(vcd, HORIZON, events, door_hz=None, door_level=0)
    lines = ['===== ПРОГОН k=%s: охлаждаем %s (0x%04X) 0x%02X -> 0x%02X с t=%.0f, остальные 0x%02X =====' % (
        tag, nm, addr or 0, WARM, COLD, T_SPLIT, WARM)]
    lines.append('вход VCD: %s (%d событий)' % (vcd, len(events)))

    sim = L.Sim(in_vcd=vcd, verbose=0, logpath=os.path.join(L.RDIR, 'p8_r%s.simavr.log' % tag))
    g = L.Gdb()
    if not sim.alive():
        raise RuntimeError('simavr died')
    g.hbreak(L.ISR_ENTRY)
    g.ticks(3)
    g.cmd('watch *(unsigned char *)0x8000D1')
    g.cmd('delete 1')
    probe = 0x00C5 if k in ('all', 0) else addr
    t0 = time.time()
    nev = 0
    while True:
        try:
            txt = g.cmd('continue', timeout=TMO)
        except RuntimeError:
            if not g.interrupt():
                lines.append('--- цель недоступна (simavr завершился по концу VCD?)')
                break
            s = state(g)
            lines.append('    порция %4.0f с wall: uptime=%3d | C5=%02X C6=%02X C7=%02X C8=%02X | D1=%02X {%s}' % (
                time.time() - t0, s[0x01C3], s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8], s[0x00D1], img(s[0x00D1])))
            print(lines[-1])
            if s[probe] <= COLD + 3:
                lines.append('--- подопытный датчик (%s) дошёл до низа: прогон закончен' % ('0x%04X' % probe))
                break
            if time.time() - t0 > 70:
                lines.append('--- предел 70 с wall')
                break
            continue
        if 'atchpoint' not in txt and 'Old value' not in txt:
            lines.append('--- continue вернулся без события: %s' % ' '.join(txt.split())[-200:])
            break
        s = state(g)
        io = g.io()
        nev += 1
        d1 = s[0x00D1]
        lines.append('ev%-3d wall=%6.1f uptime=%3d | D1=%02X {%s} | PD5=%d | C5=%02X C6=%02X C7=%02X C8=%02X | B8=%02X B9=%02X BA=%02X BB=%02X BC=%02X BD=%02X BE=%02X BF=%02X C0=%02X C1=%02X C2=%02X C3=%02X C4=%02X CB=%02X CC=%02X CD=%02X CE=%02X CF=%02X D0=%02X D2=%02X D3=%02X D4=%02X D5=%02X | 1BC=%02X 1BD=%02X 1BE=%02X 1BF=%02X 1C0=%02X 1C1=%02X 1C2=%02X 1C3=%02X 1C4=%02X 1C5=%02X' % (
            nev, time.time() - t0, s[0x01C3], d1, img(d1),
            0 if (io[0x12] & 0x20) else 1,
            s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8],
            s[0x00B8], s[0x00B9], s[0x00BA], s[0x00BB], s[0x00BC], s[0x00BD], s[0x00BE], s[0x00BF],
            s[0x00C0], s[0x00C1], s[0x00C2], s[0x00C3], s[0x00C4],
            s[0x00CB], s[0x00CC], s[0x00CD], s[0x00CE], s[0x00CF],
            s[0x00D0], s[0x00D2], s[0x00D3], s[0x00D4], s[0x00D5],
            s[0x01BC], s[0x01BD], s[0x01BE], s[0x01BF], s[0x01C0], s[0x01C1], s[0x01C2], s[0x01C3], s[0x01C4], s[0x01C5]))
        print(lines[-1])
        if nev > 500:
            lines.append('--- предел 500 событий')
            break
    # ФИНАЛЬНОЕ СОСТОЯНИЕ (цель остановлена прерыванием)
    try:
        s = state(g)
        io = g.io()
        pc = g.cmd('info registers pc', timeout=10)
        lines.append('ФИНАЛ: uptime(1C3)=%3d | C5=%02X C6=%02X C7=%02X C8=%02X | D1=%02X {%s} | PB=%02X PORTD=%02X | PC=%s' % (
            s[0x01C3], s[0x00C5], s[0x00C6], s[0x00C7], s[0x00C8], s[0x00D1], img(s[0x00D1]),
            io[0x18], io[0x12], ' '.join(pc.split())[:60]))
        print(lines[-1])
    except Exception as e:
        lines.append('ФИНАЛ: чтение не удалось (%s)' % str(e)[:120])
    g.quit()
    sim.kill()
    path = os.path.join(L.RDIR, 'p8_r%s.txt' % tag)
    with open(path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('событий: %d; written %s' % (nev, path))


for a in sys.argv[1:]:
    run(a if a == 'all' else int(a))
