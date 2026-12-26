set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break __vector_4
ignore 1 1000
continue
echo === RC_1000 ===\n
x/1xb &mode_code
x/1xb &mode_code_prev
x/1xb &btn_hold_tick
x/1xb &start_delay_15
x/1xb &sensor_status
x/1xb &sec_cnt
x/1xb &tick_100
x/1xb &cfg_val_19
x/1xb &periodic_flags
x/1xb &event_flags
x/1xb &task_flags
x/1xb &state_flags
x/1xb &alarm_flags
x/1xb &defrost_flags
x/1xb &service_flags
x/1xb &output_state
x/1xb &ff_temp_val
x/1xb &frz_temp_val
x/8xb &disp_seg
x/56xb 0x800020
continue
ignore 1 2000
continue
echo === RC_3100 ===\n
x/1xb &btn_hold_tick
x/1xb &start_delay_15
x/1xb &sensor_status
x/1xb &sec_cnt
x/1xb &state_flags
x/1xb &alarm_flags
x/1xb &defrost_flags
x/1xb &service_flags
x/1xb &mode_state
x/1xb &output_state
x/1xb &ff_temp_val
x/1xb &frz_temp_val
x/8xb &disp_seg
detach
quit
