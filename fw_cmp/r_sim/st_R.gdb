set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x385c
ignore 1 99
continue
echo == 1 ==

x/8xb 0x8000bc
x/2xb 0x8000d7
x/1xb 0x80021f
x/1xb 0x8001bc
x/1xb 0x8001eb
continue
echo == 2 ==

x/8xb 0x8000bc
x/2xb 0x8000d7
x/1xb 0x80021f
x/1xb 0x8001bc
x/1xb 0x8001eb
continue
echo == 3 ==

x/8xb 0x8000bc
x/2xb 0x8000d7
x/1xb 0x80021f
x/1xb 0x8001bc
x/1xb 0x8001eb
detach
quit
