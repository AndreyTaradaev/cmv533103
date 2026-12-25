# -*- coding: utf-8 -*-
import re
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def parse(tag):
    ins=[]
    for line in open(D+'full_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        m=re.match(r'^\s*([0-9a-f]+):\t(.*?)\t(.*)$', line.rstrip('\n'))
        if not m: continue
        ins.append((int(m.group(1),16), m.group(3).split(';')[0].strip()))
    return ins
def region(tag,a0,a1):
    out=['===== %s  0x%04X-0x%04X ====='%(tag,a0,a1)]
    for a,t in parse(tag):
        if a0<=a<a1:
            out.append('  %04X  %s'%(a,t))
    return '\n'.join(out)
open(D+'reg_R.txt','w',encoding='utf-8').write(region('R',0x26BE,0x2BB0))
open(D+'reg_B.txt','w',encoding='utf-8').write(region('B',0x26A2,0x2B94))
print('готово, размер reg_R/reg_B')
import os
print(os.path.getsize(D+'reg_R.txt'), os.path.getsize(D+'reg_B.txt'))
