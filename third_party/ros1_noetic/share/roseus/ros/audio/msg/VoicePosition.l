;; Auto-generated. Do not edit!


(when (boundp 'audio::VoicePosition)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'VoicePosition (find-package "AUDIO")))
(unless (find-package "AUDIO::VOICEPOSITION")
  (make-package "AUDIO::VOICEPOSITION"))

(in-package "ROS")
;;//! \htmlinclude VoicePosition.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::VoicePosition
  :super ros::object
  :slots (_header _azimuth_rad _elevation_rad ))

(defmethod audio::VoicePosition
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:azimuth_rad __azimuth_rad) 0.0)
    ((:elevation_rad __elevation_rad) 0.0)
    )
   (send-super :init)
   (setq _header __header)
   (setq _azimuth_rad (float __azimuth_rad))
   (setq _elevation_rad (float __elevation_rad))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:azimuth_rad
   (&optional __azimuth_rad)
   (if __azimuth_rad (setq _azimuth_rad __azimuth_rad)) _azimuth_rad)
  (:elevation_rad
   (&optional __elevation_rad)
   (if __elevation_rad (setq _elevation_rad __elevation_rad)) _elevation_rad)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32 _azimuth_rad
    4
    ;; float32 _elevation_rad
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32 _azimuth_rad
       (sys::poke _azimuth_rad (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _elevation_rad
       (sys::poke _elevation_rad (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32 _azimuth_rad
     (setq _azimuth_rad (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _elevation_rad
     (setq _elevation_rad (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get audio::VoicePosition :md5sum-) "879fd08fdf415202ba50b340c1209ed9")
(setf (get audio::VoicePosition :datatype-) "audio/VoicePosition")
(setf (get audio::VoicePosition :definition-)
      "# 声源定位结果，反馈说话人相对于机器人的方位（新增 - 需求007.07）
std_msgs/Header header   # 标准ROS消息头
float32 azimuth_rad    # 水平方位角(度)，范围-pi/2~pi/2
float32 elevation_rad  # 垂直仰角(度)，范围根据机器人neck/waist限位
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



(provide :audio/VoicePosition "879fd08fdf415202ba50b340c1209ed9")


