# -*- coding: utf-8 -*-
"""Переименование токенов переменной SRAM 0x01BC в main.c.
Биты НЕ меняются, меняются только имена (семантика: флаги режимов, не двери)."""
import io, sys

P = r"d:\Users\andrey\Documents\Arduino\avrdudeprog33\12\main.c"

pairs = [
    ("DOOR_COMP_OFF",    "MODE_SUPER_FREEZE"),
    ("DOOR_DEFROST_LOCK","MODE_DEFROST"),
    ("DOOR_ANY_OPEN",    "MODE_ANY_DOOR_OPEN"),
    ("DOOR_CLOSED",      "MODE_SUPER_COOL"),
    ("DOOR1_OPEN",       "MODE_DOOR1_OPEN"),
    ("DOOR2_OPEN",       "MODE_DOOR2_OPEN"),
    ("door_flags",       "mode_state"),
]

with io.open(P, "r", encoding="utf-8", newline="") as f:
    s = f.read()

report = []
for old, new in pairs:
    report.append("%-18s -> %-18s : %d" % (old, new, s.count(old)))
    s = s.replace(old, new)

with io.open(P, "w", encoding="utf-8", newline="") as f:
    f.write(s)

print("\n".join(report))
