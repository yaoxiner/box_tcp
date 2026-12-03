# 声源定位结果，反馈说话人相对于机器人的方位（新增 - 需求007.07）
std_msgs/Header header   # 标准ROS消息头
float32 azimuth_rad    # 水平方位角(度)，范围-pi/2~pi/2
float32 elevation_rad  # 垂直仰角(度)，范围根据机器人neck/waist限位