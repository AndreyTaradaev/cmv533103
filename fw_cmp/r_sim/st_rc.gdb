set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break *0xae6
ignore 1 99
continue
echo == 1 ==

x/8xb 0x800104
p/x alarm_flags
p/x state_flags
p/x sensor_status
p/x ff_temp_val
p/x frz_temp_set
p/x door_flags
p/x defrost_tmr4
p/x buzzer_timer
continue
echo == 2 ==

x/8xb 0x800104
p/x alarm_flags
p/x state_flags
p/x sensor_status
p/x ff_temp_val
p/x frz_temp_set
p/x door_flags
p/x defrost_tmr4
p/x buzzer_timer
continue
echo == 3 ==

x/8xb 0x800104
p/x alarm_flags
p/x state_flags
p/x sensor_status
p/x ff_temp_val
p/x frz_temp_set
p/x door_flags
p/x defrost_tmr4
p/x buzzer_timer
detach
quit
