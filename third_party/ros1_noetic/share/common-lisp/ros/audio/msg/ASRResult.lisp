; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude ASRResult.msg.html

(cl:defclass <ASRResult> (roslisp-msg-protocol:ros-message)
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
   (text
    :reader text
    :initarg :text
    :type cl:string
    :initform "")
   (lid_lang
    :reader lid_lang
    :initarg :lid_lang
    :type cl:string
    :initform "")
   (language
    :reader language
    :initarg :language
    :type cl:string
    :initform "")
   (is_final
    :reader is_final
    :initarg :is_final
    :type cl:boolean
    :initform cl:nil)
   (source_topic
    :reader source_topic
    :initarg :source_topic
    :type cl:string
    :initform ""))
)

(cl:defclass ASRResult (<ASRResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ASRResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ASRResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<ASRResult> is deprecated: use audio-msg:ASRResult instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:header-val is deprecated.  Use audio-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'session_id-val :lambda-list '(m))
(cl:defmethod session_id-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:session_id-val is deprecated.  Use audio-msg:session_id instead.")
  (session_id m))

(cl:ensure-generic-function 'text-val :lambda-list '(m))
(cl:defmethod text-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:text-val is deprecated.  Use audio-msg:text instead.")
  (text m))

(cl:ensure-generic-function 'lid_lang-val :lambda-list '(m))
(cl:defmethod lid_lang-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:lid_lang-val is deprecated.  Use audio-msg:lid_lang instead.")
  (lid_lang m))

(cl:ensure-generic-function 'language-val :lambda-list '(m))
(cl:defmethod language-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:language-val is deprecated.  Use audio-msg:language instead.")
  (language m))

(cl:ensure-generic-function 'is_final-val :lambda-list '(m))
(cl:defmethod is_final-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:is_final-val is deprecated.  Use audio-msg:is_final instead.")
  (is_final m))

(cl:ensure-generic-function 'source_topic-val :lambda-list '(m))
(cl:defmethod source_topic-val ((m <ASRResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:source_topic-val is deprecated.  Use audio-msg:source_topic instead.")
  (source_topic m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ASRResult>) ostream)
  "Serializes a message object of type '<ASRResult>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'session_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'session_id))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'text))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'text))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'lid_lang))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'lid_lang))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'language))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'language))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_final) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'source_topic))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'source_topic))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ASRResult>) istream)
  "Deserializes a message object of type '<ASRResult>"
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
      (cl:setf (cl:slot-value msg 'text) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'text) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'lid_lang) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'lid_lang) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'language) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'language) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'is_final) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'source_topic) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'source_topic) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ASRResult>)))
  "Returns string type for a message object of type '<ASRResult>"
  "audio/ASRResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ASRResult)))
  "Returns string type for a message object of type 'ASRResult"
  "audio/ASRResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ASRResult>)))
  "Returns md5sum for a message object of type '<ASRResult>"
  "2a0522a20c060af03f7c239851ed01d8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ASRResult)))
  "Returns md5sum for a message object of type 'ASRResult"
  "2a0522a20c060af03f7c239851ed01d8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ASRResult>)))
  "Returns full string definition for message of type '<ASRResult>"
  (cl:format cl:nil "# 结构化 ASR 最终结果~%std_msgs/Header header~%string session_id~%string text~%string lid_lang~%string language~%bool is_final~%string source_topic~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ASRResult)))
  "Returns full string definition for message of type 'ASRResult"
  (cl:format cl:nil "# 结构化 ASR 最终结果~%std_msgs/Header header~%string session_id~%string text~%string lid_lang~%string language~%bool is_final~%string source_topic~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ASRResult>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4 (cl:length (cl:slot-value msg 'session_id))
     4 (cl:length (cl:slot-value msg 'text))
     4 (cl:length (cl:slot-value msg 'lid_lang))
     4 (cl:length (cl:slot-value msg 'language))
     1
     4 (cl:length (cl:slot-value msg 'source_topic))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ASRResult>))
  "Converts a ROS message object to a list"
  (cl:list 'ASRResult
    (cl:cons ':header (header msg))
    (cl:cons ':session_id (session_id msg))
    (cl:cons ':text (text msg))
    (cl:cons ':lid_lang (lid_lang msg))
    (cl:cons ':language (language msg))
    (cl:cons ':is_final (is_final msg))
    (cl:cons ':source_topic (source_topic msg))
))
