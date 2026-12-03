; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude Phase.msg.html

(cl:defclass <Phase> (roslisp-msg-protocol:ros-message)
  ((state
    :reader state
    :initarg :state
    :type navigation_dbg-msg:State
    :initform (cl:make-instance 'navigation_dbg-msg:State))
   (control
    :reader control
    :initarg :control
    :type navigation_dbg-msg:Control
    :initform (cl:make-instance 'navigation_dbg-msg:Control)))
)

(cl:defclass Phase (<Phase>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Phase>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Phase)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<Phase> is deprecated: use navigation_dbg-msg:Phase instead.")))

(cl:ensure-generic-function 'state-val :lambda-list '(m))
(cl:defmethod state-val ((m <Phase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:state-val is deprecated.  Use navigation_dbg-msg:state instead.")
  (state m))

(cl:ensure-generic-function 'control-val :lambda-list '(m))
(cl:defmethod control-val ((m <Phase>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:control-val is deprecated.  Use navigation_dbg-msg:control instead.")
  (control m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Phase>) ostream)
  "Serializes a message object of type '<Phase>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'state) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'control) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Phase>) istream)
  "Deserializes a message object of type '<Phase>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'state) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'control) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Phase>)))
  "Returns string type for a message object of type '<Phase>"
  "navigation_dbg/Phase")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Phase)))
  "Returns string type for a message object of type 'Phase"
  "navigation_dbg/Phase")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Phase>)))
  "Returns md5sum for a message object of type '<Phase>"
  "ddab28a9b47f3a35fd2f38c0d0260d13")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Phase)))
  "Returns md5sum for a message object of type 'Phase"
  "ddab28a9b47f3a35fd2f38c0d0260d13")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Phase>)))
  "Returns full string definition for message of type '<Phase>"
  (cl:format cl:nil "# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Phase)))
  "Returns full string definition for message of type 'Phase"
  (cl:format cl:nil "# Phase.msg~%~%State state~%Control control~%================================================================================~%MSG: navigation_dbg/State~%# State.msg~%~%float64 x~%float64 y~%float64 phi~%float64 u~%float64 v~%float64 r~%================================================================================~%MSG: navigation_dbg/Control~%# Control.msg~%~%float64 ax~%float64 ay~%float64 alpha~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Phase>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'state))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'control))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Phase>))
  "Converts a ROS message object to a list"
  (cl:list 'Phase
    (cl:cons ':state (state msg))
    (cl:cons ':control (control msg))
))
