; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude BrakeType.msg.html

(cl:defclass <BrakeType> (roslisp-msg-protocol:ros-message)
  ((value
    :reader value
    :initarg :value
    :type cl:fixnum
    :initform 0))
)

(cl:defclass BrakeType (<BrakeType>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <BrakeType>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'BrakeType)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<BrakeType> is deprecated: use navigation_dbg-msg:BrakeType instead.")))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <BrakeType>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:value-val is deprecated.  Use navigation_dbg-msg:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<BrakeType>)))
    "Constants for message type '<BrakeType>"
  '((:NONE . 0)
    (:BRAKE . 1)
    (:EMGBRAKE . 2)
    (:CFTBRAKE . 3))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'BrakeType)))
    "Constants for message type 'BrakeType"
  '((:NONE . 0)
    (:BRAKE . 1)
    (:EMGBRAKE . 2)
    (:CFTBRAKE . 3))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <BrakeType>) ostream)
  "Serializes a message object of type '<BrakeType>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <BrakeType>) istream)
  "Deserializes a message object of type '<BrakeType>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<BrakeType>)))
  "Returns string type for a message object of type '<BrakeType>"
  "navigation_dbg/BrakeType")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'BrakeType)))
  "Returns string type for a message object of type 'BrakeType"
  "navigation_dbg/BrakeType")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<BrakeType>)))
  "Returns md5sum for a message object of type '<BrakeType>"
  "10619af4d403d2c73f6ee65502faa729")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'BrakeType)))
  "Returns md5sum for a message object of type 'BrakeType"
  "10619af4d403d2c73f6ee65502faa729")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<BrakeType>)))
  "Returns full string definition for message of type '<BrakeType>"
  (cl:format cl:nil "# BrakeType.msg~%~%uint8 None     = 0~%uint8 Brake    = 1~%uint8 EmgBrake = 2~%uint8 CftBrake = 3~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'BrakeType)))
  "Returns full string definition for message of type 'BrakeType"
  (cl:format cl:nil "# BrakeType.msg~%~%uint8 None     = 0~%uint8 Brake    = 1~%uint8 EmgBrake = 2~%uint8 CftBrake = 3~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <BrakeType>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <BrakeType>))
  "Converts a ROS message object to a list"
  (cl:list 'BrakeType
    (cl:cons ':value (value msg))
))
