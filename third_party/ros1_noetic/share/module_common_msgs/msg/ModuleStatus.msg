int32 IDLE =         0 # 算法未启动 / 无任务分配
int32 INITIALIZING = 1 # 算法启动阶段
int32 RUNNING =      2 # 算法正常迭代
int32 PAUSED =       3 # 算法临时暂停
int32 COMPLETED =    4 # 单次任务结束
int32 DEGRADED =     5 # 算法非最优运行
int32 ERROR =        6 # 算法核心故障
int32 RECOVERING =   7 # 异常后尝试恢复
int32 SYNCING =      8 # 算法等待上下游数据


int32 status        # 算法运行状态
ErrorInfo[] error_info
  