#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Пофункциональное сравнение реконструкции (ELF) с эталоном R (дизасм full_R.txt)
или двух реконструкций (ELF ↔ ELF) — БЕЗ выборочности, по всем функциям.

Уровни нормализации:
  L1 = только мнемоника                       ("lds r24, 0x0100" -> "lds")
  L2 = мнемоника + операнды, числа -> #        ("lds r24, 0x0100" -> "lds r24, #")
  L3 = мнемоника + операнды, 0x-адреса -> A    ("lds r24, 0x0100" -> "lds r24, A")
  SH = «форма» (регистры/адреса/величина перехода -> обезличены) — только для ПОИСКА места.

Метод:
  1) поиск функции в эталоне: SH-граммы (5) от нескольких пробных точек -> кластеры
     кандидатов -> локальное выравнивание по L1 -> лучшее окно;
  2) для инструкций, не попавших в главное окно, — чанковый добор (окна по 48 инстр.):
     это находит случаи, когда код реконструкции лежит в НЕСКОЛЬКИХ участках эталона;
  3) метрики: покрытие (L1-совпадение), из найденных — «только адреса» (L3 совпал, L2 нет)
     и «константы/регистры» (L3 не совпал), а также число/адреса участков эталона.

Запуск:
  python func_cmp_R.py --elf <main.elf> --r <full_R.txt> --out <report.md> --label "..."
"""
import re, sys, os, subprocess, difflib, argparse, collections

sys.stdout.reconfigure(encoding='utf-8', errors='replace')

OBJDUMP = 'D:/Users/andrey/AppData/Local/Arduino15/packages/arduino/tools/avr-gcc/avr-gcc-8.5.0-2-x64-windows/bin/avr-objdump.exe'


def wp(p):
    return os.path.abspath(p).replace('\\', '/')


RE_FUNC = re.compile(r'^([0-9a-f]{8}) <(.+)>:\s*$')
RE_INSTR = re.compile(r'^\s+([0-9a-f]+):\s+(\S+)\s*(.*?)\s*$')
RE_R = re.compile(r'^\s*([0-9a-f]+):\t(?:[0-9a-f]{2} )+\s*(\S+)\s*(.*?)\s*$')

SERVICE = ('__vectors', '__ctors_start', '__ctors_end', '__dtors_end', '__init', '__do_copy_data',
           '__do_clear_bss', '.do_clear_bss', '__bad_interrupt', '__tablejump2__', '_exit', 'exit',
           '__stack', '__heap_end', '__stop_program', '__trampolines_start', '__trampolines_end',
           '_etext', '__vector_default')
DATA_BLOB = ('rom_init_image',)


# ---------- нормализация ----------
def n_l1(t):
    p = t.split()
    return p[0] if p else ''


def n_l2(t):
    return re.sub(r'\b\d+\b', '#', re.sub(r'0x[0-9a-fA-F]+', '#', t))


def n_l3(t):
    return re.sub(r'0x[0-9a-fA-F]+', 'A', t)


def sh(t):
    s = re.sub(r'\br\d+\b', 'R', t)
    s = re.sub(r'\b(XL|XH|YL|YH|ZL|ZH|X|Y|Z)\b', 'P', s)
    s = re.sub(r'0x[0-9a-fA-F]+', 'A', s)
    s = re.sub(r'\.\s*[+-]\s*\d+', 'rel', s)
    s = re.sub(r'\b\d+\b', '#', s)
    return re.sub(r'\s+', ' ', s).strip()


# ---------- парсинг ----------
def parse_elf(path):
    txt = subprocess.run([OBJDUMP, '-d', '--no-show-raw-insn', wp(path)],
                         capture_output=True).stdout.decode('utf-8', 'replace')
    recs, cur = [], None
    for line in txt.splitlines():
        m = RE_FUNC.match(line)
        if m:
            nm = m.group(2)
            if nm.startswith('.') or re.match(r'^L\d', nm):
                continue
            cur = nm
            continue
        m = RE_INSTR.match(line)
        if m and cur is not None:
            text = (m.group(2) + ' ' + m.group(3)).split(';')[0].strip()
            recs.append({'fn': cur, 'a': int(m.group(1), 16), 't': text})
    return recs


def parse_raw_disasm(path):
    recs = []
    for line in open(path, encoding='utf-8', errors='ignore'):
        if line.startswith('...'):
            continue
        m = RE_R.match(line)
        if m:
            text = (m.group(2) + ' ' + m.group(3)).split(';')[0].strip()
            recs.append({'fn': None, 'a': int(m.group(1), 16), 't': text})
    return recs


# ---------- поиск ----------
def ngram_index(recs, n=5):
    idx = {}
    for i in range(0, max(0, len(recs) - n + 1)):
        key = tuple(sh(recs[i + k]['t']) for k in range(n))
        v = idx.setdefault(key, [])
        if len(v) < 40:
            v.append(i)
    return idx


def match_pairs(a_l1, b_l1):
    sm = difflib.SequenceMatcher(None, a_l1, b_l1, autojunk=False)
    return [(a + k, b + k) for a, b, n in sm.get_matching_blocks() for k in range(n)]


def candidates(body, ref, idx, n=5, topk=6):
    L = len(body)
    if L < n:
        n = max(1, L)
    fr = (0.0, .2, .4, .6, .8, 1.0)
    probes = sorted(set(int(f * (L - n)) for f in fr))
    hits = {}
    for b in probes:
        key = tuple(sh(body[b + k]['t']) for k in range(n))
        for p in idx.get(key, [])[:40]:
            est = p - b
            if 0 <= est < len(ref):
                hits.setdefault(est, []).append(b)
    if not hits and L >= 3:
        key = tuple(sh(body[k]['t']) for k in range(3))
        for i in range(max(0, len(ref) - 2)):
            if tuple(sh(ref[i + k]['t']) for k in range(3)) == key:
                hits.setdefault(i, [0])
    ests = sorted(hits)
    cl = []
    for e in ests:
        if cl and e - cl[-1][-1] <= max(24, L // 4):
            cl[-1].append(e)
        else:
            cl.append([e])
    cl.sort(key=lambda c: -sum(len(set(hits[e])) for e in c))
    out = []
    for c in cl[:topk]:
        e = max(c, key=lambda x: len(set(hits[x])))
        out.append((e, hits[e]))
    return out


def best_window(body, ref, idx):
    """ищем окно эталона для фрагмента body -> (lo, pairs, score) или None"""
    L = len(body)
    if L == 0:
        return None
    if L >= 200:
        pre, post, topk = 160, 360, 6
    elif L >= 64:
        pre, post, topk = 96, 200, 4
    else:
        pre, post, topk = 48, 120, 4
    cl = candidates(body, ref, idx, topk=topk)
    if not cl:
        return None
    body_l1 = [n_l1(x['t']) for x in body]
    ref_l1 = [n_l1(x['t']) for x in ref]

    def loc_score(est, b0):
        lo = max(0, est + b0 - pre)
        hi = min(len(ref), est + b0 + post)
        bl = body_l1[max(0, b0 - pre):b0 + post]
        return len(match_pairs(bl, ref_l1[lo:hi]))

    best = None
    for est, bs in cl:
        s = loc_score(est, bs[0]) + 3 * len(set(bs))
        if best is None or s > best[0]:
            best = (s, est)
    est = best[1]
    lo = max(0, est - 4)
    hi = min(len(ref), est + L + 12)
    pairs = match_pairs(body_l1, ref_l1[lo:hi])
    if len(pairs) < 0.5 * L:
        lo2, hi2 = max(0, est - 64), min(len(ref), est + L + 96)
        p2 = match_pairs(body_l1, ref_l1[lo2:hi2])
        if len(p2) > len(pairs):
            lo, pairs = lo2, p2
    return (lo, pairs, len(pairs))


def densify(pairs, radius=24, min_n=3):
    """Убираем изолированные пары: оставляем только те, у которых в радиусе radius по индексу
    эталона есть min_n других пар. Гасит склейки одиночных прогонов ldi/out к коротким участкам."""
    js = sorted(pairs.values())
    keep = {}
    for i, j in pairs.items():
        c = 0
        for x in js:
            if x != j and abs(x - j) <= radius:
                c += 1
                if c >= min_n:
                    break
        if c >= min_n:
            keep[i] = j
    return keep


def align_function(body, ref, idx, chunk=48, need=0.72):
    """главное окно + чанковый добор. Возвращает map body_idx -> ref_idx."""
    L = len(body)
    m = {}
    bw = best_window(body, ref, idx)
    if bw and bw[2] >= need * L:
        lo, pairs, _ = bw
        for i, j in pairs:
            m[i] = lo + j
    # добор по чанкам
    i = 0
    while i < L:
        if i in m:
            i += 1
            continue
        j = i
        while j < L and j not in m:
            j += 1
        seg = list(range(i, j))
        k = 0
        while k < len(seg):
            if seg[k] in m:
                k += 1
                continue
            e = k + 1
            while e < len(seg) and e - k < chunk and seg[e] == seg[e - 1] + 1:
                e += 1
            piece = [body[x] for x in seg[k:e]]
            if len(piece) >= 6:
                r = best_window(piece, ref, idx)
                if r and r[2] >= need * len(piece):
                    lo, pairs, _ = r
                    for a, b in pairs:
                        oi = seg[k + a]
                        if oi not in m:
                            m[oi] = lo + b
                    k = e
                    continue
            k += 1
        i = j
    if m:
        m = densify(m)
    return m


def anon(t):
    """убираем только имена регистров/указателей: 'ldi r24, 0x61' -> 'ldi 0x61'"""
    s = re.sub(r'\br\d+\b', ' ', t)
    s = re.sub(r'\b(XL|XH|YL|YH|ZL|ZH|X|Y|Z)\b', ' ', s)
    s = s.replace(',', ' ')
    return re.sub(r'\s+', ' ', s).strip()


def mask_a(s):
    return re.sub(r'0x[0-9a-fA-F]+', 'A', s)


IO_MN = ('in', 'out', 'sbi', 'cbi', 'sbic', 'sbis')
MEM_MN = ('lds', 'sts', 'ld', 'st', 'ldd', 'std', 'lpm')
JUMP_MN = ('call', 'jmp', 'rcall', 'rjmp', 'breq', 'brne', 'brcs', 'brcc', 'brsh', 'brlo',
           'brmi', 'brpl', 'brge', 'brlt', 'brhs', 'brhc', 'brts', 'brtc', 'brvs', 'brvc',
           'brie', 'brid', 'brbs', 'brbc')


def shape_op(t):
    """anon + все числа → A: 'rjmp .+592' -> 'rjmp A', 'call 0x1b6' -> 'call A'"""
    return re.sub(r'(0x[0-9a-fA-F]+|\d+)', 'A', anon(t))


def pair_kind(tb, tr):
    """ident — одинаково; regs — только имена регистров; addr — адрес SRAM / цель перехода
    (позиционное, не логика); data — РЕАЛЬНОЕ расхождение (порт I/O, константа, номер бита)"""
    if tb == tr:
        return 'ident'
    mb = n_l1(tb)
    if mb in MEM_MN or mb in JUMP_MN:
        if shape_op(tb) == shape_op(tr):
            return 'addr'
    toks = tb.split()
    dst = toks[1].rstrip(',') if len(toks) > 1 else ''
    if mb in ('ldi', 'subi', 'sbci', 'adiw', 'sbiw', 'cpi', 'cpc') and \
            dst in ('r26', 'r27', 'r28', 'r29', 'r30', 'r31') and shape_op(tb) == shape_op(tr):
        return 'addr'          # арифметика указателя Z/X/Y и адреса таблиц: раскладка ПЗУ
    if anon(tb) == anon(tr):
        return 'regs'
    return 'data'


def classify(body, ref, m):
    ident = regs = addr = data = 0
    for i, j in m.items():
        k = pair_kind(body[i]['t'], ref[j]['t'])
        if k == 'ident':
            ident += 1
        elif k == 'addr':
            addr += 1
        elif k == 'regs':
            regs += 1
        else:
            data += 1
    found = len(m)
    return dict(n=len(body), found=found, ident=ident, regs=regs, addr=addr, data=data,
                const=data, notfound=len(body) - found,
                conf=(100.0 * (ident + regs + addr) / found if found else 0.0))


def group_regions(r_idx):
    out = []
    for x in sorted(set(r_idx)):
        if out and x - out[-1][-1] <= 10:
            out[-1].append(x)
        else:
            out.append([x])
    return out


def rundown(elf_path, ref_path, label, ref_label, out_path):
    A = parse_elf(elf_path)
    ref_is_disasm = not ref_path.lower().endswith('.elf')
    B = parse_raw_disasm(wp(ref_path)) if ref_is_disasm else parse_elf(ref_path)
    idx = ngram_index(B, 5)

    order, bodies = [], {}
    for r in A:
        if r['fn'] not in bodies:
            bodies[r['fn']] = []
            order.append(r['fn'])
        bodies[r['fn']].append(r)

    rows, covered = [], set()
    for fn in order:
        body = bodies[fn]
        cat = ('данные' if fn in DATA_BLOB else
               'crt/служебное' if fn in SERVICE else 'прошивка')
        row = {'fn': fn, 'cat': cat, 'addr': body[0]['a'], 'n': len(body), 'm': None,
               'M': None, 'regions': []}
        if cat == 'прошивка':
            m = align_function(body, B, idx)
            M = classify(body, B, m)
            row['m'], row['M'] = m, M
            covered |= set(m.values())
            rl = group_regions(m.values())
            for g in rl:
                row['regions'].append((B[g[0]]['a'], B[g[-1]]['a'], len(g)))
        rows.append(row)

    fw = [r for r in rows if r['cat'] == 'прошивка']
    tot_n = sum(r['n'] for r in fw)
    tot_f = sum(r['M']['found'] for r in fw)
    itog = 100.0 * tot_f / tot_n if tot_n else 0.0

    # непокрытые участки эталона
    gaps, n = [], len(B)
    i = 0
    while i < n:
        if i in covered:
            i += 1
            continue
        j = i
        while j < n and j not in covered:
            j += 1
        if j - i >= 12:
            gaps.append((B[i]['a'], B[j - 1]['a'], j - i,
                         [B[k]['t'] for k in range(i, min(j, i + 8))]))
        i = j

    L = []
    L.append('# Пофункциональное сравнение реконструкции с эталоном %s' % ref_label)
    L.append('')
    L.append('- Реконструкция: **%s**' % label)
    L.append('- ELF: `%s`' % elf_path)
    L.append('- Эталон: `%s`' % ref_path)
    L.append('- Скрипт: `fw_cmp\\func_cmp_R.py`; дизасм `avr-objdump -d --no-show-raw-insn`')
    L.append('')
    L.append('**Метод.** Функция реконструкции ищется в эталоне по «форме» инструкций '
             '(регистры, адреса и величина перехода обезличены) — невязка 5-грамм от шести пробных точек '
             'даёт кластеры кандидатов, из них выбирается лучшее окно по выравниванию мнемоник (L1). '
             'Инструкции, не попавшие в главное окно, добираются чанками по 48 (ловит функции, чей код '
             'лежит в НЕСКОЛЬКИХ местах эталона). Метрики:')
    L.append('')
    L.append('- **L1-совпадение (покрытие)** — доля инструкций, для которых нашлась пара с той же мнемоникой;')
    L.append('- **из найденных** — как различаются сопоставленные пары:')
    L.append('  - *текст в текст* — инструкции идентичны, включая адреса и регистры;')
    L.append('  - *только регистры* — различаются только имена рабочих регистров (чистая аллокация gcc);')
    L.append('  - *только адреса* — различается только адрес SRAM в `lds/sts` (у gcc своя раздача переменных) — ЭКВИВАЛЕНТНО;')
    L.append('  - *порты/константы* — различаются порты ввода-вывода, непосредственные константы или номера бит.')
    L.append('    Адреса I/O зафиксированы железом и переадресованы быть не могут, поэтому это ЕДИНСТВЕННЫЙ класс, где возможно реальное расхождение логики (либо склейка выравнивания — см. п. 4).')
    L.append('- **не найдено** — инструкция без пары в эталоне (вставка/иная логика/иной порядок).')
    L.append('- **надёжность привязки** — (текст в текст + только регистры + только адреса) / привязанные. '
             'Низкое значение означает, что окно эталона склеено «по рисунку мнемоник» и вывод надо делать вручную.')
    L.append('')
    L.append('## 1. Сводная таблица (все функции)')
    L.append('')
    L.append('| функция | адрес | инстр. | L1-совпадение | из найденных: текст в текст | только регистры | только адреса | порты/константы | не найдено | надёжность привязки | участков | адреса участков |')
    L.append('|---|---|---|---|---|---|---|---|---|---|---|---|')
    for r in sorted(fw, key=lambda x: x['M']['notfound'] + x['M']['data'], reverse=True):
        M = r['M']
        regs = '; '.join('0x%04X…0x%04X(%d)' % g for g in r['regions'][:5]) or '—'
        L.append('| `%s` | 0x%04X | %d | **%.1f %%** (%d) | %d | %d | %d | %d | %d | %.0f %% | %d | %s |' % (
            r['fn'], r['addr'], M['n'], 100.0 * M['found'] / M['n'], M['found'],
            M['ident'], M['regs'], M['addr'], M['data'], M['notfound'], M['conf'],
            len(r['regions']), regs))
    L.append('')
    tot_regs = sum(r['M']['regs'] for r in fw)
    tot_data = sum(r['M']['data'] for r in fw)
    tot_ident = sum(r['M']['ident'] for r in fw)
    L.append('**Итого по коду прошивки: %d инстр., привязано к эталону %d = %.1f %%; '
             'из привязанных текст в текст %d, только регистры %d, только адреса %d, порты/константы %d.**'
             % (tot_n, tot_f, itog, tot_ident, tot_regs,
                sum(r['M']['addr'] for r in fw), tot_data))
    L.append('')
    L.append('Признак надёжности привязки: (текст в текст + только регистры) / привязанные. '
             'Если он низкий, сопоставление окон идёт «по рисунку мнемоник» и вывод о различиях '
             'нужно делать вручную по таблице расхождений.')
    L.append('')
    svc = [x for x in rows if x['cat'] != 'прошивка']
    if svc:
        L.append('Служебное / C-рантайм (не логика прошивки): '
                 + ', '.join('`%s` (%d)' % (x['fn'], x['n']) for x in svc) + '.')
        L.append('')

    L.append('## 2. Разбор каждой функции')
    L.append('')
    for r in sorted(fw, key=lambda x: x['M']['notfound'], reverse=True):
        M, m = r['M'], r['m']
        L.append('### `%s` (0x%04X, %d инстр.) — L1 %.1f %%' % (
            r['fn'], r['addr'], M['n'], 100.0 * M['found'] / M['n']))
        L.append('')
        L.append('- опознано %d инстр.: текст в текст %d, только регистры %d, только адреса %d, '
                 'порты/константы %d; не найдено %d. Надёжность привязки %.0f %% '
                 '(доля пар без расхождения по данным).' % (M['found'], M['ident'], M['regs'], M['addr'],
                                                          M['data'], M['notfound'], M['conf']))
        L.append('- участки эталона: ' + ('; '.join('0x%04X…0x%04X (%d инстр.)' % g for g in r['regions']) or 'нет'))
        # вердикт
        if M['found'] == 0:
            v = '**реальный пробел**: в эталоне не опознана ни одна инструкция'
        elif M['notfound'] == 0 and M['data'] == 0:
            v = ('**идентично эталону** (отличаются только адреса данных)' if M['addr']
                 else '**идентично эталону** (1:1)')
        elif M['conf'] >= 90:
            v = ('**эквивалент (аллокация)**: структура 1:1, расхождения — раздача регистров (%d пар), '
                 'адреса SRAM (%d) и данные (%d)' % (M['regs'], M['addr'], M['data']))
        elif M['conf'] < 40 and M['n'] >= 40:
            v = ('**привязка ненадёжна — вывод только через ручной разбор**: %d пар из %d сопоставлены '
                 'по рисунку мнемоник, но у %d пар отличаются порты/константы; не найдено %d инстр.'
                 % (M['data'], M['found'], M['data'], M['notfound']))
        else:
            v = ('**смешанно**: найдено %d (%d с иными константами/портами), не найдено %d инстр. '
                 '(%.1f %% функции) — ручной разбор' % (M['found'], M['data'], M['notfound'],
                                                     100.0 * M['notfound'] / M['n']))
        L.append('- вердикт: ' + v)
        if m:
            diffs = [i for i in range(M['n'])
                     if i in m and pair_kind(bodies[r['fn']][i]['t'], B[m[i]]['t']) == 'data']
            if diffs:
                L.append('')
                L.append('Расхождения по данным (порты/константы/биты) — первые 30 из %d:' % len(diffs))
                L.append('')
                L.append('| # | сборка | эталон |')
                L.append('|---|---|---|')
                for i in diffs[:30]:
                    L.append('| %d | `0x%04X %s` | `0x%04X %s` |' % (
                        i, bodies[r['fn']][i]['a'], bodies[r['fn']][i]['t'],
                        B[m[i]]['a'], B[m[i]]['t']))
        L.append('')

    L.append('## 3. Участки эталона без соответствия в реконструкции (≥12 инстр.)')
    L.append('')
    if not gaps:
        L.append('Нет.')
    else:
        L.append('Всего %d участков, суммарно %d инстр.' % (len(gaps), sum(g[2] for g in gaps)))
        L.append('')
        L.append('| участок эталона | инстр. | начало |')
        L.append('|---|---|---|')
        for a0, a1, cnt, sample in gaps[:60]:
            L.append('| 0x%04X…0x%04X | %d | `%s` |' % (a0, a1, cnt, ' ; '.join(sample)))
    L.append('')
    with open(out_path, 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(L))
    print('report -> %s' % out_path)
    print('функций: %d (код прошивки %d), L1-покрытие %.1f%% (%d/%d)' % (
        len(rows), len(fw), itog, tot_f, tot_n))
    print('участков эталона без соответствия: %d (>=12 инстр.)' % len(gaps))
    for r in sorted(fw, key=lambda x: x['M']['notfound'], reverse=True):
        M = r['M']
        print('   %-22s n=%-5d found=%-5d (%.1f%%)  регистры %-4d адреса %-4d данные %-4d не найдено %-4d conf %.0f%% участков %d' % (
            r['fn'], M['n'], M['found'], 100.0 * M['found'] / M['n'], M['regs'], M['addr'],
            M['data'], M['notfound'], M['conf'], len(r['regions'])))


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--elf', required=True)
    ap.add_argument('--r', required=True)
    ap.add_argument('--out', required=True)
    ap.add_argument('--label', default='реконструкция')
    ap.add_argument('--ref-label', default='R (Arcelik ALASKA_V0_R6)')
    a = ap.parse_args()
    rundown(a.elf, a.r, a.label, a.ref_label, a.out)
