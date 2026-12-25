# -*- coding: utf-8 -*-
import difflib
BASE='d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/'
def load_hex(path):
    mem=bytearray([0xFF]*16384)
    for line in open(path,'r',encoding='utf-8',errors='ignore'):
        line=line.strip()
        if not line.startswith(':'): continue
        n=int(line[1:3],16); addr=int(line[3:7],16); typ=int(line[7:9],16)
        if typ==0: mem[addr:addr+n]=bytes.fromhex(line[9:9+n*2])
        elif typ==1: break
    return bytes(mem)
def load_any(p):
    if p.lower().endswith('.bin'): return (open(p,'rb').read()+b'\xFF'*16384)[:16384]
    return load_hex(p)
R=load_any(BASE+'Arcelik ALASKA_V0_R6.bin')
ITEMS=[('B 7397110002',BASE+'s_30-06-24-11_7397110002_SN_328220_S/Atmega16L/Flash.hex'),
       ('D BEKO V8.3',BASE+'BEKO_Alaska V8.3_PN 4924000100/BEKO_Alaska_V8.3.hex')]
for name,p in ITEMS:
    M=load_any(p)
    sm=difflib.SequenceMatcher(None,M,R,autojunk=False)
    ops=[o for o in sm.get_opcodes() if o[0]!='equal']
    # размер изменённого участка = max(len M, len R) в блоке
    ops2=sorted(ops,key=lambda o:-max(o[2]-o[1],o[4]-o[3]))
    print('=== %s vs R ===  всего правок: %d, ratio=%.1f%%'%(name,len(ops),sm.ratio()*100))
    print('  топ-12 участков (адрес в %s : удал/добавл/замена байт):'%name)
    for tag,i1,i2,j1,j2 in ops2[:12]:
        kind={'replace':'замена','delete':'удалено','insert':'добавлено'}[tag]
        print('   0x%04X  %-9s  B:%d Б  R:%d Б'%(i1,kind,i2-i1,j2-j1))
    print()
# быстрый контроль B<->D
B=load_any(ITEMS[0][1]); D=load_any(ITEMS[1][1])
print('B<->D ratio = %.1f%%'%(difflib.SequenceMatcher(None,B,D,autojunk=False).ratio()*100))
A=load_any(BASE+'s_02-10-24-21_Alacka_v6/hex flash 4326994900.hex')
C=load_any(BASE+'Alaska/neo.hex')
print('A<->C ratio = %.1f%%'%(difflib.SequenceMatcher(None,A,C,autojunk=False).ratio()*100))
