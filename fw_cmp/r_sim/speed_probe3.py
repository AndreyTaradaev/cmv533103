import subprocess, time, threading

SIM = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\bin\simavr.exe'
GDB = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\avr-gdb.exe'
WD  = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
ELF = 'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf'
HEX = 'fw_cmp/r_sim/R_wrap.hex'
N = 50000

sim = subprocess.Popen([SIM, '-m', 'atmega16', '-f', '4000000', '-g', '1234', HEX],
                       cwd=WD, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
time.sleep(1.5)
gdb = subprocess.Popen([GDB, '-q'], cwd=WD, stdin=subprocess.PIPE,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, bufsize=1)
out = []
threading.Thread(target=lambda: [out.append(l) for l in gdb.stdout], daemon=True).start()
def send(c): gdb.stdin.write(c + '\n'); gdb.stdin.flush()

send('set confirm off'); send('set pagination off'); send('set height 0'); send('set width 0')
send('file ' + ELF); send('target remote :1234'); time.sleep(1.0)
send('hbreak *0x385C')
send('ignore 1 %d' % N)
send('continue'); time.sleep(0.5)
send('x/6ub 0x8001a5')
time.sleep(0.8); t0 = time.time()
send('ignore 1 %d' % N)
send('continue'); time.sleep(0.5)
send('x/6ub 0x8001a5')
time.sleep(0.8); t1 = time.time()
send('detach'); time.sleep(0.3); send('quit'); time.sleep(0.5)
gdb.kill(); sim.kill()
print('WALL_2ND_HALF=%.2f (for %d ISR @0x385C)' % (t1 - t0, N))
print(''.join(out))
