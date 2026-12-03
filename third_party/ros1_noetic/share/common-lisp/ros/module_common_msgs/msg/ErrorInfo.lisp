; Auto-generated. Do not edit!


(cl:in-package module_common_msgs-msg)


;//! \htmlinclude ErrorInfo.msg.html

(cl:defclass <ErrorInfo> (roslisp-msg-protocol:ros-message)
  ((code
    :reader code
    :initarg :code
    :type cl:integer
    :initform 0)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass ErrorInfo (<ErrorInfo>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ErrorInfo>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ErrorInfo)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name module_common_msgs-msg:<ErrorInfo> is deprecated: use module_common_msgs-msg:ErrorInfo instead.")))

(cl:ensure-generic-function 'code-val :lambda-list '(m))
(cl:defmethod code-val ((m <ErrorInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader module_common_msgs-msg:code-val is deprecated.  Use module_common_msgs-msg:code instead.")
  (code m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ErrorInfo>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader module_common_msgs-msg:message-val is deprecated.  Use module_common_msgs-msg:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ErrorInfo>) ostream)
  "Serializes a message object of type '<ErrorInfo>"
  (cl:let* ((signed (cl:slot-value msg 'code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ErrorInfo>) istream)
  "Deserializes a message object of type '<ErrorInfo>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ErrorInfo>)))
  "Returns string type for a message object of type '<ErrorInfo>"
  "module_common_msgs/ErrorInfo")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ErrorInfo)))
  "Returns string type for a message object of type 'ErrorInfo"
  "module_common_msgs/ErrorInfo")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ErrorInfo>)))
  "Returns md5sum for a message object of type '<ErrorInfo>"
  "fd26ad6567b9d883df99cfd2cd02a4e8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ErrorInfo)))
  "Returns md5sum for a message object of type 'ErrorInfo"
  "fd26ad6567b9d883df99cfd2cd02a4e8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ErrorInfo>)))
  "Returns full string definition for message of type '<ErrorInfo>"
  (cl:format cl:nil "int32 code          # 算法错误码~%string message      # 错误码详细信息~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ErrorInfo)))
  "Returns full string definition for message of type 'ErrorInfo"
  (cl:format cl:nil "int32 code          # 算法错误码~%string message      # 错误码详细信息~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ErrorInfo>))
  (cl:+ 0
     4
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ErrorInfo>))
  "Converts a ROS message object to a list"
  (cl:list 'ErrorInfo
    (cl:cons ':code (code msg))
    (cl:cons ':message (message msg))
))
