; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude PhaseStamped.msg.html

(cl:defclass <PhaseStamped> (roslisp-msg-protocol:ros-message)
  ((phase
    :reader phase
    :initarg :phase
    :type navigation_dbg-msg:Phase
    :initform (cl:make-instance 'navigation_dbg-msg:Phase))
   (t
    :reader t
    :initarg :t
    :type cl:float
    :initform 0.0))
)

(cl:defclass PhaseStamped (<PhaseStamped>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PhaseStamped>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PhaseStamped)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<PhaseStamped> is deprecated: use navigation_dbg-msg:PhaseStamped instead.")))

(cl:ensure-generic-function 'phase-val :lambda-list '(m))
(cl:defmethod phase-val ((m <PhaseStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:phase-val is deprecated.  Use navigation_dbg-msg:phase instead.")
  (phase m))

(cl:ensure-generic-function 't-val :lambda-list '(m))
(cl:defmethod t-val ((m <PhaseStamped>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:t-val is deprecated.  Use navigation_dbg-msg:t instead.")
  (t m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PhaseStamped>) ostream)
  "Serializes a message object of type '<PhaseStamped>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'phase) ostream)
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PhaseStamped>) istream)
  "Deserializes a message object of type '<PhaseStamped>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'phase) istream)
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PhaseStamped>)))
  "Returns string type for a message object of type '<PhaseStamped>"
  "navigation_dbg/PhaseStamped")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PhaseStamped)))
  "Returns string type for a message object of type 'PhaseStamped"
  "navigation_dbg/PhaseStamped")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PhaseStamped>)))
  "Returns md5sum for a message object of type '<PhaseStamped>"
  "82bfcb348042af648667edf26c1a105e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PhaseStamped)))
  "Returns md5sum for a message object of type 'PhaseStamped"
  "82bfcb348042af648667edf26c1a105e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PhaseStamped>)))
  "Returns full string definition for message of type '<PhaseStamped>"
  (cl:format cl:nil "# PhaseStamped.msg~%~%Phase phase~%float64 t~%================================================================================~%MSG: navigation_dbg/Phase~%# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PhaseStamped)))
  "Returns full string definition for message of type 'PhaseStamped"
  (cl:format cl:nil "# PhaseStamped.msg~%~%Phase phase~%float64 t~%================================================================================~%MSG: navigation_dbg/Phase~%# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PhaseStamped>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'phase))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PhaseStamped>))
  "Converts a ROS message object to a list"
  (cl:list 'PhaseStamped
    (cl:cons ':phase (phase msg))
    (cl:cons ':t (t msg))
))
