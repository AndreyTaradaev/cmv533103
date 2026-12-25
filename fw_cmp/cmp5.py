import os, difflib

SIZE = 16384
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

sand = r'D:\Users\andrey\AppData\Local\Temp\chatbox-sandbox\f1844ee0-435f-4bec-9b76-8ceaf146c92d'
d12 = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
files = [
 ('A_alaskaV6_4326994900', os.path.join(sand, r'fw_cmp\s_02-10-24-21_Alacka_v6\hex flash 4326994900.hex'), 'hex'),
 ('B_7397110002', os.path.join(sand, r'fw_cmp\s_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Flash.hex'), 'hex'),
 ('C_neo', d12 + r'\Alaska\neo.hex', 'hex'),
 ('D_bekoV83', d12 + r'\BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.hex', 'hex'),
 ('R_alaskaV0R6', d12 + r'\Arcelik ALASKA_V0_R6.bin', 'bin'),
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
    print('%-22s code 0x0000-0x%04X (%5d B)  entry=0x%04X  OSCCAL(0x3FF0)=0x%02X' % (
        n, last+1, last+1, (d[2] | (d[3] << 8))*2, d[0x3FF0]))

print()
print('=== similarity on 16-bit words (shift-tolerant) ===')
def sim(a, b):
    sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
    tot = 0; runs = []
    for m in sm.get_matching_blocks():
        if m.size >= 6:
            tot += m.size; runs.append((m.a, m.b, m.size))
    nz = max(sum(1 for x in a if x != 0xFFFF), sum(1 for x in b if x != 0xFFFF))
    return tot, nz, runs
W = {n: words(data[n]) for n in names}
for i in range(len(names)):
    for j in range(i+1, len(names)):
        tot, nz, runs = sim(W[names[i]], W[names[j]])
        runs.sort(key=lambda r: -r[2])
        print('%-22s vs %-22s common %5d/%5d words = %5.1f%%  top runs: %s' % (
            names[i], names[j], tot, nz, 100.0*tot/nz,
            '; '.join('A%04X=B%04X x%d(d%+d)' % (r[0]*2, r[1]*2, r[2], (r[1]-r[0])*2) for r in runs[:4])))

print()
print('=== B(=7397110002) vs R(=ALASKA_V0_R6) exact byte map by area ===')
b, r = data['B_7397110002'], data['R_alaskaV0R6']
areas = [(0x0000,0x0040,'vectors'),(0x0040,0x3000,'ISR+drivers'),(0x3000,0x3C00,'main+tables'),(0x3C00,0x4000,'tail/OSCCAL')]
for (s,e,tag) in areas:
    same = sum(1 for k in range(s,e) if b[k] == r[k])
    print('  0x%04X-0x%04X %-12s identical bytes %4d/%d' % (s, e, tag, same, e-s))

print()
print('=== EEPROM images ===')
eeps = [
 ('A_eep_4326994900', os.path.join(sand, r'fw_cmp\s_02-10-24-21_Alacka_v6\hex eep 4326994900.hex')),
 ('B_eep_7397110002', os.path.join(sand, r'fw_cmp\s_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Eeprom.hex')),
 ('C_neo.eep', d12 + r'\Alaska\neo.eep'),
 ('D_bekoV83.eep', d12 + r'\BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.eep'),
]
E = {}
for n, p in eeps:
    if not os.path.exists(p): print('%-20s MISSING' % n); continue
    d = parse_hex(p)[:512]
    E[n] = d
    used = [k for k in range(512) if d[k] != 0xFF]
    print('%-20s used bytes(in 0x000-0x1FF)=%3d  first16=%s' % (n, len(used), ' '.join('%02X' % x for x in d[:16])))
for i in range(len(E)):
    for j in range(i+1, len(E)):
        a, b2 = list(E.items())[i], list(E.items())[j]
        diff = sum(1 for k in range(512) if a[1][k] != b2[1][k])
        print('  %-20s vs %-20s differing bytes %d' % (a[0], b2[0], diff))
