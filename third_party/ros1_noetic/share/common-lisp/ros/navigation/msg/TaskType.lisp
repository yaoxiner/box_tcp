; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude TaskType.msg.html

(cl:defclass <TaskType> (roslisp-msg-protocol:ros-message)
  ((value
    :reader value
    :initarg :value
    :type cl:fixnum
    :initform 0))
)

(cl:defclass TaskType (<TaskType>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TaskType>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TaskType)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<TaskType> is deprecated: use navigation-msg:TaskType instead.")))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <TaskType>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:value-val is deprecated.  Use navigation-msg:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<TaskType>)))
    "Constants for message type '<TaskType>"
  '((:ROUTINE . 0)
    (:CHARGE . 1)
    (:PARKING . 2)
    (:CARRY . 3)
    (:PUSHING . 4)
    (:TOWING . 5))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'TaskType)))
    "Constants for message type 'TaskType"
  '((:ROUTINE . 0)
    (:CHARGE . 1)
    (:PARKING . 2)
    (:CARRY . 3)
    (:PUSHING . 4)
    (:TOWING . 5))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TaskType>) ostream)
  "Serializes a message object of type '<TaskType>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TaskType>) istream)
  "Deserializes a message object of type '<TaskType>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TaskType>)))
  "Returns string type for a message object of type '<TaskType>"
  "navigation/TaskType")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TaskType)))
  "Returns string type for a message object of type 'TaskType"
  "navigation/TaskType")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TaskType>)))
  "Returns md5sum for a message object of type '<TaskType>"
  "ec8903f8beb67f3da33d9c0c52f937e1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TaskType)))
  "Returns md5sum for a message object of type 'TaskType"
  "ec8903f8beb67f3da33d9c0c52f937e1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TaskType>)))
  "Returns full string definition for message of type '<TaskType>"
  (cl:format cl:nil "# TaskType.msg~%~%uint8 Routine = 0~%uint8 Charge  = 1~%uint8 Parking = 2~%uint8 Carry   = 3~%uint8 Pushing = 4~%uint8 Towing  = 5~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TaskType)))
  "Returns full string definition for message of type 'TaskType"
  (cl:format cl:nil "# TaskType.msg~%~%uint8 Routine = 0~%uint8 Charge  = 1~%uint8 Parking = 2~%uint8 Carry   = 3~%uint8 Pushing = 4~%uint8 Towing  = 5~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TaskType>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TaskType>))
  "Converts a ROS message object to a list"
  (cl:list 'TaskType
    (cl:cons ':value (value msg))
))
