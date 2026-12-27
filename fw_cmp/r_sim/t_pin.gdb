set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break __vector_4
ignore 1 500
continue
echo === PIND/state ===\n
x/1xb 0x800030
x/1xb 0x800032
detach
quit
