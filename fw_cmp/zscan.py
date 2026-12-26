import re, sys

path = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\full_R.txt"
target = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0x01BC

lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
ins = []
for ln in lines:
    m = re.match(r"\s*([0-9a-f]{1,4}):\t([0-9a-f ]+?)\t(.*)", ln)
    if m:
        ins.append((int(m.group(1), 16), m.group(3).strip()))

zl = zh = None
for i, (addr, t) in enumerate(ins):
    if re.match(r"ldi\s+r30,", t):
        zl = int(t.split(",")[1].split(";")[0].strip(), 0)
    elif re.match(r"ldi\s+r31,", t):
        zh = int(t.split(",")[1].split(";")[0].strip(), 0)
    z = None if (zl is None or zh is None) else ((zh << 8) | zl)
    w = None
    if z == target and re.match(r"(st|std)\s+Z", t):
        w = "Z-write"
    m2 = re.match(r"sts\s+0x([0-9A-Fa-f]+),", t)
    if m2 and int(m2.group(1), 16) == target:
        w = "sts"
    if w:
        lo = max(0, i - 4)
        ctx = " | ".join("0x%04x:%s" % ins[j] for j in range(lo, i + 1))
        print("0x%04x  [%s]  %s" % (addr, w, ctx))
