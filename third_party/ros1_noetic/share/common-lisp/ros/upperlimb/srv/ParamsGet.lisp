; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude ParamsGet-request.msg.html

(cl:defclass <ParamsGet-request> (roslisp-msg-protocol:ros-message)
  ((arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass ParamsGet-request (<ParamsGet-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ParamsGet-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ParamsGet-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<ParamsGet-request> is deprecated: use upperlimb-srv:ParamsGet-request instead.")))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <ParamsGet-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ParamsGet-request>) ostream)
  "Serializes a message object of type '<ParamsGet-request>"
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ParamsGet-request>) istream)
  "Deserializes a message object of type '<ParamsGet-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ParamsGet-request>)))
  "Returns string type for a service object of type '<ParamsGet-request>"
  "upperlimb/ParamsGetRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ParamsGet-request)))
  "Returns string type for a service object of type 'ParamsGet-request"
  "upperlimb/ParamsGetRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ParamsGet-request>)))
  "Returns md5sum for a message object of type '<ParamsGet-request>"
  "a6685faaa0f00ad11697ceefb3d983c5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ParamsGet-request)))
  "Returns md5sum for a message object of type 'ParamsGet-request"
  "a6685faaa0f00ad11697ceefb3d983c5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ParamsGet-request>)))
  "Returns full string definition for message of type '<ParamsGet-request>"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ParamsGet-request)))
  "Returns full string definition for message of type 'ParamsGet-request"
  (cl:format cl:nil "int8 arm_type                          # 机器人身体部位。 可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ParamsGet-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ParamsGet-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ParamsGet-request
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude ParamsGet-response.msg.html

(cl:defclass <ParamsGet-response> (roslisp-msg-protocol:ros-message)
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
   (params
    :reader params
    :initarg :params
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass ParamsGet-response (<ParamsGet-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ParamsGet-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ParamsGet-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<ParamsGet-response> is deprecated: use upperlimb-srv:ParamsGet-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ParamsGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ParamsGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'params-val :lambda-list '(m))
(cl:defmethod params-val ((m <ParamsGet-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:params-val is deprecated.  Use upperlimb-srv:params instead.")
  (params m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ParamsGet-response>) ostream)
  "Serializes a message object of type '<ParamsGet-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'params))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'params))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ParamsGet-response>) istream)
  "Deserializes a message object of type '<ParamsGet-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'params) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'params)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ParamsGet-response>)))
  "Returns string type for a service object of type '<ParamsGet-response>"
  "upperlimb/ParamsGetResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ParamsGet-response)))
  "Returns string type for a service object of type 'ParamsGet-response"
  "upperlimb/ParamsGetResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ParamsGet-response>)))
  "Returns md5sum for a message object of type '<ParamsGet-response>"
  "a6685faaa0f00ad11697ceefb3d983c5")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ParamsGet-response)))
  "Returns md5sum for a message object of type 'ParamsGet-response"
  "a6685faaa0f00ad11697ceefb3d983c5")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ParamsGet-response>)))
  "Returns full string definition for message of type '<ParamsGet-response>"
  (cl:format cl:nil "bool success~%string message~%float64[] params                       # 参数~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ParamsGet-response)))
  "Returns full string definition for message of type 'ParamsGet-response"
  (cl:format cl:nil "bool success~%string message~%float64[] params                       # 参数~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ParamsGet-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'params) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ParamsGet-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ParamsGet-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':params (params msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ParamsGet)))
  'ParamsGet-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ParamsGet)))
  'ParamsGet-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ParamsGet)))
  "Returns string type for a service object of type '<ParamsGet>"
  "upperlimb/ParamsGet")