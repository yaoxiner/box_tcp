;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::joint_info)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'joint_info (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::JOINT_INFO")
  (make-package "LEGGED_MESSAGES::JOINT_INFO"))

(in-package "ROS")
;;//! \htmlinclude joint_info.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::joint_info
  :super ros::object
  :slots (_header _jointsCurrentPosition _jointsCurrentVelocity _jointsCurrentTorque _jointsTargetPosition _jointsTargetVelocity _jointsTargetTorque ))

(defmethod legged_messages::joint_info
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:jointsCurrentPosition __jointsCurrentPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:jointsCurrentVelocity __jointsCurrentVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:jointsCurrentTorque __jointsCurrentTorque) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:jointsTargetPosition __jointsTargetPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:jointsTargetVelocity __jointsTargetVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:jointsTargetTorque __jointsTargetTorque) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _jointsCurrentPosition __jointsCurrentPosition)
   (setq _jointsCurrentVelocity __jointsCurrentVelocity)
   (setq _jointsCurrentTorque __jointsCurrentTorque)
   (setq _jointsTargetPosition __jointsTargetPosition)
   (setq _jointsTargetVelocity __jointsTargetVelocity)
   (setq _jointsTargetTorque __jointsTargetTorque)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:jointsCurrentPosition
   (&optional __jointsCurrentPosition)
   (if __jointsCurrentPosition (setq _jointsCurrentPosition __jointsCurrentPosition)) _jointsCurrentPosition)
  (:jointsCurrentVelocity
   (&optional __jointsCurrentVelocity)
   (if __jointsCurrentVelocity (setq _jointsCurrentVelocity __jointsCurrentVelocity)) _jointsCurrentVelocity)
  (:jointsCurrentTorque
   (&optional __jointsCurrentTorque)
   (if __jointsCurrentTorque (setq _jointsCurrentTorque __jointsCurrentTorque)) _jointsCurrentTorque)
  (:jointsTargetPosition
   (&optional __jointsTargetPosition)
   (if __jointsTargetPosition (setq _jointsTargetPosition __jointsTargetPosition)) _jointsTargetPosition)
  (:jointsTargetVelocity
   (&optional __jointsTargetVelocity)
   (if __jointsTargetVelocity (setq _jointsTargetVelocity __jointsTargetVelocity)) _jointsTargetVelocity)
  (:jointsTargetTorque
   (&optional __jointsTargetTorque)
   (if __jointsTargetTorque (setq _jointsTargetTorque __jointsTargetTorque)) _jointsTargetTorque)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _jointsCurrentPosition
    (* 4    (length _jointsCurrentPosition)) 4
    ;; float32[] _jointsCurrentVelocity
    (* 4    (length _jointsCurrentVelocity)) 4
    ;; float32[] _jointsCurrentTorque
    (* 4    (length _jointsCurrentTorque)) 4
    ;; float32[] _jointsTargetPosition
    (* 4    (length _jointsTargetPosition)) 4
    ;; float32[] _jointsTargetVelocity
    (* 4    (length _jointsTargetVelocity)) 4
    ;; float32[] _jointsTargetTorque
    (* 4    (length _jointsTargetTorque)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _jointsCurrentPosition
     (write-long (length _jointsCurrentPosition) s)
     (dotimes (i (length _jointsCurrentPosition))
       (sys::poke (elt _jointsCurrentPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _jointsCurrentVelocity
     (write-long (length _jointsCurrentVelocity) s)
     (dotimes (i (length _jointsCurrentVelocity))
       (sys::poke (elt _jointsCurrentVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _jointsCurrentTorque
     (write-long (length _jointsCurrentTorque) s)
     (dotimes (i (length _jointsCurrentTorque))
       (sys::poke (elt _jointsCurrentTorque i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _jointsTargetPosition
     (write-long (length _jointsTargetPosition) s)
     (dotimes (i (length _jointsTargetPosition))
       (sys::poke (elt _jointsTargetPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _jointsTargetVelocity
     (write-long (length _jointsTargetVelocity) s)
     (dotimes (i (length _jointsTargetVelocity))
       (sys::poke (elt _jointsTargetVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _jointsTargetTorque
     (write-long (length _jointsTargetTorque) s)
     (dotimes (i (length _jointsTargetTorque))
       (sys::poke (elt _jointsTargetTorque i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _jointsCurrentPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsCurrentPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsCurrentPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _jointsCurrentVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsCurrentVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsCurrentVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _jointsCurrentTorque
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsCurrentTorque (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsCurrentTorque i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _jointsTargetPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsTargetPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsTargetPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _jointsTargetVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsTargetVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsTargetVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _jointsTargetTorque
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _jointsTargetTorque (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _jointsTargetTorque i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::joint_info :md5sum-) "383bce85cad4af5585d89d953cec06f2")
(setf (get legged_messages::joint_info :datatype-) "legged_messages/joint_info")
(setf (get legged_messages::joint_info :definition-)
      "std_msgs/Header header
float32[] jointsCurrentPosition
float32[] jointsCurrentVelocity
float32[] jointsCurrentTorque
float32[] jointsTargetPosition # after mpc optimized
float32[] jointsTargetVelocity # after mpc optimized
float32[] jointsTargetTorque # after mpc optimized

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



(provide :legged_messages/joint_info "383bce85cad4af5585d89d953cec06f2")


