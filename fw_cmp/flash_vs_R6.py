import os, hashlib

BASE = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12"
FILES = {
    "R6 (Arcelik ALASKA_V0_R6)": r"Arcelik ALASKA_V0_R6.hex",
    "V8.3 (4924000100)": r"BEKO_Alaska V8.3_PN 4924000100\BEKO_Alaska_V8.3.hex",
    "v6 (4326994900, 2024)": r"s_02-10-24-21_Alacka_v6\hex flash 4326994900.hex",
    "7397110002 (2024)": r"s_30-06-24-11_7397110002_SN_328220_S\Atmega16L\Flash.hex",
    "neo (2017)": r"Alaska\neo.hex",
}


def load_ihex(path):
    mem = {}
    hi = 0
    for ln in open(path, encoding="ascii", errors="replace"):
        ln = ln.strip()
        if not ln.startswith(":"):
            continue
        b = bytes.fromhex(ln[1:])
        n, addr, typ = b[0], (b[1] << 8) | b[2], b[3]
        if typ == 0:
            for i, v in enumerate(b[4:4 + n]):
                mem[hi + addr + i] = v
        elif typ == 2:
            hi = ((b[4] << 8) | b[5]) << 4
        elif typ == 4:
            hi = ((b[4] << 8) | b[5]) << 16
    return mem


imgs = {}
for name, rel in FILES.items():
    p = os.path.join(BASE, rel)
    if not os.path.exists(p):
        print("!! нет:", rel); continue
    m = load_ihex(p)
    imgs[name] = m
    lo, hi = min(m), max(m)
    body = bytes(m.get(a, 0xFF) for a in range(0, hi + 1))
    print("%-26s байт=%d  диапазон 0x%04X..0x%04X  не-FF=%d  sha1=%s"
          % (name, len(m), lo, hi, sum(1 for v in m.values() if v != 0xFF),
             hashlib.sha1(body).hexdigest()[:12]))

print()
names = list(imgs)
print("попарные расхождения (число отличающихся байт в области 0x0000..0x3FFF):")
print("%-26s" % "" + "".join("%12s" % n.split(" ")[0] for n in names))
for a in names:
    row = "%-26s" % a
    for b in names:
        diff = 0
        for addr in range(0x4000):
            if imgs[a].get(addr, 0xFF) != imgs[b].get(addr, 0xFF):
                diff += 1
        row += "%12d" % diff
    print(row)
