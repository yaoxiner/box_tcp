; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude NavigationState.msg.html

(cl:defclass <NavigationState> (roslisp-msg-protocol:ros-message)
  ((value
    :reader value
    :initarg :value
    :type cl:fixnum
    :initform 0))
)

(cl:defclass NavigationState (<NavigationState>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <NavigationState>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'NavigationState)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<NavigationState> is deprecated: use navigation-msg:NavigationState instead.")))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <NavigationState>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:value-val is deprecated.  Use navigation-msg:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<NavigationState>)))
    "Constants for message type '<NavigationState>"
  '((:IDLE . 0)
    (:ACTIVE . 1)
    (:RUNNING . 2)
    (:ARRIVED . 3)
    (:CANCELING . 4)
    (:CANCELLED . 5)
    (:SUCCEEDED . 6)
    (:FAILED . 7)
    (:ERROR . 8)
    (:ABORTED . 9))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'NavigationState)))
    "Constants for message type 'NavigationState"
  '((:IDLE . 0)
    (:ACTIVE . 1)
    (:RUNNING . 2)
    (:ARRIVED . 3)
    (:CANCELING . 4)
    (:CANCELLED . 5)
    (:SUCCEEDED . 6)
    (:FAILED . 7)
    (:ERROR . 8)
    (:ABORTED . 9))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <NavigationState>) ostream)
  "Serializes a message object of type '<NavigationState>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <NavigationState>) istream)
  "Deserializes a message object of type '<NavigationState>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<NavigationState>)))
  "Returns string type for a message object of type '<NavigationState>"
  "navigation/NavigationState")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'NavigationState)))
  "Returns string type for a message object of type 'NavigationState"
  "navigation/NavigationState")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<NavigationState>)))
  "Returns md5sum for a message object of type '<NavigationState>"
  "c457970d5982fe3f9483680038412654")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'NavigationState)))
  "Returns md5sum for a message object of type 'NavigationState"
  "c457970d5982fe3f9483680038412654")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<NavigationState>)))
  "Returns full string definition for message of type '<NavigationState>"
  (cl:format cl:nil "# NavigationState.msg~%~%uint8 Idle      = 0~%uint8 Active    = 1~%uint8 Running   = 2~%uint8 Arrived   = 3~%uint8 Canceling = 4~%uint8 Cancelled = 5~%uint8 Succeeded = 6~%uint8 Failed    = 7~%uint8 Error     = 8~%uint8 Aborted   = 9~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'NavigationState)))
  "Returns full string definition for message of type 'NavigationState"
  (cl:format cl:nil "# NavigationState.msg~%~%uint8 Idle      = 0~%uint8 Active    = 1~%uint8 Running   = 2~%uint8 Arrived   = 3~%uint8 Canceling = 4~%uint8 Cancelled = 5~%uint8 Succeeded = 6~%uint8 Failed    = 7~%uint8 Error     = 8~%uint8 Aborted   = 9~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <NavigationState>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <NavigationState>))
  "Converts a ROS message object to a list"
  (cl:list 'NavigationState
    (cl:cons ':value (value msg))
))
