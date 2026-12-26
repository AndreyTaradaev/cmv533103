set confirm off
set pagination off
set $adc = 0
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/fw_cmp/r_sim/R_wrap.elf
target remote :1234
break *0xC4A
commands
  set $adc = $adc + 1
  continue
end
break *0x1BD8
ignore 2 3
continue
echo === ADC_CYCLES_PER_4_HITS_OF_1BD8 ===\n
print/d $adc
set $adc = 0
break *0x7C8
ignore 3 3
continue
echo === ADC_CYCLES_PER_4_HITS_OF_7C8 ===\n
print/d $adc
detach
quit
