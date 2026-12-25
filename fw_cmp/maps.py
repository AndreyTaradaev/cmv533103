# -*- coding: utf-8 -*-
import re, collections
D='d:/Users/andrey/AppData/Local/Temp/chatbox-sandbox/f1844ee0-435f-4bec-9b76-8ceaf146c92d/fw_cmp/'
ION={
0x04:'ADCL',0x05:'ADCH',0x06:'ADCSRA',0x07:'ADMUX',0x08:'ACSR',0x09:'UBRRL',0x0A:'UCSRB',
0x0B:'UCSRA',0x0C:'UDR',0x0D:'SPCR',0x0E:'SPSR',0x0F:'SPDR',0x10:'PIND',0x11:'DDRD',0x12:'PORTD',
0x13:'PINC',0x14:'DDRC',0x15:'PORTC',0x16:'PINB',0x17:'DDRB',0x18:'PORTB',0x19:'PINA',0x1A:'DDRA',
0x1B:'PORTA',0x1C:'EECR',0x1D:'EEDR',0x1E:'EEARL',0x1F:'EEARH',0x20:'UBRRH/UCSRC',0x21:'WDTCR',
0x22:'ASSR',0x23:'OCR2',0x24:'TCNT2',0x25:'TCCR2',0x26:'ICR1L',0x27:'ICR1H',0x28:'OCR1BL',
0x29:'OCR1BH',0x2A:'OCR1AL',0x2B:'OCR1AH',0x2C:'TCNT1L',0x2D:'TCNT1H',0x2E:'TCCR1B',0x2F:'TCCR1A',
0x30:'SFIOR',0x31:'OSCCAL',0x32:'TCNT0',0x33:'TCCR0',0x34:'MCUCSR',0x35:'MCUCR',0x36:'TWCR',
0x37:'SPMCR',0x38:'TIFR',0x39:'TIMSK',0x3A:'GIFR',0x3B:'GICR',0x3C:'OCR0',0x3D:'SPL',0x3E:'SPH',0x3F:'SREG'}

def parse(tag):
    ins=[]
    for line in open(D+'full_%s.txt'%tag,encoding='utf-8',errors='ignore'):
        m=re.match(r'^\s*([0-9a-f]+):\t.*?\t(.*)$', line.rstrip('\n'))
        if not m: continue
        ins.append((int(m.group(1),16), m.group(2).split(';')[0].strip()))
    return ins

def io_map(ins):
    d=collections.defaultdict(lambda: collections.Counter())
    for a,t in ins:
        m=re.match(r'(in|out|sbi|cbi|sbic|sbis)\b\s*(.*)', t)
        if not m: continue
        op=m.group(1); args=m.group(2)
        nums=re.findall(r'0x([0-9A-Fa-f]+)', args)
        if not nums: continue
        # для in/out: out A,r  -> первый 0x.. = A ; in r,A -> второй
        try:
            if op in ('in',): io=int(nums[-1],16)
            else: io=int(nums[0],16)
        except: continue
        d[io][op]+=1
    return d

def sram(ins):
    d=collections.Counter()
    for a,t in ins:
        m=re.match(r'(lds|sts)\b.*0x([0-9A-Fa-f]{4})', t)
        if m:
            d[int(m.group(2),16)]+=1
    return d

R=parse('R'); B=parse('B')
ioR=io_map(R); ioB=io_map(B)

print('===== КАРТА I/O (in/out/sbi/cbi/sbic/sbis) =====')
allio=sorted(set(ioR)|set(ioB))
print('%-6s %-12s %-22s %-22s'%('IO','name','R (ops)','B (ops)'))
for io in allio:
    def fmt(c): return ' '.join('%s%d'%(k,v) for k,v in sorted(c.items()))
    print('0x%02X   %-12s %-22s %-22s'%(io, ION.get(io,'?'), fmt(ioR.get(io,{})), fmt(ioB.get(io,{}))))

print()
print('===== SRAM lds/sts: сравнение диапазонов =====')
sR=sram(R); sB=sram(B)
print('R: адресов %d, диапазон 0x%04X..0x%04X'%(len(sR),min(sR),max(sR)))
print('B: адресов %d, диапазон 0x%04X..0x%04X'%(len(sB),min(sB),max(sB)))
onlyR=sorted(set(sR)-set(sB)); onlyB=sorted(set(sB)-set(sR))
print('только в R (%d):'%len(onlyR), ' '.join('%04X'%x for x in onlyR[:60]))
print('только в B (%d):'%len(onlyB), ' '.join('%04X'%x for x in onlyB[:60]))
