; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-srv)


;//! \htmlinclude SteerControl-request.msg.html

(cl:defclass <SteerControl-request> (roslisp-msg-protocol:ros-message)
  ((start
    :reader start
    :initarg :start
    :type cl:boolean
    :initform cl:nil)
   (front_speed
    :reader front_speed
    :initarg :front_speed
    :type cl:float
    :initform 0.0)
   (front_angle
    :reader front_angle
    :initarg :front_angle
    :type cl:float
    :initform 0.0)
   (rear_speed
    :reader rear_speed
    :initarg :rear_speed
    :type cl:float
    :initform 0.0)
   (rear_angle
    :reader rear_angle
    :initarg :rear_angle
    :type cl:float
    :initform 0.0))
)

(cl:defclass SteerControl-request (<SteerControl-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerControl-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerControl-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<SteerControl-request> is deprecated: use chassis_msgs-srv:SteerControl-request instead.")))

(cl:ensure-generic-function 'start-val :lambda-list '(m))
(cl:defmethod start-val ((m <SteerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:start-val is deprecated.  Use chassis_msgs-srv:start instead.")
  (start m))

(cl:ensure-generic-function 'front_speed-val :lambda-list '(m))
(cl:defmethod front_speed-val ((m <SteerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:front_speed-val is deprecated.  Use chassis_msgs-srv:front_speed instead.")
  (front_speed m))

(cl:ensure-generic-function 'front_angle-val :lambda-list '(m))
(cl:defmethod front_angle-val ((m <SteerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:front_angle-val is deprecated.  Use chassis_msgs-srv:front_angle instead.")
  (front_angle m))

(cl:ensure-generic-function 'rear_speed-val :lambda-list '(m))
(cl:defmethod rear_speed-val ((m <SteerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:rear_speed-val is deprecated.  Use chassis_msgs-srv:rear_speed instead.")
  (rear_speed m))

(cl:ensure-generic-function 'rear_angle-val :lambda-list '(m))
(cl:defmethod rear_angle-val ((m <SteerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:rear_angle-val is deprecated.  Use chassis_msgs-srv:rear_angle instead.")
  (rear_angle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerControl-request>) ostream)
  "Serializes a message object of type '<SteerControl-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'start) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'front_speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'front_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'rear_speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'rear_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerControl-request>) istream)
  "Deserializes a message object of type '<SteerControl-request>"
    (cl:setf (cl:slot-value msg 'start) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'front_speed) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'front_angle) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'rear_speed) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'rear_angle) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerControl-request>)))
  "Returns string type for a service object of type '<SteerControl-request>"
  "chassis_msgs/SteerControlRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerControl-request)))
  "Returns string type for a service object of type 'SteerControl-request"
  "chassis_msgs/SteerControlRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerControl-request>)))
  "Returns md5sum for a message object of type '<SteerControl-request>"
  "4a9036d353576f1dbfddfad25dc26c39")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerControl-request)))
  "Returns md5sum for a message object of type 'SteerControl-request"
  "4a9036d353576f1dbfddfad25dc26c39")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerControl-request>)))
  "Returns full string definition for message of type '<SteerControl-request>"
  (cl:format cl:nil "#舵轮控制开关~%bool start  # true=启动, false=停止~%float64 front_speed~%float64 front_angle  # 单位：度~%float64 rear_speed~%float64 rear_angle   # 单位：度~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerControl-request)))
  "Returns full string definition for message of type 'SteerControl-request"
  (cl:format cl:nil "#舵轮控制开关~%bool start  # true=启动, false=停止~%float64 front_speed~%float64 front_angle  # 单位：度~%float64 rear_speed~%float64 rear_angle   # 单位：度~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerControl-request>))
  (cl:+ 0
     1
     8
     8
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerControl-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerControl-request
    (cl:cons ':start (start msg))
    (cl:cons ':front_speed (front_speed msg))
    (cl:cons ':front_angle (front_angle msg))
    (cl:cons ':rear_speed (rear_speed msg))
    (cl:cons ':rear_angle (rear_angle msg))
))
;//! \htmlinclude SteerControl-response.msg.html

(cl:defclass <SteerControl-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass SteerControl-response (<SteerControl-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerControl-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerControl-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<SteerControl-response> is deprecated: use chassis_msgs-srv:SteerControl-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SteerControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:success-val is deprecated.  Use chassis_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SteerControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:message-val is deprecated.  Use chassis_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerControl-response>) ostream)
  "Serializes a message object of type '<SteerControl-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerControl-response>) istream)
  "Deserializes a message object of type '<SteerControl-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerControl-response>)))
  "Returns string type for a service object of type '<SteerControl-response>"
  "chassis_msgs/SteerControlResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerControl-response)))
  "Returns string type for a service object of type 'SteerControl-response"
  "chassis_msgs/SteerControlResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerControl-response>)))
  "Returns md5sum for a message object of type '<SteerControl-response>"
  "4a9036d353576f1dbfddfad25dc26c39")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerControl-response)))
  "Returns md5sum for a message object of type 'SteerControl-response"
  "4a9036d353576f1dbfddfad25dc26c39")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerControl-response>)))
  "Returns full string definition for message of type '<SteerControl-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerControl-response)))
  "Returns full string definition for message of type 'SteerControl-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerControl-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerControl-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerControl-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SteerControl)))
  'SteerControl-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SteerControl)))
  'SteerControl-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerControl)))
  "Returns string type for a service object of type '<SteerControl>"
  "chassis_msgs/SteerControl")