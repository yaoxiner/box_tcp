; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude NavigationResult.msg.html

(cl:defclass <NavigationResult> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (duration
    :reader duration
    :initarg :duration
    :type cl:real
    :initform 0)
   (distance_deviation
    :reader distance_deviation
    :initarg :distance_deviation
    :type cl:float
    :initform 0.0)
   (heading_deviation
    :reader heading_deviation
    :initarg :heading_deviation
    :type cl:float
    :initform 0.0)
   (state
    :reader state
    :initarg :state
    :type navigation-msg:NavigationState
    :initform (cl:make-instance 'navigation-msg:NavigationState))
   (causes
    :reader causes
    :initarg :causes
    :type (cl:vector navigation-msg:ErrorInfo)
   :initform (cl:make-array 0 :element-type 'navigation-msg:ErrorInfo :initial-element (cl:make-instance 'navigation-msg:ErrorInfo))))
)

(cl:defclass NavigationResult (<NavigationResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <NavigationResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'NavigationResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<NavigationResult> is deprecated: use navigation-msg:NavigationResult instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:header-val is deprecated.  Use navigation-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'duration-val :lambda-list '(m))
(cl:defmethod duration-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:duration-val is deprecated.  Use navigation-msg:duration instead.")
  (duration m))

(cl:ensure-generic-function 'distance_deviation-val :lambda-list '(m))
(cl:defmethod distance_deviation-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:distance_deviation-val is deprecated.  Use navigation-msg:distance_deviation instead.")
  (distance_deviation m))

(cl:ensure-generic-function 'heading_deviation-val :lambda-list '(m))
(cl:defmethod heading_deviation-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:heading_deviation-val is deprecated.  Use navigation-msg:heading_deviation instead.")
  (heading_deviation m))

(cl:ensure-generic-function 'state-val :lambda-list '(m))
(cl:defmethod state-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:state-val is deprecated.  Use navigation-msg:state instead.")
  (state m))

(cl:ensure-generic-function 'causes-val :lambda-list '(m))
(cl:defmethod causes-val ((m <NavigationResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:causes-val is deprecated.  Use navigation-msg:causes instead.")
  (causes m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <NavigationResult>) ostream)
  "Serializes a message object of type '<NavigationResult>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__sec (cl:floor (cl:slot-value msg 'duration)))
        (__nsec (cl:round (cl:* 1e9 (cl:- (cl:slot-value msg 'duration) (cl:floor (cl:slot-value msg 'duration)))))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __sec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 0) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __nsec) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __nsec) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'distance_deviation))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'heading_deviation))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'state) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'causes))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'causes))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <NavigationResult>) istream)
  "Deserializes a message object of type '<NavigationResult>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__sec 0) (__nsec 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __sec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 0) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __nsec) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __nsec) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'duration) (cl:+ (cl:coerce __sec 'cl:double-float) (cl:/ __nsec 1e9))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'distance_deviation) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'heading_deviation) (roslisp-utils:decode-double-float-bits bits)))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'state) istream)
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'causes) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'causes)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'navigation-msg:ErrorInfo))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<NavigationResult>)))
  "Returns string type for a message object of type '<NavigationResult>"
  "navigation/NavigationResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'NavigationResult)))
  "Returns string type for a message object of type 'NavigationResult"
  "navigation/NavigationResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<NavigationResult>)))
  "Returns md5sum for a message object of type '<NavigationResult>"
  "2249a51312f9c72686cfe22d21e2d20e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'NavigationResult)))
  "Returns md5sum for a message object of type 'NavigationResult"
  "2249a51312f9c72686cfe22d21e2d20e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<NavigationResult>)))
  "Returns full string definition for message of type '<NavigationResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%std_msgs/Header header~%duration duration             # 用时 (min)~%float64 distance_deviation    # 到达距离偏差 (m)~%float64 heading_deviation     # 到达航向偏差 (red)~%NavigationState state         # 完成状态 (Succeeded/Failed/Cancelled/Aborted)~%ErrorInfo[] causes            # 未成功原因~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/NavigationState~%# NavigationState.msg~%~%uint8 Idle      = 0~%uint8 Active    = 1~%uint8 Running   = 2~%uint8 Arrived   = 3~%uint8 Canceling = 4~%uint8 Cancelled = 5~%uint8 Succeeded = 6~%uint8 Failed    = 7~%uint8 Error     = 8~%uint8 Aborted   = 9~%uint8 value~%================================================================================~%MSG: navigation/ErrorInfo~%# ErrorInfo.msg~%~%int32 code    # 故障码~%string msg    # 故障描述~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'NavigationResult)))
  "Returns full string definition for message of type 'NavigationResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%std_msgs/Header header~%duration duration             # 用时 (min)~%float64 distance_deviation    # 到达距离偏差 (m)~%float64 heading_deviation     # 到达航向偏差 (red)~%NavigationState state         # 完成状态 (Succeeded/Failed/Cancelled/Aborted)~%ErrorInfo[] causes            # 未成功原因~%~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/NavigationState~%# NavigationState.msg~%~%uint8 Idle      = 0~%uint8 Active    = 1~%uint8 Running   = 2~%uint8 Arrived   = 3~%uint8 Canceling = 4~%uint8 Cancelled = 5~%uint8 Succeeded = 6~%uint8 Failed    = 7~%uint8 Error     = 8~%uint8 Aborted   = 9~%uint8 value~%================================================================================~%MSG: navigation/ErrorInfo~%# ErrorInfo.msg~%~%int32 code    # 故障码~%string msg    # 故障描述~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <NavigationResult>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     8
     8
     8
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'state))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'causes) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <NavigationResult>))
  "Converts a ROS message object to a list"
  (cl:list 'NavigationResult
    (cl:cons ':header (header msg))
    (cl:cons ':duration (duration msg))
    (cl:cons ':distance_deviation (distance_deviation msg))
    (cl:cons ':heading_deviation (heading_deviation msg))
    (cl:cons ':state (state msg))
    (cl:cons ':causes (causes msg))
))
