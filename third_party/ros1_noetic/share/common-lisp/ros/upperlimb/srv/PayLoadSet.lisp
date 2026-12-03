; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude PayLoadSet-request.msg.html

(cl:defclass <PayLoadSet-request> (roslisp-msg-protocol:ros-message)
  ((payload
    :reader payload
    :initarg :payload
    :type upperlimb-msg:PayLoad
    :initform (cl:make-instance 'upperlimb-msg:PayLoad))
   (arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass PayLoadSet-request (<PayLoadSet-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PayLoadSet-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PayLoadSet-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<PayLoadSet-request> is deprecated: use upperlimb-srv:PayLoadSet-request instead.")))

(cl:ensure-generic-function 'payload-val :lambda-list '(m))
(cl:defmethod payload-val ((m <PayLoadSet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:payload-val is deprecated.  Use upperlimb-srv:payload instead.")
  (payload m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <PayLoadSet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PayLoadSet-request>) ostream)
  "Serializes a message object of type '<PayLoadSet-request>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'payload) ostream)
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PayLoadSet-request>) istream)
  "Deserializes a message object of type '<PayLoadSet-request>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'payload) istream)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PayLoadSet-request>)))
  "Returns string type for a service object of type '<PayLoadSet-request>"
  "upperlimb/PayLoadSetRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadSet-request)))
  "Returns string type for a service object of type 'PayLoadSet-request"
  "upperlimb/PayLoadSetRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PayLoadSet-request>)))
  "Returns md5sum for a message object of type '<PayLoadSet-request>"
  "9599171d90445f31bc16153e62a0127c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PayLoadSet-request)))
  "Returns md5sum for a message object of type 'PayLoadSet-request"
  "9599171d90445f31bc16153e62a0127c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PayLoadSet-request>)))
  "Returns full string definition for message of type '<PayLoadSet-request>"
  (cl:format cl:nil "upperlimb/PayLoad payload              # 负载信息~%int8 arm_type                          # 该数据结构只支持左臂或右臂,参考 ArmTypeEnum.msg~%~%================================================================================~%MSG: upperlimb/PayLoad~%float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PayLoadSet-request)))
  "Returns full string definition for message of type 'PayLoadSet-request"
  (cl:format cl:nil "upperlimb/PayLoad payload              # 负载信息~%int8 arm_type                          # 该数据结构只支持左臂或右臂,参考 ArmTypeEnum.msg~%~%================================================================================~%MSG: upperlimb/PayLoad~%float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PayLoadSet-request>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'payload))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PayLoadSet-request>))
  "Converts a ROS message object to a list"
  (cl:list 'PayLoadSet-request
    (cl:cons ':payload (payload msg))
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude PayLoadSet-response.msg.html

(cl:defclass <PayLoadSet-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass PayLoadSet-response (<PayLoadSet-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PayLoadSet-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PayLoadSet-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<PayLoadSet-response> is deprecated: use upperlimb-srv:PayLoadSet-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <PayLoadSet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <PayLoadSet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PayLoadSet-response>) ostream)
  "Serializes a message object of type '<PayLoadSet-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PayLoadSet-response>) istream)
  "Deserializes a message object of type '<PayLoadSet-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PayLoadSet-response>)))
  "Returns string type for a service object of type '<PayLoadSet-response>"
  "upperlimb/PayLoadSetResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadSet-response)))
  "Returns string type for a service object of type 'PayLoadSet-response"
  "upperlimb/PayLoadSetResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PayLoadSet-response>)))
  "Returns md5sum for a message object of type '<PayLoadSet-response>"
  "9599171d90445f31bc16153e62a0127c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PayLoadSet-response)))
  "Returns md5sum for a message object of type 'PayLoadSet-response"
  "9599171d90445f31bc16153e62a0127c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PayLoadSet-response>)))
  "Returns full string definition for message of type '<PayLoadSet-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%~%~%#* ---------------------~%#* | ID | ArmType   | ~%#* ---------------------~%#* | 1  | LEFT_ARM  | ~%#* | 2  | RIGHT_ARM |  ~%#* | 4  | NECK      |  ~%#* | 8  | WAIST     |  ~%#* | 16 | LIFT      |  ~%#* ----------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PayLoadSet-response)))
  "Returns full string definition for message of type 'PayLoadSet-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%~%~%#* ---------------------~%#* | ID | ArmType   | ~%#* ---------------------~%#* | 1  | LEFT_ARM  | ~%#* | 2  | RIGHT_ARM |  ~%#* | 4  | NECK      |  ~%#* | 8  | WAIST     |  ~%#* | 16 | LIFT      |  ~%#* ----------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PayLoadSet-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PayLoadSet-response>))
  "Converts a ROS message object to a list"
  (cl:list 'PayLoadSet-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'PayLoadSet)))
  'PayLoadSet-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'PayLoadSet)))
  'PayLoadSet-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadSet)))
  "Returns string type for a service object of type '<PayLoadSet>"
  "upperlimb/PayLoadSet")