;; Auto-generated. Do not edit!


(when (boundp 'upperlimb::TcpSpeed)
  (if (not (find-package "UPPERLIMB"))
    (make-package "UPPERLIMB"))
  (shadow 'TcpSpeed (find-package "UPPERLIMB")))
(unless (find-package "UPPERLIMB::TCPSPEED")
  (make-package "UPPERLIMB::TCPSPEED"))

(in-package "ROS")
;;//! \htmlinclude TcpSpeed.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass upperlimb::TcpSpeed
  :super ros::object
  :slots (_header _left_arm _right_arm ))

(defmethod upperlimb::TcpSpeed
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:left_arm __left_arm) (make-array 6 :initial-element 0.0 :element-type :float))
    ((:right_arm __right_arm) (make-array 6 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _left_arm __left_arm)
   (setq _right_arm __right_arm)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:left_arm
   (&optional __left_arm)
   (if __left_arm (setq _left_arm __left_arm)) _left_arm)
  (:right_arm
   (&optional __right_arm)
   (if __right_arm (setq _right_arm __right_arm)) _right_arm)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float64[6] _left_arm
    (* 8    6)
    ;; float64[6] _right_arm
    (* 8    6)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float64[6] _left_arm
     (dotimes (i 6)
       (sys::poke (elt _left_arm i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[6] _right_arm
     (dotimes (i 6)
       (sys::poke (elt _right_arm i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float64[6] _left_arm
   (dotimes (i (length _left_arm))
     (setf (elt _left_arm i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[6] _right_arm
   (dotimes (i (length _right_arm))
     (setf (elt _right_arm i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;;
   self)
  )

(setf (get upperlimb::TcpSpeed :md5sum-) "f1503a29b2abc2a899eabe60370aa09c")
(setf (get upperlimb::TcpSpeed :datatype-) "upperlimb/TcpSpeed")
(setf (get upperlimb::TcpSpeed :definition-)
      "Header header
float64[6] left_arm          # 左臂TCP速度信息
float64[6] right_arm         # 右臂TCP速度信息






# -----------------------------------------------
# left_arm:  [vx, vy, vz, ωx, ωy, ωz] 
# right_arm: [vx, vy, vz, ωx, ωy, ωz]


# 其中 vx, vy, vz 单位为[m/s]
# 其中 ωx, ωy, ωz 单位为[rad/s]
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



(provide :upperlimb/TcpSpeed "f1503a29b2abc2a899eabe60370aa09c")


