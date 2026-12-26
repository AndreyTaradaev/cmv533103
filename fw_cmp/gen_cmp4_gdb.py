# -*- coding: utf-8 -*-
"""gdb-скрипты длинного прогона: 100 кадров, образ + строка + байт сегментов."""
import io

base = r"d:/Users/andrey/Documents/Arduino/avrdudeprog33/12"
dirn = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim"

# подпись -> (адрес R, адрес recon)
V = [("row", "0209", "00b0"), ("seg", "020a", "00af")]
for i in range(8):
    V.append(("img%d" % i, "%04x" % (0x020B + i), "%04x" % (0x0104 + i)))

def make(path, elf, bp, side, nframes=100):
    o = ["set confirm off", "set pagination off", "set print pretty off",
         "file %s/%s" % (base, elf), "target remote :1234",
         "break *%s" % bp, "ignore 1 %d" % (nframes - 1), "continue"]
    for k in range(nframes):
        for lbl, ra, rca in V:
            a = ra if side == "R" else rca
            o.append('printf "%d %s="' % (100 + k, lbl))
            o.append('p/x *(unsigned char*)0x80%s' % a)
        o.append("continue")
    o += ["detach", "quit"]
    with io.open(path, "w", encoding="ascii", newline="\r\n") as f:
        f.write("\n".join(o) + "\n")
    print("written", path, len(o), "lines")

make(dirn + r"\cmp4_R.gdb", "fw_cmp/r_sim/R_wrap.elf", "0x385c", "R")
make(dirn + r"\cmp4_rc.gdb", "main.elf", "0xad2", "C")
