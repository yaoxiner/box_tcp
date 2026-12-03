; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude JointSpaceTrajPlan-request.msg.html

(cl:defclass <JointSpaceTrajPlan-request> (roslisp-msg-protocol:ros-message)
  ((which_arm
    :reader which_arm
    :initarg :which_arm
    :type cl:string
    :initform "")
   (joint_states
    :reader joint_states
    :initarg :joint_states
    :type (cl:vector sensor_msgs-msg:JointState)
   :initform (cl:make-array 0 :element-type 'sensor_msgs-msg:JointState :initial-element (cl:make-instance 'sensor_msgs-msg:JointState))))
)

(cl:defclass JointSpaceTrajPlan-request (<JointSpaceTrajPlan-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JointSpaceTrajPlan-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JointSpaceTrajPlan-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<JointSpaceTrajPlan-request> is deprecated: use manipulation-srv:JointSpaceTrajPlan-request instead.")))

(cl:ensure-generic-function 'which_arm-val :lambda-list '(m))
(cl:defmethod which_arm-val ((m <JointSpaceTrajPlan-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:which_arm-val is deprecated.  Use manipulation-srv:which_arm instead.")
  (which_arm m))

(cl:ensure-generic-function 'joint_states-val :lambda-list '(m))
(cl:defmethod joint_states-val ((m <JointSpaceTrajPlan-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:joint_states-val is deprecated.  Use manipulation-srv:joint_states instead.")
  (joint_states m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JointSpaceTrajPlan-request>) ostream)
  "Serializes a message object of type '<JointSpaceTrajPlan-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'which_arm))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'which_arm))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'joint_states))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'joint_states))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JointSpaceTrajPlan-request>) istream)
  "Deserializes a message object of type '<JointSpaceTrajPlan-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'which_arm) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'which_arm) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'joint_states) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'joint_states)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'sensor_msgs-msg:JointState))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JointSpaceTrajPlan-request>)))
  "Returns string type for a service object of type '<JointSpaceTrajPlan-request>"
  "manipulation/JointSpaceTrajPlanRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointSpaceTrajPlan-request)))
  "Returns string type for a service object of type 'JointSpaceTrajPlan-request"
  "manipulation/JointSpaceTrajPlanRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JointSpaceTrajPlan-request>)))
  "Returns md5sum for a message object of type '<JointSpaceTrajPlan-request>"
  "5cd4107ee238f2568f311bbd0ae619db")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JointSpaceTrajPlan-request)))
  "Returns md5sum for a message object of type 'JointSpaceTrajPlan-request"
  "5cd4107ee238f2568f311bbd0ae619db")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JointSpaceTrajPlan-request>)))
  "Returns full string definition for message of type '<JointSpaceTrajPlan-request>"
  (cl:format cl:nil "# Request~%string which_arm                  # 手臂选择, \"left\" or \"right\"~%sensor_msgs/JointState[] joint_states # 一系列的关节状态目标点（航点）~%~%================================================================================~%MSG: sensor_msgs/JointState~%# This is a message that holds data to describe the state of a set of torque controlled joints. ~%#~%# The state of each joint (revolute or prismatic) is defined by:~%#  * the position of the joint (rad or m),~%#  * the velocity of the joint (rad/s or m/s) and ~%#  * the effort that is applied in the joint (Nm or N).~%#~%# Each joint is uniquely identified by its name~%# The header specifies the time at which the joint states were recorded. All the joint states~%# in one message have to be recorded at the same time.~%#~%# This message consists of a multiple arrays, one for each part of the joint state. ~%# The goal is to make each of the fields optional. When e.g. your joints have no~%# effort associated with them, you can leave the effort array empty. ~%#~%# All arrays in this message should have the same size, or be empty.~%# This is the only way to uniquely associate the joint name with the correct~%# states.~%~%~%Header header~%~%string[] name~%float64[] position~%float64[] velocity~%float64[] effort~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JointSpaceTrajPlan-request)))
  "Returns full string definition for message of type 'JointSpaceTrajPlan-request"
  (cl:format cl:nil "# Request~%string which_arm                  # 手臂选择, \"left\" or \"right\"~%sensor_msgs/JointState[] joint_states # 一系列的关节状态目标点（航点）~%~%================================================================================~%MSG: sensor_msgs/JointState~%# This is a message that holds data to describe the state of a set of torque controlled joints. ~%#~%# The state of each joint (revolute or prismatic) is defined by:~%#  * the position of the joint (rad or m),~%#  * the velocity of the joint (rad/s or m/s) and ~%#  * the effort that is applied in the joint (Nm or N).~%#~%# Each joint is uniquely identified by its name~%# The header specifies the time at which the joint states were recorded. All the joint states~%# in one message have to be recorded at the same time.~%#~%# This message consists of a multiple arrays, one for each part of the joint state. ~%# The goal is to make each of the fields optional. When e.g. your joints have no~%# effort associated with them, you can leave the effort array empty. ~%#~%# All arrays in this message should have the same size, or be empty.~%# This is the only way to uniquely associate the joint name with the correct~%# states.~%~%~%Header header~%~%string[] name~%float64[] position~%float64[] velocity~%float64[] effort~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JointSpaceTrajPlan-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'which_arm))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'joint_states) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JointSpaceTrajPlan-request>))
  "Converts a ROS message object to a list"
  (cl:list 'JointSpaceTrajPlan-request
    (cl:cons ':which_arm (which_arm msg))
    (cl:cons ':joint_states (joint_states msg))
))
;//! \htmlinclude JointSpaceTrajPlan-response.msg.html

(cl:defclass <JointSpaceTrajPlan-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (ros_trajectory
    :reader ros_trajectory
    :initarg :ros_trajectory
    :type trajectory_msgs-msg:JointTrajectory
    :initform (cl:make-instance 'trajectory_msgs-msg:JointTrajectory)))
)

(cl:defclass JointSpaceTrajPlan-response (<JointSpaceTrajPlan-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JointSpaceTrajPlan-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JointSpaceTrajPlan-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<JointSpaceTrajPlan-response> is deprecated: use manipulation-srv:JointSpaceTrajPlan-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <JointSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <JointSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'ros_trajectory-val :lambda-list '(m))
(cl:defmethod ros_trajectory-val ((m <JointSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:ros_trajectory-val is deprecated.  Use manipulation-srv:ros_trajectory instead.")
  (ros_trajectory m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JointSpaceTrajPlan-response>) ostream)
  "Serializes a message object of type '<JointSpaceTrajPlan-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'ros_trajectory) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JointSpaceTrajPlan-response>) istream)
  "Deserializes a message object of type '<JointSpaceTrajPlan-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'ros_trajectory) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JointSpaceTrajPlan-response>)))
  "Returns string type for a service object of type '<JointSpaceTrajPlan-response>"
  "manipulation/JointSpaceTrajPlanResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointSpaceTrajPlan-response)))
  "Returns string type for a service object of type 'JointSpaceTrajPlan-response"
  "manipulation/JointSpaceTrajPlanResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JointSpaceTrajPlan-response>)))
  "Returns md5sum for a message object of type '<JointSpaceTrajPlan-response>"
  "5cd4107ee238f2568f311bbd0ae619db")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JointSpaceTrajPlan-response)))
  "Returns md5sum for a message object of type 'JointSpaceTrajPlan-response"
  "5cd4107ee238f2568f311bbd0ae619db")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JointSpaceTrajPlan-response>)))
  "Returns full string definition for message of type '<JointSpaceTrajPlan-response>"
  (cl:format cl:nil "# Response~%bool success                      # 是否成功~%string message                    # 反馈信息~%trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectory~%Header header~%string[] joint_names~%JointTrajectoryPoint[] points~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectoryPoint~%# Each trajectory point specifies either positions[, velocities[, accelerations]]~%# or positions[, effort] for the trajectory to be executed.~%# All specified values are in the same order as the joint names in JointTrajectory.msg~%~%float64[] positions~%float64[] velocities~%float64[] accelerations~%float64[] effort~%duration time_from_start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JointSpaceTrajPlan-response)))
  "Returns full string definition for message of type 'JointSpaceTrajPlan-response"
  (cl:format cl:nil "# Response~%bool success                      # 是否成功~%string message                    # 反馈信息~%trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectory~%Header header~%string[] joint_names~%JointTrajectoryPoint[] points~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectoryPoint~%# Each trajectory point specifies either positions[, velocities[, accelerations]]~%# or positions[, effort] for the trajectory to be executed.~%# All specified values are in the same order as the joint names in JointTrajectory.msg~%~%float64[] positions~%float64[] velocities~%float64[] accelerations~%float64[] effort~%duration time_from_start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JointSpaceTrajPlan-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'ros_trajectory))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JointSpaceTrajPlan-response>))
  "Converts a ROS message object to a list"
  (cl:list 'JointSpaceTrajPlan-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':ros_trajectory (ros_trajectory msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'JointSpaceTrajPlan)))
  'JointSpaceTrajPlan-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'JointSpaceTrajPlan)))
  'JointSpaceTrajPlan-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointSpaceTrajPlan)))
  "Returns string type for a service object of type '<JointSpaceTrajPlan>"
  "manipulation/JointSpaceTrajPlan")