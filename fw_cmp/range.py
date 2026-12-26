import re, sys
path = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\full_R.txt"
lo = int(sys.argv[1], 0); hi = int(sys.argv[2], 0)
for ln in open(path, encoding="utf-8", errors="replace").read().splitlines():
    m = re.match(r"\s*([0-9a-f]{1,4}):", ln)
    if m:
        a = int(m.group(1), 16)
        if lo <= a < hi:
            print(ln.rstrip())
