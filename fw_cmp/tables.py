# -*- coding: utf-8 -*-
import re
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def load(tag): return open(D+tag+'.bin','rb').read()

def find_all(data, pat):
    out=[]; i=0
    while True:
        j=data.find(pat,i)
        if j<0: break
        out.append(j); i=j+1
    return out

pats={
 'MK-лесенка A1 49 42 3E 3A': bytes([0x49,0x42,0x3E,0x3A]),
 'MK-лесенка A2 48 41 3D 39': bytes([0x48,0x41,0x3D,0x39]),
 'ХК-лесенка B1 9B 95 90 89': bytes([0x9B,0x95,0x90,0x89]),
 'ХК-лесенка B2 99 93 8E 87': bytes([0x99,0x93,0x8E,0x87]),
 'disp_seg 1F1F1E1F1F1F1F1F1A': bytes([0x1F,0x1F,0x1E,0x1F,0x1F,0x1F,0x1F,0x1F,0x1A]),
}
for tag in ('R','B','D'):
    data=load(tag)
    print('=== %s ==='%tag)
    for name,p in pats.items():
        hits=find_all(data,p)
        print('  %-28s -> %s'%(name, ' '.join('%04X'%h for h in hits) if hits else 'нет'))
    print()

# Блок инициализации SRAM: в R он 0x3AE0..0x3BC8 (233 Б). Найдём похожий блок в B:
R=load('R'); B=load('B')
print('=== R блок инициализации SRAM 0x3AE0..0x3BC8 (первые 64 Б) ===')
print(' '.join('%02X'%b for b in R[0x3AE0:0x3AE0+64]))
# искать первый десяток байт этого блока в B
seed=R[0x3AE0:0x3AE0+16]
print('поиск начала блока R(0x3AE0..) в B:', ['%04X'%h for h in find_all(B,seed)] or 'нет')
# найдём в B самый длинный общий кусок
for off in range(len(R)-0x3AE0):
    pass
