import re,sys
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
print('R rows',len(R),'C rows',len(C))
print('t      PINA4 | R0213 R0217 R00A0 R00A4 R00A8 R00AC R00B0 R00B4 | C a0(0148) a4(0144) h0 h1 h2 h3 h4 h5')
for i in range(0,16):
    t,io,bl=R[i]
    r013=u32(bl[5],0); r017=u32(bl[5],4)
    ra=u32(bl[0],0); ra4=u32(bl[0],4); ra8=u32(bl[0],8); rac=u32(bl[0],12)
    rb0=u32(bl[1],0); rb4=u32(bl[1],4)
    t2,io2,bl2=C[i]
    ca0=u32(bl2[3],4); ca4=u32(bl2[3],0)
    ch=[u32(bl2[3],8+4*j) for j in range(6)]
    print('%5.2f  %d | %5d %5d %5d %5d %5d %5d %5d %5d | %5d %5d %5d %5d %5d %5d %5d %5d'%(
        t,(io[9]>>4)&1,r013,r017,ra,ra4,ra8,rac,rb0,rb4,ca0,ca4,ch[0],ch[1],ch[2],ch[3],ch[4],ch[5]))
