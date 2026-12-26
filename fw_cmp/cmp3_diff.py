# -*- coding: utf-8 -*-
"""Сравнение дампов cmp3_R.txt / cmp3_rc.txt по кадрам."""
import io, re, sys

D = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim"

def parse(fn):
    frames = {}
    cur = None
    pat = re.compile(r"^(\w+)=\$\d+ = (0x[0-9a-f]+)")
    with io.open(D + "\\" + fn, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            m = re.search(r"===== frame (\d+) of (\w)", line)
            if m:
                cur = int(m.group(1)); frames[cur] = {}
                continue
            m = pat.match(line.strip())
            if m and cur is not None:
                frames[cur][m.group(1)] = int(m.group(2), 16)
    return frames

R = parse("cmp3_R.txt")
C = parse("cmp3_rc.txt")

keys = ["sensor_status", "ff_temp_set", "ff_temp_val", "frz_temp_set", "frz_temp_val",
        "state_flags", "defrost_flags", "alarm_flags", "mode_state", "defrost_counter",
        "defrost_retry", "work_minutes", "output_state", "event_flags"]

bad = 0
for fr in sorted(set(R) & set(C)):
    diffs = [k for k in keys if R[fr].get(k) != C[fr].get(k)]
    imgR = [R[fr].get("disp_seg%d" % i) for i in range(8)]
    imgC = [C[fr].get("disp_seg%d" % i) for i in range(8)]
    imgok = "OK" if imgR == imgC else "РАЗЛ"
    print("frame %d: образ %s  R=%s C=%s | расхождения: %s"
          % (fr, imgok,
             " ".join("%02X" % v for v in imgR), " ".join("%02X" % v for v in imgC),
             ", ".join("%s(R=%02X C=%02X)" % (k, R[fr][k], C[fr][k]) for k in diffs) or "нет"))
    if diffs or imgR != imgC:
        bad += 1

# стабильность образа внутри своей прошивки
for name, F in (("R", R), ("recon", C)):
    imgs = {tuple(F[fr].get("disp_seg%d" % i) for i in range(8)) for fr in F}
    print("%s: уникальных образов за %d кадров = %d" % (name, len(F), len(imgs)))
print("итог: кадров с расхождением =", bad)
