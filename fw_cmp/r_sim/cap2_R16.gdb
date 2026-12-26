set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0x385c
ignore 1 99
continue
echo --1--\\n
x/10xb 0x800209
continue
echo --2--\\n
x/10xb 0x800209
continue
echo --3--\\n
x/10xb 0x800209
continue
echo --4--\\n
x/10xb 0x800209
continue
echo --5--\\n
x/10xb 0x800209
continue
echo --6--\\n
x/10xb 0x800209
continue
echo --7--\\n
x/10xb 0x800209
continue
echo --8--\\n
x/10xb 0x800209
continue
echo --9--\\n
x/10xb 0x800209
continue
echo --10--\\n
x/10xb 0x800209
continue
echo --11--\\n
x/10xb 0x800209
continue
echo --12--\\n
x/10xb 0x800209
continue
echo --13--\\n
x/10xb 0x800209
continue
echo --14--\\n
x/10xb 0x800209
continue
echo --15--\\n
x/10xb 0x800209
continue
echo --16--\\n
x/10xb 0x800209
detach
quit
