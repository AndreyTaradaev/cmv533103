# -*- coding: utf-8 -*-
"""Генерит gdb-скрипты захвата состояния для R и recon (сопоставление ПО ИМЕНАМ,
т.к. раскладка SRAM у recon иная: mode_state=0x00DA, disp_seg=0x0104 и т.д.)."""
import io

base = r"d:/Users/andrey/Documents/Arduino/avrdudeprog33/12"
dirn = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim"

# (подпись, SRAM-адрес в R, SRAM-адрес в recon)
items = [
    ("sensor_status",   "00c0", "0122"),
    ("ff_temp_set",     "00c1", "0121"),
    ("ff_temp_val",     "00c2", "0120"),
    ("frz_temp_set",    "00c3", "011f"),
    ("frz_temp_val",    "00c4", "011e"),
    ("state_flags",     "00bd", "0125"),
    ("defrost_flags",   "00be", "0124"),
    ("alarm_flags",     "00bc", "0126"),
    ("mode_state",      "01bc", "00da"),
    ("defrost_counter", "00cd", "0115"),
    ("defrost_retry",   "00cb", "0117"),
    ("work_minutes",    "00c9", "0119"),
    ("output_state",    "00d1", "0111"),
    ("event_flags",     "00b8", "012a"),
    ("btn_adc_mux",     "020a", "00af"),
    ("btn_sm_state",    "0209", "00b0"),
    ("disp_seg0",       "020b", "0104"),
    ("disp_seg1",       "020c", "0105"),
    ("disp_seg2",       "020d", "0106"),
    ("disp_seg3",       "020e", "0107"),
    ("disp_seg4",       "020f", "0108"),
    ("disp_seg5",       "0210", "0109"),
    ("disp_seg6",       "0211", "010a"),
    ("disp_seg7",       "0212", "010b"),
]

def make(path, elf, bp, side):
    out = ["set confirm off", "set pagination off", "set print pretty off",
           "file %s/%s" % (base, elf),
           "target remote :1234", "break *%s" % bp, "ignore 1 99", "continue"]
    for k in range(1, 9):
        out.append('echo \\n===== frame %d of %s =====\\n' % (99 + k, side))
        for lbl, ra, rca in items:
            a = ra if side == "R" else rca
            out.append('printf "%%s=", "%s"' % lbl)
            out.append('p/x *(unsigned char*)0x80%s' % a)
        out.append("continue")
    out.append("detach")
    out.append("quit")
    with io.open(path, "w", encoding="ascii", newline="\r\n") as f:
        f.write("\n".join(out) + "\n")
    print("written", path, len(out), "lines")

make(dirn + r"\cmp3_R.gdb", "fw_cmp/r_sim/R_wrap.elf", "0x385c", "R")
make(dirn + r"\cmp3_rc.gdb", "main.elf", "0xad2", "C")
