set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break __vector_4
ignore 1 10
continue
echo === RC_PROBE ===\n
p/x $pc
p/x mode_code
p/x btn_hold_tick
p/x mode_hold_tick
p/x sensor_status
p/x sec_cnt
p/x tick_100
x/56xb 0x800020
detach
quit
