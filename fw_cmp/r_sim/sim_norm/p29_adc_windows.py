# -*- coding: utf-8 -*-
"""P29: окна однокодового расхождения датчиков (R vs recon) — что с ADC.

Печатает по пробам из окон расхождения: ADCH/ADMUX/ADCSRA (I/O 0x05/0x07/0x06)
и 4 значения датчиков у R и recon, плюс шаг стимула (код входа по VCD).
ASCII-only.
"""
import os

RDIR = os.path.join(r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12',
                    'fw_cmp', 'r_sim', 'sim_norm')
TICK_S = 65.0 * 64.0 / 4000000.0
BASE = {'R': [0x00B0, 0x01B0, 0x0208], 'recon': [0x00B0, 0x0100]}
# I/O индексы в дампе: 0=PIND 1=DDRD 2=PORTD ... 5=ADCH 6=ADCSRA 7=ADMUX
IO_ADCH, IO_ADCSRA, IO_ADMUX = 5, 6, 7


def load(path):
    rows = []
    for line in open(path, encoding='utf-8'):
        line = line.strip()
        if not line or line.startswith('#'):
            continue
        p = [x.strip() for x in line.split('|')]
        rows.append((int(p[0].split()[0]),
                     [int(x, 16) for x in p[1].split()],
                     [[int(x, 16) for x in q.split()] for q in p[2:]]))
    return rows


def rd(row, tag, addr):
    for k, b in enumerate(BASE[tag]):
        if b <= addr < b + len(row[2][k]):
            return row[2][k][addr - b]
    return None


def hx(v):
    return '--' if v is None else '%02X' % v


a = load(os.path.join(RDIR, 'p19_R.txt'))
b = load(os.path.join(RDIR, 'p19_recon.txt'))
n = min(len(a), len(b))

windows = [(47008, 53000), (95008, 103000), (144008, 154000)]
out = ['ПРОБЫ ОКОЛО ОКОН РАСХОЖДЕНИЯ ДАТЧИКОВ',
       'tick      t_s     ADCH(R|re) ADMUX(R|re) ADCSRA(R|re)  d1(R|re) d2 d3 d4    VCD-код']
for w0, w1 in windows:
    out.append('--- окно %d..%d ---' % (w0, w1))
    for i in range(n):
        tk = a[i][0]
        if not (w0 - 2000 <= tk <= w1 + 2000):
            continue
        # код стимула VCD: 202 при t<=30, -1 код/с до 184 с, 30 после
        t = tk * TICK_S
        vcd = 202 - max(0, min(t - 30.0, 154.0))
        mark = 'X' if (tk - 8) % 1000 == 0 else ' '
        cols = [str(tk) + mark, '%7.2f' % t,
                hx(a[i][1][IO_ADCH]) + '|' + hx(b[i][1][IO_ADCH]),
                hx(a[i][1][IO_ADMUX]) + '|' + hx(b[i][1][IO_ADMUX]),
                hx(a[i][1][IO_ADCSRA]) + '|' + hx(b[i][1][IO_ADCSRA]),
                hx(rd(a[i], 'R', 0x00C5)) + '|' + hx(rd(b[i], 'recon', 0x0101)),
                hx(rd(a[i], 'R', 0x00C6)) + '|' + hx(rd(b[i], 'recon', 0x0102)),
                hx(rd(a[i], 'R', 0x00C7)) + '|' + hx(rd(b[i], 'recon', 0x0103)),
                hx(rd(a[i], 'R', 0x00C8)) + '|' + hx(rd(b[i], 'recon', 0x0104)),
                'vcd=%d' % int(vcd)]
        out.append('  '.join(cols))

# сводка: сколько раз ADCH различался во всём прогоне
c = sum(1 for i in range(n) if a[i][1][IO_ADCH] != b[i][1][IO_ADCH])
c2 = sum(1 for i in range(n) if a[i][1][IO_ADMUX] != b[i][1][IO_ADMUX])
c3 = sum(1 for i in range(n) if a[i][1][IO_ADCSRA] != b[i][1][IO_ADCSRA])
out.append('')
out.append('ИТОГО по всему прогону: ADCH различался %d/%d, ADMUX %d/%d, ADCSRA %d/%d'
           % (c, n, c2, n, c3, n))

txt = '\n'.join(out) + '\n'
open(os.path.join(RDIR, 'p29_ADC_okna.txt'), 'w', encoding='utf-8').write(txt)
print(txt.encode('ascii', 'replace').decode('ascii'))
