set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
hbreak *0x385C
ignore 1 20000
continue
echo SPEED_DONE
detach
quit
