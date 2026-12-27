set confirm off
set pagination off
set remotetimeout 10
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
hbreak *0x0892
continue
echo === INIT-END ===\n
x/1xb 0x800030
set {unsigned char}0x800032 = 0xFF
echo --- PORTD=FF, PIND: \n
x/1xb 0x800030
set {unsigned char}0x800032 = 0x00
echo --- PORTD=00, PIND: \n
x/1xb 0x800030
echo --- state 0x00C0: \n
x/1xb 0x8000C0
set {unsigned char}0x8000C0 = 0x06
echo --- after write 0x00C0=06: \n
x/1xb 0x8000C0
detach
quit
