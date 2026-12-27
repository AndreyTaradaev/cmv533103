# -*- coding: utf-8 -*-
"""p16: предзагрузка (засев) EEPROM в симуляторе R.

simavr не грузит EEPROM из ELF (нет PHDR), поэтому засеваем "изнутри":
перехватываем вызовы eeprom_write() в ветке инициализации R (0x10F8..0x1144)
и подменяем аргументы r16(адрес lo)/r17(адрес hi)/r18(данные).

Проверка: после засева R сам читает EEPROM и раскладывает по SRAM
(0x1148..0x11DC). Останавливаемся на 0x11DE и смотрим SRAM 0x00BD..0x00CE.
Это доказывает, что в EEPROM реально лежат нужные байты.

Только ASCII в выводе.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L

EE_WRITE = 0x2DCC          # void eeprom_write(addr r17:r16, data r18)
INIT_DONE = 0x11DE         # после раскладки EEPROM -> SRAM

# порядок записей в ветке "пусто" прошивки R (адрес, значение):
R_ORDER_ADDR = [0x4B, 0x19, 0x7F, 0x05, 0x41, 0x0F, 0x2D, 0x37]

# образы реальных EEPROM (только 8 используемых ячеек)
V83 = {0x05: 0x00, 0x0F: 0x14, 0x19: 0x00, 0x2D: 0x00,
       0x37: 0x00, 0x41: 0x02, 0x4B: 0x01, 0x7F: 0xAA}
S739 = {0x05: 0x01, 0x0F: 0x17, 0x19: 0x00, 0x2D: 0x00,
        0x37: 0x00, 0x41: 0x03, 0x4B: 0x00, 0x7F: 0xAA}
DEFAULT = {0x05: 0x00, 0x0F: 0x0D, 0x19: 0x00, 0x2D: 0x00,
           0x37: 0x00, 0x41: 0x02, 0x4B: 0x00, 0x7F: 0xAA}

# SRAM после загрузки: ячейка EEPROM -> SRAM-переменная
MAP = [
    (0x00BD, 'state_flags   (бит0<-eeprom0x19==1, бит1<-eeprom0x37 бит0)'),
    (0x00C0, 'sensor_status (бит1<-eeprom0x4B бит0, бит2<-по нему)'),
    (0x00C1, 'ff_temp_set   <-eeprom0x05'),
    (0x00C2, 'ff_temp_val   <-eeprom0x05'),
    (0x00C3, 'frz_temp_set  <-eeprom0x41'),
    (0x00C4, 'frz_temp_val  <-eeprom0x41'),
    (0x00CB, 'defrost_retry <-eeprom0x2D'),
    (0x00CC, 'cfg_val_19    <-eeprom0x19'),
    (0x00CD, 'defrost_cnt   <-eeprom0x0F'),
    (0x01A3, 'eeprom_magic  <-eeprom0x7F'),
]


def run(label, image, port=1234):
    sim = L.Sim(in_vcd=None, out_vcd=None, port=port, verbose=1,
                hexpath=L.HEX, logpath=os.path.join(L.RDIR, 'sim_%s.log' % label),
                wait=1.5)
    rows = {}
    try:
        g = L.Gdb(port=port, elf=L.ELF, wait=1.5)
        g.cmd('hbreak *0x%04x' % INIT_DONE)          # bp 1
        if image is not None:
            pairs = [(a, image[a]) for a in R_ORDER_ADDR]
            g.cmd('hbreak *0x%04x' % EE_WRITE)       # bp 2
            n = 0
            for a, v in pairs:
                out = g.cmd('continue', timeout=60)
                if 'Breakpoint 2' not in out:
                    break
                n += 1
                g.cmd('set $r16 = %d' % (a & 0xFF))
                g.cmd('set $r17 = %d' % ((a >> 8) & 0xFF))
                g.cmd('set $r18 = %d' % v)
            g.cmd('delete 2')
            print('%-8s: перехвачено записей eeprom_write: %d из 8' % (label, n))
        out = g.cmd('continue', timeout=120)
        if 'Breakpoint 1' not in out:
            print('%-8s: НЕ дошли до 0x%04X' % (label, INIT_DONE))
            g.quit()
            return None
        for addr, name in MAP:
            rows[addr] = g.dump(addr, 1)[0]
        g.quit()
    finally:
        sim.kill()

    print('%-8s: SRAM после инициализации (0x11DE)' % label)
    print('   %-8s %-6s  %s' % ('адрес', 'знач', 'переменная'))
    for addr, name in MAP:
        print('   0x%04X   0x%02X   %s' % (addr, rows[addr], name))
    print()
    return rows


def main():
    res = {}
    for i, (label, img) in enumerate([('base', None), ('V83', V83),
                                      ('s739', S739), ('dflt', DEFAULT)]):
        r = run(label, img, port=1234 + i)
        if r:
            res[label] = r
    if len(res) == 4:
        print('СВОДКА: SRAM-переменная по вариантам')
        print('   %-14s %6s %6s %6s %6s' % ('var', 'base', 'V83', 's739', 'dflt'))
        for addr, name in MAP:
            print('   %-14s %6s %6s %6s %6s'
                  % (name.split()[0], *['0x%02X' % res[k][addr] for k in
                                        ('base', 'V83', 's739', 'dflt')]))
        print()
        print('Ожидание: V83 -> 0x00C0=0x02, 0x00CD=0x14; s739 -> 0x00C1/0x00C2=0x01,'
              ' 0x00C3/0x00C4=0x03, 0x00CD=0x17; base -> как dflt')


main()
