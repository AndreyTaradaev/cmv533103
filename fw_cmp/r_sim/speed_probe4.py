import subprocess, time

SIM = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\bin\simavr.exe'
GDB = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\avr-gdb.exe'
WD  = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
ELF = 'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf'
HEX = 'fw_cmp/r_sim/R_wrap.hex'
N = 40000

script = (
    'set confirm off\nset pagination off\nset height 0\nset width 0\n'
    'file ' + ELF + '\n'
    'target remote :1234\n'
    'hbreak *0x385C\n'
    'ignore 1 %d\n' % N +
    'continue\n'
    'printf "A5=%d A6=%d A7=%d A8=%d B8=%d C9=%d\\n", *(unsigned char*)0x8001a5, *(unsigned char*)0x8001a6, *(unsigned char*)0x8001a7, *(unsigned char*)0x8001a8, *(unsigned char*)0x8000b8, *(unsigned char*)0x8000c9\n'
    'detach\nquit\n'
)
with open(WD + r'\fw_cmp\r_sim\sp4.gdb', 'w') as f:
    f.write(script)

sim = subprocess.Popen([SIM, '-m', 'atmega16', '-f', '4000000', '-g', '1234', HEX],
                       cwd=WD, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
time.sleep(1.5)
t0 = time.time()
r = subprocess.run([GDB, '-q', '-batch', '-x', 'fw_cmp/r_sim/sp4.gdb'],
                   cwd=WD, capture_output=True, text=True)
t1 = time.time()
sim.kill()
print('GDB_WALL=%.2f (incl startup)' % (t1 - t0))
print(r.stdout)
print(r.stderr)
