# TriggerStamped.msg：带时间戳和坐标系的急停触发消息
# 用于 ROS 话题发布，包含标准头部和核心急停数据

# 标准消息头部（必选：包含序号、时间戳、坐标系）
std_msgs/Header header

# 核心急停数据（嵌套 Trigger 消息）
chassis_msgs/Trigger trigger
