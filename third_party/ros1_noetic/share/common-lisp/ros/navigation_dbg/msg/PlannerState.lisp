; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude PlannerState.msg.html

(cl:defclass <PlannerState> (roslisp-msg-protocol:ros-message)
  ((value
    :reader value
    :initarg :value
    :type cl:fixnum
    :initform 0))
)

(cl:defclass PlannerState (<PlannerState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PlannerState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PlannerState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<PlannerState> is deprecated: use navigation_dbg-msg:PlannerState instead.")))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <PlannerState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:value-val is deprecated.  Use navigation_dbg-msg:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<PlannerState>)))
    "Constants for message type '<PlannerState>"
  '((:IDLE . 0)
    (:PLANNING . 1)
    (:REPLANNING . 2)
    (:SUCCEEDED . 3)
    (:FAILED . 4))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'PlannerState)))
    "Constants for message type 'PlannerState"
  '((:IDLE . 0)
    (:PLANNING . 1)
    (:REPLANNING . 2)
    (:SUCCEEDED . 3)
    (:FAILED . 4))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PlannerState>) ostream)
  "Serializes a message object of type '<PlannerState>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PlannerState>) istream)
  "Deserializes a message object of type '<PlannerState>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PlannerState>)))
  "Returns string type for a message object of type '<PlannerState>"
  "navigation_dbg/PlannerState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PlannerState)))
  "Returns string type for a message object of type 'PlannerState"
  "navigation_dbg/PlannerState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PlannerState>)))
  "Returns md5sum for a message object of type '<PlannerState>"
  "50a50306cbfa6d20ae9c20e1c63c6f9d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PlannerState)))
  "Returns md5sum for a message object of type 'PlannerState"
  "50a50306cbfa6d20ae9c20e1c63c6f9d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PlannerState>)))
  "Returns full string definition for message of type '<PlannerState>"
  (cl:format cl:nil "# PlannerState.msg~%~%uint8 Idle       = 0~%uint8 Planning   = 1~%uint8 Replanning = 2~%uint8 Succeeded  = 3~%uint8 Failed     = 4~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PlannerState)))
  "Returns full string definition for message of type 'PlannerState"
  (cl:format cl:nil "# PlannerState.msg~%~%uint8 Idle       = 0~%uint8 Planning   = 1~%uint8 Replanning = 2~%uint8 Succeeded  = 3~%uint8 Failed     = 4~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PlannerState>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PlannerState>))
  "Converts a ROS message object to a list"
  (cl:list 'PlannerState
    (cl:cons ':value (value msg))
))
