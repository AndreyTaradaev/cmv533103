import re, os

BASE = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12"
FILES = [
    r"BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.eep",
    r"s_02-10-24-21_Alacka_v6\hex eep 4326994900.hex",
    r"fw_cmp\s_02-10-24-21_Alacka_v6\hex eep 4326994900.hex",
    r"s_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Eeprom.hex",
    r"Alaska\neo.eep",
]
R6_CELLS = [0x05, 0x0F, 0x19, 0x2D, 0x37, 0x41, 0x4B, 0x7F]


def load_ihex(path):
    mem = {}
    hi = 0
    for ln in open(path, encoding="ascii", errors="replace"):
        ln = ln.strip()
        if not ln.startswith(":"):
            continue
        b = bytes.fromhex(ln[1:])
        n, addr, typ = b[0], (b[1] << 8) | b[2], b[3]
        data = b[4:4 + n]
        if typ == 0:
            for i, v in enumerate(data):
                mem[hi + addr + i] = v
        elif typ == 2:
            hi = ((data[0] << 8) | data[1]) << 4
        elif typ == 4:
            hi = ((data[0] << 8) | data[1]) << 16
    return mem


for rel in FILES:
    p = os.path.join(BASE, rel)
    if not os.path.exists(p):
        print("!! нет файла:", rel)
        continue
    mem = load_ihex(p)
    size = (max(mem) + 1) if mem else 0
    nz = sorted(a for a, v in mem.items() if v != 0xFF)
    print("=" * 78)
    print(rel)
    print("  разобрано байт: %d, объявленный размер EEPROM: %d, не-FF ячеек: %d"
          % (len(mem), size, len(nz)))
    print("  карта R6 (0x05,0x0F,0x19,0x2D,0x37,0x41,0x4B,0x7F):")
    print("   ", " ".join("%02X=%s" % (a, ("%02X" % mem[a]) if a in mem else "--")
                           for a in R6_CELLS))
    print("  все не-FF ячейки (адрес:значение):")
    line = []
    for a in nz:
        line.append("%03X:%02X" % (a, mem[a]))
        if len(line) == 12:
            print("    " + " ".join(line)); line = []
    if line:
        print("    " + " ".join(line))
