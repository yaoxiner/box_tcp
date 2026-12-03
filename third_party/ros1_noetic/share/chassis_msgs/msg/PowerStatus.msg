# PowerStatus.msg：电源状态核心数据（被 PowerStatusStamped 嵌套）

# 电源轨使能位（字符串格式，如 "0b1111" 或自定义编码）
string power_rail_enable_bits
# 电源轨异常位（字符串格式，如 "0b0000" 或自定义编码）
string power_rail_except_bits
# 各电源轨电压值（数组，单位：V）
float64[] power_rail_voltage

# 充电口状态
bool charge_port_open        # 充电口打开状态（true=打开，false=关闭）
bool charge_port_connected   # 充电桩连接状态（true=已连接，false=未连接）

# 电池状态
uint32 battery_charging_status  # 充电状态：0=未充电，1=正在充电，2=充电完成
float32 battery_voltage         # 电池电压（单位：V）
float32 battery_current         # 电池电流（单位：A；放电为正，充电为负）
float32 battery_quantity        # 剩余电量百分比（0.0~1.0 对应 0%~100%）

# 电控盒温度（数组，单位：℃；支持多个温度传感器）
int32[] power_box_temperature

# 电源管理模块错误码（0=无错误，非0=对应错误类型）
uint32 power_manager_error_code