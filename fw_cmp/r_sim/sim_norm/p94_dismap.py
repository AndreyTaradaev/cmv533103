# -*- coding: utf-8 -*-
"""P94 (шаг 1): карта обращений ISR R к SRAM — автоматический разбор R_full.dis.

Задача: для ОБРАБОТЧИКА КАЖДОЙ СТРОКИ КЛАВИАТУРЫ (код строки пишется в 0x0209,
диспетчер 0x30CE..0x3106) собрать все обращения через указатель Z и все
немедленные правки флагов (ori/andi) — чтобы однозначно увидеть:
  * какие счётчики инкрементирует каждая строка;
  * какие биты 0x01F4 / 0x01F5 (флаги кнопок) каждая строка ставит/снимает;
  * какие условия (гейты) на это влияют.

Выход: r_sim\\ISR_R_карта_SRAM.txt + краткая сводка на экран.
"""
import os
import re
import sys

ROOT = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
DIS = os.path.join(ROOT, 'fw_cmp', 'R_full.dis')
OUT = os.path.join(ROOT, 'fw_cmp', 'r_sim',
                   sys.argv[3] if len(sys.argv) > 3 else 'ISR_R_карта_SRAM.txt')

LO = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0x3060
HI = int(sys.argv[2], 0) if len(sys.argv) > 2 else 0x3830


def parse():
    ins = []
    with open(DIS, encoding='utf-8', errors='replace') as f:
        for ln in f:
            ln = ln.rstrip('\n')
            if not re.match(r'^\s*[0-9a-f]{1,4}:\t', ln):
                continue
            parts = ln.split('\t')
            if len(parts) < 3:
                continue
            a = int(parts[0].split(':')[0].strip(), 16)
            if not (LO <= a <= HI):
                continue
            mnem = parts[2].strip()
            ops = parts[3].strip() if len(parts) > 3 else ''
            ins.append([a, mnem, ops])
    return ins


def label(ops):
    """мнемоника + операнды без комментария"""
    return ops.split(';')[0].strip()


def main():
    ins = parse()
    out = []
    # --- границы обработчиков строк: sts 0x0209, r16 ---
    row_marks = []
    for i, (a, m, ops) in enumerate(ins):
        if m == 'sts' and ops.startswith('0x0209'):
            # значение r16 — из ближайшего ldi r16 выше
            val = None
            for j in range(i - 1, max(-1, i - 12), -1):
                if ins[j][1] == 'ldi' and ins[j][2].startswith('r16,'):
                    val = ins[j][2].split(',')[1].strip()
                    break
            row_marks.append((a, val))
    top = row_marks[-1] if row_marks else (HI, None)
    out.append('# Обработчики строк (sts 0x0209 -> следующий код строки):')
    for (a, v) in row_marks:
        out.append('  0x%04X -> row %s' % (a, v))
    out.append('')
    out.append('# Диспетчер/вход: 0x3060..%04X' % (row_marks[0][0] if row_marks else HI))
    out.append('')

    # --- разбор по строкам: Z-указатели и правки флагов ---
    cur = '?'
    zl = zh = None
    pending = []          # условия/операции между ldi r30 и использованием
    per_row = {}
    for i, (a, m, ops) in enumerate(ins):
        if m == 'sts' and ops.startswith('0x0209'):
            val = None
            for j in range(i - 1, max(-1, i - 12), -1):
                if ins[j][1] == 'ldi' and ins[j][2].startswith('r16,'):
                    val = ins[j][2].split(',')[1].strip()
                    break
            cur = val or '?'
            pending = []
            per_row.setdefault(cur, [])
            continue
        if m == 'ldi' and ops.startswith('r30,'):
            zl = ops.split(',')[1].strip()
            continue
        if m == 'ldi' and ops.startswith('r31,'):
            zh = ops.split(',')[1].strip()
            continue
        if m in ('sbrs', 'sbrc', 'sbis', 'sbic', 'cpi', 'brne', 'breq', 'brcs', 'brcc',
                 'brsh', 'brlo', 'tst', 'andi', 'ori', 'cp', 'cpc', 'ldi', 'subi',
                 'sbiw', 'adiw', 'add', 'brtc', 'brts'):
            pending.append('%s %s' % (m, label(ops)))
            if len(pending) > 10:
                pending.pop(0)
            continue
        if m in ('ld', 'st', 'lds', 'sts', 'ldd', 'std', 'in', 'out'):
            zaddr = None
            if m in ('ld', 'st') and ops.endswith('Z'):
                if zl is not None and zh is not None and zl.startswith('0x') and zh.startswith('0x'):
                    zaddr = int(zh, 16) * 256 + int(zl, 16)
            elif m in ('lds', 'sts'):
                zaddr = int(ops.split(',')[0].strip(), 16) if ops.split(',')[0].strip().startswith('0x') else None
            if zaddr is not None:
                per_row.setdefault(cur, []).append(
                    (a, m, '%04X' % zaddr, list(pending), label(ops)))
            pending = []
            continue
        if m in ('ret', 'reti'):
            pending = []
    for k in sorted(per_row):
        ops = per_row[k]
        if not ops:
            continue
        out.append('===== ROW %s =====' % k)
        for (a, m, za, pend, o) in ops:
            out.append('  0x%04X %-3s %s   <- %s' % (a, m, za, ' ; '.join(pend[-6:]) if pend else '-'))
        out.append('')
    txt = '\n'.join(out)
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(txt + '\n')
    print('записано: %s (%d строк)' % (OUT, len(out)))
    print(txt[:6000])


if __name__ == '__main__':
    main()
