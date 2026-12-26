set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break *0xae6
ignore 1 99
continue
echo --1--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --2--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --3--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --4--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --5--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --6--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --7--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --8--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --9--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --10--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --11--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --12--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --13--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --14--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --15--

x/2xb 0x8000af
x/8xb 0x800104
continue
echo --16--

x/2xb 0x8000af
x/8xb 0x800104
detach
quit
