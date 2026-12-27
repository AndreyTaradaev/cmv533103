# -*- coding: utf-8 -*-
"""p15: можно ли ПРЕДЗАГРУЗИТЬ EEPROM в simavr?

Метод: собираем ELF из hex R6 и добавляем секцию .eeprom (адрес 0x810000) с
образом реального EEPROM (BEKO Alaska V8.3, ячейка 0x7F = 0xAA).
Прошивка R в ветке инициализации читает eeprom(0x7F): если там НЕ 0xAA —
уходит в ветку "пусто" (0x10F8) и пишет заводские значения.
Значит: загрузка EEPROM удалась <=> ветка 0x10F8 НЕ выполняется.

Только ASCII в выводе.
"""
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import librn as L

EEDIR = os.path.join(L.ROOT, 'fw_cmp', 'eep_sim')
BRANCH_EMPTY = 0x10F8          # ветка "EEPROM пуст" (magic != 0xAA)
EE_WRITE = 0x2DCC              # eeprom_write() в R


def probe(elfrel, label, seconds=6.0, port=1234):
    logp = os.path.join(EEDIR, 'sim_%s.log' % label)
    sim = L.Sim(in_vcd=None, out_vcd=None, port=port, verbose=1,
                hexpath=elfrel, logpath=logp, wait=1.5)
    try:
        if not sim.alive():
            print('%-10s: simavr УПАЛ сразу' % label)
            print('   log:', sim.log()[:300].replace('\n', ' | '))
            return None
        g = L.Gdb(port=port, elf=elfrel, wait=1.5)
        g.cmd('hbreak *0x%04x' % BRANCH_EMPTY)
        g.cmd('hbreak *0x%04x' % EE_WRITE)
        g.send('continue')
        time.sleep(seconds)
        g.interrupt(0.8)
        out = g.cmd('info registers pc')
        pc = None
        for line in out.splitlines():
            if 'pc' in line:
                for tok in line.replace('pc', ' ').split():
                    if tok.startswith('0x'):
                        pc = int(tok, 16)
                        break
        st = 'STOP pc=0x%04x' % (pc if pc is not None else -1)
        if pc == BRANCH_EMPTY:
            verdict = 'ветка ПУСТО выполнена -> EEPROM НЕ загружен'
        elif pc == EE_WRITE:
            verdict = 'вызов eeprom_write -> EEPROM НЕ загружен'
        elif pc is None:
            verdict = '? не смог разобрать PC'
        else:
            verdict = 'в ветку ПУСТО не зашли -> EEPROM ЗАГРУЖЕН'
        print('%-10s: %s | %s' % (label, st, verdict))
        g.quit()
        return pc
    finally:
        sim.kill()


def main():
    os.makedirs(EEDIR, exist_ok=True)
    cases = [
        ('R6.elf', 'R6.elf (без EEPROM)'),
        ('R6_ee.elf', 'R6_ee.elf (+.eeprom=0xAA)'),
    ]
    for idx, (rel, label) in enumerate(cases):
        p = os.path.join(EEDIR, rel)
        if not os.path.exists(p):
            print('!! нет %s' % p)
            continue
        rel_from_root = os.path.relpath(p, L.ROOT).replace('\\', '/')
        probe(rel_from_root, label.split()[0], port=1234 + idx)


main()
