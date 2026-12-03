; Auto-generated. Do not edit!


(cl:in-package audio-srv)


;//! \htmlinclude SetDevice-request.msg.html

(cl:defclass <SetDevice-request> (roslisp-msg-protocol:ros-message)
  ((name
    :reader name
    :initarg :name
    :type cl:string
    :initform ""))
)

(cl:defclass SetDevice-request (<SetDevice-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetDevice-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetDevice-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<SetDevice-request> is deprecated: use audio-srv:SetDevice-request instead.")))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <SetDevice-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:name-val is deprecated.  Use audio-srv:name instead.")
  (name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetDevice-request>) ostream)
  "Serializes a message object of type '<SetDevice-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetDevice-request>) istream)
  "Deserializes a message object of type '<SetDevice-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetDevice-request>)))
  "Returns string type for a service object of type '<SetDevice-request>"
  "audio/SetDeviceRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetDevice-request)))
  "Returns string type for a service object of type 'SetDevice-request"
  "audio/SetDeviceRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetDevice-request>)))
  "Returns md5sum for a message object of type '<SetDevice-request>"
  "b186ee8e91d9946aa891b42b2df849ea")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetDevice-request)))
  "Returns md5sum for a message object of type 'SetDevice-request"
  "b186ee8e91d9946aa891b42b2df849ea")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetDevice-request>)))
  "Returns full string definition for message of type '<SetDevice-request>"
  (cl:format cl:nil "# 设备选择服务~%# 用于麦克风设备选择: /zj_humanoid/audio/microphone/select_device~%# 用于扬声器设备选择: /zj_humanoid/audio/speaker/select_device~%~%# Request~%string name               # 设备名称~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetDevice-request)))
  "Returns full string definition for message of type 'SetDevice-request"
  (cl:format cl:nil "# 设备选择服务~%# 用于麦克风设备选择: /zj_humanoid/audio/microphone/select_device~%# 用于扬声器设备选择: /zj_humanoid/audio/speaker/select_device~%~%# Request~%string name               # 设备名称~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetDevice-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetDevice-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetDevice-request
    (cl:cons ':name (name msg))
))
;//! \htmlinclude SetDevice-response.msg.html

(cl:defclass <SetDevice-response> (roslisp-msg-protocol:ros-message)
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
    :initform 0))
)

(cl:defclass SetDevice-response (<SetDevice-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetDevice-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetDevice-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<SetDevice-response> is deprecated: use audio-srv:SetDevice-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SetDevice-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:success-val is deprecated.  Use audio-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SetDevice-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:message-val is deprecated.  Use audio-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <SetDevice-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:status-val is deprecated.  Use audio-srv:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetDevice-response>) ostream)
  "Serializes a message object of type '<SetDevice-response>"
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
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetDevice-response>) istream)
  "Deserializes a message object of type '<SetDevice-response>"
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
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetDevice-response>)))
  "Returns string type for a service object of type '<SetDevice-response>"
  "audio/SetDeviceResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetDevice-response)))
  "Returns string type for a service object of type 'SetDevice-response"
  "audio/SetDeviceResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetDevice-response>)))
  "Returns md5sum for a message object of type '<SetDevice-response>"
  "b186ee8e91d9946aa891b42b2df849ea")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetDevice-response)))
  "Returns md5sum for a message object of type 'SetDevice-response"
  "b186ee8e91d9946aa891b42b2df849ea")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetDevice-response>)))
  "Returns full string definition for message of type '<SetDevice-response>"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码 (200=OK, 400=Bad Request, 404=Not Found, 500=Internal Error)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetDevice-response)))
  "Returns full string definition for message of type 'SetDevice-response"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码 (200=OK, 400=Bad Request, 404=Not Found, 500=Internal Error)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetDevice-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetDevice-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetDevice-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status (status msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetDevice)))
  'SetDevice-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetDevice)))
  'SetDevice-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetDevice)))
  "Returns string type for a service object of type '<SetDevice>"
  "audio/SetDevice")