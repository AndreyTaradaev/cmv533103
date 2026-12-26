set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break __vector_4
ignore 1 500
continue
set {unsigned char}&sensor_status = 0x06
echo === RC_SET_SS_06 ===\n
x/1xb &sensor_status
x/1xb &mode_hold_tick
continue
ignore 1 1000
continue
echo === RC_AFTER_1000 ===\n
x/1xb &mode_hold_tick
x/1xb &sensor_status
continue
ignore 1 1000
continue
echo === RC_AFTER_2000 ===\n
x/1xb &mode_hold_tick
x/1xb &sensor_status
continue
ignore 1 2000
continue
echo === RC_AFTER_4000 ===\n
x/1xb &mode_hold_tick
x/1xb &sensor_status
detach
quit
