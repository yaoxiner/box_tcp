# MotorStatus.msg
string motor_id          # 电机ID（front_trans/rotate等）
int32 speed              # 电机转速（RPM）
int32 position           # 电机位置（编码器计数）
float64 current          # 电机电流（A）
string state             # 状态：OK/ERROR
string[] error_codes     # 错误代码列表（空表示无错误）
bool connected           # 是否连接