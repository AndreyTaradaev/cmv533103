import subprocess, time, threading, sys, os

SIM = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\bin\simavr.exe'
GDB = r'D:\Users\andrey\AppData\Local\Arduino15\packages\MiniCore\tools\avrocd-tools\1.1.2\avr-gdb.exe'
WD  = r'd:\Users\andrey\Documents\Arduino\avrdudeprog33\12'
ELF = 'd:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf'
HEX = 'fw_cmp/r_sim/R_wrap.hex'

WINDOW = 20.0

sim = subprocess.Popen([SIM, '-m', 'atmega16', '-f', '4000000', '-g', '1234', HEX],
                       cwd=WD, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
time.sleep(1.5)

gdb = subprocess.Popen([GDB, '-q'], cwd=WD, stdin=subprocess.PIPE,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, bufsize=1)
out = []
def drain():
    for line in gdb.stdout:
        out.append(line)
threading.Thread(target=drain, daemon=True).start()

def send(cmd):
    gdb.stdin.write(cmd + '\n'); gdb.stdin.flush()

send('set confirm off'); send('set pagination off'); send('set height 0'); send('set width 0')
send('file ' + ELF)
send('target remote :1234')
time.sleep(1.0)
send('continue&')
t0 = time.time()
time.sleep(WINDOW)
send('interrupt')
time.sleep(1.5)
send('x/6ub 0x8001a5')
time.sleep(1.0)
send('detach'); time.sleep(0.5); send('quit')
t1 = time.time()
time.sleep(1.0)

gdb.kill(); sim.kill()
print('WINDOW_WALL=%.2f' % (t1 - t0))
print(''.join(out[-40:]))
