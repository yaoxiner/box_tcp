;; Auto-generated. Do not edit!


(when (boundp 'audio::AudioData)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'AudioData (find-package "AUDIO")))
(unless (find-package "AUDIO::AUDIODATA")
  (make-package "AUDIO::AUDIODATA"))

(in-package "ROS")
;;//! \htmlinclude AudioData.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::AudioData
  :super ros::object
  :slots (_header _channels _sample_rate _audio_data _is_final ))

(defmethod audio::AudioData
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:channels __channels) 0)
    ((:sample_rate __sample_rate) 0)
    ((:audio_data __audio_data) (make-array 0 :initial-element 0 :element-type :integer))
    ((:is_final __is_final) nil)
    )
   (send-super :init)
   (setq _header __header)
   (setq _channels (round __channels))
   (setq _sample_rate (round __sample_rate))
   (setq _audio_data __audio_data)
   (setq _is_final __is_final)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:channels
   (&optional __channels)
   (if __channels (setq _channels __channels)) _channels)
  (:sample_rate
   (&optional __sample_rate)
   (if __sample_rate (setq _sample_rate __sample_rate)) _sample_rate)
  (:audio_data
   (&optional __audio_data)
   (if __audio_data (setq _audio_data __audio_data)) _audio_data)
  (:is_final
   (&optional (__is_final :null))
   (if (not (eq __is_final :null)) (setq _is_final __is_final)) _is_final)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; int32 _channels
    4
    ;; int32 _sample_rate
    4
    ;; int16[] _audio_data
    (* 2    (length _audio_data)) 4
    ;; bool _is_final
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; int32 _channels
       (write-long _channels s)
     ;; int32 _sample_rate
       (write-long _sample_rate s)
     ;; int16[] _audio_data
     (write-long (length _audio_data) s)
     (dotimes (i (length _audio_data))
       (write-word (elt _audio_data i) s)
       )
     ;; bool _is_final
       (if _is_final (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; int32 _channels
     (setq _channels (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _sample_rate
     (setq _sample_rate (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int16[] _audio_data
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _audio_data (instantiate integer-vector n))
     (dotimes (i n)
     (setf (elt _audio_data i) (sys::peek buf ptr- :short)) (incf ptr- 2)
     ))
   ;; bool _is_final
     (setq _is_final (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get audio::AudioData :md5sum-) "760b4bb7a1b3c34cbb891be4a5144446")
(setf (get audio::AudioData :datatype-) "audio/AudioData")
(setf (get audio::AudioData :definition-)
      "# 音频数据流消息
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

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

")



(provide :audio/AudioData "760b4bb7a1b3c34cbb891be4a5144446")


