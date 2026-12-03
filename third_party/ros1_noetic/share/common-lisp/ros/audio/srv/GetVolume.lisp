; Auto-generated. Do not edit!


(cl:in-package audio-srv)


;//! \htmlinclude GetVolume-request.msg.html

(cl:defclass <GetVolume-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass GetVolume-request (<GetVolume-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetVolume-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetVolume-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<GetVolume-request> is deprecated: use audio-srv:GetVolume-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetVolume-request>) ostream)
  "Serializes a message object of type '<GetVolume-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetVolume-request>) istream)
  "Deserializes a message object of type '<GetVolume-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetVolume-request>)))
  "Returns string type for a service object of type '<GetVolume-request>"
  "audio/GetVolumeRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetVolume-request)))
  "Returns string type for a service object of type 'GetVolume-request"
  "audio/GetVolumeRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetVolume-request>)))
  "Returns md5sum for a message object of type '<GetVolume-request>"
  "cfa78608477ae5a28a40564394f8d50e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetVolume-request)))
  "Returns md5sum for a message object of type 'GetVolume-request"
  "cfa78608477ae5a28a40564394f8d50e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetVolume-request>)))
  "Returns full string definition for message of type '<GetVolume-request>"
  (cl:format cl:nil "# 音量查询服务~%# 服务名: /zj_humanoid/audio/speaker/get_volume~%~%# Request~%# 无请求参数~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetVolume-request)))
  "Returns full string definition for message of type 'GetVolume-request"
  (cl:format cl:nil "# 音量查询服务~%# 服务名: /zj_humanoid/audio/speaker/get_volume~%~%# Request~%# 无请求参数~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetVolume-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetVolume-request>))
  "Converts a ROS message object to a list"
  (cl:list 'GetVolume-request
))
;//! \htmlinclude GetVolume-response.msg.html

(cl:defclass <GetVolume-response> (roslisp-msg-protocol:ros-message)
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
   (volume
    :reader volume
    :initarg :volume
    :type cl:integer
    :initform 0))
)

(cl:defclass GetVolume-response (<GetVolume-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <GetVolume-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'GetVolume-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<GetVolume-response> is deprecated: use audio-srv:GetVolume-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <GetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:success-val is deprecated.  Use audio-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <GetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:message-val is deprecated.  Use audio-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <GetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:status-val is deprecated.  Use audio-srv:status instead.")
  (status m))

(cl:ensure-generic-function 'volume-val :lambda-list '(m))
(cl:defmethod volume-val ((m <GetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:volume-val is deprecated.  Use audio-srv:volume instead.")
  (volume m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <GetVolume-response>) ostream)
  "Serializes a message object of type '<GetVolume-response>"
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
  (cl:let* ((signed (cl:slot-value msg 'volume)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <GetVolume-response>) istream)
  "Deserializes a message object of type '<GetVolume-response>"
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
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'volume) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<GetVolume-response>)))
  "Returns string type for a service object of type '<GetVolume-response>"
  "audio/GetVolumeResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetVolume-response)))
  "Returns string type for a service object of type 'GetVolume-response"
  "audio/GetVolumeResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<GetVolume-response>)))
  "Returns md5sum for a message object of type '<GetVolume-response>"
  "cfa78608477ae5a28a40564394f8d50e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'GetVolume-response)))
  "Returns md5sum for a message object of type 'GetVolume-response"
  "cfa78608477ae5a28a40564394f8d50e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<GetVolume-response>)))
  "Returns full string definition for message of type '<GetVolume-response>"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%int32 volume              # 当前音量 (0-100)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'GetVolume-response)))
  "Returns full string definition for message of type 'GetVolume-response"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%int32 volume              # 当前音量 (0-100)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <GetVolume-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <GetVolume-response>))
  "Converts a ROS message object to a list"
  (cl:list 'GetVolume-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status (status msg))
    (cl:cons ':volume (volume msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'GetVolume)))
  'GetVolume-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'GetVolume)))
  'GetVolume-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'GetVolume)))
  "Returns string type for a service object of type '<GetVolume>"
  "audio/GetVolume")