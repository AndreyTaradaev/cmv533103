set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x10E8
continue
printf "PC=%#x`n", $pc
x/56xb 0x800020
x/12xb 0x8000d0
detach
quit
