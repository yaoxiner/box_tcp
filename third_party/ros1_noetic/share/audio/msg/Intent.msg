# 解析出的用户意图
std_msgs/Header header   # 标准ROS消息头
int32 intent_type       # 意图类型 (FACE_TO/PICK_PLACE/GESTURE/MOVE/ACTION_GENERATE/SENSOR_OPERATE)
string intent_param      #意图的参数，是个json格式文件，由应用解析