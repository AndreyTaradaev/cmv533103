# -*- coding: utf-8 -*-
import os
BASE='d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/'
OUT='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
def hex_to_bin(path):
    mem=bytearray([0xFF]*16384)
    for line in open(path,'r',encoding='utf-8',errors='ignore'):
        line=line.strip()
        if not line.startswith(':'): continue
        n=int(line[1:3],16); addr=int(line[3:7],16); typ=int(line[7:9],16)
        if typ==0: mem[addr:addr+n]=bytes.fromhex(line[9:9+n*2])
        elif typ==1: break
    return bytes(mem)
jobs=[('R','Arcelik ALASKA_V0_R6.bin'),
      ('B','s_30-06-24-11_7397110002_SN_328220_S/Atmega16L/Flash.hex'),
      ('D','BEKO_Alaska V8.3_PN 4924000100/BEKO_Alaska_V8.3.hex'),
      ('A','s_02-10-24-21_Alacka_v6/hex flash 4326994900.hex'),
      ('C','Alaska/neo.hex')]
for tag,rel in jobs:
    p=BASE+rel
    data = open(p,'rb').read() if p.lower().endswith('.bin') else hex_to_bin(p)
    data=(data+b'\xFF'*16384)[:16384]
    open(OUT+tag+'.bin','wb').write(data)
    print(tag,'->',OUT+tag+'.bin',len(data),'Б')
