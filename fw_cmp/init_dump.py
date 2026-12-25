# -*- coding: utf-8 -*-
import re
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def parse(tag):
    ins=[]
    for line in open(D+'full_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        m=re.match(r'^\s*([0-9a-f]+):\t(.*?)\t(.*)$', line.rstrip('\n'))
        if not m: continue
        ins.append((int(m.group(1),16), m.group(2).strip(), m.group(3).split(';')[0].strip()))
    return ins
def show(tag,a0,a1):
    print('----- %s  0x%04X..0x%04X -----'%(tag,a0,a1))
    for a,b,t in parse(tag):
        if a0<=a<a1: print('  %04X  %-12s %s'%(a,b,t))
def dump(tag,base,n):
    d=open(D+tag+'.bin','rb').read()
    print('%s @0x%04X:'%(tag,base))
    for i in range(0,n,16):
        print('  %04X  '%(base+i)+' '.join('%02X'%x for x in d[base+i:base+i+16]))
for t in ('R','B','D'):
    dump(t, {'R':0x3AE0,'B':0x3B04,'D':0x3AE8}[t], 0xE8)
    print()
print('############ код инициализации ############')
for t,off in (('R',0x3A22),('B',0x3A44),('D',0x3A28)):
    show(t,off,off+0x60)
