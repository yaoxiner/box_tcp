;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::TriggerStamped)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'TriggerStamped (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::TRIGGERSTAMPED")
  (make-package "CHASSIS_MSGS::TRIGGERSTAMPED"))

(in-package "ROS")
;;//! \htmlinclude TriggerStamped.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass chassis_msgs::TriggerStamped
  :super ros::object
  :slots (_header _trigger ))

(defmethod chassis_msgs::TriggerStamped
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:trigger __trigger) (instance chassis_msgs::Trigger :init))
    )
   (send-super :init)
   (setq _header __header)
   (setq _trigger __trigger)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:trigger
   (&rest __trigger)
   (if (keywordp (car __trigger))
       (send* _trigger __trigger)
     (progn
       (if __trigger (setq _trigger (car __trigger)))
       _trigger)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; chassis_msgs/Trigger _trigger
    (send _trigger :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; chassis_msgs/Trigger _trigger
       (send _trigger :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; chassis_msgs/Trigger _trigger
     (send _trigger :deserialize buf ptr-) (incf ptr- (send _trigger :serialization-length))
   ;;
   self)
  )

(setf (get chassis_msgs::TriggerStamped :md5sum-) "319dd2bc33b6e5be7bde9786bebf3aaf")
(setf (get chassis_msgs::TriggerStamped :datatype-) "chassis_msgs/TriggerStamped")
(setf (get chassis_msgs::TriggerStamped :definition-)
      "# TriggerStamped.msg：带时间戳和坐标系的急停触发消息
# 用于 ROS 话题发布，包含标准头部和核心急停数据

# 标准消息头部（必选：包含序号、时间戳、坐标系）
std_msgs/Header header

# 核心急停数据（嵌套 Trigger 消息）
chassis_msgs/Trigger trigger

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
MSG: chassis_msgs/Trigger
# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）

bool trigger          # 车体急停触发状态（true=触发急停，false=正常）
string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）
")



(provide :chassis_msgs/TriggerStamped "319dd2bc33b6e5be7bde9786bebf3aaf")


