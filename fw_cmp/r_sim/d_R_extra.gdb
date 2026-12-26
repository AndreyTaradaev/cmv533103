set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 1000
continue
echo === R_1000_EXTRA ===\n
x/1xb 0x8000be
x/1xb 0x8000d1
x/1xb 0x8001f4
x/1xb 0x8001f5
x/1xb 0x8001bc
x/1xb 0x8000c3
continue
ignore 1 2000
continue
echo === R_3100_EXTRA ===\n
x/1xb 0x8000be
x/1xb 0x8000d1
x/1xb 0x8001f4
x/1xb 0x8001f5
x/1xb 0x8001bc
x/1xb 0x8000c3
detach
quit
