; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-srv)


;//! \htmlinclude Connect-request.msg.html

(cl:defclass <Connect-request> (roslisp-msg-protocol:ros-message)
  ((host
    :reader host
    :initarg :host
    :type cl:string
    :initform "")
   (port
    :reader port
    :initarg :port
    :type cl:integer
    :initform 0))
)

(cl:defclass Connect-request (<Connect-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Connect-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Connect-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<Connect-request> is deprecated: use chassis_msgs-srv:Connect-request instead.")))

(cl:ensure-generic-function 'host-val :lambda-list '(m))
(cl:defmethod host-val ((m <Connect-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:host-val is deprecated.  Use chassis_msgs-srv:host instead.")
  (host m))

(cl:ensure-generic-function 'port-val :lambda-list '(m))
(cl:defmethod port-val ((m <Connect-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:port-val is deprecated.  Use chassis_msgs-srv:port instead.")
  (port m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Connect-request>) ostream)
  "Serializes a message object of type '<Connect-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'host))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'host))
  (cl:let* ((signed (cl:slot-value msg 'port)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Connect-request>) istream)
  "Deserializes a message object of type '<Connect-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'host) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'host) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'port) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Connect-request>)))
  "Returns string type for a service object of type '<Connect-request>"
  "chassis_msgs/ConnectRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Connect-request)))
  "Returns string type for a service object of type 'Connect-request"
  "chassis_msgs/ConnectRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Connect-request>)))
  "Returns md5sum for a message object of type '<Connect-request>"
  "7da91a8519e2916283e6ab39ed46a3b4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Connect-request)))
  "Returns md5sum for a message object of type 'Connect-request"
  "7da91a8519e2916283e6ab39ed46a3b4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Connect-request>)))
  "Returns full string definition for message of type '<Connect-request>"
  (cl:format cl:nil "string host~%int32 port~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Connect-request)))
  "Returns full string definition for message of type 'Connect-request"
  (cl:format cl:nil "string host~%int32 port~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Connect-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'host))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Connect-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Connect-request
    (cl:cons ':host (host msg))
    (cl:cons ':port (port msg))
))
;//! \htmlinclude Connect-response.msg.html

(cl:defclass <Connect-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass Connect-response (<Connect-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Connect-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Connect-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-srv:<Connect-response> is deprecated: use chassis_msgs-srv:Connect-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Connect-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:success-val is deprecated.  Use chassis_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <Connect-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-srv:message-val is deprecated.  Use chassis_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Connect-response>) ostream)
  "Serializes a message object of type '<Connect-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Connect-response>) istream)
  "Deserializes a message object of type '<Connect-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Connect-response>)))
  "Returns string type for a service object of type '<Connect-response>"
  "chassis_msgs/ConnectResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Connect-response)))
  "Returns string type for a service object of type 'Connect-response"
  "chassis_msgs/ConnectResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Connect-response>)))
  "Returns md5sum for a message object of type '<Connect-response>"
  "7da91a8519e2916283e6ab39ed46a3b4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Connect-response)))
  "Returns md5sum for a message object of type 'Connect-response"
  "7da91a8519e2916283e6ab39ed46a3b4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Connect-response>)))
  "Returns full string definition for message of type '<Connect-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Connect-response)))
  "Returns full string definition for message of type 'Connect-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Connect-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Connect-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Connect-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Connect)))
  'Connect-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Connect)))
  'Connect-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Connect)))
  "Returns string type for a service object of type '<Connect>"
  "chassis_msgs/Connect")