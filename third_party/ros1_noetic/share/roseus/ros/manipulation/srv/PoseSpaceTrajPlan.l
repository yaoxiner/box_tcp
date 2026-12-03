;; Auto-generated. Do not edit!


(when (boundp 'manipulation::PoseSpaceTrajPlan)
  (if (not (find-package "MANIPULATION"))
    (make-package "MANIPULATION"))
  (shadow 'PoseSpaceTrajPlan (find-package "MANIPULATION")))
(unless (find-package "MANIPULATION::POSESPACETRAJPLAN")
  (make-package "MANIPULATION::POSESPACETRAJPLAN"))
(unless (find-package "MANIPULATION::POSESPACETRAJPLANREQUEST")
  (make-package "MANIPULATION::POSESPACETRAJPLANREQUEST"))
(unless (find-package "MANIPULATION::POSESPACETRAJPLANRESPONSE")
  (make-package "MANIPULATION::POSESPACETRAJPLANRESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(if (not (find-package "TRAJECTORY_MSGS"))
  (ros::roseus-add-msgs "trajectory_msgs"))


(defclass manipulation::PoseSpaceTrajPlanRequest
  :super ros::object
  :slots (_which_arm _waypoints ))

(defmethod manipulation::PoseSpaceTrajPlanRequest
  (:init
   (&key
    ((:which_arm __which_arm) "")
    ((:waypoints __waypoints) ())
    )
   (send-super :init)
   (setq _which_arm (string __which_arm))
   (setq _waypoints __waypoints)
   self)
  (:which_arm
   (&optional __which_arm)
   (if __which_arm (setq _which_arm __which_arm)) _which_arm)
  (:waypoints
   (&rest __waypoints)
   (if (keywordp (car __waypoints))
       (send* _waypoints __waypoints)
     (progn
       (if __waypoints (setq _waypoints (car __waypoints)))
       _waypoints)))
  (:serialization-length
   ()
   (+
    ;; string _which_arm
    4 (length _which_arm)
    ;; geometry_msgs/Pose[] _waypoints
    (apply #'+ (send-all _waypoints :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _which_arm
       (write-long (length _which_arm) s) (princ _which_arm s)
     ;; geometry_msgs/Pose[] _waypoints
     (write-long (length _waypoints) s)
     (dolist (elem _waypoints)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _which_arm
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _which_arm (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose[] _waypoints
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _waypoints (let (r) (dotimes (i n) (push (instance geometry_msgs::Pose :init) r)) r))
     (dolist (elem- _waypoints)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass manipulation::PoseSpaceTrajPlanResponse
  :super ros::object
  :slots (_success _message _ros_trajectory ))

(defmethod manipulation::PoseSpaceTrajPlanResponse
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

(defclass manipulation::PoseSpaceTrajPlan
  :super ros::object
  :slots ())

(setf (get manipulation::PoseSpaceTrajPlan :md5sum-) "9a17e1fe673fcb56b1ffec7bac7181f5")
(setf (get manipulation::PoseSpaceTrajPlan :datatype-) "manipulation/PoseSpaceTrajPlan")
(setf (get manipulation::PoseSpaceTrajPlan :request) manipulation::PoseSpaceTrajPlanRequest)
(setf (get manipulation::PoseSpaceTrajPlan :response) manipulation::PoseSpaceTrajPlanResponse)

(defmethod manipulation::PoseSpaceTrajPlanRequest
  (:response () (instance manipulation::PoseSpaceTrajPlanResponse :init)))

(setf (get manipulation::PoseSpaceTrajPlanRequest :md5sum-) "9a17e1fe673fcb56b1ffec7bac7181f5")
(setf (get manipulation::PoseSpaceTrajPlanRequest :datatype-) "manipulation/PoseSpaceTrajPlanRequest")
(setf (get manipulation::PoseSpaceTrajPlanRequest :definition-)
      "# Request
string which_arm               # 手臂选择, \"left\" or \"right\"
geometry_msgs/Pose[] waypoints # 目标路点（笛卡尔空间）

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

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

(setf (get manipulation::PoseSpaceTrajPlanResponse :md5sum-) "9a17e1fe673fcb56b1ffec7bac7181f5")
(setf (get manipulation::PoseSpaceTrajPlanResponse :datatype-) "manipulation/PoseSpaceTrajPlanResponse")
(setf (get manipulation::PoseSpaceTrajPlanResponse :definition-)
      "# Request
string which_arm               # 手臂选择, \"left\" or \"right\"
geometry_msgs/Pose[] waypoints # 目标路点（笛卡尔空间）

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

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



(provide :manipulation/PoseSpaceTrajPlan "9a17e1fe673fcb56b1ffec7bac7181f5")


