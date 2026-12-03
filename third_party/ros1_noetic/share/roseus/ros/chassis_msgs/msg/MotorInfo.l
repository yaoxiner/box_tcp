;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::MotorInfo)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'MotorInfo (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::MOTORINFO")
  (make-package "CHASSIS_MSGS::MOTORINFO"))

(in-package "ROS")
;;//! \htmlinclude MotorInfo.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass chassis_msgs::MotorInfo
  :super ros::object
  :slots (_header _motor_info ))

(defmethod chassis_msgs::MotorInfo
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:motor_info __motor_info) ())
    )
   (send-super :init)
   (setq _header __header)
   (setq _motor_info __motor_info)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:motor_info
   (&rest __motor_info)
   (if (keywordp (car __motor_info))
       (send* _motor_info __motor_info)
     (progn
       (if __motor_info (setq _motor_info (car __motor_info)))
       _motor_info)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; chassis_msgs/MotorState[] _motor_info
    (apply #'+ (send-all _motor_info :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; chassis_msgs/MotorState[] _motor_info
     (write-long (length _motor_info) s)
     (dolist (elem _motor_info)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; chassis_msgs/MotorState[] _motor_info
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motor_info (let (r) (dotimes (i n) (push (instance chassis_msgs::MotorState :init) r)) r))
     (dolist (elem- _motor_info)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get chassis_msgs::MotorInfo :md5sum-) "764f613d31dd220c0fc88c84fa7235eb")
(setf (get chassis_msgs::MotorInfo :datatype-) "chassis_msgs/MotorInfo")
(setf (get chassis_msgs::MotorInfo :definition-)
      "std_msgs/Header header
MotorState[] motor_info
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

================================================================================
MSG: chassis_msgs/MotorState
# MotorStatus.msg
string motor_id          # 电机ID（front_trans/rotate等）
int32 speed              # 电机转速（RPM）
int32 position           # 电机位置（编码器计数）
float64 current          # 电机电流（A）
string state             # 状态：OK/ERROR
string[] error_codes     # 错误代码列表（空表示无错误）
bool connected           # 是否连接
")



(provide :chassis_msgs/MotorInfo "764f613d31dd220c0fc88c84fa7235eb")


