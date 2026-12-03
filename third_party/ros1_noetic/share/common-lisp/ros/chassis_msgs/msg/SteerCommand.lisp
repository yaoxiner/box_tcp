; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude SteerCommand.msg.html

(cl:defclass <SteerCommand> (roslisp-msg-protocol:ros-message)
  ((front_speed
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

(cl:defclass SteerCommand (<SteerCommand>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SteerCommand>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SteerCommand)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<SteerCommand> is deprecated: use chassis_msgs-msg:SteerCommand instead.")))

(cl:ensure-generic-function 'front_speed-val :lambda-list '(m))
(cl:defmethod front_speed-val ((m <SteerCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:front_speed-val is deprecated.  Use chassis_msgs-msg:front_speed instead.")
  (front_speed m))

(cl:ensure-generic-function 'front_angle-val :lambda-list '(m))
(cl:defmethod front_angle-val ((m <SteerCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:front_angle-val is deprecated.  Use chassis_msgs-msg:front_angle instead.")
  (front_angle m))

(cl:ensure-generic-function 'rear_speed-val :lambda-list '(m))
(cl:defmethod rear_speed-val ((m <SteerCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:rear_speed-val is deprecated.  Use chassis_msgs-msg:rear_speed instead.")
  (rear_speed m))

(cl:ensure-generic-function 'rear_angle-val :lambda-list '(m))
(cl:defmethod rear_angle-val ((m <SteerCommand>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:rear_angle-val is deprecated.  Use chassis_msgs-msg:rear_angle instead.")
  (rear_angle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SteerCommand>) ostream)
  "Serializes a message object of type '<SteerCommand>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SteerCommand>) istream)
  "Deserializes a message object of type '<SteerCommand>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SteerCommand>)))
  "Returns string type for a message object of type '<SteerCommand>"
  "chassis_msgs/SteerCommand")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SteerCommand)))
  "Returns string type for a message object of type 'SteerCommand"
  "chassis_msgs/SteerCommand")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SteerCommand>)))
  "Returns md5sum for a message object of type '<SteerCommand>"
  "7093483dfc2936c25a01d86b8dfa313e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SteerCommand)))
  "Returns md5sum for a message object of type 'SteerCommand"
  "7093483dfc2936c25a01d86b8dfa313e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SteerCommand>)))
  "Returns full string definition for message of type '<SteerCommand>"
  (cl:format cl:nil "#舵轮控制命令~%float64 front_speed~%float64 front_angle  # 单位：度~%float64 rear_speed~%float64 rear_angle   # 单位：度~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SteerCommand)))
  "Returns full string definition for message of type 'SteerCommand"
  (cl:format cl:nil "#舵轮控制命令~%float64 front_speed~%float64 front_angle  # 单位：度~%float64 rear_speed~%float64 rear_angle   # 单位：度~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SteerCommand>))
  (cl:+ 0
     8
     8
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SteerCommand>))
  "Converts a ROS message object to a list"
  (cl:list 'SteerCommand
    (cl:cons ':front_speed (front_speed msg))
    (cl:cons ':front_angle (front_angle msg))
    (cl:cons ':rear_speed (rear_speed msg))
    (cl:cons ':rear_angle (rear_angle msg))
))
