set confirm off
set pagination off
set height 0
set width 0
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
continue&
shell powershell -NoProfile -Command "Start-Sleep -Seconds 20"
interrupt
x/4ub 0x8001a5
echo ASYNC_DONE
detach
quit
