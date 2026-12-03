; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude ControlStamped.msg.html

(cl:defclass <ControlStamped> (roslisp-msg-protocol:ros-message)
  ((control
    :reader control
    :initarg :control
    :type navigation_dbg-msg:Control
    :initform (cl:make-instance 'navigation_dbg-msg:Control))
   (t
    :reader t
    :initarg :t
    :type cl:float
    :initform 0.0))
)

(cl:defclass ControlStamped (<ControlStamped>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ControlStamped>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ControlStamped)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<ControlStamped> is deprecated: use navigation_dbg-msg:ControlStamped instead.")))

(cl:ensure-generic-function 'control-val :lambda-list '(m))
(cl:defmethod control-val ((m <ControlStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:control-val is deprecated.  Use navigation_dbg-msg:control instead.")
  (control m))

(cl:ensure-generic-function 't-val :lambda-list '(m))
(cl:defmethod t-val ((m <ControlStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:t-val is deprecated.  Use navigation_dbg-msg:t instead.")
  (t m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ControlStamped>) ostream)
  "Serializes a message object of type '<ControlStamped>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'control) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 't))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ControlStamped>) istream)
  "Deserializes a message object of type '<ControlStamped>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'control) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 't) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ControlStamped>)))
  "Returns string type for a message object of type '<ControlStamped>"
  "navigation_dbg/ControlStamped")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ControlStamped)))
  "Returns string type for a message object of type 'ControlStamped"
  "navigation_dbg/ControlStamped")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ControlStamped>)))
  "Returns md5sum for a message object of type '<ControlStamped>"
  "8e4c5b0804572f065bd7ddb849e0c2f6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ControlStamped)))
  "Returns md5sum for a message object of type 'ControlStamped"
  "8e4c5b0804572f065bd7ddb849e0c2f6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ControlStamped>)))
  "Returns full string definition for message of type '<ControlStamped>"
  (cl:format cl:nil "# ControlStamped.msg~%~%Control control~%float64 t~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ControlStamped)))
  "Returns full string definition for message of type 'ControlStamped"
  (cl:format cl:nil "# ControlStamped.msg~%~%Control control~%float64 t~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ControlStamped>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'control))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ControlStamped>))
  "Converts a ROS message object to a list"
  (cl:list 'ControlStamped
    (cl:cons ':control (control msg))
    (cl:cons ':t (t msg))
))
