; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-srv)


;//! \htmlinclude ChargeControl-request.msg.html

(cl:defclass <ChargeControl-request> (roslisp-msg-protocol:ros-message)
  ((enable
    :reader enable
    :initarg :enable
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ChargeControl-request (<ChargeControl-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ChargeControl-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ChargeControl-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<ChargeControl-request> is deprecated: use chassis_msgs-srv:ChargeControl-request instead.")))

(cl:ensure-generic-function 'enable-val :lambda-list '(m))
(cl:defmethod enable-val ((m <ChargeControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:enable-val is deprecated.  Use chassis_msgs-srv:enable instead.")
  (enable m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ChargeControl-request>) ostream)
  "Serializes a message object of type '<ChargeControl-request>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'enable) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ChargeControl-request>) istream)
  "Deserializes a message object of type '<ChargeControl-request>"
    (cl:setf (cl:slot-value msg 'enable) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ChargeControl-request>)))
  "Returns string type for a service object of type '<ChargeControl-request>"
  "chassis_msgs/ChargeControlRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ChargeControl-request)))
  "Returns string type for a service object of type 'ChargeControl-request"
  "chassis_msgs/ChargeControlRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ChargeControl-request>)))
  "Returns md5sum for a message object of type '<ChargeControl-request>"
  "66bc8d9da0bd59298d38df02f3ee7f7f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ChargeControl-request)))
  "Returns md5sum for a message object of type 'ChargeControl-request"
  "66bc8d9da0bd59298d38df02f3ee7f7f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ChargeControl-request>)))
  "Returns full string definition for message of type '<ChargeControl-request>"
  (cl:format cl:nil "#充电控制~%bool enable  # true=开启充电, false=关闭充电~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ChargeControl-request)))
  "Returns full string definition for message of type 'ChargeControl-request"
  (cl:format cl:nil "#充电控制~%bool enable  # true=开启充电, false=关闭充电~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ChargeControl-request>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ChargeControl-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ChargeControl-request
    (cl:cons ':enable (enable msg))
))
;//! \htmlinclude ChargeControl-response.msg.html

(cl:defclass <ChargeControl-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass ChargeControl-response (<ChargeControl-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ChargeControl-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ChargeControl-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<ChargeControl-response> is deprecated: use chassis_msgs-srv:ChargeControl-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ChargeControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:success-val is deprecated.  Use chassis_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ChargeControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:message-val is deprecated.  Use chassis_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ChargeControl-response>) ostream)
  "Serializes a message object of type '<ChargeControl-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ChargeControl-response>) istream)
  "Deserializes a message object of type '<ChargeControl-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ChargeControl-response>)))
  "Returns string type for a service object of type '<ChargeControl-response>"
  "chassis_msgs/ChargeControlResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ChargeControl-response)))
  "Returns string type for a service object of type 'ChargeControl-response"
  "chassis_msgs/ChargeControlResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ChargeControl-response>)))
  "Returns md5sum for a message object of type '<ChargeControl-response>"
  "66bc8d9da0bd59298d38df02f3ee7f7f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ChargeControl-response)))
  "Returns md5sum for a message object of type 'ChargeControl-response"
  "66bc8d9da0bd59298d38df02f3ee7f7f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ChargeControl-response>)))
  "Returns full string definition for message of type '<ChargeControl-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ChargeControl-response)))
  "Returns full string definition for message of type 'ChargeControl-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ChargeControl-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ChargeControl-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ChargeControl-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ChargeControl)))
  'ChargeControl-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ChargeControl)))
  'ChargeControl-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ChargeControl)))
  "Returns string type for a service object of type '<ChargeControl>"
  "chassis_msgs/ChargeControl")