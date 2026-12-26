set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 1000
continue
echo === R_1000 ===\n
x/1xb 0x8001f3
x/1xb 0x8001f2
x/1xb 0x8001cf
x/1xb 0x8001c2
x/1xb 0x8000c0
x/1xb 0x8000c1
x/1xb 0x8000c2
x/1xb 0x8000c4
x/1xb 0x8000cc
x/1xb 0x800221
x/1xb 0x8001f4
x/1xb 0x8001f5
x/1xb 0x8000bf
x/1xb 0x8000bd
x/1xb 0x8000bc
x/1xb 0x8000b8
x/1xb 0x8000b9
x/1xb 0x8000c9
x/8xb 0x8000d7
x/56xb 0x800020
continue
ignore 1 2000
continue
echo === R_3100 ===\n
x/1xb 0x8001cf
x/1xb 0x8001c2
x/1xb 0x8000c0
x/1xb 0x8000bd
x/1xb 0x8000bc
x/1xb 0x8000c2
x/1xb 0x8000c4
x/8xb 0x8000d7
detach
quit
