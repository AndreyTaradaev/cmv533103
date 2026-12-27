# -*- coding: utf-8 -*-
"""P59: временная диаграмма выводов по длинным прогонам p58_A/B/C.

Читает p58_<TAG>.txt (I/O 0x00..0x3F, блок 0x00B0..0x00DF, 0x01A0..0x01FF,
0x0200..0x0213), восстанавливает состояния 6 нагрузок и печатает:
  1) таблицу переключений (t, вывод, вкл/выкл);
  2) ASCII-диаграмму по минутам;
  3) CSV для построения графика.

Полярность: линии активны НИЗКИМ => нагрузка ВКЛ, когда бит порта = 0.
  PORTB: bit0 PB0 (FO, ТЭН ХК), bit1 PB1 (rF, вент. МК), bit2 PB2 (FF, вент. ХК),
         bit4 PB4 (Io, ионизатор)
  PORTD: bit5 PD5 (Co, компрессор), bit6 PD6 (rE, ТЭН оттайки МК)
"""
import os
import sys

RDIR = os.path.join(os.path.dirname(os.path.abspath(__file__)))

LOADS = [
    ('Co', 'PORTD', 5, 'компрессор'),
    ('rE', 'PORTD', 6, 'ТЭН оттайки МК (PD6)'),
    ('FF', 'PORTB', 2, 'вентилятор ХК (PB2)'),
    ('rF', 'PORTB', 1, 'вентилятор МК (PB1)'),
    ('Io', 'PORTB', 4, 'ионизатор (PB4)'),
    ('FO', 'PORTB', 0, 'ТЭН задней стенки ХК (PB0)'),
]

IO_PIN = {'PORTA': 0x1B, 'DDRA': 0x1A, 'PINA': 0x19,
          'PORTB': 0x18, 'DDRB': 0x17, 'PINB': 0x16,
          'PORTC': 0x15, 'DDRC': 0x14, 'PINC': 0x13,
          'PORTD': 0x12, 'DDRD': 0x11, 'PIND': 0x10,
          'TCCR2': 0x25, 'ADCSRA': 0x06, 'ADCH': 0x05, 'ADMUX': 0x07}


def parse(path):
    rows = []
    with open(path, 'r', encoding='utf-8') as f:
        for line in f:
            if line.startswith('#') or not line.strip():
                continue
            p = line.split()
            if len(p) < 7:
                continue
            i, t, sec = int(p[0]), float(p[1]), int(p[2])
            io = bytes.fromhex(p[3])
            b0 = bytes.fromhex(p[4])     # 0x00B0..0x00DF
            b1 = bytes.fromhex(p[5])     # 0x01A0..0x01FF
            b2 = bytes.fromhex(p[6])     # 0x0200..0x0213
            rows.append(dict(i=i, t=t, sec=sec, io=io, b0=b0, b1=b1, b2=b2))
    return rows


def io_byte(row, name):
    return row['io'][IO_PIN[name]]


def load_state(row, port, bit):
    return 1 if not (io_byte(row, port) >> bit) & 1 else 0


def transitions(rows):
    """[(t, key, val)] — смена состояния нагрузки."""
    out = []
    prev = None
    for r in rows:
        cur = tuple(load_state(r, p, b) for (_, p, b, _) in LOADS)
        if prev is None or cur != prev:
            for k in range(len(LOADS)):
                if prev is None or cur[k] != prev[k]:
                    out.append((r['t'], LOADS[k][0], cur[k]))
            prev = cur
    return out


def ascii_map(rows, tag, title, out):
    tmax = rows[-1]['t']
    step = 60.0
    n = int(tmax // step) + 1
    grid = [[None] * n for _ in LOADS]
    # заполняем по сэмплам (состояние держится до следующего сэмпла)
    for idx, r in enumerate(rows):
        t0 = r['t']
        t1 = rows[idx + 1]['t'] if idx + 1 < len(rows) else tmax + step
        j0 = int(t0 // step)
        j1 = min(n - 1, int((t1 - 1e-9) // step))
        for k in range(len(LOADS)):
            v = load_state(r, LOADS[k][1], LOADS[k][2])
            for j in range(j0, j1 + 1):
                grid[k][j] = v
    lines = []
    lines.append('### %s\n' % title)
    lines.append('Прогон %s, модельное время 0…%.0f c (%.0f мин). '
                 'Столбец = 1 мин.\n' % (tag, tmax, tmax / 60))
    # шкала
    hdr = '        ' + ''.join(('|' if j % 10 == 0 else ' ') for j in range(n))
    lines.append('```')
    lines.append('   мин  ' + ''.join(str((j // 10) % 10) if j % 10 == 0 else ' '
                                      for j in range(n)))
    lines.append(hdr)
    for k, (key, _, _, name) in enumerate(LOADS):
        s = ''.join('#' if grid[k][j] == 1 else ('.' if grid[k][j] == 0 else '?')
                    for j in range(n))
        lines.append('%-3s %s' % (key, s))
    lines.append('```')
    lines.append('`#` — нагрузка включена, `.` — выключена. '
                 'Подписи: Co компрессор, rE ТЭН оттайки МК, FF вент. ХК, '
                 'rF вент. МК, Io ионизатор, FO ТЭН задней стенки ХК.\n')
    out.write('\n'.join(lines) + '\n')


def main():
    tags = sys.argv[1:] or ['A', 'B', 'C']
    rep = os.path.join(RDIR, 'p59_diagram.md')
    csv = os.path.join(RDIR, 'p59_diagram.csv')
    f = open(rep, 'w', encoding='utf-8')
    f.write('# ВРЕМЕННАЯ ДИАГРАММА ВЫВОДОВ (по длинным прогонам R, simavr)\n\n')
    f.write('Источник: `p58_A/B/C.txt` (точка синхронизации 0x7C8, 1 сэмпл/мин, '
            'мелкий шаг 1–20 с в окнах). Полярность: активный НИЗКИЙ, '
            'нагрузка ВКЛ ⇔ бит порта = 0.\n\n')
    titles = {
        'A': 'ПРОГОН A — нормальный цикл (двери 30–33, 90–92, 150–153 мин)',
        'B': 'ПРОГОН B — тревога двери (дверь 2 открыта 60–75 мин)',
        'C': 'ПРОГОН C — форс-оттайка (SRAM 0x01DB ← 8 на старте)',
    }
    fc = open(csv, 'w', encoding='utf-8')
    fc.write('run,t_min,Co,rE,FF,rF,Io,FO,secR\n')
    for tag in tags:
        path = os.path.join(RDIR, 'p58_%s.txt' % tag)
        if not os.path.exists(path):
            continue
        rows = parse(path)
        f.write('---\n\n')
        ascii_map(rows, tag, titles.get(tag, tag), f)
        f.write('#### Переключения (сокращённо: только смены)\n\n')
        f.write('| t, мин | t, с | вывод | состояние |\n|---|---|---|---|\n')
        for (t, key, v) in transitions(rows):
            f.write('| %.1f | %.0f | %s | %s |\n'
                    % (t / 60.0, t, key, 'ВКЛ' if v else 'выкл'))
        f.write('\n')
        for r in rows:
            st = [load_state(r, p, b) for (_, p, b, _) in LOADS]
            fc.write('%s,%.2f,%s,%d\n' % (tag, r['t'] / 60.0,
                                          ','.join(str(x) for x in st), r['sec']))
    fc.close()
    f.close()
    print('отчёт: %s' % rep)
    print('csv:   %s' % csv)


if __name__ == '__main__':
    main()
