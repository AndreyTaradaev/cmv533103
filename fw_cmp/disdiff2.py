# -*- coding: utf-8 -*-
import re, difflib
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def parse(tag):
    out=[]
    for line in open(D+'dis_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        m=re.match(r'^\s*([0-9a-f]+):\t.*?\t(.*)$', line.rstrip('\n'))
        if not m: continue
        out.append((int(m.group(1),16), m.group(2).split(';')[0].strip()))
    return out
R=parse('R')
for other in ('B','D'):
    O=parse(other)
    sm=difflib.SequenceMatcher(None,[t for _,t in R],[t for _,t in O],autojunk=False)
    print('############  R  ->  %s  ############'%other)
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag=='equal': continue
        print('=== [%s] R@0x%04X (%d) <-> %s@0x%04X (%d)'%(
            tag, R[i1][0] if i1<len(R) else -1, i2-i1,
            other, O[j1][0] if j1<len(O) else -1, j2-j1))
        for k in range(i1,min(i2,i1+40)):
            print('   R  %04X  %s'%(R[k][0],R[k][1]))
        for k in range(j1,min(j2,j1+40)):
            print('   %s  %04X  %s'%(other,O[k][0],O[k][1]))
    print()
