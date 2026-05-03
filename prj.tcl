project_new example1 -overwrite

set_global_assignment -name FAMILY MAX10
set_global_assignment -name DEVICE 10M50DAF484C7G 

set_global_assignment -name BDF_FILE example1.bdf
set_global_assignment -name VERILOG_FILE alarm.v
set_global_assignment -name SDC_FILE example1.sdc

set_global_assignment -name TOP_LEVEL_ENTITY alarm

# 50 MHz Clock Input
set_location_assignment PIN_P11 -to clk

# Button Input for Reset
set_location_assignment PIN_B8 -to reset_btn

# Output to LED0 ~Buzzer
set_location_assignment PIN_A8 -to alarm_buzzing

load_package flow
execute_flow -compile

project_close