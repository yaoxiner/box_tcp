;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::base_info)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'base_info (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::BASE_INFO")
  (make-package "LEGGED_MESSAGES::BASE_INFO"))

(in-package "ROS")
;;//! \htmlinclude base_info.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::base_info
  :super ros::object
  :slots (_header _baseCurrentPose _baseCurrentTwistWrtBody _baseCurrentTwistWrtWorld _baseTargetPose _baseTargetTwistWrtBody _baseTargetTwistWrtWorld ))

(defmethod legged_messages::base_info
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:baseCurrentPose __baseCurrentPose) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:baseCurrentTwistWrtBody __baseCurrentTwistWrtBody) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:baseCurrentTwistWrtWorld __baseCurrentTwistWrtWorld) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:baseTargetPose __baseTargetPose) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:baseTargetTwistWrtBody __baseTargetTwistWrtBody) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:baseTargetTwistWrtWorld __baseTargetTwistWrtWorld) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _baseCurrentPose __baseCurrentPose)
   (setq _baseCurrentTwistWrtBody __baseCurrentTwistWrtBody)
   (setq _baseCurrentTwistWrtWorld __baseCurrentTwistWrtWorld)
   (setq _baseTargetPose __baseTargetPose)
   (setq _baseTargetTwistWrtBody __baseTargetTwistWrtBody)
   (setq _baseTargetTwistWrtWorld __baseTargetTwistWrtWorld)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:baseCurrentPose
   (&optional __baseCurrentPose)
   (if __baseCurrentPose (setq _baseCurrentPose __baseCurrentPose)) _baseCurrentPose)
  (:baseCurrentTwistWrtBody
   (&optional __baseCurrentTwistWrtBody)
   (if __baseCurrentTwistWrtBody (setq _baseCurrentTwistWrtBody __baseCurrentTwistWrtBody)) _baseCurrentTwistWrtBody)
  (:baseCurrentTwistWrtWorld
   (&optional __baseCurrentTwistWrtWorld)
   (if __baseCurrentTwistWrtWorld (setq _baseCurrentTwistWrtWorld __baseCurrentTwistWrtWorld)) _baseCurrentTwistWrtWorld)
  (:baseTargetPose
   (&optional __baseTargetPose)
   (if __baseTargetPose (setq _baseTargetPose __baseTargetPose)) _baseTargetPose)
  (:baseTargetTwistWrtBody
   (&optional __baseTargetTwistWrtBody)
   (if __baseTargetTwistWrtBody (setq _baseTargetTwistWrtBody __baseTargetTwistWrtBody)) _baseTargetTwistWrtBody)
  (:baseTargetTwistWrtWorld
   (&optional __baseTargetTwistWrtWorld)
   (if __baseTargetTwistWrtWorld (setq _baseTargetTwistWrtWorld __baseTargetTwistWrtWorld)) _baseTargetTwistWrtWorld)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _baseCurrentPose
    (* 4    (length _baseCurrentPose)) 4
    ;; float32[] _baseCurrentTwistWrtBody
    (* 4    (length _baseCurrentTwistWrtBody)) 4
    ;; float32[] _baseCurrentTwistWrtWorld
    (* 4    (length _baseCurrentTwistWrtWorld)) 4
    ;; float32[] _baseTargetPose
    (* 4    (length _baseTargetPose)) 4
    ;; float32[] _baseTargetTwistWrtBody
    (* 4    (length _baseTargetTwistWrtBody)) 4
    ;; float32[] _baseTargetTwistWrtWorld
    (* 4    (length _baseTargetTwistWrtWorld)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _baseCurrentPose
     (write-long (length _baseCurrentPose) s)
     (dotimes (i (length _baseCurrentPose))
       (sys::poke (elt _baseCurrentPose i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _baseCurrentTwistWrtBody
     (write-long (length _baseCurrentTwistWrtBody) s)
     (dotimes (i (length _baseCurrentTwistWrtBody))
       (sys::poke (elt _baseCurrentTwistWrtBody i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _baseCurrentTwistWrtWorld
     (write-long (length _baseCurrentTwistWrtWorld) s)
     (dotimes (i (length _baseCurrentTwistWrtWorld))
       (sys::poke (elt _baseCurrentTwistWrtWorld i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _baseTargetPose
     (write-long (length _baseTargetPose) s)
     (dotimes (i (length _baseTargetPose))
       (sys::poke (elt _baseTargetPose i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _baseTargetTwistWrtBody
     (write-long (length _baseTargetTwistWrtBody) s)
     (dotimes (i (length _baseTargetTwistWrtBody))
       (sys::poke (elt _baseTargetTwistWrtBody i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _baseTargetTwistWrtWorld
     (write-long (length _baseTargetTwistWrtWorld) s)
     (dotimes (i (length _baseTargetTwistWrtWorld))
       (sys::poke (elt _baseTargetTwistWrtWorld i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _baseCurrentPose
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseCurrentPose (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseCurrentPose i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _baseCurrentTwistWrtBody
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseCurrentTwistWrtBody (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseCurrentTwistWrtBody i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _baseCurrentTwistWrtWorld
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseCurrentTwistWrtWorld (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseCurrentTwistWrtWorld i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _baseTargetPose
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseTargetPose (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseTargetPose i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _baseTargetTwistWrtBody
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseTargetTwistWrtBody (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseTargetTwistWrtBody i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _baseTargetTwistWrtWorld
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _baseTargetTwistWrtWorld (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _baseTargetTwistWrtWorld i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::base_info :md5sum-) "9fffecdc96a0308bffc0ce440123f415")
(setf (get legged_messages::base_info :datatype-) "legged_messages/base_info")
(setf (get legged_messages::base_info :definition-)
      "std_msgs/Header header
float32[] baseCurrentPose  # state estimated: euler angle(ZYX), base position
float32[] baseCurrentTwistWrtBody # state estimated: angular velocity, linear velocity
float32[] baseCurrentTwistWrtWorld
float32[] baseTargetPose  # mpc optimized: euler angle(ZYX), base position
float32[] baseTargetTwistWrtBody # mpc optimized: angular velocity, linear velocity
float32[] baseTargetTwistWrtWorld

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



(provide :legged_messages/base_info "9fffecdc96a0308bffc0ce440123f415")


