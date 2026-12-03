;; Auto-generated. Do not edit!


(when (boundp 'audio::Intent)
  (if (not (find-package "AUDIO"))
    (make-package "AUDIO"))
  (shadow 'Intent (find-package "AUDIO")))
(unless (find-package "AUDIO::INTENT")
  (make-package "AUDIO::INTENT"))

(in-package "ROS")
;;//! \htmlinclude Intent.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass audio::Intent
  :super ros::object
  :slots (_header _intent_type _intent_param ))

(defmethod audio::Intent
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:intent_type __intent_type) 0)
    ((:intent_param __intent_param) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _intent_type (round __intent_type))
   (setq _intent_param (string __intent_param))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:intent_type
   (&optional __intent_type)
   (if __intent_type (setq _intent_type __intent_type)) _intent_type)
  (:intent_param
   (&optional __intent_param)
   (if __intent_param (setq _intent_param __intent_param)) _intent_param)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; int32 _intent_type
    4
    ;; string _intent_param
    4 (length _intent_param)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; int32 _intent_type
       (write-long _intent_type s)
     ;; string _intent_param
       (write-long (length _intent_param) s) (princ _intent_param s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; int32 _intent_type
     (setq _intent_type (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _intent_param
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _intent_param (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get audio::Intent :md5sum-) "f38ae1a28ba8650f41d4d940483dca28")
(setf (get audio::Intent :datatype-) "audio/Intent")
(setf (get audio::Intent :definition-)
      "# 解析出的用户意图
std_msgs/Header header   # 标准ROS消息头
int32 intent_type       # 意图类型 (FACE_TO/PICK_PLACE/GESTURE/MOVE/ACTION_GENERATE/SENSOR_OPERATE)
string intent_param      #意图的参数，是个json格式文件，由应用解析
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



(provide :audio/Intent "f38ae1a28ba8650f41d4d940483dca28")


