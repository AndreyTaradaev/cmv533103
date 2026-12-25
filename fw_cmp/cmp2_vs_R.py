# -*- coding: utf-8 -*-
# Честное сравнение каждой прошивки с эталоном R.
# 1) сырое побайтовое совпадение
# 2) совпадение с глобальным 16-бит сдвигом (best shift)
# 3) difflib SequenceMatcher ratio (учитывает вставки/удаления)
import difflib

BASE = 'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/'
R_PATH = BASE + 'Arcelik ALASKA_V0_R6.bin'
OTHERS = [
    ('A', 'Alaska v6',        BASE + 's_02-10-24-21_Alacka_v6/hex flash 4326994900.hex'),
    ('B', '7397110002',       BASE + 's_30-06-24-11_7397110002_SN_328220_S/Atmega16L/Flash.hex'),
    ('C', 'neo',              BASE + 'Alaska/neo.hex'),
    ('D', 'BEKO Alaska V8.3', BASE + 'BEKO_Alaska V8.3_PN 4924000100/BEKO_Alaska_V8.3.hex'),
]
SIZE = 16384

def load_hex(path):
    mem = bytearray([0xFF] * SIZE)
    with open(path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line.startswith(':'): continue
            n=int(line[1:3],16); addr=int(line[3:7],16); typ=int(line[7:9],16)
            if typ==0:
                mem[addr:addr+n]=bytes.fromhex(line[9:9+n*2])
            elif typ==1: break
    return bytes(mem)

def load_any(path):
    if path.lower().endswith('.bin'):
        d=open(path,'rb').read(); return (d+b'\xFF'*SIZE)[:SIZE]
    return load_hex(path)

def entry(mem):
    w = mem[0] | (mem[1]<<8)
    if (w & 0xFE0E) == 0x940C:            # jmp
        w2 = mem[2] | (mem[3]<<8)
        k = ((w & 0x0001)<<16 | (w & 0x01F0)>>4<<16 | (w2)) & 0x3FFFFF
        # корректно: k = (w[8]<<16)|(w2)
        k = (((w >> 8) & 0x01) << 16) | ((w & 0x00F0) << 12) | w2
        return k*2
    return None

def best_shift(a, b, rng=256):
    """макс. совпадение байт при сдвиге b на s."""
    n=len(a); best=(-1,0)
    for s in range(-rng, rng+1):
        if s>=0: m=sum(1 for i in range(0,n-s) if a[i]==b[i+s])
        else:    m=sum(1 for i in range(-s,n) if a[i]==b[i+s])
        if m>best[0]: best=(m,s)
    return best  # (matching_bytes, shift)

R = load_any(R_PATH)
eR = entry(R)
print('ЭТАЛОН R: entry=0x%04X, OSCCAL@0x3FF0=0x%02X' % (eR, R[0x3FF0]))
print()

print('%-3s %-16s %8s %10s %10s %10s' % ('tag','name','entry','raw %','shift%','difflib%'))
res=[]
for tag,name,path in OTHERS:
    M=load_any(path)
    eM=entry(M)
    raw = 100.0*sum(1 for i in range(SIZE) if M[i]==R[i])/SIZE
    mb,sh = best_shift(M,R)
    shp = 100.0*mb/SIZE
    ratio = difflib.SequenceMatcher(None, M, R, autojunk=False).ratio()*100
    print('%-3s %-16s  0x%04X %9.1f %9.1f(s=%+d) %8.1f' % (tag,name,eM,raw,shp,sh,ratio))
    res.append((tag,name,raw,shp,sh,ratio,mb))
print()
print('best_shift: сдвиг в байтах b такой, что M[i]==R[i+s] -> максимум совпадений')
