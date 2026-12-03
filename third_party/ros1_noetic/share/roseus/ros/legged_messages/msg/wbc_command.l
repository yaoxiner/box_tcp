;; Auto-generated. Do not edit!


(when (boundp 'legged_messages::wbc_command)
  (if (not (find-package "LEGGED_MESSAGES"))
    (make-package "LEGGED_MESSAGES"))
  (shadow 'wbc_command (find-package "LEGGED_MESSAGES")))
(unless (find-package "LEGGED_MESSAGES::WBC_COMMAND")
  (make-package "LEGGED_MESSAGES::WBC_COMMAND"))

(in-package "ROS")
;;//! \htmlinclude wbc_command.msg.html
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass legged_messages::wbc_command
  :super ros::object
  :slots (_header _wbc_planned_torque _wbc_planned_joint_acc _wbc_planned_body_acc _wbc_planned_contact_force _wbc_planned_joint_pos _wbc_planned_joint_vel ))

(defmethod legged_messages::wbc_command
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:wbc_planned_torque __wbc_planned_torque) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:wbc_planned_joint_acc __wbc_planned_joint_acc) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:wbc_planned_body_acc __wbc_planned_body_acc) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:wbc_planned_contact_force __wbc_planned_contact_force) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:wbc_planned_joint_pos __wbc_planned_joint_pos) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:wbc_planned_joint_vel __wbc_planned_joint_vel) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _header __header)
   (setq _wbc_planned_torque __wbc_planned_torque)
   (setq _wbc_planned_joint_acc __wbc_planned_joint_acc)
   (setq _wbc_planned_body_acc __wbc_planned_body_acc)
   (setq _wbc_planned_contact_force __wbc_planned_contact_force)
   (setq _wbc_planned_joint_pos __wbc_planned_joint_pos)
   (setq _wbc_planned_joint_vel __wbc_planned_joint_vel)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:wbc_planned_torque
   (&optional __wbc_planned_torque)
   (if __wbc_planned_torque (setq _wbc_planned_torque __wbc_planned_torque)) _wbc_planned_torque)
  (:wbc_planned_joint_acc
   (&optional __wbc_planned_joint_acc)
   (if __wbc_planned_joint_acc (setq _wbc_planned_joint_acc __wbc_planned_joint_acc)) _wbc_planned_joint_acc)
  (:wbc_planned_body_acc
   (&optional __wbc_planned_body_acc)
   (if __wbc_planned_body_acc (setq _wbc_planned_body_acc __wbc_planned_body_acc)) _wbc_planned_body_acc)
  (:wbc_planned_contact_force
   (&optional __wbc_planned_contact_force)
   (if __wbc_planned_contact_force (setq _wbc_planned_contact_force __wbc_planned_contact_force)) _wbc_planned_contact_force)
  (:wbc_planned_joint_pos
   (&optional __wbc_planned_joint_pos)
   (if __wbc_planned_joint_pos (setq _wbc_planned_joint_pos __wbc_planned_joint_pos)) _wbc_planned_joint_pos)
  (:wbc_planned_joint_vel
   (&optional __wbc_planned_joint_vel)
   (if __wbc_planned_joint_vel (setq _wbc_planned_joint_vel __wbc_planned_joint_vel)) _wbc_planned_joint_vel)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32[] _wbc_planned_torque
    (* 4    (length _wbc_planned_torque)) 4
    ;; float32[] _wbc_planned_joint_acc
    (* 4    (length _wbc_planned_joint_acc)) 4
    ;; float32[] _wbc_planned_body_acc
    (* 4    (length _wbc_planned_body_acc)) 4
    ;; float32[] _wbc_planned_contact_force
    (* 4    (length _wbc_planned_contact_force)) 4
    ;; float32[] _wbc_planned_joint_pos
    (* 4    (length _wbc_planned_joint_pos)) 4
    ;; float32[] _wbc_planned_joint_vel
    (* 4    (length _wbc_planned_joint_vel)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32[] _wbc_planned_torque
     (write-long (length _wbc_planned_torque) s)
     (dotimes (i (length _wbc_planned_torque))
       (sys::poke (elt _wbc_planned_torque i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _wbc_planned_joint_acc
     (write-long (length _wbc_planned_joint_acc) s)
     (dotimes (i (length _wbc_planned_joint_acc))
       (sys::poke (elt _wbc_planned_joint_acc i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _wbc_planned_body_acc
     (write-long (length _wbc_planned_body_acc) s)
     (dotimes (i (length _wbc_planned_body_acc))
       (sys::poke (elt _wbc_planned_body_acc i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _wbc_planned_contact_force
     (write-long (length _wbc_planned_contact_force) s)
     (dotimes (i (length _wbc_planned_contact_force))
       (sys::poke (elt _wbc_planned_contact_force i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _wbc_planned_joint_pos
     (write-long (length _wbc_planned_joint_pos) s)
     (dotimes (i (length _wbc_planned_joint_pos))
       (sys::poke (elt _wbc_planned_joint_pos i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _wbc_planned_joint_vel
     (write-long (length _wbc_planned_joint_vel) s)
     (dotimes (i (length _wbc_planned_joint_vel))
       (sys::poke (elt _wbc_planned_joint_vel i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32[] _wbc_planned_torque
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_torque (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_torque i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _wbc_planned_joint_acc
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_joint_acc (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_joint_acc i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _wbc_planned_body_acc
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_body_acc (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_body_acc i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _wbc_planned_contact_force
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_contact_force (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_contact_force i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _wbc_planned_joint_pos
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_joint_pos (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_joint_pos i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _wbc_planned_joint_vel
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _wbc_planned_joint_vel (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _wbc_planned_joint_vel i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get legged_messages::wbc_command :md5sum-) "83a3cc0800338c09ae87c87430b29337")
(setf (get legged_messages::wbc_command :datatype-) "legged_messages/wbc_command")
(setf (get legged_messages::wbc_command :definition-)
      "std_msgs/Header header
float32[] wbc_planned_torque
float32[] wbc_planned_joint_acc
float32[] wbc_planned_body_acc
float32[] wbc_planned_contact_force
float32[] wbc_planned_joint_pos
float32[] wbc_planned_joint_vel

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



(provide :legged_messages/wbc_command "83a3cc0800338c09ae87c87430b29337")


