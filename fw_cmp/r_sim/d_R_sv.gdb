set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 500
continue
set {unsigned char}0x8000c0 = 0x06
set {unsigned char}0x8001c2 = 0x0b
echo === R_FORCED ===\n
x/1xb 0x8000c0
x/1xb 0x8001c2
continue
ignore 1 400
continue
echo === R_T900 ===\n
x/1xb 0x8000c0
x/1xb 0x8001c2
continue
ignore 1 600
continue
echo === R_T1500 ===\n
x/1xb 0x8000c0
x/1xb 0x8001c2
detach
quit
