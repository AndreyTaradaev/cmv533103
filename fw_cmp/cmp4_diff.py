# -*- coding: utf-8 -*-
"""Фазонезависимая сверка панели: пара, физически ушедшая в сдвиг, за 100 кадров.

У R в диспетчере ISR (0x30ce..0x3106, 0x32xx, 0x3464, 0x361e, 0x37d0..) строка 0x0209
и байт образа 0x020A загружаются вместе и сдвигаются одной парой; у recon то же значение
пары формируется из btn_sm_state/btn_adc_mux (байт назначается на шаг раньше, строка — на шаг позже).
Сверяем множество пар (строка -> байты сегментов), т.е. что реально видит панель.
"""
import io, re

D = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\fw_cmp\r_sim"

def parse(fn):
    fr = {}
    pat = re.compile(r"^(\d+) (\w+)=\$\d+ = (0x[0-9a-f]+)")
    with io.open(D + "\\" + fn, "r", encoding="utf-8", errors="replace") as f:
        for line in f:
            m = pat.match(line.strip())
            if m:
                fr.setdefault(int(m.group(1)), {})[m.group(2)] = int(m.group(3), 16)
    return fr

R = parse("cmp4_R.txt")
C = parse("cmp4_rc.txt")
common = sorted(set(R) & set(C))
print("кадров: R=%d recon=%d общих=%d" % (len(R), len(C), len(common)))


def rowmap(F):
    m = {}
    for k in sorted(F):
        d = F[k]
        m.setdefault(d["row"], {}).setdefault(d["seg"], []).append(k)
    return m

mR, mC = rowmap(R), rowmap(C)
print("\nстрока -> байт(ы) сегментов, ушедшие в сдвиг:")
ok = True
for row in sorted(set(mR) | set(mC)):
    a = mR.get(row, {})
    b = mC.get(row, {})
    same = set(a) == set(b)
    ok = ok and same
    print("  %02X : R=%-22s recon=%-22s %s"
          % (row, ",".join("%02X" % v for v in sorted(a)) or "-",
             ",".join("%02X" % v for v in sorted(b)) or "-", "OK" if same else "РАСХОЖДЕНИЕ"))

# частоты байтов образа
print("\nобразы (disp_seg/0x020B..0x0212) за прогон:")
for name, F in (("R", R), ("recon", C)):
    s = {}
    for k in F:
        img = tuple(F[k]["img%d" % i] for i in range(8))
        s[img] = s.get(img, 0) + 1
    for img, n in sorted(s.items(), key=lambda x: -x[1]):
        print("  %-5s %s  x%d" % (name, " ".join("%02X" % v for v in img), n))

print("\nИТОГ по паре строка/сегменты: %s" % ("совпадает полностью" if ok else "есть расхождения"))
