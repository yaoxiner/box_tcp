;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::contact_info)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'contact_info (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::CONTACT_INFO")
  (make-package "LEGGED_MESSAGES::CONTACT_INFO"))

(in-package "ROS")
;;//! \htmlinclude contact_info.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::contact_info
  :super ros::object
  :slots (_header _cmdContactFlag _estContactFlag _fusionProbability _swingPhase _stancePhase _endEffectorCurrentPositionZ _contactForceZ _pPhase _pHeight _pForce ))

(defmethod legged_messages::contact_info
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:cmdContactFlag __cmdContactFlag) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:estContactFlag __estContactFlag) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:fusionProbability __fusionProbability) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:swingPhase __swingPhase) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:stancePhase __stancePhase) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:endEffectorCurrentPositionZ __endEffectorCurrentPositionZ) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:contactForceZ __contactForceZ) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:pPhase __pPhase) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:pHeight __pHeight) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:pForce __pForce) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _cmdContactFlag __cmdContactFlag)
   (setq _estContactFlag __estContactFlag)
   (setq _fusionProbability __fusionProbability)
   (setq _swingPhase __swingPhase)
   (setq _stancePhase __stancePhase)
   (setq _endEffectorCurrentPositionZ __endEffectorCurrentPositionZ)
   (setq _contactForceZ __contactForceZ)
   (setq _pPhase __pPhase)
   (setq _pHeight __pHeight)
   (setq _pForce __pForce)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:cmdContactFlag
   (&optional __cmdContactFlag)
   (if __cmdContactFlag (setq _cmdContactFlag __cmdContactFlag)) _cmdContactFlag)
  (:estContactFlag
   (&optional __estContactFlag)
   (if __estContactFlag (setq _estContactFlag __estContactFlag)) _estContactFlag)
  (:fusionProbability
   (&optional __fusionProbability)
   (if __fusionProbability (setq _fusionProbability __fusionProbability)) _fusionProbability)
  (:swingPhase
   (&optional __swingPhase)
   (if __swingPhase (setq _swingPhase __swingPhase)) _swingPhase)
  (:stancePhase
   (&optional __stancePhase)
   (if __stancePhase (setq _stancePhase __stancePhase)) _stancePhase)
  (:endEffectorCurrentPositionZ
   (&optional __endEffectorCurrentPositionZ)
   (if __endEffectorCurrentPositionZ (setq _endEffectorCurrentPositionZ __endEffectorCurrentPositionZ)) _endEffectorCurrentPositionZ)
  (:contactForceZ
   (&optional __contactForceZ)
   (if __contactForceZ (setq _contactForceZ __contactForceZ)) _contactForceZ)
  (:pPhase
   (&optional __pPhase)
   (if __pPhase (setq _pPhase __pPhase)) _pPhase)
  (:pHeight
   (&optional __pHeight)
   (if __pHeight (setq _pHeight __pHeight)) _pHeight)
  (:pForce
   (&optional __pForce)
   (if __pForce (setq _pForce __pForce)) _pForce)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _cmdContactFlag
    (* 4    (length _cmdContactFlag)) 4
    ;; float32[] _estContactFlag
    (* 4    (length _estContactFlag)) 4
    ;; float32[] _fusionProbability
    (* 4    (length _fusionProbability)) 4
    ;; float32[] _swingPhase
    (* 4    (length _swingPhase)) 4
    ;; float32[] _stancePhase
    (* 4    (length _stancePhase)) 4
    ;; float32[] _endEffectorCurrentPositionZ
    (* 4    (length _endEffectorCurrentPositionZ)) 4
    ;; float32[] _contactForceZ
    (* 4    (length _contactForceZ)) 4
    ;; float32[] _pPhase
    (* 4    (length _pPhase)) 4
    ;; float32[] _pHeight
    (* 4    (length _pHeight)) 4
    ;; float32[] _pForce
    (* 4    (length _pForce)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _cmdContactFlag
     (write-long (length _cmdContactFlag) s)
     (dotimes (i (length _cmdContactFlag))
       (sys::poke (elt _cmdContactFlag i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _estContactFlag
     (write-long (length _estContactFlag) s)
     (dotimes (i (length _estContactFlag))
       (sys::poke (elt _estContactFlag i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _fusionProbability
     (write-long (length _fusionProbability) s)
     (dotimes (i (length _fusionProbability))
       (sys::poke (elt _fusionProbability i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _swingPhase
     (write-long (length _swingPhase) s)
     (dotimes (i (length _swingPhase))
       (sys::poke (elt _swingPhase i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _stancePhase
     (write-long (length _stancePhase) s)
     (dotimes (i (length _stancePhase))
       (sys::poke (elt _stancePhase i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _endEffectorCurrentPositionZ
     (write-long (length _endEffectorCurrentPositionZ) s)
     (dotimes (i (length _endEffectorCurrentPositionZ))
       (sys::poke (elt _endEffectorCurrentPositionZ i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _contactForceZ
     (write-long (length _contactForceZ) s)
     (dotimes (i (length _contactForceZ))
       (sys::poke (elt _contactForceZ i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _pPhase
     (write-long (length _pPhase) s)
     (dotimes (i (length _pPhase))
       (sys::poke (elt _pPhase i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _pHeight
     (write-long (length _pHeight) s)
     (dotimes (i (length _pHeight))
       (sys::poke (elt _pHeight i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _pForce
     (write-long (length _pForce) s)
     (dotimes (i (length _pForce))
       (sys::poke (elt _pForce i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _cmdContactFlag
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _cmdContactFlag (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _cmdContactFlag i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _estContactFlag
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _estContactFlag (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _estContactFlag i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _fusionProbability
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _fusionProbability (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _fusionProbability i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _swingPhase
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _swingPhase (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _swingPhase i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _stancePhase
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _stancePhase (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _stancePhase i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _endEffectorCurrentPositionZ
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _endEffectorCurrentPositionZ (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _endEffectorCurrentPositionZ i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _contactForceZ
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _contactForceZ (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _contactForceZ i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _pPhase
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pPhase (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _pPhase i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _pHeight
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pHeight (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _pHeight i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _pForce
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _pForce (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _pForce i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::contact_info :md5sum-) "0994fa3e1449a788f0ec8f37baca3896")
(setf (get legged_messages::contact_info :datatype-) "legged_messages/contact_info")
(setf (get legged_messages::contact_info :definition-)
      "std_msgs/Header header
float32[] cmdContactFlag
float32[] estContactFlag
float32[] fusionProbability
float32[] swingPhase
float32[] stancePhase
float32[] endEffectorCurrentPositionZ
float32[] contactForceZ
float32[] pPhase
float32[] pHeight
float32[] pForce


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



(provide :legged_messages/contact_info "0994fa3e1449a788f0ec8f37baca3896")


