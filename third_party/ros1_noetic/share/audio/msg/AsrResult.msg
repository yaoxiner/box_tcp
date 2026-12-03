# 语音识别文本结果流
std_msgs/Header header   # 标准ROS消息头
string text              # 识别文本
bool is_final            # 是否为最后一帧           
float32 confidence       # 文本置信度
string language          # 检测到的语言(zh/en/yue/ja/ko)