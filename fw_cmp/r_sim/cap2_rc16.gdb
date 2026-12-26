set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break *0x494
ignore 1 99
continue
echo --1--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --2--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --3--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --4--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --5--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --6--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --7--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --8--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --9--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --10--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --11--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --12--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --13--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --14--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --15--\\n
x/2xb 0x8000af
x/8xb 0x800104
continue
echo --16--\\n
x/2xb 0x8000af
x/8xb 0x800104
detach
quit
