; Auto-generated. Do not edit!


(cl:in-package audio-msg)


;//! \htmlinclude LLMChatResult.msg.html

(cl:defclass <LLMChatResult> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (status
    :reader status
    :initarg :status
    :type cl:integer
    :initform 0)
   (result
    :reader result
    :initarg :result
    :type cl:string
    :initform ""))
)

(cl:defclass LLMChatResult (<LLMChatResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <LLMChatResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'LLMChatResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-msg:<LLMChatResult> is deprecated: use audio-msg:LLMChatResult instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <LLMChatResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:success-val is deprecated.  Use audio-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <LLMChatResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:message-val is deprecated.  Use audio-msg:message instead.")
  (message m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <LLMChatResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:status-val is deprecated.  Use audio-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <LLMChatResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-msg:result-val is deprecated.  Use audio-msg:result instead.")
  (result m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <LLMChatResult>) ostream)
  "Serializes a message object of type '<LLMChatResult>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'status)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'result))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'result))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <LLMChatResult>) istream)
  "Deserializes a message object of type '<LLMChatResult>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'status) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'result) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'result) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<LLMChatResult>)))
  "Returns string type for a message object of type '<LLMChatResult>"
  "audio/LLMChatResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'LLMChatResult)))
  "Returns string type for a message object of type 'LLMChatResult"
  "audio/LLMChatResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<LLMChatResult>)))
  "Returns md5sum for a message object of type '<LLMChatResult>"
  "6981f731c5ee4abca985583ee930b597")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'LLMChatResult)))
  "Returns md5sum for a message object of type 'LLMChatResult"
  "6981f731c5ee4abca985583ee930b597")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<LLMChatResult>)))
  "Returns full string definition for message of type '<LLMChatResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Response~%bool success             # 执行是否成功~%string message           # 返回消息~%int32 status             # 状态码~%string result            # 生成的回复文本~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'LLMChatResult)))
  "Returns full string definition for message of type 'LLMChatResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Response~%bool success             # 执行是否成功~%string message           # 返回消息~%int32 status             # 状态码~%string result            # 生成的回复文本~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <LLMChatResult>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
     4 (cl:length (cl:slot-value msg 'result))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <LLMChatResult>))
  "Converts a ROS message object to a list"
  (cl:list 'LLMChatResult
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status (status msg))
    (cl:cons ':result (result msg))
))
