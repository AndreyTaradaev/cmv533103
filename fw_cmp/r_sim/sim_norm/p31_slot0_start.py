# -*- coding: utf-8 -*-
"""P31: первое окно фильтра по каналу 0 -- где реконструкция теряет выборку.

Печатает первые пробы (после сброса) для канала 0:
  R    : sf0 0x00C5, temp 0x01A3, acc0 0x01AE(W), rnd 0x01AD, chIdx 0x01AC, raw 0x01A4
  recon: sf0 0x0101, temp 0x010E, acc0 0x0105(W), rnd 0x010F, chIdx 0x0111, raw 0x0110
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

RBLK = [(0x00B0, 49), (0x01A0, 96), (0x0208, 12)]
CBLK = [(0x00B0, 49), (0x00E1, 31), (0x0100, 80), (0x00C4, 4)]


def load(path, blk):
    idx = {}
    for k, (a, n) in enumerate(blk):
        for x in range(a, a + n):
            idx[x] = (k, x - a)
    rows = []
    for line in open(path, encoding='utf-8', errors='replace'):
        line = line.rstrip('\n')
        if not line.strip() or line.lstrip().startswith('#'):
            continue
        p = line.split('|')
        if len(p) < 3:
            continue
        head = p[0].split()
        try:
            n = int(head[0]); t = float(head[1])
        except Exception:
            continue
        blocks = [list(map(lambda s: int(s, 16), b.split())) for b in p[2:]]
        rows.append((n, t, blocks))
    return idx, rows


def V(idx, blocks, addr):
    k, off = idx[addr]
    return blocks[k][off]


def W(idx, blocks, addr):
    return V(idx, blocks, addr) | (V(idx, blocks, addr + 1) << 8)


ri, R = load(os.path.join(HERE, 'p19f_R.txt'), RBLK)
ci, C = load(os.path.join(HERE, 'p19f_recon.txt'), CBLK)
N = min(len(R), len(C))
lim = int(sys.argv[1]) if len(sys.argv) > 1 else 18

print('i   t_s   | R : sf0 temp acc0(W) rnd idx raw   | rec: sf0 temp acc0(W) rnd idx raw   | acc0/202')
for i in range(min(N, lim)):
    n, t, rb = R[i]
    _, _, cb = C[i]
    ra = W(ri, rb, 0x01AE)
    ca = W(ci, cb, 0x0105)
    print('%3d %7.2f | %3d %3d %6d %3d %3d %3d | %3d %3d %6d %3d %3d %3d | R %6.2f  C %6.2f' % (
        n, t,
        V(ri, rb, 0x00C5), V(ri, rb, 0x01A3), ra, V(ri, rb, 0x01AD), V(ri, rb, 0x01AC), V(ri, rb, 0x01A4),
        V(ci, cb, 0x0101), V(ci, cb, 0x010E), ca, V(ci, cb, 0x010F), V(ci, cb, 0x0111), V(ci, cb, 0x0110),
        ra / 202.0, ca / 202.0))
