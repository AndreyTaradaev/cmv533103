import sys

def hex_to_bin(path):
    mem = bytearray([0xFF] * 16384)  # ATmega16 Flash = 16 КБ
    with open(path, 'r', encoding='utf-8', errors='ignore') as f:
        for line in f:
            line = line.strip()
            if not line.startswith(':'):
                continue
            n = int(line[1:3], 16)
            addr = int(line[3:7], 16)
            typ = int(line[7:9], 16)
            if typ == 0:
                data = bytes.fromhex(line[9:9 + n * 2])
                mem[addr:addr + n] = data
            elif typ == 1:
                break
    return mem

if __name__ == '__main__':
    src = sys.argv[1] if len(sys.argv) > 1 else 'alaska _v0_r06.txt'
    dst = 'alaska_v0_r06.c'
    mem = hex_to_bin(src)
    with open(dst, 'w', encoding='utf-8') as f:
        f.write('#include <stdint.h>\n')
        f.write('#include <avr/pgmspace.h>\n\n')
        f.write('const uint8_t alaska_v0_r06_flash[16384] PROGMEM = {\n')
        for i in range(0, len(mem), 16):
            chunk = mem[i:i + 16]
            f.write('    ' + ', '.join(f'0x{b:02X}' for b in chunk) + ',\n')
        f.write('};\n')
    print('Готово:', dst)