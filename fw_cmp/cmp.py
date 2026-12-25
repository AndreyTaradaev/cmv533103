import sys, os, hashlib

SIZE = 16384

def parse_hex(path):
    buf = bytearray(b'\xff' * SIZE)
    maxaddr = 0
    seg = 0
    with open(path, 'r', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line.startswith(':'):
                continue
            try:
                n = int(line[1:3], 16)
                addr = int(line[3:7], 16)
                typ = int(line[7:9], 16)
            except ValueError:
                continue
            if typ == 0:
                a = seg + addr
                for i in range(n):
                    v = int(line[9 + i*2:11 + i*2], 16)
                    if a + i < SIZE:
                        buf[a + i] = v
                    maxaddr = max(maxaddr, a + i + 1)
            elif typ == 2:
                seg = int(line[9:13], 16) * 16
            elif typ == 4:
                seg = int(line[9:13], 16) << 16
    return bytes(buf), maxaddr

def parse_bin(path):
    with open(path, 'rb') as f:
        d = f.read()
    b = bytearray(b'\xff' * SIZE)
    b[0:min(len(d), SIZE)] = d[:SIZE]
    return bytes(b), len(d)

base = os.path.dirname(os.path.abspath(__file__))
files = {
    'A_Alaska_v6_4326994900': os.path.join(base, 's_02-10-24-21_Alacka_v6', 'hex flash 4326994900.hex'),
    'B_Atmega16L_7397110002': os.path.join(base, 's_30-06-24-11_7397110002_SN_328220_S', 'Atmega16L', 'Flash.hex'),
    'R_ALASKA_V0_R6_bin': r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12\Arcelik ALASKA_V0_R6.bin',
}

data = {}
for name, path in files.items():
    if not os.path.exists(path):
        print('MISSING', name, path)
        continue
    if path.lower().endswith('.hex'):
        d, mx = parse_hex(path)
    else:
        d, mx = parse_bin(path)
    data[name] = d
    # count of non-FF bytes
    nz = sum(1 for x in d if x != 0xFF)
    print('%-24s size=%5d maxaddr=0x%04X nonFF=%5d sha1=%s' % (name, os.path.getsize(path), mx, nz, hashlib.sha1(d).hexdigest()[:12]))

names = list(data.keys())
print()
for i in range(len(names)):
    for j in range(i+1, len(names)):
        a, b = data[names[i]], data[names[j]]
        diff = [k for k in range(SIZE) if a[k] != b[k]]
        print('=== %s  vs  %s : %d different bytes' % (names[i], names[j], len(diff)))
        if diff:
            # group into ranges
            runs = []
            start = prev = diff[0]
            for k in diff[1:]:
                if k == prev + 1:
                    prev = k
                else:
                    runs.append((start, prev))
                    start = prev = k
            runs.append((start, prev))
            print('   %d ranges' % len(runs))
            for (s, e) in runs[:60]:
                av = ' '.join('%02X' % x for x in a[s:e+1][:16])
                bv = ' '.join('%02X' % x for x in b[s:e+1][:16])
                print('   0x%04X-0x%04X (%3d)  %s | %s' % (s, e, e-s+1, av, bv))
            if len(runs) > 60:
                print('   ... %d more ranges' % (len(runs) - 60))
        print()
