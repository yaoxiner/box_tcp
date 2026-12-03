;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::motor_info)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'motor_info (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::MOTOR_INFO")
  (make-package "LEGGED_MESSAGES::MOTOR_INFO"))

(in-package "ROS")
;;//! \htmlinclude motor_info.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::motor_info
  :super ros::object
  :slots (_header _motorsCurrentPosition _motorsCurrentVelocity _motorsCurrentTorque _motorsCurrentTempreture _motorsCurrent _motorsTargetPosition _motorsTargetVelocity _motorsTargetTorque ))

(defmethod legged_messages::motor_info
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:motorsCurrentPosition __motorsCurrentPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsCurrentVelocity __motorsCurrentVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsCurrentTorque __motorsCurrentTorque) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsCurrentTempreture __motorsCurrentTempreture) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsCurrent __motorsCurrent) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsTargetPosition __motorsTargetPosition) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsTargetVelocity __motorsTargetVelocity) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:motorsTargetTorque __motorsTargetTorque) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _motorsCurrentPosition __motorsCurrentPosition)
   (setq _motorsCurrentVelocity __motorsCurrentVelocity)
   (setq _motorsCurrentTorque __motorsCurrentTorque)
   (setq _motorsCurrentTempreture __motorsCurrentTempreture)
   (setq _motorsCurrent __motorsCurrent)
   (setq _motorsTargetPosition __motorsTargetPosition)
   (setq _motorsTargetVelocity __motorsTargetVelocity)
   (setq _motorsTargetTorque __motorsTargetTorque)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:motorsCurrentPosition
   (&optional __motorsCurrentPosition)
   (if __motorsCurrentPosition (setq _motorsCurrentPosition __motorsCurrentPosition)) _motorsCurrentPosition)
  (:motorsCurrentVelocity
   (&optional __motorsCurrentVelocity)
   (if __motorsCurrentVelocity (setq _motorsCurrentVelocity __motorsCurrentVelocity)) _motorsCurrentVelocity)
  (:motorsCurrentTorque
   (&optional __motorsCurrentTorque)
   (if __motorsCurrentTorque (setq _motorsCurrentTorque __motorsCurrentTorque)) _motorsCurrentTorque)
  (:motorsCurrentTempreture
   (&optional __motorsCurrentTempreture)
   (if __motorsCurrentTempreture (setq _motorsCurrentTempreture __motorsCurrentTempreture)) _motorsCurrentTempreture)
  (:motorsCurrent
   (&optional __motorsCurrent)
   (if __motorsCurrent (setq _motorsCurrent __motorsCurrent)) _motorsCurrent)
  (:motorsTargetPosition
   (&optional __motorsTargetPosition)
   (if __motorsTargetPosition (setq _motorsTargetPosition __motorsTargetPosition)) _motorsTargetPosition)
  (:motorsTargetVelocity
   (&optional __motorsTargetVelocity)
   (if __motorsTargetVelocity (setq _motorsTargetVelocity __motorsTargetVelocity)) _motorsTargetVelocity)
  (:motorsTargetTorque
   (&optional __motorsTargetTorque)
   (if __motorsTargetTorque (setq _motorsTargetTorque __motorsTargetTorque)) _motorsTargetTorque)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _motorsCurrentPosition
    (* 4    (length _motorsCurrentPosition)) 4
    ;; float32[] _motorsCurrentVelocity
    (* 4    (length _motorsCurrentVelocity)) 4
    ;; float32[] _motorsCurrentTorque
    (* 4    (length _motorsCurrentTorque)) 4
    ;; float32[] _motorsCurrentTempreture
    (* 4    (length _motorsCurrentTempreture)) 4
    ;; float32[] _motorsCurrent
    (* 4    (length _motorsCurrent)) 4
    ;; float32[] _motorsTargetPosition
    (* 4    (length _motorsTargetPosition)) 4
    ;; float32[] _motorsTargetVelocity
    (* 4    (length _motorsTargetVelocity)) 4
    ;; float32[] _motorsTargetTorque
    (* 4    (length _motorsTargetTorque)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _motorsCurrentPosition
     (write-long (length _motorsCurrentPosition) s)
     (dotimes (i (length _motorsCurrentPosition))
       (sys::poke (elt _motorsCurrentPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsCurrentVelocity
     (write-long (length _motorsCurrentVelocity) s)
     (dotimes (i (length _motorsCurrentVelocity))
       (sys::poke (elt _motorsCurrentVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsCurrentTorque
     (write-long (length _motorsCurrentTorque) s)
     (dotimes (i (length _motorsCurrentTorque))
       (sys::poke (elt _motorsCurrentTorque i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsCurrentTempreture
     (write-long (length _motorsCurrentTempreture) s)
     (dotimes (i (length _motorsCurrentTempreture))
       (sys::poke (elt _motorsCurrentTempreture i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsCurrent
     (write-long (length _motorsCurrent) s)
     (dotimes (i (length _motorsCurrent))
       (sys::poke (elt _motorsCurrent i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsTargetPosition
     (write-long (length _motorsTargetPosition) s)
     (dotimes (i (length _motorsTargetPosition))
       (sys::poke (elt _motorsTargetPosition i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsTargetVelocity
     (write-long (length _motorsTargetVelocity) s)
     (dotimes (i (length _motorsTargetVelocity))
       (sys::poke (elt _motorsTargetVelocity i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _motorsTargetTorque
     (write-long (length _motorsTargetTorque) s)
     (dotimes (i (length _motorsTargetTorque))
       (sys::poke (elt _motorsTargetTorque i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _motorsCurrentPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsCurrentPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsCurrentPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsCurrentVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsCurrentVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsCurrentVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsCurrentTorque
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsCurrentTorque (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsCurrentTorque i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsCurrentTempreture
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsCurrentTempreture (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsCurrentTempreture i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsCurrent
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsCurrent (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsCurrent i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsTargetPosition
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsTargetPosition (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsTargetPosition i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsTargetVelocity
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsTargetVelocity (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsTargetVelocity i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _motorsTargetTorque
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _motorsTargetTorque (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _motorsTargetTorque i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::motor_info :md5sum-) "04314ea92f60c859c2daf127c4256b2c")
(setf (get legged_messages::motor_info :datatype-) "legged_messages/motor_info")
(setf (get legged_messages::motor_info :definition-)
      "std_msgs/Header header
float32[] motorsCurrentPosition
float32[] motorsCurrentVelocity
float32[] motorsCurrentTorque
float32[] motorsCurrentTempreture
float32[] motorsCurrent
float32[] motorsTargetPosition # after mpc optimized
float32[] motorsTargetVelocity # after mpc optimized
float32[] motorsTargetTorque # after mpc optimized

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



(provide :legged_messages/motor_info "04314ea92f60c859c2daf127c4256b2c")


