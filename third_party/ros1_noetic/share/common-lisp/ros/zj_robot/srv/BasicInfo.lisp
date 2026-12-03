; Auto-generated. Do not edit!


(cl:in-package zj_robot-srv)


;//! \htmlinclude BasicInfo-request.msg.html

(cl:defclass <BasicInfo-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass BasicInfo-request (<BasicInfo-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BasicInfo-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BasicInfo-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<BasicInfo-request> is deprecated: use zj_robot-srv:BasicInfo-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BasicInfo-request>) ostream)
  "Serializes a message object of type '<BasicInfo-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BasicInfo-request>) istream)
  "Deserializes a message object of type '<BasicInfo-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BasicInfo-request>)))
  "Returns string type for a service object of type '<BasicInfo-request>"
  "zj_robot/BasicInfoRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BasicInfo-request)))
  "Returns string type for a service object of type 'BasicInfo-request"
  "zj_robot/BasicInfoRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BasicInfo-request>)))
  "Returns md5sum for a message object of type '<BasicInfo-request>"
  "1c7d3965793a8b517a1b249bef79d9ca")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BasicInfo-request)))
  "Returns md5sum for a message object of type 'BasicInfo-request"
  "1c7d3965793a8b517a1b249bef79d9ca")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BasicInfo-request>)))
  "Returns full string definition for message of type '<BasicInfo-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BasicInfo-request)))
  "Returns full string definition for message of type 'BasicInfo-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BasicInfo-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BasicInfo-request>))
  "Converts a ROS message object to a list"
  (cl:list 'BasicInfo-request
))
;//! \htmlinclude BasicInfo-response.msg.html

(cl:defclass <BasicInfo-response> (roslisp-msg-protocol:ros-message)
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
   (robot_version
    :reader robot_version
    :initarg :robot_version
    :type cl:string
    :initform "")
   (hardware_version
    :reader hardware_version
    :initarg :hardware_version
    :type cl:string
    :initform "")
   (software_version
    :reader software_version
    :initarg :software_version
    :type cl:string
    :initform "")
   (ip_addr
    :reader ip_addr
    :initarg :ip_addr
    :type cl:string
    :initform ""))
)

(cl:defclass BasicInfo-response (<BasicInfo-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BasicInfo-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BasicInfo-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-srv:<BasicInfo-response> is deprecated: use zj_robot-srv:BasicInfo-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:success-val is deprecated.  Use zj_robot-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:message-val is deprecated.  Use zj_robot-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'robot_version-val :lambda-list '(m))
(cl:defmethod robot_version-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:robot_version-val is deprecated.  Use zj_robot-srv:robot_version instead.")
  (robot_version m))

(cl:ensure-generic-function 'hardware_version-val :lambda-list '(m))
(cl:defmethod hardware_version-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:hardware_version-val is deprecated.  Use zj_robot-srv:hardware_version instead.")
  (hardware_version m))

(cl:ensure-generic-function 'software_version-val :lambda-list '(m))
(cl:defmethod software_version-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:software_version-val is deprecated.  Use zj_robot-srv:software_version instead.")
  (software_version m))

(cl:ensure-generic-function 'ip_addr-val :lambda-list '(m))
(cl:defmethod ip_addr-val ((m <BasicInfo-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-srv:ip_addr-val is deprecated.  Use zj_robot-srv:ip_addr instead.")
  (ip_addr m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BasicInfo-response>) ostream)
  "Serializes a message object of type '<BasicInfo-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'robot_version))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'robot_version))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'hardware_version))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'hardware_version))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'software_version))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'software_version))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ip_addr))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ip_addr))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BasicInfo-response>) istream)
  "Deserializes a message object of type '<BasicInfo-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'robot_version) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'robot_version) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'hardware_version) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'hardware_version) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'software_version) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'software_version) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ip_addr) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ip_addr) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BasicInfo-response>)))
  "Returns string type for a service object of type '<BasicInfo-response>"
  "zj_robot/BasicInfoResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BasicInfo-response)))
  "Returns string type for a service object of type 'BasicInfo-response"
  "zj_robot/BasicInfoResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BasicInfo-response>)))
  "Returns md5sum for a message object of type '<BasicInfo-response>"
  "1c7d3965793a8b517a1b249bef79d9ca")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BasicInfo-response)))
  "Returns md5sum for a message object of type 'BasicInfo-response"
  "1c7d3965793a8b517a1b249bef79d9ca")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BasicInfo-response>)))
  "Returns full string definition for message of type '<BasicInfo-response>"
  (cl:format cl:nil "bool success             # 是否成功~%string message           # 返回消息（如成功或失败的原因）~%string robot_version     # 机器人版本~%string hardware_version  # 硬件版本~%string software_version  # 软件版本~%string ip_addr           # IP地址~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BasicInfo-response)))
  "Returns full string definition for message of type 'BasicInfo-response"
  (cl:format cl:nil "bool success             # 是否成功~%string message           # 返回消息（如成功或失败的原因）~%string robot_version     # 机器人版本~%string hardware_version  # 硬件版本~%string software_version  # 软件版本~%string ip_addr           # IP地址~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BasicInfo-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:length (cl:slot-value msg 'robot_version))
     4 (cl:length (cl:slot-value msg 'hardware_version))
     4 (cl:length (cl:slot-value msg 'software_version))
     4 (cl:length (cl:slot-value msg 'ip_addr))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BasicInfo-response>))
  "Converts a ROS message object to a list"
  (cl:list 'BasicInfo-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':robot_version (robot_version msg))
    (cl:cons ':hardware_version (hardware_version msg))
    (cl:cons ':software_version (software_version msg))
    (cl:cons ':ip_addr (ip_addr msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'BasicInfo)))
  'BasicInfo-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'BasicInfo)))
  'BasicInfo-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BasicInfo)))
  "Returns string type for a service object of type '<BasicInfo>"
  "zj_robot/BasicInfo")