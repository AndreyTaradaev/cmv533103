import os, re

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

files = [
 ('A_alaskaV6_4326994900', os.path.join(D, r's_02-10-24-21_Alacka_v6\hex flash 4326994900.hex'), 'hex'),
 ('B_7397110002', os.path.join(D, r's_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Flash.hex'), 'hex'),
 ('C_neo', os.path.join(D, r'Alaska\neo.hex'), 'hex'),
 ('D_bekoV83', os.path.join(D, r'BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.hex'), 'hex'),
 ('R_alaskaV0R6', os.path.join(D, 'Arcelik ALASKA_V0_R6.bin'), 'bin'),
]
print('=== printable strings (>=4 chars) ===')
for name, path, kind in files:
    d = parse_hex(path) if kind == 'hex' else parse_bin(path)
    out = []
    for m in re.finditer(rb'[\x20-\x7e]{4,}', d[:0x3F00]):
        s = m.group().decode('ascii', 'replace')
        out.append((m.start(), s))
    print('%-22s %d strings' % (name, len(out)))
    for a, s in out[:26]:
        print('    0x%04X  %s' % (a, s))

print()
print('=== EEPROM raw (first 0x90 bytes, non-FF marked) ===')
eeps = [
 ('B_eep_7397110002', os.path.join(D, r's_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Eeprom.hex')),
 ('D_bekoV83.eep', os.path.join(D, r'BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.eep')),
 ('A_eep_4326994900', os.path.join(D, r's_02-10-24-21_Alacka_v6\hex eep 4326994900.hex')),
]
for name, p in eeps:
    d = parse_hex(p)
    print('%-20s %s' % (name, ' '.join('%02X' % x for x in d[:0x90])))
