# -*- coding: utf-8 -*-
"""P13: сравнение выходных таймлайнов R (эталон .hex) и реконструкции (.elf)
на ОДНОМ И ТОМ ЖЕ входном VCD-стимуле (свободный прогон без gdb).

Для каждого стимула p11_<tag>.vcd: прогон R и прогон recon, разбор трассы
PD/PB, построчный diff с допуском по времени.

Использование: python p13_cmp.py [all|0|1|2|3 ...]
"""
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L          # noqa: E402
import p11_probe as P      # noqa: E402
import p12_parse as PP     # noqa: E402

TOL = 0.06          # допуск сравнения моментов, с


def trace_run(fw, tag, what):
    """Прогон fw (hex или elf) на стимуле p11_<tag>.vcd -> список изменений."""
    vcdin = os.path.join(L.RDIR, 'p11_%s.vcd' % tag)
    vcdout = os.path.join(L.RDIR, 'p13_%s_%s.vcd' % (what, tag))
    logp = os.path.join(L.RDIR, 'p13_%s_%s.log' % (what, tag))
    cmd = [L.SIMEXE, '-m', 'atmega16', '-f', '4000000', '-i', vcdin, '-o', vcdout,
           '-at', 'PD=trace@0x0032/0xFF', '-at', 'PB=trace@0x0038/0xFF', fw]
    t0 = time.time()
    with open(logp, 'w') as f:
        subprocess.run(cmd, cwd=L.ROOT, stdout=f, stderr=subprocess.STDOUT)
    ch = PP.parse(vcdout)
    os.remove(vcdout)
    out = [(t, p, v) for (t, p, v) in ch if p in PP.PORTS]
    print('   %s %s: %d изменений портов, wall %.1f c' %
          (what, tag, len(out), time.time() - t0))
    sys.stdout.flush()
    return out


def name_bit(port, old, new):
    nm, bits = PP.PORTS[port]
    txt = []
    for b, bn in sorted(bits.items()):
        if (old ^ new) & (1 << b):
            txt.append('%s %s' % (bn, 'ВКЛ' if not (new & (1 << b)) else 'выкл'))
    return ', '.join(txt)


def diff(a, b, tag):
    """a = R, b = recon. Сопоставляем события жадным алгоритмом по времени."""
    out = ['===== R vs RECON: стимул %s =====' % tag,
           'полей: R %d, recon %d' % (len(a), len(b)), '']
    ia = ib = 0
    nav = nrv = 0
    while ia < len(a) or ib < len(b):
        if ia >= len(a):
            t, p, v = b[ib]
            out.append('  recon-ТОЛЬКО : t=%8.3f %-6s %02X  %s' %
                       (t, p, v, name_bit(p, 0xFF, v)))
            ib += 1
            nrv += 1
            continue
        if ib >= len(b):
            t, p, v = a[ia]
            out.append('  R-ТОЛЬКО     : t=%8.3f %-6s %02X  %s' %
                       (t, p, v, name_bit(p, 0xFF, v)))
            ia += 1
            nav += 1
            continue
        ta, pa, va = a[ia]
        tb, pb, vb = b[ib]
        if abs(ta - tb) <= TOL and pa == pb and va == vb:
            ia += 1
            ib += 1
            continue
        if ta < tb - TOL:
            out.append('  R-ТОЛЬКО     : t=%8.3f %-6s %02X  %s' %
                       (ta, pa, va, name_bit(pa, 0xFF, va)))
            ia += 1
            nav += 1
        elif tb < ta - TOL:
            out.append('  recon-ТОЛЬКО : t=%8.3f %-6s %02X  %s' %
                       (tb, pb, vb, name_bit(pb, 0xFF, vb)))
            ib += 1
            nrv += 1
        else:
            out.append('  РАСХОЖДЕНИЕ  : R t=%8.3f %-6s %02X | recon t=%8.3f %-6s %02X  '
                       '(R: %s | recon: %s)' %
                       (ta, pa, va, tb, pb, vb, name_bit(pa, 0xFF, va), name_bit(pb, 0xFF, vb)))
            ia += 1
            ib += 1
            nav += 1
            nrv += 1
    out.append('')
    out.append('итог: R-только %d, recon-только %d, всего полей R %d / recon %d'
               % (nav, nrv, len(a), len(b)))
    return '\n'.join(out) + '\n'


def one(tag):
    a = trace_run(L.HEX, tag, 'R')
    b = trace_run(os.path.join(L.ROOT, 'main.elf'), tag, 'recon')
    txt = diff(a, b, tag)
    out = os.path.join(L.RDIR, 'p13_cmp_%s.txt' % tag)
    with open(out, 'w', encoding='utf-8') as f:
        f.write(txt)
    print('--- %s: %s' % (tag, os.path.basename(out)))
    sys.stdout.flush()


if __name__ == '__main__':
    tags = sys.argv[1:] or ['all', '0', '1', '2', '3']
    for t in tags:
        one(t)
    print('=== P13 завершён ===')
