import os, difflib, hashlib

SIZE = 16384
D = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'

def parse_hex(path):
    buf = bytearray(b'\xff' * SIZE); seg = 0
    for line in open(path, 'r', errors='ignore'):
        line = line.strip()
        if not line.startswith(':'): continue
        n = int(line[1:3], 16); addr = int(line[3:7], 16); typ = int(line[7:9], 16)
        if typ == 0:
            a = seg + addr
            for i in range(n):
                v = int(line[9+i*2:11+i*2], 16)
                if a+i < SIZE: buf[a+i] = v
        elif typ == 2: seg = int(line[9:13], 16)*16
        elif typ == 4: seg = int(line[9:13], 16) << 16
    return bytes(buf)

def parse_bin(path):
    d = open(path, 'rb').read()
    b = bytearray(b'\xff'*SIZE); b[0:min(len(d), SIZE)] = d[:SIZE]
    return bytes(b)

def words(d): return [d[k] | (d[k+1] << 8) for k in range(0, SIZE, 2)]

files = [
 ('A_alaskaV6_4326994900', os.path.join(D, r's_02-10-24-21_Alacka_v6\hex flash 4326994900.hex'), 'hex'),
 ('B_7397110002', os.path.join(D, r's_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Flash.hex'), 'hex'),
 ('C_neo', os.path.join(D, r'Alaska\neo.hex'), 'hex'),
 ('D_bekoV83', os.path.join(D, r'BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.hex'), 'hex'),
 ('R_alaskaV0R6', os.path.join(D, 'Arcelik ALASKA_V0_R6.bin'), 'bin'),
]
data = {}
for name, path, kind in files:
    if not os.path.exists(path):
        print('%-22s MISSING %s' % (name, path)); continue
    data[name] = parse_hex(path) if kind == 'hex' else parse_bin(path)
names = list(data.keys())

print('=== image overview ===')
for n in names:
    d = data[n]
    last = max([k for k in range(0x3F00) if d[k] != 0xFF], default=-1)
    print('%-22s code 0x0000-0x%04X (%5d B) entry=0x%04X OSCCAL=0x%02X' % (
        n, last+1, last+1, (d[2] | (d[3] << 8))*2, d[0x3FF0]))

def best_offset(a, b):
    # global best byte shift for b relative to a, over code area 0x0040..0x3BC0
    best = (-1, 0)
    for off in range(-160, 161, 2):
        same = 0
        for k in range(0x0040, 0x3B00, 4):
            j = k + off
            if 0 <= j < 0x3BC0 and a[k] == b[j] and a[k+1] == b[j+1]:
                same += 1
        if same > best[0]: best = (same, off)
    return best

print()
print('=== best global shift (byte) ===')
W = {n: words(data[n]) for n in names}
for i in range(len(names)):
    for j in range(i+1, len(names)):
        s, off = best_offset(data[names[i]], data[names[j]])
        # similarity on words at that offset
        a, b = data[names[i]], data[names[j]]
        tot = 0
        for k in range(0x0000, 0x3B00, 2):
            jj = k + off
            if 0 <= jj < 0x3B00 and a[k] == b[jj] and a[k+1] == b[jj+1]: tot += 1
        nz = max(sum(1 for x in W[names[i]][:0x1D80] if x != 0xFFFF),
                 sum(1 for x in W[names[j]][:0x1D80] if x != 0xFFFF))
        print('%-22s vs %-22s shift %+5d B  similar words %5d/%5d = %5.1f%%' % (
            names[i], names[j], off, tot, nz, 100.0*tot/nz))

print()
print('=== B vs R: region map (best local shift per region) ===')
b, r = data['B_7397110002'], data['R_alaskaV0R6']
regions = [(0x0000,0x0040,'vectors'),(0x0040,0x1000,'low code'),(0x1000,0x2000,'mid code'),
           (0x2000,0x2E00,'ISR + drivers'),(0x2E00,0x3A00,'subroutines'),(0x3A00,0x3C00,'main'),(0x3C00,0x3FF0,'tail tables')]
for (s0,e0,tag) in regions:
    best = (-1,0)
    for off in range(-120,121,2):
        same = 0
        for k in range(s0, e0, 4):
            j = k+off
            if 0 <= j < 0x3BC0 and b[k]==r[j] and b[k+1]==r[j+1]: same += 1
        if same > best[0]: best = (same, off)
    total = (e0-s0)//4
    print('  0x%04X-0x%04X %-15s best shift %+5d B, same words %4d/%4d (%.0f%%) identbytes-unshifted %d/%d' % (
        s0, e0, tag, best[1], best[0], total, 100.0*best[0]/total,
        sum(1 for k in range(s0,e0) if b[k]==r[k]), e0-s0))

print()
print('=== EEPROM ===')
eeps = [
 ('A_eep_4326994900', os.path.join(D, r's_02-10-24-21_Alacka_v6\hex eep 4326994900.hex')),
 ('B_eep_7397110002', os.path.join(D, r's_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Eeprom.hex')),
 ('C_neo.eep', os.path.join(D, r'Alaska\neo.eep')),
 ('D_bekoV83.eep', os.path.join(D, r'BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.eep')),
]
E = {}
for n, p in eeps:
    if not os.path.exists(p): print('%-20s MISSING' % n); continue
    d = parse_hex(p)[:512]
    E[n] = d
    used = [(k, d[k]) for k in range(512) if d[k] != 0xFF]
    print('%-20s used %3d  %s' % (n, len(used), ' '.join('%02X:%02X' % kv for kv in used[:24])))
