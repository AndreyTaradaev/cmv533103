set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
info all-registers
p/x $pc
