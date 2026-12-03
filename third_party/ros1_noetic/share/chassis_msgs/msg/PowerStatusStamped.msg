# PowerStatusStamped.msg：带时间戳和坐标系的电源状态消息
# 用于ROS话题发布，包含标准头部和核心电源状态数据

# 标准消息头部（必选，包含 seq 序号、stamp 时间戳、frame_id 坐标系）
std_msgs/Header header

# 核心电源状态数据（嵌套 PowerStatus 消息）
chassis_msgs/PowerStatus status
