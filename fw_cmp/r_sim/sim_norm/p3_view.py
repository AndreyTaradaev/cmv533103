# -*- coding: utf-8 -*-
"""Компактный просмотр p3_sram.csv / p3_io.csv."""
import csv
import os
import sys

D = os.path.dirname(os.path.abspath(__file__))


def load(name):
    with open(os.path.join(D, name), newline='') as f:
        r = csv.reader(f)
        hdr = next(r)
        rows = [[int(x, 16) if i else float(x) for i, x in enumerate(row)] for row in r if row]
    return hdr, rows


hs, sr = load('p3_sram.csv')
hi, ir = load('p3_io.csv')
si = {a: i for i, a in enumerate(hs)}
ii = {a: i for i, a in enumerate(hi)}


def g(row, a):
    return row[si['%04X' % a]]


def gi(row, a):
    return row[ii['%02X' % a]]


print('  t   C0 C1 C2 C3 C4 C5 C6 C7 C8  CB CC CD CE CF | 1BC 1BD 1BE 1BF 1C0 1C1 1C2 1C3 | PB PD | sens3 1A2 1A3')
for k, row in enumerate(sr):
    io = ir[k]
    print('%5.1f  %02X %02X %02X %02X %02X %02X %02X %02X %02X  %02X %02X %02X %02X %02X | %02X  %02X  %02X  %02X  %02X  %02X  %02X  %02X | %02X %02X | %3d %02X %02X' % (
        row[0],
        g(row, 0xC0), g(row, 0xC1), g(row, 0xC2), g(row, 0xC3), g(row, 0xC4),
        g(row, 0xC5), g(row, 0xC6), g(row, 0xC7), g(row, 0xC8),
        g(row, 0xCB), g(row, 0xCC), g(row, 0xCD), g(row, 0xCE), g(row, 0xCF),
        g(row, 0x1BC), g(row, 0x1BD), g(row, 0x1BE), g(row, 0x1BF), g(row, 0x1C0),
        g(row, 0x1C1), g(row, 0x1C2), g(row, 0x1C3),
        gi(io, 0x18), gi(io, 0x12),
        g(row, 0x00C7), g(row, 0x01A2), g(row, 0x01A3)))
