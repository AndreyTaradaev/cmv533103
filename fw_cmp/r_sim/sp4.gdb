set confirm off
set pagination off
set height 0
set width 0
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
hbreak *0x385C
ignore 1 40000
continue
printf "A5=%d A6=%d A7=%d A8=%d B8=%d C9=%d\n", *(unsigned char*)0x8001a5, *(unsigned char*)0x8001a6, *(unsigned char*)0x8001a7, *(unsigned char*)0x8001a8, *(unsigned char*)0x8000b8, *(unsigned char*)0x8000c9
detach
quit
