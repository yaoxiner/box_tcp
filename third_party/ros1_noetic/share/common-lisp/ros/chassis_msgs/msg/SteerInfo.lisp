; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude SteerInfo.msg.html

(cl:defclass <SteerInfo> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (steer_info
    :reader steer_info
    :initarg :steer_info
    :type (cl:vector chassis_msgs-msg:SteerState)
   :initform (cl:make-array 0 :element-type 'chassis_msgs-msg:SteerState :initial-element (cl:make-instance 'chassis_msgs-msg:SteerState))))
)

(cl:defclass SteerInfo (<SteerInfo>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerInfo>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerInfo)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<SteerInfo> is deprecated: use chassis_msgs-msg:SteerInfo instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <SteerInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:header-val is deprecated.  Use chassis_msgs-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'steer_info-val :lambda-list '(m))
(cl:defmethod steer_info-val ((m <SteerInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:steer_info-val is deprecated.  Use chassis_msgs-msg:steer_info instead.")
  (steer_info m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerInfo>) ostream)
  "Serializes a message object of type '<SteerInfo>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'steer_info))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'steer_info))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerInfo>) istream)
  "Deserializes a message object of type '<SteerInfo>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'steer_info) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'steer_info)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'chassis_msgs-msg:SteerState))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerInfo>)))
  "Returns string type for a message object of type '<SteerInfo>"
  "chassis_msgs/SteerInfo")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerInfo)))
  "Returns string type for a message object of type 'SteerInfo"
  "chassis_msgs/SteerInfo")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerInfo>)))
  "Returns md5sum for a message object of type '<SteerInfo>"
  "d510c7a736d7868e405006a9f5cfbe47")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerInfo)))
  "Returns md5sum for a message object of type 'SteerInfo"
  "d510c7a736d7868e405006a9f5cfbe47")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerInfo>)))
  "Returns full string definition for message of type '<SteerInfo>"
  (cl:format cl:nil "std_msgs/Header header~%SteerState[] steer_info~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/SteerState~%# WheelStatus.msg~%string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）~%float64 steering_angle   # 转向角（rad）~%float64 travel_speed     # 行驶速度（m/s）~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerInfo)))
  "Returns full string definition for message of type 'SteerInfo"
  (cl:format cl:nil "std_msgs/Header header~%SteerState[] steer_info~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: chassis_msgs/SteerState~%# WheelStatus.msg~%string wheel_id        # 车轮ID（如\"front\"/\"rear_left\"）~%float64 steering_angle   # 转向角（rad）~%float64 travel_speed     # 行驶速度（m/s）~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerInfo>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'steer_info) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerInfo>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerInfo
    (cl:cons ':header (header msg))
    (cl:cons ':steer_info (steer_info msg))
))
