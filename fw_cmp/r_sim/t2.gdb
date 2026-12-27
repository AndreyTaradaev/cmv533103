set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
info registers pc
x/1xb 0x800030
set {unsigned char}0x800032 = 0xFF
x/1xb 0x800030
set {unsigned char}0x800031 = 0x62
x/1xb 0x800031
detach
quit
