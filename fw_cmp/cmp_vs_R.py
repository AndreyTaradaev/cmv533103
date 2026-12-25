# -*- coding: utf-8 -*-
# Сравнение каждой скачанной прошивки с эталонной R = Arcelik ALASKA_V0_R6.bin
import os

BASE = 'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/'

R_PATH = BASE + 'Arcelik ALASKA_V0_R6.bin'

OTHERS = [
    ('A', 'Alaska v6',        BASE + 's_02-10-24-21_Alacka_v6/hex flash 4326994900.hex'),
    ('B', '7397110002',       BASE + 's_30-06-24-11_7397110002_SN_328220_S/Atmega16L/Flash.hex'),
    ('C', 'neo',              BASE + 'Alaska/neo.hex'),
    ('D', 'BEKO Alaska V8.3', BASE + 'BEKO_Alaska V8.3_PN 4924000100/BEKO_Alaska_V8.3.hex'),
]

SIZE = 16384

def load_hex(path):
    mem = bytearray([0xFF] * SIZE)
    with open(path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line.startswith(':'):
                continue
            n    = int(line[1:3], 16)
            addr = int(line[3:7], 16)
            typ  = int(line[7:9], 16)
            if typ == 0:
                data = bytes.fromhex(line[9:9 + n * 2])
                mem[addr:addr + n] = data
            elif typ == 1:
                break
    return bytes(mem)

def load_any(path):
    if path.lower().endswith('.bin'):
        with open(path, 'rb') as f:
            d = f.read()
        return (d + b'\xFF' * SIZE)[:SIZE]
    return load_hex(path)

def code_end(mem):
    e = SIZE
    while e > 0 and mem[e-1] == 0xFF:
        e -= 1
    return e

def entry(mem):
    w = mem[0] | (mem[1] << 8)          # первый jmp
    op = (w >> 12) & 0xF
    if op == 0xC:                        # jmp (2 слова, 22-бит смещение)
        w2 = mem[2] | (mem[3] << 8)
        k = (((w & 0x01F0) >> 4) << 16) | (w2 & 0xFFFF)
        return k * 2, w
    return None, w

def diff_blocks(a, b, word=2):
    """Непрерывные блоки различающихся 16-битных слов."""
    blocks = []
    n = SIZE // 2
    i = 0
    while i < n:
        wa = a[i*2:i*2+2]
        wb = b[i*2:i*2+2]
        if wa != wb:
            j = i
            while j < n and a[j*2:j*2+2] != b[j*2:j*2+2]:
                j += 1
            blocks.append((i*2, j - i))
            i = j
        else:
            i += 1
    return blocks

R = load_any(R_PATH)

def hexs(x):
    return '%04X' % x

print('=== ЭТАЛОН R: Arcelik ALASKA_V0_R6.bin ===')
eR, wR = entry(R)
print('  код 0x0000-0x%04X (%d Б), entry=0x%04X (word0=0x%04X), OSCCAL@0x3FF0=0x%02X'
      % (code_end(R), code_end(R), eR if eR else -1, wR, R[0x3FF0]))
print()

summary = []
for tag, name, path in OTHERS:
    M = load_any(path)
    eM, wM = entry(M)

    n_words = SIZE // 2
    same_words = 0
    for i in range(n_words):
        if M[i*2:i*2+2] == R[i*2:i*2+2]:
            same_words += 1
    pct = 100.0 * same_words / n_words

    same_bytes = sum(1 for i in range(SIZE) if M[i] == R[i])
    pct_b = 100.0 * same_bytes / SIZE

    blocks = diff_blocks(M, R)
    # крупнейшие блоки
    big = sorted(blocks, key=lambda t: -t[1])[:6]
    total_diff_words = sum(l for _, l in blocks)

    print('--- %s (%s) vs R ---' % (tag, name))
    print('  %s' % os.path.basename(path))
    print('  код 0x0000-0x%04X (%d Б), entry=0x%04X (word0=0x%04X), OSCCAL@0x3FF0=0x%02X'
          % (code_end(M), code_end(M), eM if eM else -1, wM, M[0x3FF0]))
    print('  совпадение слов:  %d/%d = %.1f%%   (байт: %.1f%%)'
          % (same_words, n_words, pct, pct_b))
    print('  участков различия: %d, всего разл. слов: %d' % (len(blocks), total_diff_words))
    print('  крупнейшие отличия (адрес B / длина слов):')
    for addr, ln in big:
        print('      0x%04X : %d слов' % (addr, ln))
    print()

    summary.append((tag, name, pct, pct_b, len(blocks), total_diff_words))

print('=== ИТОГ (совпадение с R по 16-битным словам) ===')
for tag, name, pct, pct_b, nb, td in sorted(summary, key=lambda s: -s[2]):
    print('  %s (%s): %.1f%% слов, участков %d' % (tag, name, pct, nb))
