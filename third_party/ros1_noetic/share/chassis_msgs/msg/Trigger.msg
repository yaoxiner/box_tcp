# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）

bool trigger          # 车体急停触发状态（true=触发急停，false=正常）
string trigger_type   # 急停触发类型（如 "manual"=手动急停、"fault"=故障急停、"remote"=远程急停）