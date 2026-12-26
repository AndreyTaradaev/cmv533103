set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
break *0x1BD8
ignore 2 100
continue
echo === AFTER_100_HITS_OF_1BD8 ===\n
info breakpoints
break *0x7C8
ignore 3 100
continue
echo === AFTER_100_HITS_OF_7C8 ===\n
info breakpoints
detach
quit
