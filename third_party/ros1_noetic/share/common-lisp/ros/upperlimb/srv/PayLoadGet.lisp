; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude PayLoadGet-request.msg.html

(cl:defclass <PayLoadGet-request> (roslisp-msg-protocol:ros-message)
  ((arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass PayLoadGet-request (<PayLoadGet-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PayLoadGet-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PayLoadGet-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<PayLoadGet-request> is deprecated: use upperlimb-srv:PayLoadGet-request instead.")))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <PayLoadGet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PayLoadGet-request>) ostream)
  "Serializes a message object of type '<PayLoadGet-request>"
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PayLoadGet-request>) istream)
  "Deserializes a message object of type '<PayLoadGet-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PayLoadGet-request>)))
  "Returns string type for a service object of type '<PayLoadGet-request>"
  "upperlimb/PayLoadGetRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadGet-request)))
  "Returns string type for a service object of type 'PayLoadGet-request"
  "upperlimb/PayLoadGetRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PayLoadGet-request>)))
  "Returns md5sum for a message object of type '<PayLoadGet-request>"
  "8da2659085de0fd141e4f7883e9dcb99")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PayLoadGet-request)))
  "Returns md5sum for a message object of type 'PayLoadGet-request"
  "8da2659085de0fd141e4f7883e9dcb99")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PayLoadGet-request>)))
  "Returns full string definition for message of type '<PayLoadGet-request>"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PayLoadGet-request)))
  "Returns full string definition for message of type 'PayLoadGet-request"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PayLoadGet-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PayLoadGet-request>))
  "Converts a ROS message object to a list"
  (cl:list 'PayLoadGet-request
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude PayLoadGet-response.msg.html

(cl:defclass <PayLoadGet-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (payload
    :reader payload
    :initarg :payload
    :type upperlimb-msg:PayLoad
    :initform (cl:make-instance 'upperlimb-msg:PayLoad)))
)

(cl:defclass PayLoadGet-response (<PayLoadGet-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <PayLoadGet-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'PayLoadGet-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<PayLoadGet-response> is deprecated: use upperlimb-srv:PayLoadGet-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <PayLoadGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <PayLoadGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'payload-val :lambda-list '(m))
(cl:defmethod payload-val ((m <PayLoadGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:payload-val is deprecated.  Use upperlimb-srv:payload instead.")
  (payload m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <PayLoadGet-response>) ostream)
  "Serializes a message object of type '<PayLoadGet-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'payload) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <PayLoadGet-response>) istream)
  "Deserializes a message object of type '<PayLoadGet-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'payload) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<PayLoadGet-response>)))
  "Returns string type for a service object of type '<PayLoadGet-response>"
  "upperlimb/PayLoadGetResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadGet-response)))
  "Returns string type for a service object of type 'PayLoadGet-response"
  "upperlimb/PayLoadGetResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<PayLoadGet-response>)))
  "Returns md5sum for a message object of type '<PayLoadGet-response>"
  "8da2659085de0fd141e4f7883e9dcb99")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'PayLoadGet-response)))
  "Returns md5sum for a message object of type 'PayLoadGet-response"
  "8da2659085de0fd141e4f7883e9dcb99")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<PayLoadGet-response>)))
  "Returns full string definition for message of type '<PayLoadGet-response>"
  (cl:format cl:nil "bool success~%string message~%upperlimb/PayLoad payload              # 负载信息~%~%~%~%~%~%~%#* ---------------------~%#* | ID | ArmType   | ~%#* ---------------------~%#* | 1  | LEFT_ARM  | ~%#* | 2  | RIGHT_ARM |  ~%#* | 4  | NECK      |  ~%#* | 8  | WAIST     |  ~%#* | 16 | LIFT      |  ~%#* ----------------------~%~%================================================================================~%MSG: upperlimb/PayLoad~%float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'PayLoadGet-response)))
  "Returns full string definition for message of type 'PayLoadGet-response"
  (cl:format cl:nil "bool success~%string message~%upperlimb/PayLoad payload              # 负载信息~%~%~%~%~%~%~%#* ---------------------~%#* | ID | ArmType   | ~%#* ---------------------~%#* | 1  | LEFT_ARM  | ~%#* | 2  | RIGHT_ARM |  ~%#* | 4  | NECK      |  ~%#* | 8  | WAIST     |  ~%#* | 16 | LIFT      |  ~%#* ----------------------~%~%================================================================================~%MSG: upperlimb/PayLoad~%float64 mass              # 负载质量  unit:kg~%geometry_msgs/Point cog   # 负载质心位置（x,y,z）（末端坐标系为参考） unit:m~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <PayLoadGet-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'payload))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <PayLoadGet-response>))
  "Converts a ROS message object to a list"
  (cl:list 'PayLoadGet-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':payload (payload msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'PayLoadGet)))
  'PayLoadGet-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'PayLoadGet)))
  'PayLoadGet-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'PayLoadGet)))
  "Returns string type for a service object of type '<PayLoadGet>"
  "upperlimb/PayLoadGet")