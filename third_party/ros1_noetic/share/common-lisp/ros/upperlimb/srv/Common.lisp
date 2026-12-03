; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude Common-request.msg.html

(cl:defclass <Common-request> (roslisp-msg-protocol:ros-message)
  ((request
    :reader request
    :initarg :request
    :type cl:string
    :initform ""))
)

(cl:defclass Common-request (<Common-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Common-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Common-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<Common-request> is deprecated: use upperlimb-srv:Common-request instead.")))

(cl:ensure-generic-function 'request-val :lambda-list '(m))
(cl:defmethod request-val ((m <Common-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:request-val is deprecated.  Use upperlimb-srv:request instead.")
  (request m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Common-request>) ostream)
  "Serializes a message object of type '<Common-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'request))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'request))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Common-request>) istream)
  "Deserializes a message object of type '<Common-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'request) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'request) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Common-request>)))
  "Returns string type for a service object of type '<Common-request>"
  "upperlimb/CommonRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Common-request)))
  "Returns string type for a service object of type 'Common-request"
  "upperlimb/CommonRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Common-request>)))
  "Returns md5sum for a message object of type '<Common-request>"
  "33ea4e5aeb30f5913da681ca459d55f3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Common-request)))
  "Returns md5sum for a message object of type 'Common-request"
  "33ea4e5aeb30f5913da681ca459d55f3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Common-request>)))
  "Returns full string definition for message of type '<Common-request>"
  (cl:format cl:nil "string request          # ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Common-request)))
  "Returns full string definition for message of type 'Common-request"
  (cl:format cl:nil "string request          # ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Common-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'request))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Common-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Common-request
    (cl:cons ':request (request msg))
))
;//! \htmlinclude Common-response.msg.html

(cl:defclass <Common-response> (roslisp-msg-protocol:ros-message)
  ((response
    :reader response
    :initarg :response
    :type cl:string
    :initform ""))
)

(cl:defclass Common-response (<Common-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Common-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Common-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<Common-response> is deprecated: use upperlimb-srv:Common-response instead.")))

(cl:ensure-generic-function 'response-val :lambda-list '(m))
(cl:defmethod response-val ((m <Common-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:response-val is deprecated.  Use upperlimb-srv:response instead.")
  (response m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Common-response>) ostream)
  "Serializes a message object of type '<Common-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'response))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'response))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Common-response>) istream)
  "Deserializes a message object of type '<Common-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'response) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'response) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Common-response>)))
  "Returns string type for a service object of type '<Common-response>"
  "upperlimb/CommonResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Common-response)))
  "Returns string type for a service object of type 'Common-response"
  "upperlimb/CommonResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Common-response>)))
  "Returns md5sum for a message object of type '<Common-response>"
  "33ea4e5aeb30f5913da681ca459d55f3")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Common-response)))
  "Returns md5sum for a message object of type 'Common-response"
  "33ea4e5aeb30f5913da681ca459d55f3")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Common-response>)))
  "Returns full string definition for message of type '<Common-response>"
  (cl:format cl:nil "string response~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Common-response)))
  "Returns full string definition for message of type 'Common-response"
  (cl:format cl:nil "string response~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Common-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'response))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Common-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Common-response
    (cl:cons ':response (response msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Common)))
  'Common-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Common)))
  'Common-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Common)))
  "Returns string type for a service object of type '<Common>"
  "upperlimb/Common")