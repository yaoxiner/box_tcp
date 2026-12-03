; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude AsrResult.msg.html

(cl:defclass <AsrResult> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (text
    :reader text
    :initarg :text
    :type cl:string
    :initform "")
   (is_final
    :reader is_final
    :initarg :is_final
    :type cl:boolean
    :initform cl:nil)
   (confidence
    :reader confidence
    :initarg :confidence
    :type cl:float
    :initform 0.0)
   (language
    :reader language
    :initarg :language
    :type cl:string
    :initform ""))
)

(cl:defclass AsrResult (<AsrResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <AsrResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'AsrResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<AsrResult> is deprecated: use audio-msg:AsrResult instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <AsrResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'text-val :lambda-list '(m))
(cl:defmethod text-val ((m <AsrResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:text-val is deprecated.  Use audio-msg:text instead.")
  (text m))

(cl:ensure-generic-function 'is_final-val :lambda-list '(m))
(cl:defmethod is_final-val ((m <AsrResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:is_final-val is deprecated.  Use audio-msg:is_final instead.")
  (is_final m))

(cl:ensure-generic-function 'confidence-val :lambda-list '(m))
(cl:defmethod confidence-val ((m <AsrResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:confidence-val is deprecated.  Use audio-msg:confidence instead.")
  (confidence m))

(cl:ensure-generic-function 'language-val :lambda-list '(m))
(cl:defmethod language-val ((m <AsrResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:language-val is deprecated.  Use audio-msg:language instead.")
  (language m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <AsrResult>) ostream)
  "Serializes a message object of type '<AsrResult>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'text))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'text))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_final) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'confidence))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'language))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'language))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <AsrResult>) istream)
  "Deserializes a message object of type '<AsrResult>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'text) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'text) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'is_final) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'confidence) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'language) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'language) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<AsrResult>)))
  "Returns string type for a message object of type '<AsrResult>"
  "audio/AsrResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'AsrResult)))
  "Returns string type for a message object of type 'AsrResult"
  "audio/AsrResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<AsrResult>)))
  "Returns md5sum for a message object of type '<AsrResult>"
  "ed4358b681fe5f81ba1a0e9dd265f13b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'AsrResult)))
  "Returns md5sum for a message object of type 'AsrResult"
  "ed4358b681fe5f81ba1a0e9dd265f13b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<AsrResult>)))
  "Returns full string definition for message of type '<AsrResult>"
  (cl:format cl:nil "# 语音识别文本结果流~%std_msgs/Header header   # 标准ROS消息头~%string text              # 识别文本~%bool is_final            # 是否为最后一帧           ~%float32 confidence       # 文本置信度~%string language          # 检测到的语言(zh/en/yue/ja/ko)~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'AsrResult)))
  "Returns full string definition for message of type 'AsrResult"
  (cl:format cl:nil "# 语音识别文本结果流~%std_msgs/Header header   # 标准ROS消息头~%string text              # 识别文本~%bool is_final            # 是否为最后一帧           ~%float32 confidence       # 文本置信度~%string language          # 检测到的语言(zh/en/yue/ja/ko)~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <AsrResult>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'text))
     1
     4
     4 (cl:length (cl:slot-value msg 'language))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <AsrResult>))
  "Converts a ROS message object to a list"
  (cl:list 'AsrResult
    (cl:cons ':header (header msg))
    (cl:cons ':text (text msg))
    (cl:cons ':is_final (is_final msg))
    (cl:cons ':confidence (confidence msg))
    (cl:cons ':language (language msg))
))
