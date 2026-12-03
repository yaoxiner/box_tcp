# ModuleStatus.msg

std_msgs/Header header
uint8 IDLE      = 0   # 空闲
uint8 RUNNING   = 1   # 任务中
uint8 PAUSED    = 2   # 暂停
uint8 COMPLETED = 3   # 任务结束
uint8 ERROR     = 4   # 故障

uint8 status          # 模块状态
ErrorInfo[] faults    # 故障信息