# -*- coding: utf-8 -*-
"""P60: диагностика подвисания длинного прогона R (~74 мин модельного времени).

Гоняем p58_A_in.vcd, останавливаемся на 0x7C8 (1 раз в секунду) и печатаем
номер секунды. На первом же таймауте continue смотрим: жив ли simavr, где PC,
что видно в логе simavr. Это ответ на вопрос «почему длинные прогоны встают».
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

RDIR = os.path.dirname(os.path.abspath(__file__))
VCD = os.path.join(RDIR, 'p58_A_in.vcd')
LOG = os.path.join(RDIR, 'p60.log')
PORT = 1250
HIT = 0x7C8
MAXITER = 200

sim = L.Sim(in_vcd=VCD, port=PORT, verbose=0,
            logpath=os.path.join(RDIR, 'p60.simavr.log'), wait=1.5)
out = open(LOG, 'w', encoding='utf-8')


def w(s):
    out.write(s + '\n')
    out.flush()
    try:
        print(s)
    except Exception:
        pass


try:
    g = L.Gdb(port=PORT, wait=1.0)
    g.hbreak(HIT)
    t0 = time.time()
    for i in range(MAXITER):
        try:
            if i:
                g.cmd('ignore 1 59')
            g.cmd('continue', timeout=120)
        except RuntimeError as e:
            w('=== ТАЙМАУТ continue на итерации %d (модельное t ~ %d c) ==='
              % (i, i * 60))
            w('simavr жив: %s' % sim.alive())
            w('simavr log: %r' % sim.log()[-800:])
            for c in ('info registers pc', 'x/6i $pc', 'info registers sp'):
                try:
                    t = g.cmd(c, timeout=8)
                    w('--- %s\n%s' % (c, t[-700:]))
                except RuntimeError as e2:
                    w('--- %s: НЕ ОТВЕЧАЕТ (%s)' % (c, str(e2)[:100]))
            break
        try:
            io = g.dump(0x20, 0x40)
            b1 = g.dump(0x01A0, 0x60)
            sec = b1[0x07 * 2:0x07 * 2 + 2]
        except RuntimeError as e:
            w('дамп не удался на %d: %s' % (i, e))
            break
        if i % 10 == 0 or i < 3:
            w('i=%3d  t~%5d c  (%5.1f мин)  0x01A7=%s  wall %.0f c'
              % (i, i * 60, i * 60 / 60.0, bytes(sec).decode('ascii', 'replace'),
                 time.time() - t0))
    try:
        g.quit()
    except Exception:
        pass
except Exception as e:                                              # noqa: BLE001
    w('ОШИБКА: %r' % (e,))
finally:
    sim.kill()
    out.close()
print('лог: %s' % LOG)
