set confirm off
set pagination off
file d:/Users/andrey/Documents/Arduino/avrdudeprog33/12/main.elf
target remote :1234
break __vector_4
ignore 1 500
continue
set {unsigned char}&sensor_status = 0x06
set {unsigned char}&start_delay_15 = 0x0b
echo === RC_FORCED ===\n
x/1xb &sensor_status
x/1xb &start_delay_15
continue
ignore 1 400
continue
echo === RC_T900 ===\n
x/1xb &sensor_status
x/1xb &start_delay_15
continue
ignore 1 600
continue
echo === RC_T1500 ===\n
x/1xb &sensor_status
x/1xb &start_delay_15
detach
quit
