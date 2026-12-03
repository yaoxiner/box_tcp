; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude StreamTTSCommand.msg.html

(cl:defclass <StreamTTSCommand> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (session_id
    :reader session_id
    :initarg :session_id
    :type cl:string
    :initform "")
   (op
    :reader op
    :initarg :op
    :type cl:string
    :initform "")
   (text
    :reader text
    :initarg :text
    :type cl:string
    :initform "")
   (tts_profile
    :reader tts_profile
    :initarg :tts_profile
    :type cl:string
    :initform ""))
)

(cl:defclass StreamTTSCommand (<StreamTTSCommand>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <StreamTTSCommand>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'StreamTTSCommand)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<StreamTTSCommand> is deprecated: use audio-msg:StreamTTSCommand instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <StreamTTSCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'session_id-val :lambda-list '(m))
(cl:defmethod session_id-val ((m <StreamTTSCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:session_id-val is deprecated.  Use audio-msg:session_id instead.")
  (session_id m))

(cl:ensure-generic-function 'op-val :lambda-list '(m))
(cl:defmethod op-val ((m <StreamTTSCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:op-val is deprecated.  Use audio-msg:op instead.")
  (op m))

(cl:ensure-generic-function 'text-val :lambda-list '(m))
(cl:defmethod text-val ((m <StreamTTSCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:text-val is deprecated.  Use audio-msg:text instead.")
  (text m))

(cl:ensure-generic-function 'tts_profile-val :lambda-list '(m))
(cl:defmethod tts_profile-val ((m <StreamTTSCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:tts_profile-val is deprecated.  Use audio-msg:tts_profile instead.")
  (tts_profile m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <StreamTTSCommand>) ostream)
  "Serializes a message object of type '<StreamTTSCommand>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'session_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'session_id))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'op))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'op))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'text))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'text))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'tts_profile))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'tts_profile))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <StreamTTSCommand>) istream)
  "Deserializes a message object of type '<StreamTTSCommand>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'session_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'session_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'op) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'op) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'text) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'text) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'tts_profile) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'tts_profile) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<StreamTTSCommand>)))
  "Returns string type for a message object of type '<StreamTTSCommand>"
  "audio/StreamTTSCommand")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'StreamTTSCommand)))
  "Returns string type for a message object of type 'StreamTTSCommand"
  "audio/StreamTTSCommand")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<StreamTTSCommand>)))
  "Returns md5sum for a message object of type '<StreamTTSCommand>"
  "0f3de241c13b2d48d06697c8a4ba48f1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'StreamTTSCommand)))
  "Returns md5sum for a message object of type 'StreamTTSCommand"
  "0f3de241c13b2d48d06697c8a4ba48f1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<StreamTTSCommand>)))
  "Returns full string definition for message of type '<StreamTTSCommand>"
  (cl:format cl:nil "# 流式 TTS 控制命令~%std_msgs/Header header~%string session_id~%string op~%string text~%string tts_profile~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'StreamTTSCommand)))
  "Returns full string definition for message of type 'StreamTTSCommand"
  (cl:format cl:nil "# 流式 TTS 控制命令~%std_msgs/Header header~%string session_id~%string op~%string text~%string tts_profile~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <StreamTTSCommand>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'session_id))
     4 (cl:length (cl:slot-value msg 'op))
     4 (cl:length (cl:slot-value msg 'text))
     4 (cl:length (cl:slot-value msg 'tts_profile))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <StreamTTSCommand>))
  "Converts a ROS message object to a list"
  (cl:list 'StreamTTSCommand
    (cl:cons ':header (header msg))
    (cl:cons ':session_id (session_id msg))
    (cl:cons ':op (op msg))
    (cl:cons ':text (text msg))
    (cl:cons ':tts_profile (tts_profile msg))
))
