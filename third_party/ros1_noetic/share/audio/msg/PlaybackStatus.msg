# 播放状态通知
# 仅在状态变化时发布，上游订阅即可感知播放完成/被打断

std_msgs/Header header
uint8 status              # 播放状态
string source             # 播放源: "stream" / "file" / ""

uint8 IDLE=0              # 空闲 (播放自然结束)
uint8 PLAYING=1           # 正在播放
uint8 STOPPED=2           # 被打断 (stop service 调用)
