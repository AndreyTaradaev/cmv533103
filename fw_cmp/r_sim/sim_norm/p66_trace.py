# p66_trace.py — трассировка длинного прогона p58 (кто включает компрессор)
# Читает p58_<TAG>.txt и печатает смены состояния ИМЕННО по байтам SRAM.
import os, sys

RDIR = os.path.dirname(os.path.abspath(__file__))

IO_PIN = {'PORTB': 0x18, 'PORTD': 0x12}
# имена байтов SRAM: (имя, адрес)
B  = lambda a: ('B', a - 0x00B0)          # блок 2: 0x00B0..0x00DF
A  = lambda a: ('A', a - 0x01A0)          # блок 3: 0x01A0..0x01FF
C  = lambda a: ('C', a - 0x0200)          # блок 4: 0x0200..0x0213
NAMES = [
    ('defrost_flags', B(0x00BE)), ('task_flags', B(0x00B9)),
    ('cmd_flags', B(0x00BA)), ('alarm_flags', B(0x00BC)),
    ('stat2', B(0x00BB)), ('sensor_status', B(0x00C0)),
    ('ff_temp_val', B(0x00C2)), ('frz_temp_val', B(0x00C3)),
    ('c04', B(0x00C4)), ('FRZair', B(0x00C5)), ('FFEva', B(0x00C6)),
    ('FFair', B(0x00C7)), ('Defr', B(0x00C8)), ('c09', B(0x00C9)),
    ('c0a', B(0x00CA)), ('c0b', B(0x00CB)), ('cfg19', B(0x00CC)),
    ('outs', B(0x00D1)), ('c04b', B(0x00D4)), ('d05', B(0x00D5)),
    ('d06', B(0x00D6)), ('d07', B(0x00D7)),
    ('min', A(0x01A8)), ('mode_state', A(0x01BC)),
    ('start15', A(0x01C2)), ('c03', A(0x01C3)),
    ('holdtick', A(0x01CF)), ('c02', A(0x01D2)),
    ('door1', A(0x01D9)), ('door3', A(0x01DB)),
    ('t16c', A(0x01DF)), ('t16c2', A(0x01E0)),
    ('t16d', A(0x01E1)), ('t16d2', A(0x01E2)),
    ('sv', A(0x01F1)), ('modecode', A(0x01F2)), ('modecode2', A(0x01F3)),
    ('mino', A(0x01A9)), ('cnt', A(0x01AA)),
]
LOADS = [('Co', 'PORTD', 5), ('He', 'PORTD', 6), ('Ff', 'PORTB', 2),
         ('Rf', 'PORTB', 1), ('Io', 'PORTB', 4), ('FO', 'PORTB', 0)]


def load_rows(tag):
    p = os.path.join(RDIR, 'p58_%s.txt' % tag)
    rows = []
    for ln in open(p, encoding='utf-8'):
        if ln.startswith('#') or not ln.strip():
            continue
        f = ln.split()
        if len(f) != 7:
            continue
        rows.append((float(f[1]), int(f[2]), f[3], f[4], f[5], f[6]))
    return rows


def getblocks(io, b0, b1, b2):
    d = {}
    for i in range(64):
        d[('I', i)] = io[i // 2]
    # io поле — 64 байта как сплошной hex? проверим ниже
    for i in range(48):
        d[('B', i)] = b0[i]
    for i in range(96):
        d[('A', i)] = b1[i]
    for i in range(20):
        d[('C', i)] = b2[i]
    return d


def load_states(rows):
    out = []
    for (t, sec, io, b0, b1, b2) in rows:
        io = [int(io[i:i + 2], 16) for i in range(0, len(io), 2)]
        b0 = [int(b0[i:i + 2], 16) for i in range(0, len(b0), 2)]
        b1 = [int(b1[i:i + 2], 16) for i in range(0, len(b1), 2)]
        b2 = [int(b2[i:i + 2], 16) for i in range(0, len(b2), 2)]
        d = getblocks(io, b0, b1, b2)
        st = {}
        for nm, pn, bit in LOADS:
            v = io[IO_PIN[pn]]
            st[nm] = 0 if (v >> bit) & 1 else 1      # 1 = вывод в 0
        out.append((t, sec, d, st))
    return out


def fmt(t, d, st, sv1=None):
    s = ' '.join('%s=%02X' % (nm, d[b]) for nm, b in NAMES)
    l = ' '.join('%s=%d' % (nm, st[nm]) for nm, _, _ in LOADS)
    return 't=%7.1f (%5.2f мин) | %s | %s' % (t, t / 60.0, l, s)


def main():
    tag = sys.argv[1] if len(sys.argv) > 1 else 'A'
    what = sys.argv[2] if len(sys.argv) > 2 else 'edges'
    rows = load_states(load_rows(tag))
    print('=== p58%s: %d сэмплов ===' % (tag, len(rows)))
    if what == 'edges':
        prev = None
        for (t, sec, d, st) in rows:
            if prev:
                for nm, _, _ in LOADS:
                    if st[nm] != prev[nm]:
                        print('%s   <<< %s -> %s' % (fmt(t, d, st), nm,
                              'ВКЛ' if st[nm] else 'ВЫКЛ'))
            prev = st
    else:
        step = float(what)
        last = -1e9
        for (t, sec, d, st) in rows:
            if t - last >= step - 1e-6:
                last = t
                print(fmt(t, d, st))


main()
