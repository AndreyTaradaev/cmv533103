# -*- coding: utf-8 -*-
# Построчный diff дизассемблеров R vs B и R vs D (участок 0x2600-0x2C00)
import re, difflib, os
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'

def parse(tag):
    out=[]
    for line in open(D+'dis_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        line=line.rstrip('\n')
        m=re.match(r'^\s*([0-9a-f]+):\t.*?\t(.*)$', line)
        if not m: continue
        addr=int(m.group(1),16)
        instr=m.group(2).split(';')[0].strip()
        out.append((addr,instr))
    return out

R=parse('R')
for other in ('B','D'):
    O=parse(other)
    rtext=[t for _,t in R]; otext=[t for _,t in O]
    sm=difflib.SequenceMatcher(None,rtext,otext,autojunk=False)
    print('############  R  ->  %s  ############'%other)
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag=='equal': continue
        print('--- [%s]  R[0x%04X..0x%04X] %d инстр  <->  %s[0x%04X..0x%04X] %d инстр'%(
            tag, R[i1][0] if i1<len(R) else -1, R[i2-1][0] if i2>0 else -1, i2-i1,
            other, O[j1][0] if j1<len(O) else -1, O[j2-1][0] if j2>0 else -1, j2-j1))
    print()
