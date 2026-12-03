; Auto-generated. Do not edit!


(cl:in-package zj_robot-msg)


;//! \htmlinclude Resource.msg.html

(cl:defclass <Resource> (roslisp-msg-protocol:ros-message)
  ((cpu_usage
    :reader cpu_usage
    :initarg :cpu_usage
    :type cl:float
    :initform 0.0)
   (temperature
    :reader temperature
    :initarg :temperature
    :type cl:float
    :initform 0.0)
   (memory_usage
    :reader memory_usage
    :initarg :memory_usage
    :type cl:float
    :initform 0.0)
   (disk_usage
    :reader disk_usage
    :initarg :disk_usage
    :type cl:float
    :initform 0.0))
)

(cl:defclass Resource (<Resource>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Resource>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Resource)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name zj_robot-msg:<Resource> is deprecated: use zj_robot-msg:Resource instead.")))

(cl:ensure-generic-function 'cpu_usage-val :lambda-list '(m))
(cl:defmethod cpu_usage-val ((m <Resource>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:cpu_usage-val is deprecated.  Use zj_robot-msg:cpu_usage instead.")
  (cpu_usage m))

(cl:ensure-generic-function 'temperature-val :lambda-list '(m))
(cl:defmethod temperature-val ((m <Resource>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:temperature-val is deprecated.  Use zj_robot-msg:temperature instead.")
  (temperature m))

(cl:ensure-generic-function 'memory_usage-val :lambda-list '(m))
(cl:defmethod memory_usage-val ((m <Resource>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:memory_usage-val is deprecated.  Use zj_robot-msg:memory_usage instead.")
  (memory_usage m))

(cl:ensure-generic-function 'disk_usage-val :lambda-list '(m))
(cl:defmethod disk_usage-val ((m <Resource>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader zj_robot-msg:disk_usage-val is deprecated.  Use zj_robot-msg:disk_usage instead.")
  (disk_usage m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Resource>) ostream)
  "Serializes a message object of type '<Resource>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'cpu_usage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'temperature))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'memory_usage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'disk_usage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Resource>) istream)
  "Deserializes a message object of type '<Resource>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'cpu_usage) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'temperature) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'memory_usage) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'disk_usage) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Resource>)))
  "Returns string type for a message object of type '<Resource>"
  "zj_robot/Resource")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Resource)))
  "Returns string type for a message object of type 'Resource"
  "zj_robot/Resource")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Resource>)))
  "Returns md5sum for a message object of type '<Resource>"
  "b3212227871f0123f615f27532386c2d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Resource)))
  "Returns md5sum for a message object of type 'Resource"
  "b3212227871f0123f615f27532386c2d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Resource>)))
  "Returns full string definition for message of type '<Resource>"
  (cl:format cl:nil "float32 cpu_usage~%float32 temperature~%float32 memory_usage~%float32 disk_usage~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Resource)))
  "Returns full string definition for message of type 'Resource"
  (cl:format cl:nil "float32 cpu_usage~%float32 temperature~%float32 memory_usage~%float32 disk_usage~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Resource>))
  (cl:+ 0
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Resource>))
  "Converts a ROS message object to a list"
  (cl:list 'Resource
    (cl:cons ':cpu_usage (cpu_usage msg))
    (cl:cons ':temperature (temperature msg))
    (cl:cons ':memory_usage (memory_usage msg))
    (cl:cons ':disk_usage (disk_usage msg))
))
