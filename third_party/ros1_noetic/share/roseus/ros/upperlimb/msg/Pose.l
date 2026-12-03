;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::Pose)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'Pose (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::POSE")
  (make-package "UPPERLIMB::POSE"))

(in-package "ROS")
;;//! \htmlinclude Pose.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass upperlimb::Pose
  :super ros::object
  :slots (_header _position _quaternion _rpy_rad _rpy_deg ))

(defmethod upperlimb::Pose
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:position __position) (instance geometry_msgs::Point :init))
    ((:quaternion __quaternion) (instance geometry_msgs::Quaternion :init))
    ((:rpy_rad __rpy_rad) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:rpy_deg __rpy_deg) (make-array 3 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _position __position)
   (setq _quaternion __quaternion)
   (setq _rpy_rad __rpy_rad)
   (setq _rpy_deg __rpy_deg)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:position
   (&rest __position)
   (if (keywordp (car __position))
       (send* _position __position)
     (progn
       (if __position (setq _position (car __position)))
       _position)))
  (:quaternion
   (&rest __quaternion)
   (if (keywordp (car __quaternion))
       (send* _quaternion __quaternion)
     (progn
       (if __quaternion (setq _quaternion (car __quaternion)))
       _quaternion)))
  (:rpy_rad
   (&optional __rpy_rad)
   (if __rpy_rad (setq _rpy_rad __rpy_rad)) _rpy_rad)
  (:rpy_deg
   (&optional __rpy_deg)
   (if __rpy_deg (setq _rpy_deg __rpy_deg)) _rpy_deg)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; geometry_msgs/Point _position
    (send _position :serialization-length)
    ;; geometry_msgs/Quaternion _quaternion
    (send _quaternion :serialization-length)
    ;; float64[3] _rpy_rad
    (* 8    3)
    ;; float64[3] _rpy_deg
    (* 8    3)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; geometry_msgs/Point _position
       (send _position :serialize s)
     ;; geometry_msgs/Quaternion _quaternion
       (send _quaternion :serialize s)
     ;; float64[3] _rpy_rad
     (dotimes (i 3)
       (sys::poke (elt _rpy_rad i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _rpy_deg
     (dotimes (i 3)
       (sys::poke (elt _rpy_deg i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; geometry_msgs/Point _position
     (send _position :deserialize buf ptr-) (incf ptr- (send _position :serialization-length))
   ;; geometry_msgs/Quaternion _quaternion
     (send _quaternion :deserialize buf ptr-) (incf ptr- (send _quaternion :serialization-length))
   ;; float64[3] _rpy_rad
   (dotimes (i (length _rpy_rad))
     (setf (elt _rpy_rad i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _rpy_deg
   (dotimes (i (length _rpy_deg))
     (setf (elt _rpy_deg i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;;
   self)
  )

(setf (get upperlimb::Pose :md5sum-) "91bc015b775889c1d4dd99de84b031fc")
(setf (get upperlimb::Pose :datatype-) "upperlimb/Pose")
(setf (get upperlimb::Pose :definition-)
      "Header header                          # 当前时间戳
geometry_msgs/Point position           # [x, y, z]     单位:m
geometry_msgs/Quaternion quaternion    # 四元素
float64[3] rpy_rad                     # [r, p, y]     弧度
float64[3] rpy_deg                     # [r, p, y]     角度



# RPY  定轴X-Y-Z旋转  绕动轴Z-Y-X旋转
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
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w

")



(provide :upperlimb/Pose "91bc015b775889c1d4dd99de84b031fc")


