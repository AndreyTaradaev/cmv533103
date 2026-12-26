set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break *0x494
continue
echo HIT 1\\n
x/2xb 0x8000af
continue
echo HIT 2\\n
x/2xb 0x8000af
continue
echo HIT 3\\n
x/2xb 0x8000af
continue
echo HIT 4\\n
x/2xb 0x8000af
continue
echo HIT 5\\n
x/2xb 0x8000af
continue
echo HIT 6\\n
x/2xb 0x8000af
continue
echo HIT 7\\n
x/2xb 0x8000af
continue
echo HIT 8\\n
x/2xb 0x8000af
x/8xb 0x800104
detach
quit
