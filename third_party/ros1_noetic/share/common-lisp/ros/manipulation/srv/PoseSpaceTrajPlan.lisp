; Auto-generated. Do not edit!


(cl:in-package manipulation-srv)


;//! \htmlinclude PoseSpaceTrajPlan-request.msg.html

(cl:defclass <PoseSpaceTrajPlan-request> (roslisp-msg-protocol:ros-message)
  ((which_arm
    :reader which_arm
    :initarg :which_arm
    :type cl:string
    :initform "")
   (waypoints
    :reader waypoints
    :initarg :waypoints
    :type (cl:vector geometry_msgs-msg:Pose)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Pose :initial-element (cl:make-instance 'geometry_msgs-msg:Pose))))
)

(cl:defclass PoseSpaceTrajPlan-request (<PoseSpaceTrajPlan-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PoseSpaceTrajPlan-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PoseSpaceTrajPlan-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<PoseSpaceTrajPlan-request> is deprecated: use manipulation-srv:PoseSpaceTrajPlan-request instead.")))

(cl:ensure-generic-function 'which_arm-val :lambda-list '(m))
(cl:defmethod which_arm-val ((m <PoseSpaceTrajPlan-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:which_arm-val is deprecated.  Use manipulation-srv:which_arm instead.")
  (which_arm m))

(cl:ensure-generic-function 'waypoints-val :lambda-list '(m))
(cl:defmethod waypoints-val ((m <PoseSpaceTrajPlan-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:waypoints-val is deprecated.  Use manipulation-srv:waypoints instead.")
  (waypoints m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PoseSpaceTrajPlan-request>) ostream)
  "Serializes a message object of type '<PoseSpaceTrajPlan-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'which_arm))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'which_arm))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'waypoints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'waypoints))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PoseSpaceTrajPlan-request>) istream)
  "Deserializes a message object of type '<PoseSpaceTrajPlan-request>"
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
  (cl:setf (cl:slot-value msg 'waypoints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'waypoints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Pose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PoseSpaceTrajPlan-request>)))
  "Returns string type for a service object of type '<PoseSpaceTrajPlan-request>"
  "manipulation/PoseSpaceTrajPlanRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseSpaceTrajPlan-request)))
  "Returns string type for a service object of type 'PoseSpaceTrajPlan-request"
  "manipulation/PoseSpaceTrajPlanRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PoseSpaceTrajPlan-request>)))
  "Returns md5sum for a message object of type '<PoseSpaceTrajPlan-request>"
  "9a17e1fe673fcb56b1ffec7bac7181f5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PoseSpaceTrajPlan-request)))
  "Returns md5sum for a message object of type 'PoseSpaceTrajPlan-request"
  "9a17e1fe673fcb56b1ffec7bac7181f5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PoseSpaceTrajPlan-request>)))
  "Returns full string definition for message of type '<PoseSpaceTrajPlan-request>"
  (cl:format cl:nil "# Request~%string which_arm               # 手臂选择, \"left\" or \"right\"~%geometry_msgs/Pose[] waypoints # 目标路点（笛卡尔空间）~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PoseSpaceTrajPlan-request)))
  "Returns full string definition for message of type 'PoseSpaceTrajPlan-request"
  (cl:format cl:nil "# Request~%string which_arm               # 手臂选择, \"left\" or \"right\"~%geometry_msgs/Pose[] waypoints # 目标路点（笛卡尔空间）~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PoseSpaceTrajPlan-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'which_arm))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'waypoints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PoseSpaceTrajPlan-request>))
  "Converts a ROS message object to a list"
  (cl:list 'PoseSpaceTrajPlan-request
    (cl:cons ':which_arm (which_arm msg))
    (cl:cons ':waypoints (waypoints msg))
))
;//! \htmlinclude PoseSpaceTrajPlan-response.msg.html

(cl:defclass <PoseSpaceTrajPlan-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass PoseSpaceTrajPlan-response (<PoseSpaceTrajPlan-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PoseSpaceTrajPlan-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PoseSpaceTrajPlan-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name manipulation-srv:<PoseSpaceTrajPlan-response> is deprecated: use manipulation-srv:PoseSpaceTrajPlan-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <PoseSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:success-val is deprecated.  Use manipulation-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <PoseSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:message-val is deprecated.  Use manipulation-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'ros_trajectory-val :lambda-list '(m))
(cl:defmethod ros_trajectory-val ((m <PoseSpaceTrajPlan-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader manipulation-srv:ros_trajectory-val is deprecated.  Use manipulation-srv:ros_trajectory instead.")
  (ros_trajectory m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PoseSpaceTrajPlan-response>) ostream)
  "Serializes a message object of type '<PoseSpaceTrajPlan-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'ros_trajectory) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PoseSpaceTrajPlan-response>) istream)
  "Deserializes a message object of type '<PoseSpaceTrajPlan-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PoseSpaceTrajPlan-response>)))
  "Returns string type for a service object of type '<PoseSpaceTrajPlan-response>"
  "manipulation/PoseSpaceTrajPlanResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseSpaceTrajPlan-response)))
  "Returns string type for a service object of type 'PoseSpaceTrajPlan-response"
  "manipulation/PoseSpaceTrajPlanResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PoseSpaceTrajPlan-response>)))
  "Returns md5sum for a message object of type '<PoseSpaceTrajPlan-response>"
  "9a17e1fe673fcb56b1ffec7bac7181f5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PoseSpaceTrajPlan-response)))
  "Returns md5sum for a message object of type 'PoseSpaceTrajPlan-response"
  "9a17e1fe673fcb56b1ffec7bac7181f5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PoseSpaceTrajPlan-response>)))
  "Returns full string definition for message of type '<PoseSpaceTrajPlan-response>"
  (cl:format cl:nil "# Response~%bool success                      # 是否成功~%string message                    # 反馈信息~%trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectory~%Header header~%string[] joint_names~%JointTrajectoryPoint[] points~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectoryPoint~%# Each trajectory point specifies either positions[, velocities[, accelerations]]~%# or positions[, effort] for the trajectory to be executed.~%# All specified values are in the same order as the joint names in JointTrajectory.msg~%~%float64[] positions~%float64[] velocities~%float64[] accelerations~%float64[] effort~%duration time_from_start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PoseSpaceTrajPlan-response)))
  "Returns full string definition for message of type 'PoseSpaceTrajPlan-response"
  (cl:format cl:nil "# Response~%bool success                      # 是否成功~%string message                    # 反馈信息~%trajectory_msgs/JointTrajectory ros_trajectory # 规划生成的关节空间轨迹~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectory~%Header header~%string[] joint_names~%JointTrajectoryPoint[] points~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: trajectory_msgs/JointTrajectoryPoint~%# Each trajectory point specifies either positions[, velocities[, accelerations]]~%# or positions[, effort] for the trajectory to be executed.~%# All specified values are in the same order as the joint names in JointTrajectory.msg~%~%float64[] positions~%float64[] velocities~%float64[] accelerations~%float64[] effort~%duration time_from_start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PoseSpaceTrajPlan-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'ros_trajectory))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PoseSpaceTrajPlan-response>))
  "Converts a ROS message object to a list"
  (cl:list 'PoseSpaceTrajPlan-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':ros_trajectory (ros_trajectory msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'PoseSpaceTrajPlan)))
  'PoseSpaceTrajPlan-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'PoseSpaceTrajPlan)))
  'PoseSpaceTrajPlan-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PoseSpaceTrajPlan)))
  "Returns string type for a service object of type '<PoseSpaceTrajPlan>"
  "manipulation/PoseSpaceTrajPlan")