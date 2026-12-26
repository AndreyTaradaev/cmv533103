import re, sys
path = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\full_R.txt"
lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
ins = []
for ln in lines:
    m = re.match(r"\s*([0-9a-f]{1,4}):\t([0-9a-f ]+?)\t(.*)", ln)
    if m:
        ins.append((int(m.group(1), 16), m.group(3).strip()))

r16 = r18 = r17 = None
for i, (a, t) in enumerate(ins):
    m = re.match(r"ldi\s+r16,\s*(0x[0-9A-Fa-f]+)", t)
    if m: r16 = int(m.group(1), 16)
    m = re.match(r"ldi\s+r18,\s*(0x[0-9A-Fa-f]+)", t)
    if m: r18 = int(m.group(1), 16)
    m = re.match(r"ldi\s+r17,\s*(0x[0-9A-Fa-f]+)", t)
    if m: r17 = int(m.group(1), 16)
    if re.match(r"call\s+0x2dcc", t):
        print("WRITE @0x%04x  eeprom[0x%02X] = 0x%02X" % (a, r16 if r16 is not None else -1, r18 if r18 is not None else -1))
    elif re.match(r"call\s+0x2ddc", t):
        print("READ  @0x%04x  eeprom[0x%02X]" % (a, r16 if r16 is not None else -1))
