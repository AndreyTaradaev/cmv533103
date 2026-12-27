# -*- coding: utf-8 -*-
"""P96: КТО СБРАСЫВАЕТ R 0x01CF (btn_hold_tick) -- точки останова по местам
записи нуля.

Фон (p95): на стимуле «кнопка PA4 в окне 5..8 c» R показывает
  0x01CF: FF -> 00 (сброс ~t=7.95 c) -> растёт до FF (~t=9.0 c) и застывает,
а реконструкция стоит на 0xFF всё время.

В дизассемблере R найдены три места записи 0x01CF:
  0x2066..0x206E -- ветка «смена режима» (mode_code != mode_code_prev): 0x01CF = 0
  0x2098..0x209E -- инкремент (st Z после adiw)
  0x20C0..0x20CC -- ветка «0x01CF >= 0x21 и mode_code НЕ из {2,4,6,8}»: 0x01CF = 0

Скрипт ставит точки останова на 0x206E и 0x20CC (оба -- запись нуля) и на
каждом попадании печатает:
  * PC (какая ветка),
  * модельное время R (секундный счётчик 0x01A7 + минуты 0x01A8),
  * 0x01F2 (mode_code_prev), 0x01F3 (mode_code), 0x01CF (btn_hold_tick),
  * 0x00CE (mode_state), 0x00CF (test_timer),
  * блок счётчиков удержания 0x00A0..0x00B7 (6 x u32) -- их читает
    button_mode_update (Z=0x00A0+A4/AC/...).

Запуск: python p96_tick_trig.py        (переменные среды P96_H, P96_MAX)
"""
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L                    # noqa: E402
import p93_btn as B93                # noqa: E402  (генератор стимула кнопки)

HORIZON = float(os.environ.get('P96_H', '15'))
CODE = int(os.environ.get('P96_CODE', '0x60'), 0)
MAXHIT = int(os.environ.get('P96_MAX', '40'))
PORT = int(os.environ.get('P96_PORT', '1470'))

BP_MODE = 0x206E        # запись 0x01CF = 0 при смене mode_code
BP_CAP = 0x20CC         # запись 0x01CF = 0 при >= 0x21 (не в {2,4,6,8})
BP_INC = 0x209E         # запись инкремента (для оценки частоты вызовов)


def u32(b, o):
    return int.from_bytes(bytes(b[o:o + 4]), 'little')


def main():
    vcd = os.path.join(L.RDIR, 'p11_btn.vcd')
    B93.make_vcd(vcd, HORIZON, CODE, B93.WINDOWS)
    print('P96: стимул %s (окна %s), горизонт %.0f c' % (
        os.path.basename(vcd), B93.WINDOWS, HORIZON))
    sys.stdout.flush()

    L.TICK_S  # noqa
    sim = L.Sim(in_vcd=vcd, verbose=0, port=PORT,
                logpath=os.path.join(L.RDIR, 'p96.simavr.log'))
    lines = ['# P96: источники сброса R 0x01CF (btn_hold_tick)',
             '# стимул: p11_btn.vcd (кнопка PA4 высоким в окнах %s), датчики 0x%02X,'
             ' дверь закрыта' % (B93.WINDOWS, CODE),
             '# точки останова: 0x%04X (смена режима), 0x%04X (сброс при >=0x21)'
             % (BP_MODE, BP_CAP),
             '']
    g = None
    try:
        g = L.Gdb(port=PORT, elf=L.ELF)
        g.hbreak(BP_MODE)
        g.hbreak(BP_CAP)
        hits = []
        for i in range(MAXHIT):
            try:
                txt = g.cmd('continue', timeout=180)
            except Exception as e:
                lines.append('--- continue: %s' % e)
                break
            m = re.search(r'0x([0-9a-f]{6})\s+in\s', txt)
            pc = int(m.group(1), 16) & 0xFFFF if m else None
            a = g.dump(0x00A0, 56)          # 0x00A0..0x00D7
            b = g.dump(0x01A5, 91)          # 0x01A5..0x01FF
            sec = b[0x01A7 - 0x01A5]
            minu = b[0x01A8 - 0x01A5]
            hrs = b[0x01A9 - 0x01A5]
            cnts = [u32(a, 4 * j) for j in range(6)]
            hits.append((pc, hrs, minu, sec,
                         b[0x01CF - 0x01A5], b[0x01F2 - 0x01A5],
                         b[0x01F3 - 0x01A5], a[0x00CE - 0x00A0],
                         a[0x00CF - 0x00A0], cnts))
            (pc, hrs, minu, sec, tick, mprev, mcode, mstate, ttest,
             cnts) = hits[-1]
            lines.append('  #%02d PC=%s t=%02X:%02X:%02X  tick=%02X  mode=%02X/prev=%02X'
                         '  mode_state=%02X test_tmr=%02X  cnt=[%s]'
                         % (i + 1, ('0x%04X' % pc) if pc else '?',
                            hrs, minu, sec, tick, mcode, mprev, mstate, ttest,
                            ' '.join('%d' % v for v in cnts)))
            sys.stdout.write(lines[-1] + '\n')
            sys.stdout.flush()
        # сводка
        lines.append('')
        lines.append('всего попаданий: %d' % len(hits))
        bymode = [h for h in hits if h[0] == BP_MODE]
        bycap = [h for h in hits if h[0] == BP_CAP]
        lines.append('  смена режима (0x%04X): %d' % (BP_MODE, len(bymode)))
        lines.append('  сброс при >=0x21 (0x%04X): %d' % (BP_CAP, len(bycap)))
        for h in bymode:
            lines.append('    смена режима t=%02X:%02X:%02X tick=%02X mode=%02X/prev=%02X'
                         ' cnt=[%s]' % (h[1], h[2], h[3], h[4], h[6], h[5],
                                        ' '.join('%d' % v for v in h[9])))
    finally:
        if g is not None:
            g.quit()
        sim.kill()
    p = os.path.join(L.RDIR, 'p96_otchet.txt')
    with open(p, 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines) + '\n')
    print('P96: отчёт %s' % p)
    print('simavr log tail:')
    print(sim.log()[-800:])


if __name__ == '__main__':
    t0 = time.time()
    main()
    print('wall %.0f c' % (time.time() - t0))
