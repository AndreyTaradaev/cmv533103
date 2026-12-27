# -*- coding: utf-8 -*-
"""Ищет в p3_sram.csv переменные, ведущие себя как счётчик секунд (шаг +1 раз в ~1 с)."""
import csv
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import librn as L

path = os.path.join(L.RDIR, 'p3_sram.csv')
with open(path, newline='', encoding='utf-8') as f:
    rows = list(csv.reader(f))
hdr = rows[0]
print('колонок: %d, первые: %s' % (len(hdr), hdr[:6]))
data = {}
for r in rows[1:]:
    if not r or not r[0].strip():
        continue
    t = float(r[0])
    for i, name in enumerate(hdr[1:], start=1):
        if i >= len(r):
            break
        try:
            data.setdefault(name, []).append((t, int(r[i], 16) if isinstance(r[i], str) else int(r[i])))
        except (ValueError, TypeError):
            pass
print('адресов: %d, сэмплов: %d' % (len(data), len(next(iter(data.values())))))
best = []
for name, ser in data.items():
    if len(ser) < 10:
        continue
    ups = [(t1, v0, v1) for (t0, v0), (t1, v1) in zip(ser, ser[1:]) if v1 == v0 + 1]
    downs = [(t1, v0, v1) for (t0, v0), (t1, v1) in zip(ser, ser[1:]) if v1 < v0]
    if len(ups) >= 0.7 * (len(ser) - 1):
        best.append((name, len(ups), len(ser) - 1, len(downs), ser[0], ser[-1]))
print('--- похоже на счётчик (шаг +1 почти всегда): ---')
for b in sorted(best, key=lambda x: -x[1]):
    print('%-8s ups=%d/%d downs=%d first=%s last=%s' % b)
