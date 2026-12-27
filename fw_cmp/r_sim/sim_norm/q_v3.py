import re
def load(p):
    rows=[]
    for ln in open(p,encoding='utf-8'):
        m=re.match(r'\s*(\d+)\s+([\d.]+)\s*\|(.*)$',ln)
        if not m: continue
        t=float(m.group(2)); parts=[x.strip() for x in m.group(3).split('|')]
        io=[int(v,16) for v in parts[0].split()]
        blocks=[[int(v,16) for v in b.split()] for b in parts[1:]]
        rows.append((t,io,blocks))
    return rows
def u32(b,o): return int.from_bytes(bytes(b[o:o+4]),'little')
R=load('p19_btn_R.txt'); C=load('p19_btn_recon.txt')
for i in range(16,50):
    t,io,bl=R[i]; t2,io2,bl2=C[i]
    ra=u32(bl[0],0); ra4=u32(bl[0],4); ra8=u32(bl[0],8); rac=u32(bl[0],12)
    ch=[u32(bl2[3],8+4*j) for j in range(6)]
    print('%5.2f PINA4=%d | R %4d %4d %4d %4d | C %4d %4d %4d %4d | d %+d %+d %+d %+d'%(
      t,(io[9]>>4)&1,ra,ra4,ra8,rac,ch[0],ch[1],ch[2],ch[3],
      ch[0]-ra,ch[1]-ra4,ch[2]-ra8,ch[3]-rac))