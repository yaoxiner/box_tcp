# 音频数据流消息
# 用于:
#   - 麦克风原始音频: /zj_humanoid/audio/microphone/audio_data_raw
#   - 前端处理后音频: /zj_humanoid/audio/microphone/processed_data
#   - PCM播放数据流: /zj_humanoid/audio/speaker/pcm_play
#   - 回采参考数据: /zj_humanoid/audio/speaker/ref_data (AEC用)

std_msgs/Header header    # 标准ROS消息头，包含时间戳和frame_id
int32 channels            # 声道数
int32 sample_rate         # 采样率 (Hz)，默认16000，可配置24000
int16[] audio_data        # 原始PCM音频数据 (16位有符号整数，小端格式)
bool is_final             # 是否为最后一帧 (流式播放结束标记)
