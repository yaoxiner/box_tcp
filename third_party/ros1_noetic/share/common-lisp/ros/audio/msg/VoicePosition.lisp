; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude VoicePosition.msg.html

(cl:defclass <VoicePosition> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (azimuth_rad
    :reader azimuth_rad
    :initarg :azimuth_rad
    :type cl:float
    :initform 0.0)
   (elevation_rad
    :reader elevation_rad
    :initarg :elevation_rad
    :type cl:float
    :initform 0.0))
)

(cl:defclass VoicePosition (<VoicePosition>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <VoicePosition>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'VoicePosition)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<VoicePosition> is deprecated: use audio-msg:VoicePosition instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <VoicePosition>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'azimuth_rad-val :lambda-list '(m))
(cl:defmethod azimuth_rad-val ((m <VoicePosition>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:azimuth_rad-val is deprecated.  Use audio-msg:azimuth_rad instead.")
  (azimuth_rad m))

(cl:ensure-generic-function 'elevation_rad-val :lambda-list '(m))
(cl:defmethod elevation_rad-val ((m <VoicePosition>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:elevation_rad-val is deprecated.  Use audio-msg:elevation_rad instead.")
  (elevation_rad m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <VoicePosition>) ostream)
  "Serializes a message object of type '<VoicePosition>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'azimuth_rad))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'elevation_rad))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <VoicePosition>) istream)
  "Deserializes a message object of type '<VoicePosition>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'azimuth_rad) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'elevation_rad) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<VoicePosition>)))
  "Returns string type for a message object of type '<VoicePosition>"
  "audio/VoicePosition")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'VoicePosition)))
  "Returns string type for a message object of type 'VoicePosition"
  "audio/VoicePosition")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<VoicePosition>)))
  "Returns md5sum for a message object of type '<VoicePosition>"
  "879fd08fdf415202ba50b340c1209ed9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'VoicePosition)))
  "Returns md5sum for a message object of type 'VoicePosition"
  "879fd08fdf415202ba50b340c1209ed9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<VoicePosition>)))
  "Returns full string definition for message of type '<VoicePosition>"
  (cl:format cl:nil "# 声源定位结果，反馈说话人相对于机器人的方位（新增 - 需求007.07）~%std_msgs/Header header   # 标准ROS消息头~%float32 azimuth_rad    # 水平方位角(度)，范围-pi/2~~pi/2~%float32 elevation_rad  # 垂直仰角(度)，范围根据机器人neck/waist限位~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'VoicePosition)))
  "Returns full string definition for message of type 'VoicePosition"
  (cl:format cl:nil "# 声源定位结果，反馈说话人相对于机器人的方位（新增 - 需求007.07）~%std_msgs/Header header   # 标准ROS消息头~%float32 azimuth_rad    # 水平方位角(度)，范围-pi/2~~pi/2~%float32 elevation_rad  # 垂直仰角(度)，范围根据机器人neck/waist限位~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <VoicePosition>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <VoicePosition>))
  "Converts a ROS message object to a list"
  (cl:list 'VoicePosition
    (cl:cons ':header (header msg))
    (cl:cons ':azimuth_rad (azimuth_rad msg))
    (cl:cons ':elevation_rad (elevation_rad msg))
))
