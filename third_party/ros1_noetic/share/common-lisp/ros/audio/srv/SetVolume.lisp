; Auto-generated. Do not edit!


(cl:in-package audio-srv)


;//! \htmlinclude SetVolume-request.msg.html

(cl:defclass <SetVolume-request> (roslisp-msg-protocol:ros-message)
  ((volume
    :reader volume
    :initarg :volume
    :type cl:integer
    :initform 0))
)

(cl:defclass SetVolume-request (<SetVolume-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetVolume-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetVolume-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<SetVolume-request> is deprecated: use audio-srv:SetVolume-request instead.")))

(cl:ensure-generic-function 'volume-val :lambda-list '(m))
(cl:defmethod volume-val ((m <SetVolume-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:volume-val is deprecated.  Use audio-srv:volume instead.")
  (volume m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetVolume-request>) ostream)
  "Serializes a message object of type '<SetVolume-request>"
  (cl:let* ((signed (cl:slot-value msg 'volume)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetVolume-request>) istream)
  "Deserializes a message object of type '<SetVolume-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'volume) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetVolume-request>)))
  "Returns string type for a service object of type '<SetVolume-request>"
  "audio/SetVolumeRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetVolume-request)))
  "Returns string type for a service object of type 'SetVolume-request"
  "audio/SetVolumeRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetVolume-request>)))
  "Returns md5sum for a message object of type '<SetVolume-request>"
  "3d5ec15a0eb4573be6eef0df51b55871")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetVolume-request)))
  "Returns md5sum for a message object of type 'SetVolume-request"
  "3d5ec15a0eb4573be6eef0df51b55871")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetVolume-request>)))
  "Returns full string definition for message of type '<SetVolume-request>"
  (cl:format cl:nil "# 音量设置服务~%# 服务名: /zj_humanoid/audio/speaker/set_volume~%~%# Request~%int32 volume              # 音量值 (0-100)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetVolume-request)))
  "Returns full string definition for message of type 'SetVolume-request"
  (cl:format cl:nil "# 音量设置服务~%# 服务名: /zj_humanoid/audio/speaker/set_volume~%~%# Request~%int32 volume              # 音量值 (0-100)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetVolume-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetVolume-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetVolume-request
    (cl:cons ':volume (volume msg))
))
;//! \htmlinclude SetVolume-response.msg.html

(cl:defclass <SetVolume-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass SetVolume-response (<SetVolume-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetVolume-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetVolume-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name audio-srv:<SetVolume-response> is deprecated: use audio-srv:SetVolume-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:success-val is deprecated.  Use audio-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:message-val is deprecated.  Use audio-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <SetVolume-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader audio-srv:status-val is deprecated.  Use audio-srv:status instead.")
  (status m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetVolume-response>) ostream)
  "Serializes a message object of type '<SetVolume-response>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetVolume-response>) istream)
  "Deserializes a message object of type '<SetVolume-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetVolume-response>)))
  "Returns string type for a service object of type '<SetVolume-response>"
  "audio/SetVolumeResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetVolume-response)))
  "Returns string type for a service object of type 'SetVolume-response"
  "audio/SetVolumeResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetVolume-response>)))
  "Returns md5sum for a message object of type '<SetVolume-response>"
  "3d5ec15a0eb4573be6eef0df51b55871")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetVolume-response)))
  "Returns md5sum for a message object of type 'SetVolume-response"
  "3d5ec15a0eb4573be6eef0df51b55871")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetVolume-response>)))
  "Returns full string definition for message of type '<SetVolume-response>"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetVolume-response)))
  "Returns full string definition for message of type 'SetVolume-response"
  (cl:format cl:nil "~%# Response~%bool success              # 执行是否成功~%string message            # 返回消息~%int32 status              # 状态码~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetVolume-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetVolume-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetVolume-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':status (status msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetVolume)))
  'SetVolume-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetVolume)))
  'SetVolume-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetVolume)))
  "Returns string type for a service object of type '<SetVolume>"
  "audio/SetVolume")