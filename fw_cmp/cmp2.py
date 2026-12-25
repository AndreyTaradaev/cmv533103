import os, hashlib

SIZE = 16384

def parse_hex(path):
    buf = bytearray(b'\xff' * SIZE)
    seg = 0
    with open(path, 'r', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line.startswith(':'):
                continue
            n = int(line[1:3], 16); addr = int(line[3:7], 16); typ = int(line[7:9], 16)
            if typ == 0:
                a = seg + addr
                for i in range(n):
                    v = int(line[9 + i*2:11 + i*2], 16)
                    if a + i < SIZE: buf[a + i] = v
            elif typ == 2: seg = int(line[9:13], 16) * 16
            elif typ == 4: seg = int(line[9:13], 16) << 16
    return bytes(buf)

def parse_bin(path):
    d = open(path, 'rb').read()
    b = bytearray(b'\xff' * SIZE); b[0:min(len(d), SIZE)] = d[:SIZE]
    return bytes(b)

base = r'D:\Users\andrey\AppData\Local\Temp\chatbox-sandbox\f1844ee0-435f-4bec-9b76-8ceaf146c92d\fw_cmp'
files = [
 ('A_alaska_v6', os.path.join(base, r's_02-10-24-21_Alacka_v6', 'hex flash 4326994900.hex'), 'hex'),
 ('B_7397110002', os.path.join(base, r's_30-06-24-11_7397110002_SN_328220_S', 'Atmega16L', 'Flash.hex'), 'hex'),
 ('C_neo', r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12\Alaska\neo.hex', 'hex'),
 ('R_ALASKA_V0_R6', r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12\Arcelik ALASKA_V0_R6.bin', 'bin'),
]
data = {}
for name, path, kind in files:
    if not os.path.exists(path):
        print('%-18s MISSING %s' % (name, path)); continue
    d = parse_hex(path) if kind == 'hex' else parse_bin(path)
    data[name] = d
    last = max([k for k in range(0x3F00) if d[k] != 0xFF], default=-1)
    print('%-18s nonFF=%5d code_end=0x%04X(%d) osccal@3FF0=0x%02X sha1=%s' % (
        name, sum(1 for x in d if x != 0xFF), last+1, last+1, d[0x3FF0], hashlib.sha1(d).hexdigest()[:10]))

names = list(data.keys())
print()
print('vector tables (bytes 0x00-0x3F):')
for n in names:
    d = data[n]
    print(' ', n.ljust(18), ' '.join('%02X' % d[i] for i in range(0x00, 0x40)))
print()
def blocks(a, b, bs=64):
    s = ''
    for off in range(0, SIZE, bs):
        same = sum(1 for i in range(off, off+bs) if a[i] == b[i])
        s += '=' if same == bs else ('+' if same >= bs//2 else (':' if same else '.'))
    return s
for i in range(len(names)):
    for j in range(i+1, len(names)):
        a, b = data[names[i]], data[names[j]]
        diff = sum(1 for k in range(SIZE) if a[k] != b[k])
        print('%-18s vs %-18s diff=%5d (%.1f%%)' % (names[i], names[j], diff, 100.0*diff/SIZE))
        print('   ' + blocks(a, b))
