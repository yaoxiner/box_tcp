; Auto-generated. Do not edit!


(cl:in-package navigation_dbg-msg)


;//! \htmlinclude Gear.msg.html

(cl:defclass <Gear> (roslisp-msg-protocol:ros-message)
  ((value
    :reader value
    :initarg :value
    :type cl:fixnum
    :initform 0))
)

(cl:defclass Gear (<Gear>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Gear>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Gear)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation_dbg-msg:<Gear> is deprecated: use navigation_dbg-msg:Gear instead.")))

(cl:ensure-generic-function 'value-val :lambda-list '(m))
(cl:defmethod value-val ((m <Gear>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation_dbg-msg:value-val is deprecated.  Use navigation_dbg-msg:value instead.")
  (value m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<Gear>)))
    "Constants for message type '<Gear>"
  '((:N . 0)
    (:D . 1)
    (:R . 2)
    (:T . 3)
    (:O . 4))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'Gear)))
    "Constants for message type 'Gear"
  '((:N . 0)
    (:D . 1)
    (:R . 2)
    (:T . 3)
    (:O . 4))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Gear>) ostream)
  "Serializes a message object of type '<Gear>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Gear>) istream)
  "Deserializes a message object of type '<Gear>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'value)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Gear>)))
  "Returns string type for a message object of type '<Gear>"
  "navigation_dbg/Gear")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Gear)))
  "Returns string type for a message object of type 'Gear"
  "navigation_dbg/Gear")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Gear>)))
  "Returns md5sum for a message object of type '<Gear>"
  "181ebc4efcf47065780b980a983bb379")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Gear)))
  "Returns md5sum for a message object of type 'Gear"
  "181ebc4efcf47065780b980a983bb379")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Gear>)))
  "Returns full string definition for message of type '<Gear>"
  (cl:format cl:nil "# Gear.msg~%~%uint8 N = 0~%uint8 D = 1~%uint8 R = 2~%uint8 T = 3~%uint8 O = 4~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Gear)))
  "Returns full string definition for message of type 'Gear"
  (cl:format cl:nil "# Gear.msg~%~%uint8 N = 0~%uint8 D = 1~%uint8 R = 2~%uint8 T = 3~%uint8 O = 4~%uint8 value~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Gear>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Gear>))
  "Converts a ROS message object to a list"
  (cl:list 'Gear
    (cl:cons ':value (value msg))
))
