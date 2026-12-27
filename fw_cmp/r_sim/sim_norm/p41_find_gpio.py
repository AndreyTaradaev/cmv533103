# -*- coding: utf-8 -*-
"""P41: точная локализация GPIO-расхождений в грубых прогонах p19 (шаг > 1).

Читает p19_R_200probe.txt / p19_recon_200probe.txt (или указанные файлы) и
печатает ТОЧНЫЙ тик каждого расхождения I/O + разбор по битам, чтобы затем
снять окно 1-тиковых проб вокруг него (p19 с аргументом start).

Запуск: python p41_find_gpio.py [R.txt recon.txt]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
PORTN = ['PIND', 'DDRD', 'PORTD', 'PINC', 'DDRC', 'PORTC',
         'PINB', 'DDRB', 'PORTB', 'PINA', 'DDRA', 'PORTA']
NAMES = {0: 'PIND', 1: 'DDRD', 2: 'PORTD', 3: 'PINC', 4: 'DDRC', 5: 'PORTC',
         6: 'PINB', 7: 'DDRB', 8: 'PORTB', 9: 'PINA', 10: 'DDRA', 11: 'PORTA'}


def load(path):
    rows = []
    for ln in open(path, encoding='utf-8', errors='replace'):
        if ln.startswith('#') or not ln.strip():
            continue
        p = ln.split('|')
        h = p[0].split()
        io = [int(x, 16) for x in p[1].split()]
        rows.append((int(h[0]), float(h[1]), io))
    return rows


def main():
    a = sys.argv[1:3] or ['p19_R_200probe.txt', 'p19_recon_200probe.txt']
    A = load(os.path.join(HERE, a[0]))
    B = load(os.path.join(HERE, a[1]))
    n = min(len(A), len(B))
    print('проб: R %d, recon %d, сравнено %d' % (len(A), len(B), n))
    hits = []
    for i in range(n):
        if A[i][2][:9] != B[i][2][:9]:
            hits.append(i)
    print('расхождений I/O (9 байт) : %d' % len(hits))
    for i in hits:
        print('  проба #%d  tick %d  t=%.2f c' % (i, A[i][0], A[i][1]))
        for k in range(9):
            if A[i][2][k] != B[i][2][k]:
                x, y = A[i][2][k], B[i][2][k]
                print('    %-5s R=%02X recon=%02X  xor=%02X (биты %s)'
                      % (NAMES[k], x, y, x ^ y,
                         ','.join('%d' % b for b in range(8) if (x ^ y) >> b & 1)))
        print('    окно ±2 пробы по тикам: %s'
              % ', '.join(str(A[j][0]) for j in range(max(0, i - 2), min(n, i + 3))))
    # сводка по битам шины данных
    if hits:
        print('\nсводка: расхождения в байтах')
        cnt = {}
        for i in hits:
            for k in range(9):
                if A[i][2][k] != B[i][2][k]:
                    cnt[NAMES[k]] = cnt.get(NAMES[k], 0) + 1
        for k in sorted(cnt):
            print('   %-5s %d' % (k, cnt[k]))


main()
