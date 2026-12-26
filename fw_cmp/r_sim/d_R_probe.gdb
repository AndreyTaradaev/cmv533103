set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 10
continue
echo === R_PROBE ===\n
p/x $pc
x/1xb 0x8001f3
x/1xb 0x8001cf
x/1xb 0x8001c2
x/1xb 0x8000c0
x/1xb 0x8000c1
x/56xb 0x800020
detach
quit
