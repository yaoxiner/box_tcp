;; Auto-generated. Do not edit!


(when (boundp 'chassis_msgs::SteerInfo)
  (if (not (find-package "CHASSIS_MSGS"))
    (make-package "CHASSIS_MSGS"))
  (shadow 'SteerInfo (find-package "CHASSIS_MSGS")))
(unless (find-package "CHASSIS_MSGS::STEERINFO")
  (make-package "CHASSIS_MSGS::STEERINFO"))

(in-package "ROS")
;;//! \htmlinclude SteerInfo.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass chassis_msgs::SteerInfo
  :super ros::object
  :slots (_header _steer_info ))

(defmethod chassis_msgs::SteerInfo
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:steer_info __steer_info) ())
    )
   (send-super :init)
   (setq _header __header)
   (setq _steer_info __steer_info)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:steer_info
   (&rest __steer_info)
   (if (keywordp (car __steer_info))
       (send* _steer_info __steer_info)
     (progn
       (if __steer_info (setq _steer_info (car __steer_info)))
       _steer_info)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; chassis_msgs/SteerState[] _steer_info
    (apply #'+ (send-all _steer_info :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; chassis_msgs/SteerState[] _steer_info
     (write-long (length _steer_info) s)
     (dolist (elem _steer_info)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; chassis_msgs/SteerState[] _steer_info
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _steer_info (let (r) (dotimes (i n) (push (instance chassis_msgs::SteerState :init) r)) r))
     (dolist (elem- _steer_info)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get chassis_msgs::SteerInfo :md5sum-) "d510c7a736d7868e405006a9f5cfbe47")
(setf (get chassis_msgs::SteerInfo :datatype-) "chassis_msgs/SteerInfo")
(setf (get chassis_msgs::SteerInfo :definition-)
      "std_msgs/Header header
SteerState[] steer_info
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
MSG: chassis_msgs/SteerState
# WheelStatus.msg
string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）
float64 steering_angle   # 转向角（rad）
float64 travel_speed     # 行驶速度（m/s）
")



(provide :chassis_msgs/SteerInfo "d510c7a736d7868e405006a9f5cfbe47")


