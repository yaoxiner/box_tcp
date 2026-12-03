;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::end_effector_info)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'end_effector_info (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::END_EFFECTOR_INFO")
  (make-package "LEGGED_MESSAGES::END_EFFECTOR_INFO"))

(in-package "ROS")
;;//! \htmlinclude end_effector_info.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::end_effector_info
  :super ros::object
  :slots (_header _endEffectorCurrentForce _endEffectorCurrentPosition _endEffectorCurrentVelocity _endEffectorTargetForce _endEffectorTargetPosition _endEffectorTargetVelocity ))

(defmethod legged_messages::end_effector_info
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:endEffectorCurrentForce __endEffectorCurrentForce) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorCurrentPosition __endEffectorCurrentPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorCurrentVelocity __endEffectorCurrentVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorTargetForce __endEffectorTargetForce) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorTargetPosition __endEffectorTargetPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorTargetVelocity __endEffectorTargetVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _endEffectorCurrentForce __endEffectorCurrentForce)
   (setq _endEffectorCurrentPosition __endEffectorCurrentPosition)
   (setq _endEffectorCurrentVelocity __endEffectorCurrentVelocity)
   (setq _endEffectorTargetForce __endEffectorTargetForce)
   (setq _endEffectorTargetPosition __endEffectorTargetPosition)
   (setq _endEffectorTargetVelocity __endEffectorTargetVelocity)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:endEffectorCurrentForce
   (&optional __endEffectorCurrentForce)
   (if __endEffectorCurrentForce (setq _endEffectorCurrentForce __endEffectorCurrentForce)) _endEffectorCurrentForce)
  (:endEffectorCurrentPosition
   (&optional __endEffectorCurrentPosition)
   (if __endEffectorCurrentPosition (setq _endEffectorCurrentPosition __endEffectorCurrentPosition)) _endEffectorCurrentPosition)
  (:endEffectorCurrentVelocity
   (&optional __endEffectorCurrentVelocity)
   (if __endEffectorCurrentVelocity (setq _endEffectorCurrentVelocity __endEffectorCurrentVelocity)) _endEffectorCurrentVelocity)
  (:endEffectorTargetForce
   (&optional __endEffectorTargetForce)
   (if __endEffectorTargetForce (setq _endEffectorTargetForce __endEffectorTargetForce)) _endEffectorTargetForce)
  (:endEffectorTargetPosition
   (&optional __endEffectorTargetPosition)
   (if __endEffectorTargetPosition (setq _endEffectorTargetPosition __endEffectorTargetPosition)) _endEffectorTargetPosition)
  (:endEffectorTargetVelocity
   (&optional __endEffectorTargetVelocity)
   (if __endEffectorTargetVelocity (setq _endEffectorTargetVelocity __endEffectorTargetVelocity)) _endEffectorTargetVelocity)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _endEffectorCurrentForce
    (* 4    (length _endEffectorCurrentForce)) 4
    ;; float32[] _endEffectorCurrentPosition
    (* 4    (length _endEffectorCurrentPosition)) 4
    ;; float32[] _endEffectorCurrentVelocity
    (* 4    (length _endEffectorCurrentVelocity)) 4
    ;; float32[] _endEffectorTargetForce
    (* 4    (length _endEffectorTargetForce)) 4
    ;; float32[] _endEffectorTargetPosition
    (* 4    (length _endEffectorTargetPosition)) 4
    ;; float32[] _endEffectorTargetVelocity
    (* 4    (length _endEffectorTargetVelocity)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _endEffectorCurrentForce
     (write-long (length _endEffectorCurrentForce) s)
     (dotimes (i (length _endEffectorCurrentForce))
       (sys::poke (elt _endEffectorCurrentForce i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorCurrentPosition
     (write-long (length _endEffectorCurrentPosition) s)
     (dotimes (i (length _endEffectorCurrentPosition))
       (sys::poke (elt _endEffectorCurrentPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorCurrentVelocity
     (write-long (length _endEffectorCurrentVelocity) s)
     (dotimes (i (length _endEffectorCurrentVelocity))
       (sys::poke (elt _endEffectorCurrentVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorTargetForce
     (write-long (length _endEffectorTargetForce) s)
     (dotimes (i (length _endEffectorTargetForce))
       (sys::poke (elt _endEffectorTargetForce i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorTargetPosition
     (write-long (length _endEffectorTargetPosition) s)
     (dotimes (i (length _endEffectorTargetPosition))
       (sys::poke (elt _endEffectorTargetPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorTargetVelocity
     (write-long (length _endEffectorTargetVelocity) s)
     (dotimes (i (length _endEffectorTargetVelocity))
       (sys::poke (elt _endEffectorTargetVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _endEffectorCurrentForce
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorCurrentForce (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorCurrentForce i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorCurrentPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorCurrentPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorCurrentPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorCurrentVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorCurrentVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorCurrentVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorTargetForce
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorTargetForce (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorTargetForce i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorTargetPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorTargetPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorTargetPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorTargetVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorTargetVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorTargetVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::end_effector_info :md5sum-) "cc5cd9efe0b144ce869a0476dbbf89b5")
(setf (get legged_messages::end_effector_info :datatype-) "legged_messages/end_effector_info")
(setf (get legged_messages::end_effector_info :definition-)
      "std_msgs/Header header
float32[] endEffectorCurrentForce
float32[] endEffectorCurrentPosition
float32[] endEffectorCurrentVelocity
float32[] endEffectorTargetForce
float32[] endEffectorTargetPosition
float32[] endEffectorTargetVelocity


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



(provide :legged_messages/end_effector_info "cc5cd9efe0b144ce869a0476dbbf89b5")


