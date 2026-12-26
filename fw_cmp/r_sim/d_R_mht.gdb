set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 500
continue
set {unsigned char}0x8000c0 = 0x06
echo === R_SET_C0_06 ===\n
x/1xb 0x8000c0
x/1xb 0x8001c2
continue
ignore 1 1000
continue
echo === R_AFTER_1000 ===\n
x/1xb 0x8001c2
x/1xb 0x8000c0
continue
ignore 1 1000
continue
echo === R_AFTER_2000 ===\n
x/1xb 0x8001c2
x/1xb 0x8000c0
continue
ignore 1 2000
continue
echo === R_AFTER_4000 ===\n
x/1xb 0x8001c2
x/1xb 0x8000c0
detach
quit
