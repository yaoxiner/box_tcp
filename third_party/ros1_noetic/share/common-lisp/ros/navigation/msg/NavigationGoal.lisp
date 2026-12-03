; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude NavigationGoal.msg.html

(cl:defclass <NavigationGoal> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (task_type
    :reader task_type
    :initarg :task_type
    :type navigation-msg:TaskType
    :initform (cl:make-instance 'navigation-msg:TaskType))
   (waypoints
    :reader waypoints
    :initarg :waypoints
    :type (cl:vector navigation-msg:Waypoint)
   :initform (cl:make-array 0 :element-type 'navigation-msg:Waypoint :initial-element (cl:make-instance 'navigation-msg:Waypoint)))
   (translation
    :reader translation
    :initarg :translation
    :type navigation-msg:Translation
    :initform (cl:make-instance 'navigation-msg:Translation)))
)

(cl:defclass NavigationGoal (<NavigationGoal>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <NavigationGoal>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'NavigationGoal)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<NavigationGoal> is deprecated: use navigation-msg:NavigationGoal instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <NavigationGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:header-val is deprecated.  Use navigation-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'task_type-val :lambda-list '(m))
(cl:defmethod task_type-val ((m <NavigationGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:task_type-val is deprecated.  Use navigation-msg:task_type instead.")
  (task_type m))

(cl:ensure-generic-function 'waypoints-val :lambda-list '(m))
(cl:defmethod waypoints-val ((m <NavigationGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:waypoints-val is deprecated.  Use navigation-msg:waypoints instead.")
  (waypoints m))

(cl:ensure-generic-function 'translation-val :lambda-list '(m))
(cl:defmethod translation-val ((m <NavigationGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:translation-val is deprecated.  Use navigation-msg:translation instead.")
  (translation m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <NavigationGoal>) ostream)
  "Serializes a message object of type '<NavigationGoal>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'task_type) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'waypoints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'waypoints))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'translation) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <NavigationGoal>) istream)
  "Deserializes a message object of type '<NavigationGoal>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'task_type) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'waypoints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'waypoints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'navigation-msg:Waypoint))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'translation) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<NavigationGoal>)))
  "Returns string type for a message object of type '<NavigationGoal>"
  "navigation/NavigationGoal")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'NavigationGoal)))
  "Returns string type for a message object of type 'NavigationGoal"
  "navigation/NavigationGoal")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<NavigationGoal>)))
  "Returns md5sum for a message object of type '<NavigationGoal>"
  "9e7477ebda4d8b722bc4784676da52ad")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'NavigationGoal)))
  "Returns md5sum for a message object of type 'NavigationGoal"
  "9e7477ebda4d8b722bc4784676da52ad")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<NavigationGoal>)))
  "Returns full string definition for message of type '<NavigationGoal>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Navigation.action~%~%std_msgs/Header header~%TaskType task_type            # 任务类型~%Waypoint[] waypoints          # 路径点 (最后一个为目标点, 其余为途经点; size >= 1)~%Translation translation       # 平移要求~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/TaskType~%# TaskType.msg~%~%uint8 Routine = 0~%uint8 Charge  = 1~%uint8 Parking = 2~%uint8 Carry   = 3~%uint8 Pushing = 4~%uint8 Towing  = 5~%uint8 value~%================================================================================~%MSG: navigation/Waypoint~%# Waypoint.msg~%~%geometry_msgs/Pose pose       # 位姿~%float64 distance_tolerance    # 最大到达距离偏差(m)~%float64 heading_tolerance     # 最大到达偏航偏差(rad)~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%================================================================================~%MSG: navigation/Translation~%#Translation.msg~%~%bool enable       # 是否启用~%float64 heading   # 平移航向~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'NavigationGoal)))
  "Returns full string definition for message of type 'NavigationGoal"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Navigation.action~%~%std_msgs/Header header~%TaskType task_type            # 任务类型~%Waypoint[] waypoints          # 路径点 (最后一个为目标点, 其余为途经点; size >= 1)~%Translation translation       # 平移要求~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/TaskType~%# TaskType.msg~%~%uint8 Routine = 0~%uint8 Charge  = 1~%uint8 Parking = 2~%uint8 Carry   = 3~%uint8 Pushing = 4~%uint8 Towing  = 5~%uint8 value~%================================================================================~%MSG: navigation/Waypoint~%# Waypoint.msg~%~%geometry_msgs/Pose pose       # 位姿~%float64 distance_tolerance    # 最大到达距离偏差(m)~%float64 heading_tolerance     # 最大到达偏航偏差(rad)~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%================================================================================~%MSG: navigation/Translation~%#Translation.msg~%~%bool enable       # 是否启用~%float64 heading   # 平移航向~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <NavigationGoal>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'task_type))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'waypoints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'translation))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <NavigationGoal>))
  "Converts a ROS message object to a list"
  (cl:list 'NavigationGoal
    (cl:cons ':header (header msg))
    (cl:cons ':task_type (task_type msg))
    (cl:cons ':waypoints (waypoints msg))
    (cl:cons ':translation (translation msg))
))
