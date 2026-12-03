;; Auto-generated. Do not edit!


(when (boundp 'manipulation::JointSpaceTrajPlan)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'JointSpaceTrajPlan (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::JOINTSPACETRAJPLAN")
  (make-package "MANIPULATION::JOINTSPACETRAJPLAN"))
(unless (find-package "MANIPULATION::JOINTSPACETRAJPLANREQUEST")
  (make-package "MANIPULATION::JOINTSPACETRAJPLANREQUEST"))
(unless (find-package "MANIPULATION::JOINTSPACETRAJPLANRESPONSE")
  (make-package "MANIPULATION::JOINTSPACETRAJPLANRESPONSE"))

(in-package "ROS")

(if (not (find-package "SENSOR_MSGS"))
  (ros::roseus-add-msgs "sensor_msgs"))


(if (not (find-package "TRAJECTORY_MSGS"))
  (ros::roseus-add-msgs "trajectory_msgs"))


(defclass manipulation::JointSpaceTrajPlanRequest
  :super ros::object
  :slots (_which_arm _joint_states ))

(defmethod manipulation::JointSpaceTrajPlanRequest
  (:init
   (&key
    ((:which_arm __which_arm) "")
    ((:joint_states __joint_states) ())
    )
   (send-super :init)
   (setq _which_arm (string __which_arm))
   (setq _joint_states __joint_states)
   self)
  (:which_arm
   (&optional __which_arm)
   (if __which_arm (setq _which_arm __which_arm)) _which_arm)
  (:joint_states
   (&rest __joint_states)
   (if (keywordp (car __joint_states))
       (send* _joint_states __joint_states)
     (progn
       (if __joint_states (setq _joint_states (car __joint_states)))
       _joint_states)))
  (:serialization-length
   ()
   (+
    ;; string _which_arm
    4 (length _which_arm)
    ;; sensor_msgs/JointState[] _joint_states
    (apply #'+ (send-all _joint_states :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _which_arm
       (write-long (length _which_arm) s) (princ _which_arm s)
     ;; sensor_msgs/JointState[] _joint_states
     (write-long (length _joint_states) s)
     (dolist (elem _joint_states)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _which_arm
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _which_arm (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; sensor_msgs/JointState[] _joint_states
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _joint_states (let (r) (dotimes (i n) (push (instance sensor_msgs::JointState :init) r)) r))
     (dolist (elem- _joint_states)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass manipulation::JointSpaceTrajPlanResponse
  :super ros::object
  :slots (_success _message _ros_trajectory ))

(defmethod manipulation::JointSpaceTrajPlanResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    ((:ros_trajectory __ros_trajectory) (instance trajectory_msgs::JointTrajectory :init))
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   (setq _ros_trajectory __ros_trajectory)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:ros_trajectory
   (&rest __ros_trajectory)
   (if (keywordp (car __ros_trajectory))
       (send* _ros_trajectory __ros_trajectory)
     (progn
       (if __ros_trajectory (setq _ros_trajectory (car __ros_trajectory)))
       _ros_trajectory)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ;; trajectory_msgs/JointTrajectory _ros_trajectory
    (send _ros_trajectory :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; trajectory_msgs/JointTrajectory _ros_trajectory
       (send _ros_trajectory :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; trajectory_msgs/JointTrajectory _ros_trajectory
     (send _ros_trajectory :deserialize buf ptr-) (incf ptr- (send _ros_trajectory :serialization-length))
   ;;
   self)
  )

(defclass manipulation::JointSpaceTrajPlan
  :super ros::object
  :slots ())

(setf (get manipulation::JointSpaceTrajPlan :md5sum-) "5cd4107ee238f2568f311bbd0ae619db")
(setf (get manipulation::JointSpaceTrajPlan :datatype-) "manipulation/JointSpaceTrajPlan")
(setf (get manipulation::JointSpaceTrajPlan :request) manipulation::JointSpaceTrajPlanRequest)
(setf (get manipulation::JointSpaceTrajPlan :response) manipulation::JointSpaceTrajPlanResponse)

(defmethod manipulation::JointSpaceTrajPlanRequest
  (:response () (instance manipulation::JointSpaceTrajPlanResponse :init)))

(setf (get manipulation::JointSpaceTrajPlanRequest :md5sum-) "5cd4107ee238f2568f311bbd0ae619db")
(setf (get manipulation::JointSpaceTrajPlanRequest :datatype-) "manipulation/JointSpaceTrajPlanRequest")
(setf (get manipulation::JointSpaceTrajPlanRequest :definition-)
      "# Request
string which_arm                  # 手臂选择, \"left\" or \"right\"
sensor_msgs/JointState[] joint_states # 一系列的关节状态目标点（航点）

================================================================================
MSG: sensor_msgs/JointState
# This is a message that holds data to describe the state of a set of torque controlled joints. 
#
# The state of each joint (revolute or prismatic) is defined by:
#  * the position of the joint (rad or m),
#  * the velocity of the joint (rad/s or m/s) and 
#  * the effort that is applied in the joint (Nm or N).
#
# Each joint is uniquely identified by its name
# The header specifies the time at which the joint states were recorded. All the joint states
# in one message have to be recorded at the same time.
#
# This message consists of a multiple arrays, one for each part of the joint state. 
# The goal is to make each of the fields optional. When e.g. your joints have no
# effort associated with them, you can leave the effort array empty. 
#
# All arrays in this message should have the same size, or be empty.
# This is the only way to uniquely associate the joint name with the correct
# states.


Header header

string[] name
float64[] position
float64[] velocity
float64[] effort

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
---
# Response
bool success                      # 是否成功
string message                    # 反馈信息
trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹

================================================================================
MSG: trajectory_msgs/JointTrajectory
Header header
string[] joint_names
JointTrajectoryPoint[] points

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
MSG: trajectory_msgs/JointTrajectoryPoint
# Each trajectory point specifies either positions[, velocities[, accelerations]]
# or positions[, effort] for the trajectory to be executed.
# All specified values are in the same order as the joint names in JointTrajectory.msg

float64[] positions
float64[] velocities
float64[] accelerations
float64[] effort
duration time_from_start
")

(setf (get manipulation::JointSpaceTrajPlanResponse :md5sum-) "5cd4107ee238f2568f311bbd0ae619db")
(setf (get manipulation::JointSpaceTrajPlanResponse :datatype-) "manipulation/JointSpaceTrajPlanResponse")
(setf (get manipulation::JointSpaceTrajPlanResponse :definition-)
      "# Request
string which_arm                  # 手臂选择, \"left\" or \"right\"
sensor_msgs/JointState[] joint_states # 一系列的关节状态目标点（航点）

================================================================================
MSG: sensor_msgs/JointState
# This is a message that holds data to describe the state of a set of torque controlled joints. 
#
# The state of each joint (revolute or prismatic) is defined by:
#  * the position of the joint (rad or m),
#  * the velocity of the joint (rad/s or m/s) and 
#  * the effort that is applied in the joint (Nm or N).
#
# Each joint is uniquely identified by its name
# The header specifies the time at which the joint states were recorded. All the joint states
# in one message have to be recorded at the same time.
#
# This message consists of a multiple arrays, one for each part of the joint state. 
# The goal is to make each of the fields optional. When e.g. your joints have no
# effort associated with them, you can leave the effort array empty. 
#
# All arrays in this message should have the same size, or be empty.
# This is the only way to uniquely associate the joint name with the correct
# states.


Header header

string[] name
float64[] position
float64[] velocity
float64[] effort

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
---
# Response
bool success                      # 是否成功
string message                    # 反馈信息
trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹

================================================================================
MSG: trajectory_msgs/JointTrajectory
Header header
string[] joint_names
JointTrajectoryPoint[] points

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
MSG: trajectory_msgs/JointTrajectoryPoint
# Each trajectory point specifies either positions[, velocities[, accelerations]]
# or positions[, effort] for the trajectory to be executed.
# All specified values are in the same order as the joint names in JointTrajectory.msg

float64[] positions
float64[] velocities
float64[] accelerations
float64[] effort
duration time_from_start
")



(provide :manipulation/JointSpaceTrajPlan "5cd4107ee238f2568f311bbd0ae619db")


