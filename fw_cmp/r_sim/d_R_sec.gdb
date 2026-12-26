set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x306C
ignore 1 500
continue
echo === R_T500 ===\n
x/1xb 0x8001a7
x/1xb 0x8001a8
x/1xb 0x8000c9
continue
ignore 1 1000
continue
echo === R_T1500 ===\n
x/1xb 0x8001a7
x/1xb 0x8001a8
x/1xb 0x8000c9
continue
ignore 1 1000
continue
echo === R_T2500 ===\n
x/1xb 0x8001a7
x/1xb 0x8001a8
x/1xb 0x8000c9
continue
ignore 1 1000
continue
echo === R_T3500 ===\n
x/1xb 0x8001a7
x/1xb 0x8001a8
x/1xb 0x8000c9
continue
ignore 1 5000
continue
echo === R_T8500 ===\n
x/1xb 0x8001a7
x/1xb 0x8001a8
x/1xb 0x8000c9
detach
quit
