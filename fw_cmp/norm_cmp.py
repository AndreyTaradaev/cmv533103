# -*- coding: utf-8 -*-
import re, difflib
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def parse(tag):
    ins=[]
    for line in open(D+'full_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        m=re.match(r'^\s*([0-9a-f]+):\t.*?\t(.*)$', line.rstrip('\n'))
        if not m: continue
        ins.append(m.group(2).split(';')[0].strip())
    return ins
R=parse('R')
for tag in ('B','D'):
    O=parse(tag)
    # 1) только мнемоники
    mn=lambda L:[x.split()[0] for x in L if x.split()]
    # 2) мнемоника + операнды с заменой чисел на #
    norm=lambda L:[re.sub(r'0x[0-9A-Fa-f]+|\b\d+\b','#',x) for x in L]
    print('%s: инструкций R=%d  %s=%d'%(tag,len(R),tag,len(O)))
    print('   мнемоники          : %.1f%%'%(100*difflib.SequenceMatcher(None,mn(R),mn(O),autojunk=False).ratio()))
    print('   мнем+операнды(#)   : %.1f%%'%(100*difflib.SequenceMatcher(None,norm(R),norm(O),autojunk=False).ratio()))
    print('   как есть (текст)   : %.1f%%'%(100*difflib.SequenceMatcher(None,R,O,autojunk=False).ratio()))
