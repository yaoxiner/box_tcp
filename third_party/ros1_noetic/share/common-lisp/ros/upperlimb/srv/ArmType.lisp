; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude ArmType-request.msg.html

(cl:defclass <ArmType-request> (roslisp-msg-protocol:ros-message)
  ((arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass ArmType-request (<ArmType-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ArmType-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ArmType-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<ArmType-request> is deprecated: use upperlimb-srv:ArmType-request instead.")))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <ArmType-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ArmType-request>)))
    "Constants for message type '<ArmType-request>"
  '((:LEFT_ARM . 1)
    (:RIGHT_ARM . 2)
    (:NECK . 4)
    (:WAIST . 8)
    (:LIFT . 16))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ArmType-request)))
    "Constants for message type 'ArmType-request"
  '((:LEFT_ARM . 1)
    (:RIGHT_ARM . 2)
    (:NECK . 4)
    (:WAIST . 8)
    (:LIFT . 16))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ArmType-request>) ostream)
  "Serializes a message object of type '<ArmType-request>"
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ArmType-request>) istream)
  "Deserializes a message object of type '<ArmType-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ArmType-request>)))
  "Returns string type for a service object of type '<ArmType-request>"
  "upperlimb/ArmTypeRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ArmType-request)))
  "Returns string type for a service object of type 'ArmType-request"
  "upperlimb/ArmTypeRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ArmType-request>)))
  "Returns md5sum for a message object of type '<ArmType-request>"
  "c503e896901249b2b880f094c078d4e6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ArmType-request)))
  "Returns md5sum for a message object of type 'ArmType-request"
  "c503e896901249b2b880f094c078d4e6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ArmType-request>)))
  "Returns full string definition for message of type '<ArmType-request>"
  (cl:format cl:nil "int8 arm_type               # 机器人类型,使用8421叠加使用。参考 ArmTypeEnum.msg~%~%byte LEFT_ARM  = 1          # 左臂ID~%byte RIGHT_ARM = 2          # 右臂ID~%byte NECK      = 4          # 颈部ID~%byte WAIST     = 8          # 腰部ID~%byte LIFT      = 16         # 升降ID~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ArmType-request)))
  "Returns full string definition for message of type 'ArmType-request"
  (cl:format cl:nil "int8 arm_type               # 机器人类型,使用8421叠加使用。参考 ArmTypeEnum.msg~%~%byte LEFT_ARM  = 1          # 左臂ID~%byte RIGHT_ARM = 2          # 右臂ID~%byte NECK      = 4          # 颈部ID~%byte WAIST     = 8          # 腰部ID~%byte LIFT      = 16         # 升降ID~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ArmType-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ArmType-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ArmType-request
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude ArmType-response.msg.html

(cl:defclass <ArmType-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass ArmType-response (<ArmType-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ArmType-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ArmType-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<ArmType-response> is deprecated: use upperlimb-srv:ArmType-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ArmType-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ArmType-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ArmType-response>) ostream)
  "Serializes a message object of type '<ArmType-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ArmType-response>) istream)
  "Deserializes a message object of type '<ArmType-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ArmType-response>)))
  "Returns string type for a service object of type '<ArmType-response>"
  "upperlimb/ArmTypeResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ArmType-response)))
  "Returns string type for a service object of type 'ArmType-response"
  "upperlimb/ArmTypeResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ArmType-response>)))
  "Returns md5sum for a message object of type '<ArmType-response>"
  "c503e896901249b2b880f094c078d4e6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ArmType-response)))
  "Returns md5sum for a message object of type 'ArmType-response"
  "c503e896901249b2b880f094c078d4e6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ArmType-response>)))
  "Returns full string definition for message of type '<ArmType-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ArmType-response)))
  "Returns full string definition for message of type 'ArmType-response"
  (cl:format cl:nil "bool success~%string message~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ArmType-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ArmType-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ArmType-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ArmType)))
  'ArmType-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ArmType)))
  'ArmType-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ArmType)))
  "Returns string type for a service object of type '<ArmType>"
  "upperlimb/ArmType")