; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude PlaybackStatus.msg.html

(cl:defclass <PlaybackStatus> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (status
    :reader status
    :initarg :status
    :type cl:fixnum
    :initform 0)
   (source
    :reader source
    :initarg :source
    :type cl:string
    :initform ""))
)

(cl:defclass PlaybackStatus (<PlaybackStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PlaybackStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PlaybackStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<PlaybackStatus> is deprecated: use audio-msg:PlaybackStatus instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <PlaybackStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <PlaybackStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:status-val is deprecated.  Use audio-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'source-val :lambda-list '(m))
(cl:defmethod source-val ((m <PlaybackStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:source-val is deprecated.  Use audio-msg:source instead.")
  (source m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<PlaybackStatus>)))
    "Constants for message type '<PlaybackStatus>"
  '((:IDLE . 0)
    (:PLAYING . 1)
    (:STOPPED . 2))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'PlaybackStatus)))
    "Constants for message type 'PlaybackStatus"
  '((:IDLE . 0)
    (:PLAYING . 1)
    (:STOPPED . 2))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PlaybackStatus>) ostream)
  "Serializes a message object of type '<PlaybackStatus>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'source))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'source))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PlaybackStatus>) istream)
  "Deserializes a message object of type '<PlaybackStatus>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'source) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'source) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PlaybackStatus>)))
  "Returns string type for a message object of type '<PlaybackStatus>"
  "audio/PlaybackStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PlaybackStatus)))
  "Returns string type for a message object of type 'PlaybackStatus"
  "audio/PlaybackStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PlaybackStatus>)))
  "Returns md5sum for a message object of type '<PlaybackStatus>"
  "0c7d313fd56b0cf3197f1937ced5c078")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PlaybackStatus)))
  "Returns md5sum for a message object of type 'PlaybackStatus"
  "0c7d313fd56b0cf3197f1937ced5c078")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PlaybackStatus>)))
  "Returns full string definition for message of type '<PlaybackStatus>"
  (cl:format cl:nil "# 播放状态通知~%# 仅在状态变化时发布，上游订阅即可感知播放完成/被打断~%~%std_msgs/Header header~%uint8 status              # 播放状态~%string source             # 播放源: \"stream\" / \"file\" / \"\"~%~%uint8 IDLE=0              # 空闲 (播放自然结束)~%uint8 PLAYING=1           # 正在播放~%uint8 STOPPED=2           # 被打断 (stop service 调用)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PlaybackStatus)))
  "Returns full string definition for message of type 'PlaybackStatus"
  (cl:format cl:nil "# 播放状态通知~%# 仅在状态变化时发布，上游订阅即可感知播放完成/被打断~%~%std_msgs/Header header~%uint8 status              # 播放状态~%string source             # 播放源: \"stream\" / \"file\" / \"\"~%~%uint8 IDLE=0              # 空闲 (播放自然结束)~%uint8 PLAYING=1           # 正在播放~%uint8 STOPPED=2           # 被打断 (stop service 调用)~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PlaybackStatus>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     4 (cl:length (cl:slot-value msg 'source))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PlaybackStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'PlaybackStatus
    (cl:cons ':header (header msg))
    (cl:cons ':status (status msg))
    (cl:cons ':source (source msg))
))
