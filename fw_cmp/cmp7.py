import os, difflib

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

def words(d, end=0x3F00):
    return [d[k] | (d[k+1] << 8) for k in range(0, end, 2)]

files = [
 ('A_alaskaV6_4326994900', os.path.join(D, r's_02-10-24-21_Alacka_v6\hex flash 4326994900.hex'), 'hex'),
 ('B_7397110002', os.path.join(D, r's_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Flash.hex'), 'hex'),
 ('C_neo', os.path.join(D, r'Alaska\neo.hex'), 'hex'),
 ('D_bekoV83', os.path.join(D, r'BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.hex'), 'hex'),
 ('R_alaskaV0R6', os.path.join(D, 'Arcelik ALASKA_V0_R6.bin'), 'bin'),
]
data = {}
for name, path, kind in files:
    data[name] = parse_hex(path) if kind == 'hex' else parse_bin(path)

W = {n: words(data[n]) for n in data}
names = list(data.keys())

def analyse(n1, n2, verbose=True):
    a, b = W[n1], W[n2]
    na = sum(1 for x in a if x != 0xFFFF); nb = sum(1 for x in b if x != 0xFFFF)
    den = max(na, nb)
    sm = difflib.SequenceMatcher(None, a, b, autojunk=False)
    real = 0; hunks = []
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == 'equal':
            real += sum(1 for k in range(i1, i2) if a[k] != 0xFFFF)
        else:
            sz = max(i2-i1, j2-j1)
            hunks.append((sz, tag, i1*2, i2*2, j1*2, j2*2))
    print('--- %s  vs  %s : identical words %d / %d nonFF words = %.1f%%' % (
        n1, n2, real, den, 100.0*real/den))
    hunks.sort(reverse=True)
    big = [h for h in hunks if h[0] >= 5]
    print('    dfference hunks: %d total, %d with >=5 words' % (len(hunks), len(big)))
    if verbose:
        for (sz, tag, a1, a2, b1, b2) in big[:14]:
            print('      %-7s %4d words | %s 0x%04X-0x%04X  vs  %s 0x%04X-0x%04X' % (
                tag, sz, n1, a1, a2, n2, b1, b2))
    return hunks

analyse('B_7397110002', 'D_bekoV83')
analyse('B_7397110002', 'R_alaskaV0R6')
analyse('D_bekoV83', 'R_alaskaV0R6')
analyse('A_alaskaV6_4326994900', 'C_neo', verbose=False)
analyse('A_alaskaV6_4326994900', 'R_alaskaV0R6', verbose=False)
analyse('C_neo', 'R_alaskaV0R6', verbose=False)

print()
print('=== where exactly B differs from D (all hunks >= 8 words) ===')
a, b = W['B_7397110002'], W['D_bekoV83']
sm = difflib.SequenceMatcher(None, b, a, autojunk=False)
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag != 'equal' and max(i2-i1, j2-j1) >= 8:
        print('   D 0x%04X-0x%04X  <->  B 0x%04X-0x%04X   (%s, %d/%d words)' % (
            i1*2, i2*2, j1*2, j2*2, tag, i2-i1, j2-j1))
        for k in range(j1, min(j2, j1+28)):
            print('        B 0x%04X: %04X' % (k*2, a[k]))
        if tag == 'replace':
            for k in range(i1, min(i2, i1+28)):
                print('        D 0x%04X: %04X' % (k*2, b[k]))
