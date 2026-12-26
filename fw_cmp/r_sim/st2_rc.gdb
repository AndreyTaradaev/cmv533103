set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break *0xae6
ignore 1 99
continue
echo == 1 ==

x/8xb 0x80011f
x/8xb 0x800104
x/3xb 0x80009b
x/2xb 0x8000bd
x/1xb 0x8000da
continue
echo == 2 ==

x/8xb 0x80011f
x/8xb 0x800104
x/3xb 0x80009b
x/2xb 0x8000bd
x/1xb 0x8000da
continue
echo == 3 ==

x/8xb 0x80011f
x/8xb 0x800104
x/3xb 0x80009b
x/2xb 0x8000bd
x/1xb 0x8000da
detach
quit
