# -*- coding: utf-8 -*-
"""P43: точные фронты расхождения по 1-тиковым данным p19 (окно 104 c).

Читает p19_R.txt / p19_recon.txt (потактовые строки) и:
  1) группирует подряд идущие расхождения I/O в БЛОКИ (начало/конец/длина);
  2) печатает смены состояния портов данных (PORTD/PORTB/PORTC) у обоих --
     только тики, где значение менялось хотя бы у одного, чтобы видеть фронты
     импульса PB0 (ТЭН-ХК) у R и у recon.

Запуск: python p43_edge_block.py [R.txt recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
TICK_S = 65.0 * 64.0 / 4000000.0        # 1.04 мс (как в librn)
NAMES = {0: 'PIND', 1: 'DDRD', 2: 'PORTD', 3: 'PINC', 4: 'DDRC', 5: 'PORTC',
         6: 'PINB', 7: 'DDRB', 8: 'PORTB', 9: 'PINA', 10: 'DDRA', 11: 'PORTA'}


def load(path):
    rows = []
    for ln in open(path, encoding='utf-8', errors='replace'):
        if ln.startswith('#') or not ln.strip():
            continue
        p = ln.split('|')
        h = p[0].split()
        rows.append((int(h[0]), [int(x, 16) for x in p[1].split()]))
    return rows


def main():
    a = sys.argv[1:3] or ['p19_R.txt', 'p19_recon.txt']
    A = load(os.path.join(HERE, a[0]))
    B = load(os.path.join(HERE, a[1]))
    n = min(len(A), len(B))
    print('строк: R %d, recon %d; тики R %d..%d, recon %d..%d'
          % (len(A), len(B), A[0][0], A[-1][0], B[0][0], B[-1][0]))
    print('выравнивание по тику: %s' % ('OK' if all(A[i][0] == B[i][0] for i in range(n)) else 'СБИЛОСЬ'))

    # ---- 1) блоки расхождений ----
    print('\n=== БЛОКИ РАСХОЖДЕНИЙ I/O ===')
    blocks = []
    cur = None
    for i in range(n):
        d = A[i][1][:9] != B[i][1][:9]
        if d and cur is None:
            cur = [i, i]
        elif d:
            cur[1] = i
        elif cur is not None:
            blocks.append(tuple(cur))
            cur = None
    if cur is not None:
        blocks.append(tuple(cur))
    if not blocks:
        print('  расхождений нет')
    for (s, e) in blocks:
        bits = set()
        for i in range(s, e + 1):
            for k in range(9):
                x = A[i][1][k] ^ B[i][1][k]
                for b in range(8):
                    if x >> b & 1:
                        bits.add('%s.%d' % (NAMES[k], b))
        print('  блок: тик %d..%d  (%d тиков, %.1f мс)  t=%.2f..%.2f c  биты: %s'
              % (A[s][0], A[e][0], e - s + 1, (e - s + 1) * TICK_S * 1000,
                 A[s][0] * TICK_S, A[e][0] * TICK_S, ', '.join(sorted(bits))))

    # ---- 2) фронты портов данных ----
    print('\n=== СМЕНА PORTD/PORTB/PORTC (только тики, где менялось у кого-то) ===')
    print('    тик      t,c      R: PORTD PORTB PORTC   recon: PORTD PORTB PORTC') 
    prev = None
    shown = 0
    for i in range(n):
        key = (A[i][1][2], A[i][1][8], A[i][1][5], B[i][1][2], B[i][1][8], B[i][1][5])
        if key != prev:
            mark = '' if A[i][1][:9] == B[i][1][:9] else '   <-- РАСХОЖДЕНИЕ'
            print('  %6d  %8.3f   %02X %02X %02X           %02X %02X %02X%s'
                  % (A[i][0], A[i][0] * TICK_S, A[i][1][2], A[i][1][8], A[i][1][5],
                     B[i][1][2], B[i][1][8], B[i][1][5], mark))
            prev = key
            shown += 1
            if shown > 60:
                print('  ... (обрезано)')
                break


main()
