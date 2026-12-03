;; Auto-generated. Do not edit!


(when (boundp 'hand::PressureSensor)
  (if (not (find-package "HAND"))
    (make-package "HAND"))
  (shadow 'PressureSensor (find-package "HAND")))
(unless (find-package "HAND::PRESSURESENSOR")
  (make-package "HAND::PRESSURESENSOR"))

(in-package "ROS")
;;//! \htmlinclude PressureSensor.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass hand::PressureSensor
  :super ros::object
  :slots (_header _pressure ))

(defmethod hand::PressureSensor
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:pressure __pressure) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _pressure __pressure)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:pressure
   (&optional __pressure)
   (if __pressure (setq _pressure __pressure)) _pressure)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float64[] _pressure
    (* 8    (length _pressure)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float64[] _pressure
     (write-long (length _pressure) s)
     (dotimes (i (length _pressure))
       (sys::poke (elt _pressure i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float64[] _pressure
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pressure (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _pressure i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(setf (get hand::PressureSensor :md5sum-) "521a061d822d4b66da81b38023e72f52")
(setf (get hand::PressureSensor :datatype-) "hand/PressureSensor")
(setf (get hand::PressureSensor :definition-)
      "Header header 
float64[] pressure          # 指尖压力传感器压力值 顺序依次为:[none,拇指,食指,中指,无名指,none] 0.1N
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



(provide :hand/PressureSensor "521a061d822d4b66da81b38023e72f52")


