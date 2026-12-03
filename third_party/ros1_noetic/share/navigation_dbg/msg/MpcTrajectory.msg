# MpcTrajectory.msg

uint64 stamp                      # 时间戳(ms)
uint64 solve_time                 # 求解耗时(ms)
StateStamped[] ref_trajectory     # 参考轨迹
PhaseStamped[] pred_trajectory    # 预测轨迹