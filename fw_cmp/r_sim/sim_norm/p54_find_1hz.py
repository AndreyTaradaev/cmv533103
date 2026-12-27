# -*- coding: utf-8 -*-
"""P54: поиск адреса кода R, исполняемого РОВНО РАЗ В СЕКУНДУ.

Зачем: прогон на часы через точку останова на ВХОДЕ в ISR (0x306C) требует
~961 остановки на секунду модельного времени (по ~0.4 мс на «хит» gdb) —
это ~0.4 с wall на секунду модели. Если найти адрес в 1-секундной задаче,
стоимость падает в 961 раз.

Метод: останов на входе в ISR с ignore 1 960 (примерно 1 остановка в секунду),
60 дампов SRAM 0x00B0..0x00DF + 0x01A0..0x01FF. Ищем байты, которые растут
ровно на 1 за сэмпл -> это счётчик(и) 1-секундной задачи. Затем в дизассемблере
R (avr-objdump) ищем инструкцию записи по этому адресу.

Выход: p54_1hz.txt
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

N = int(sys.argv[1]) if len(sys.argv) > 1 else 60
HORIZON = (N + 5) * 2.0
PORT = 1238
VCD = os.path.join(L.RDIR, 'p54_probe.vcd')
OUT = os.path.join(L.RDIR, 'p54_1hz.txt')

# тот же медленный «тепловой» профиль, что и в p53 (грубо)
def mv(t):
    p = 45 * 60.0
    fr = (t % p) / p
    c = 1.0 - abs(2.0 * fr - 1.0)
    return {'adc0_3': L.mv_for_temp(6.5 - 4.5 * c),
            'adc0_2': L.mv_for_temp(-4.0 - 16.0 * c),
            'adc0_1': L.mv_for_temp(-14.0 - 6.0 * c),
            'adc0_0': L.mv_for_temp(-12.0 - 6.0 * c)}


def main():
    ev = []
    t = 0.0
    while t <= HORIZON:
        ev.append((t, mv(t)))
        t += 5.0
    L.write_vcd(VCD, HORIZON, ev, door_hz=25.0, door_level=0,
                door_open=[])
    lines = ['# P54: поиск 1-секундного адреса R. Останов на ISR_ENTRY=0x%X '
             'с ignore 1 960' % L.ISR_ENTRY]
    print(lines[-1])
    sys.stdout.flush()
    sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0,
                logpath=os.path.join(L.RDIR, 'p54.simavr.log'), wait=1.5)
    t0 = time.time()
    try:
        g = L.Gdb(port=PORT, wait=1.0)
        g.hbreak(L.ISR_ENTRY)
        g.cmd('ignore 1 %d' % (int(round(1.0 / L.TICK_S)) - 1))
        rows = []
        for k in range(N + 1):
            g.cmd('continue', timeout=180)
            rows.append((g.dump(0x00B0, 0x30), g.dump(0x01A0, 0x60)))
        g.quit()
    finally:
        sim.kill()
    el = time.time() - t0
    lines.append('# %d остановов, wall %.1f c -> %.1f мс на хит gdb'
                 % (N + 1, el, el * 1000.0 / ((N + 1) * (1.0 / L.TICK_S))))
    # --- диффы ---
    for blk, base in ((0, 0x00B0), (1, 0x01A0)):
        for i in range(len(rows[0][blk])):
            vals = [r[blk][i] for r in rows]
            d = [vals[k + 1] - vals[k] for k in range(len(vals) - 1)]
            if d and all(x == 1 for x in d):
                lines.append('РАСТЁТ +1/с: 0x%04X (старт %d, конец %d)'
                             % (base + i, vals[0], vals[-1]))
            elif d and sum(1 for x in d if x != 0) >= N * 0.9:
                lines.append('МЕНЯЕТСЯ почти каждый сэмпл: 0x%04X: %s'
                             % (base + i, ' '.join(str(v) for v in vals[:12])))
    lines.append('# строки 128 байт: b1(0x00B0) b2(0x01A0)')
    for k, (b1, b2) in enumerate(rows):
        lines.append('s%02d %s %s' % (k, L.hexs(b1), L.hexs(b2)))
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    for ln in lines[:14]:
        print(ln)
    print('--- файл %s (wall %.0f c)' % (OUT, el))
    sys.stdout.flush()


if __name__ == '__main__':
    main()
