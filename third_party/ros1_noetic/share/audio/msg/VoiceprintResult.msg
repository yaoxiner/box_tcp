# 声纹识别结果，包含用户身份和偏好信息
std_msgs/Header header   # 标准ROS消息头
bool recognized          # 是否识别成功
string user_id           # 用户唯一标识
float32 confidence       # 识别置信度