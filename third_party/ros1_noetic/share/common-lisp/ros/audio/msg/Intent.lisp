; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude Intent.msg.html

(cl:defclass <Intent> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (intent_type
    :reader intent_type
    :initarg :intent_type
    :type cl:integer
    :initform 0)
   (intent_param
    :reader intent_param
    :initarg :intent_param
    :type cl:string
    :initform ""))
)

(cl:defclass Intent (<Intent>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Intent>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Intent)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<Intent> is deprecated: use audio-msg:Intent instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <Intent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'intent_type-val :lambda-list '(m))
(cl:defmethod intent_type-val ((m <Intent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:intent_type-val is deprecated.  Use audio-msg:intent_type instead.")
  (intent_type m))

(cl:ensure-generic-function 'intent_param-val :lambda-list '(m))
(cl:defmethod intent_param-val ((m <Intent>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:intent_param-val is deprecated.  Use audio-msg:intent_param instead.")
  (intent_param m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Intent>) ostream)
  "Serializes a message object of type '<Intent>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let* ((signed (cl:slot-value msg 'intent_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'intent_param))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'intent_param))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Intent>) istream)
  "Deserializes a message object of type '<Intent>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'intent_type) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'intent_param) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'intent_param) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Intent>)))
  "Returns string type for a message object of type '<Intent>"
  "audio/Intent")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Intent)))
  "Returns string type for a message object of type 'Intent"
  "audio/Intent")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Intent>)))
  "Returns md5sum for a message object of type '<Intent>"
  "f38ae1a28ba8650f41d4d940483dca28")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Intent)))
  "Returns md5sum for a message object of type 'Intent"
  "f38ae1a28ba8650f41d4d940483dca28")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Intent>)))
  "Returns full string definition for message of type '<Intent>"
  (cl:format cl:nil "# 解析出的用户意图~%std_msgs/Header header   # 标准ROS消息头~%int32 intent_type       # 意图类型 (FACE_TO/PICK_PLACE/GESTURE/MOVE/ACTION_GENERATE/SENSOR_OPERATE)~%string intent_param      #意图的参数，是个json格式文件，由应用解析~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Intent)))
  "Returns full string definition for message of type 'Intent"
  (cl:format cl:nil "# 解析出的用户意图~%std_msgs/Header header   # 标准ROS消息头~%int32 intent_type       # 意图类型 (FACE_TO/PICK_PLACE/GESTURE/MOVE/ACTION_GENERATE/SENSOR_OPERATE)~%string intent_param      #意图的参数，是个json格式文件，由应用解析~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Intent>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4 (cl:length (cl:slot-value msg 'intent_param))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Intent>))
  "Converts a ROS message object to a list"
  (cl:list 'Intent
    (cl:cons ':header (header msg))
    (cl:cons ':intent_type (intent_type msg))
    (cl:cons ':intent_param (intent_param msg))
))
