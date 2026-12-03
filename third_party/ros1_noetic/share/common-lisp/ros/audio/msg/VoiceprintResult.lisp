; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude VoiceprintResult.msg.html

(cl:defclass <VoiceprintResult> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (recognized
    :reader recognized
    :initarg :recognized
    :type cl:boolean
    :initform cl:nil)
   (user_id
    :reader user_id
    :initarg :user_id
    :type cl:string
    :initform "")
   (confidence
    :reader confidence
    :initarg :confidence
    :type cl:float
    :initform 0.0))
)

(cl:defclass VoiceprintResult (<VoiceprintResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <VoiceprintResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'VoiceprintResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<VoiceprintResult> is deprecated: use audio-msg:VoiceprintResult instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <VoiceprintResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'recognized-val :lambda-list '(m))
(cl:defmethod recognized-val ((m <VoiceprintResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:recognized-val is deprecated.  Use audio-msg:recognized instead.")
  (recognized m))

(cl:ensure-generic-function 'user_id-val :lambda-list '(m))
(cl:defmethod user_id-val ((m <VoiceprintResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:user_id-val is deprecated.  Use audio-msg:user_id instead.")
  (user_id m))

(cl:ensure-generic-function 'confidence-val :lambda-list '(m))
(cl:defmethod confidence-val ((m <VoiceprintResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:confidence-val is deprecated.  Use audio-msg:confidence instead.")
  (confidence m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <VoiceprintResult>) ostream)
  "Serializes a message object of type '<VoiceprintResult>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'recognized) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'user_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'user_id))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'confidence))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <VoiceprintResult>) istream)
  "Deserializes a message object of type '<VoiceprintResult>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:slot-value msg 'recognized) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'user_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'user_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'confidence) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<VoiceprintResult>)))
  "Returns string type for a message object of type '<VoiceprintResult>"
  "audio/VoiceprintResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'VoiceprintResult)))
  "Returns string type for a message object of type 'VoiceprintResult"
  "audio/VoiceprintResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<VoiceprintResult>)))
  "Returns md5sum for a message object of type '<VoiceprintResult>"
  "28df6798831f3bffb0248f71806113e9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'VoiceprintResult)))
  "Returns md5sum for a message object of type 'VoiceprintResult"
  "28df6798831f3bffb0248f71806113e9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<VoiceprintResult>)))
  "Returns full string definition for message of type '<VoiceprintResult>"
  (cl:format cl:nil "# 声纹识别结果，包含用户身份和偏好信息~%std_msgs/Header header   # 标准ROS消息头~%bool recognized          # 是否识别成功~%string user_id           # 用户唯一标识~%float32 confidence       # 识别置信度~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'VoiceprintResult)))
  "Returns full string definition for message of type 'VoiceprintResult"
  (cl:format cl:nil "# 声纹识别结果，包含用户身份和偏好信息~%std_msgs/Header header   # 标准ROS消息头~%bool recognized          # 是否识别成功~%string user_id           # 用户唯一标识~%float32 confidence       # 识别置信度~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <VoiceprintResult>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     4 (cl:length (cl:slot-value msg 'user_id))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <VoiceprintResult>))
  "Converts a ROS message object to a list"
  (cl:list 'VoiceprintResult
    (cl:cons ':header (header msg))
    (cl:cons ':recognized (recognized msg))
    (cl:cons ':user_id (user_id msg))
    (cl:cons ':confidence (confidence msg))
))
