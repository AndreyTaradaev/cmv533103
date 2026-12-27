# -*- coding: utf-8 -*-
"""P18: влияние РЕАЛЬНОГО EEPROM на реакцию прошивки R (компактная выборка через gdb).

Стимул: p11_<tag>.vcd (одна рампа датчиков +29 -> -30 C, горизонт 480 c).
Варианты:
  base - EEPROM стёрт (ветка "пусто" -> заводские значения Р)
  v83  - образ BEKO Alaska V8.3 (PN 4924000100): 0x05=00 0x0F=14 0x41=02 0x4B=01 0x7F=AA
  s739 - образ 7397110002 SN 328220 (30.06.2024): 0x05=01 0x0F=17 0x41=03 0x4B=00 0x7F=AA

Засев - перехват eeprom_write (см. p16_seed.py). Далее выборка раз в STEP тиков
TIMER2_OVF: PORTD, PORTB (данные I/O+0x20) и SRAM 0x00C0..0x00CF.

ВАЖНО (замер p18-probe): simavr с подключённым gdb-стабом идёт ~1x реального
времени (0.001 c wall на тик), поэтому горизонт выборки = столько же секунд
wall. Варианты поэтому запускаются ПАРАЛЛЕЛЬНО (разные порты gdb).

Использование: python p18_ee_effect.py [tag] [samples] [step]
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

EE_WRITE = 0x2DCC
INIT_DONE = 0x11DE
ISR = 0x306C
R_ORDER_ADDR = [0x4B, 0x19, 0x7F, 0x05, 0x41, 0x0F, 0x2D, 0x37]

IMG = {
    'base': None,
    'v83': {0x05: 0x00, 0x0F: 0x14, 0x19: 0x00, 0x2D: 0x00,
            0x37: 0x00, 0x41: 0x02, 0x4B: 0x01, 0x7F: 0xAA},
    's739': {0x05: 0x01, 0x0F: 0x17, 0x19: 0x00, 0x2D: 0x00,
             0x37: 0x00, 0x41: 0x03, 0x4B: 0x00, 0x7F: 0xAA},
}
VARBLK = 0x00C0
VARNAMES = ['sensor_status', 'ff_temp_set', 'ff_temp_val', 'frz_temp_set',
            'frz_temp_val', 'comp_flags', 'x_C6', 'x_C7', 'x_C8', 'x_C9',
            'x_CA', 'defrost_retry', 'cfg_val_19', 'defrost_counter',
            'mode_state', 'alarm_flags']


def hb(g, addr):
    """Аппаратная точка останова; возвращает её НОМЕР (gdb не переиспользует номера)."""
    txt = g.cmd('hbreak *0x%04x' % addr)
    m = re.search(r'[Bb]reakpoint (\d+)', txt)
    return int(m.group(1)) if m else None


def run(tag, label, port, vcdin, step=1000, max_samples=180):
    image = IMG[label]
    logp = os.path.join(L.RDIR, 'p18_%s.log' % label)
    sim = L.Sim(in_vcd=vcdin, out_vcd=None, port=port, verbose=0,
                hexpath=L.HEX, logpath=logp, wait=1.5)
    rows = []
    t0 = time.time()
    note = ''
    try:
        g = L.Gdb(port=port, elf=L.ELF, wait=1.0)
        if image is not None:
            bp_init = hb(g, INIT_DONE)
            bp_ee = hb(g, EE_WRITE)
            n = 0
            for a in R_ORDER_ADDR:
                out = g.cmd('continue', timeout=60)
                if ('Breakpoint %d' % bp_ee) not in out:
                    break
                n += 1
                g.cmd('set $r16 = %d' % (a & 0xFF))
                g.cmd('set $r17 = 0')
                g.cmd('set $r18 = %d' % image[a])
            g.cmd('delete %d' % bp_ee)
            out = g.cmd('continue', timeout=60)
            if ('Breakpoint %d' % bp_init) not in out:
                note = 'НЕ дошли до 0x11DE'
            else:
                # в SRAM 0x01A3 у реального блока лежит считанная магия 0xAA
                g.cmd('set {unsigned char}0x8001a3 = 0xaa')
            g.cmd('delete %d' % bp_init)
            note = 'засеяно записей %d/8 %s' % (n, note)
        bp_isr = hb(g, ISR)
        tick = 0
        while len(rows) < max_samples:
            g.cmd('ignore %d %d' % (bp_isr, step - 1))
            try:
                out = g.cmd('continue', timeout=300)
            except RuntimeError:
                note += ' | таймаут continue на тике %d' % tick
                break
            if ('Breakpoint %d' % bp_isr) not in out:
                break
            tick += step
            io = g.dump(0x32, 7)          # 0x32 PORTD ... 0x38 PORTB
            var = g.dump(VARBLK, 16)
            rows.append((tick, io[0], io[6], var))
        g.quit()
    except Exception as e:                       # noqa: BLE001
        note += ' | ОШИБКА: %s' % e
    finally:
        sim.kill()
    wall = time.time() - t0
    out = os.path.join(L.RDIR, 'p18_%s.txt' % label)
    with open(out, 'w', encoding='utf-8') as f:
        f.write('# tick  t_s     PORTD PORTB  ' + ' '.join(VARNAMES) + '\n')
        for (tk, pd, pb, var) in rows:
            f.write('%6d %7.2f   %02X    %02X   %s\n'
                    % (tk, tk * L.TICK_S, pd, pb, ' '.join('%02X' % v for v in var)))
    print('   %-5s: выборок %-4d (до %.0f c), wall %.0f c | %s'
          % (label, len(rows), rows[-1][0] * L.TICK_S if rows else 0, wall, note))
    sys.stdout.flush()
    return rows


def cmp_ports(a, b, la, lb):
    out = ['===== ПОРТЫ: %s vs %s =====' % (la, lb)]
    n = min(len(a), len(b))
    na = nb = cnt = 0
    for i in range(n):
        pda, pba = a[i][1], a[i][2]
        pdb, pbb = b[i][1], b[i][2]
        da, db = (pda ^ pdb), (pba ^ pbb)
        if da or db:
            cnt += 1
            na += 1 if da else 0
            nb += 1 if db else 0
            if cnt <= 40:
                out.append('  t=%7.2f c: PORTD %02X -> %02X (xor %02X) | '
                           'PORTB %02X -> %02X (xor %02X)'
                           % (a[i][0] * L.TICK_S, pda, pdb, da, pba, pbb, db))
    out.append('  строк с отличием: %d из %d (различий по PORTD %d, по PORTB %d)'
               % (cnt, n, na, nb))
    return '\n'.join(out) + '\n'


def cmp_vars(a, b, la, lb):
    out = ['===== SRAM 0x00C0..0x00CF: %s vs %s =====' % (la, lb)]
    n = min(len(a), len(b))
    cnt = 0
    for i in range(n):
        va, vb = a[i][3], b[i][3]
        if va != vb:
            cnt += 1
            if cnt <= 30:
                dif = ['%s %02X->%02X' % (VARNAMES[k], va[k], vb[k])
                       for k in range(len(va)) if va[k] != vb[k]]
                out.append('  t=%7.2f c: %s' % (a[i][0] * L.TICK_S, ', '.join(dif)))
    out.append('  всего расходящихся проб: %d из %d' % (cnt, n))
    return '\n'.join(out) + '\n'


def main():
    tag = sys.argv[1] if len(sys.argv) > 1 else 'all'
    max_samples = int(sys.argv[2]) if len(sys.argv) > 2 else 180
    step = int(sys.argv[3]) if len(sys.argv) > 3 else 1000
    vcdin = os.path.join(L.RDIR, 'p11_%s.vcd' % tag)
    if not os.path.exists(vcdin):
        P.make_vcd(tag, vcdin)
    labels = ('base', 'v83', 's739')
    res = {}
    th = []
    for i, label in enumerate(labels):
        t = threading.Thread(target=lambda lb=label, p=1234 + i:
                             res.__setitem__(lb, run(tag, lb, p, vcdin, step, max_samples)))
        t.start()
        th.append(t)
    for t in th:
        t.join()
    txt = ['# P18: влияние EEPROM на поведение R (стимул %s, шаг %d тиков = %.2f c, '
           'окно %d c)' % (tag, step, step * L.TICK_S, max_samples * step * L.TICK_S), '']
    for lb in ('v83', 's739'):
        txt.append(cmp_ports(res['base'], res[lb], 'base', lb))
        txt.append(cmp_vars(res['base'], res[lb], 'base', lb))
    p = os.path.join(L.RDIR, 'p18_otchet.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write('\n'.join(txt))
    print('\n'.join(txt))
    print('-> %s' % p)


main()
