# -*- coding: utf-8 -*-
# p70: точная проверка разметки блоков в p58_*.txt
import os
for nm in ['p58_A.txt', 'p58_B.txt']:
    rows = []
    for ln in open(nm, encoding='utf-8', errors='replace'):
        p = ln.split()
        if len(p) == 7:
            try:
                bl = [bytes.fromhex(x) for x in p[3:]]
            except ValueError:
                continue
            rows.append((p[0], p[1], p[2], bl))
    print('#' * 70)
    print(nm, 'строк:', len(rows))
    if not rows:
        continue
    io, B, A, C = rows[0][3]
    print('длины блоков:', [len(io), len(B), len(A), len(C)])
    print('B (2-й блок) первые 12 байт:', ' '.join('%02X' % x for x in B[:12]))
    print('A (3-й блок) первые 12 байт:', ' '.join('%02X' % x for x in A[:12]))
    print('A (3-й блок) последние 8 байт:', ' '.join('%02X' % x for x in A[-8:]))
    print('C (4-й блок) все:', ' '.join('%02X' % x for x in C))
    print('B[0x27:0x2F] (0x00D7..0x00DE):', ' '.join('%02X' % x for x in B[0x27:0x2F]))
    print('C[0x0B:0x13] (0x020B..0x0212):', ' '.join('%02X' % x for x in C[0x0B:0x13]))
    print('равны:', B[0x27:0x2F] == C[0x0B:0x13])
    # перекрёстная проверка: счётчик секунд 0x0201 == 0x01A7 (если блок A = 0x01A0..)
    print('t=%.0f  C[1]=%02X  A[0x07]=%02X  B[0x02]=%02X' % (float(rows[0][1]), C[1], A[0x07], B[0x02]))
    # ключевые адреса блока A, если он 0x01A0..0x01FF
    for a in (0x1C2, 0x1CF, 0x1D0, 0x1D1, 0x1D2, 0x1D5, 0x1D6, 0x1D7, 0x1D8, 0x1ED):
        print('  A[0x%02X] (=addr 0x%04X) = %02X' % (a - 0x1A0, a, A[a - 0x1A0]))
    for a in (0xC0, 0xC1, 0xC4, 0xD1, 0xD4, 0xD5):
        print('  B[0x%02X] (=addr 0x%04X) = %02X' % (a - 0xB0, a, B[a - 0xB0]))
