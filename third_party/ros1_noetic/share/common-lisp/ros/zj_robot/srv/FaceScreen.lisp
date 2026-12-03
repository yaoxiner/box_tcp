; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude FaceScreen-request.msg.html

(cl:defclass <FaceScreen-request> (roslisp-msg-protocol:ros-message)
  ((text
    :reader text
    :initarg :text
    :type cl:string
    :initform "")
   (force_stop
    :reader force_stop
    :initarg :force_stop
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass FaceScreen-request (<FaceScreen-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FaceScreen-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FaceScreen-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<FaceScreen-request> is deprecated: use zj_robot-srv:FaceScreen-request instead.")))

(cl:ensure-generic-function 'text-val :lambda-list '(m))
(cl:defmethod text-val ((m <FaceScreen-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:text-val is deprecated.  Use zj_robot-srv:text instead.")
  (text m))

(cl:ensure-generic-function 'force_stop-val :lambda-list '(m))
(cl:defmethod force_stop-val ((m <FaceScreen-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:force_stop-val is deprecated.  Use zj_robot-srv:force_stop instead.")
  (force_stop m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FaceScreen-request>) ostream)
  "Serializes a message object of type '<FaceScreen-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'text))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'text))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'force_stop) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FaceScreen-request>) istream)
  "Deserializes a message object of type '<FaceScreen-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'text) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'text) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'force_stop) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FaceScreen-request>)))
  "Returns string type for a service object of type '<FaceScreen-request>"
  "zj_robot/FaceScreenRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceScreen-request)))
  "Returns string type for a service object of type 'FaceScreen-request"
  "zj_robot/FaceScreenRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FaceScreen-request>)))
  "Returns md5sum for a message object of type '<FaceScreen-request>"
  "18bec516dae4b5de9ae6929c0e22b2e2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FaceScreen-request)))
  "Returns md5sum for a message object of type 'FaceScreen-request"
  "18bec516dae4b5de9ae6929c0e22b2e2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FaceScreen-request>)))
  "Returns full string definition for message of type '<FaceScreen-request>"
  (cl:format cl:nil "# text_display.srv~%string text           # 要展示的内容，可以为空~%bool force_stop       # 是否强制终止当前显示~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FaceScreen-request)))
  "Returns full string definition for message of type 'FaceScreen-request"
  (cl:format cl:nil "# text_display.srv~%string text           # 要展示的内容，可以为空~%bool force_stop       # 是否强制终止当前显示~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FaceScreen-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'text))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FaceScreen-request>))
  "Converts a ROS message object to a list"
  (cl:list 'FaceScreen-request
    (cl:cons ':text (text msg))
    (cl:cons ':force_stop (force_stop msg))
))
;//! \htmlinclude FaceScreen-response.msg.html

(cl:defclass <FaceScreen-response> (roslisp-msg-protocol:ros-message)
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
   (status_code
    :reader status_code
    :initarg :status_code
    :type cl:integer
    :initform 0))
)

(cl:defclass FaceScreen-response (<FaceScreen-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FaceScreen-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FaceScreen-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<FaceScreen-response> is deprecated: use zj_robot-srv:FaceScreen-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <FaceScreen-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <FaceScreen-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status_code-val :lambda-list '(m))
(cl:defmethod status_code-val ((m <FaceScreen-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:status_code-val is deprecated.  Use zj_robot-srv:status_code instead.")
  (status_code m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FaceScreen-response>) ostream)
  "Serializes a message object of type '<FaceScreen-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'status_code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FaceScreen-response>) istream)
  "Deserializes a message object of type '<FaceScreen-response>"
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
      (cl:setf (cl:slot-value msg 'status_code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FaceScreen-response>)))
  "Returns string type for a service object of type '<FaceScreen-response>"
  "zj_robot/FaceScreenResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceScreen-response)))
  "Returns string type for a service object of type 'FaceScreen-response"
  "zj_robot/FaceScreenResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FaceScreen-response>)))
  "Returns md5sum for a message object of type '<FaceScreen-response>"
  "18bec516dae4b5de9ae6929c0e22b2e2")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FaceScreen-response)))
  "Returns md5sum for a message object of type 'FaceScreen-response"
  "18bec516dae4b5de9ae6929c0e22b2e2")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FaceScreen-response>)))
  "Returns full string definition for message of type '<FaceScreen-response>"
  (cl:format cl:nil "bool success          # 是否成功~%string message        # 返回提示或异常信息~%int32 status_code     #状态码（0 = 成功，1 = 无活跃显示，2 = 显示冲突，3 = 初始化失败）~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FaceScreen-response)))
  "Returns full string definition for message of type 'FaceScreen-response"
  (cl:format cl:nil "bool success          # 是否成功~%string message        # 返回提示或异常信息~%int32 status_code     #状态码（0 = 成功，1 = 无活跃显示，2 = 显示冲突，3 = 初始化失败）~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FaceScreen-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FaceScreen-response>))
  "Converts a ROS message object to a list"
  (cl:list 'FaceScreen-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status_code (status_code msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'FaceScreen)))
  'FaceScreen-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'FaceScreen)))
  'FaceScreen-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FaceScreen)))
  "Returns string type for a service object of type '<FaceScreen>"
  "zj_robot/FaceScreen")