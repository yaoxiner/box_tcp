; Auto-generated. Do not edit!


(cl:in-package naviai_localization_msgs-srv)


;//! \htmlinclude Post_processing-request.msg.html

(cl:defclass <Post_processing-request> (roslisp-msg-protocol:ros-message)
  ((method
    :reader method
    :initarg :method
    :type cl:integer
    :initform 0))
)

(cl:defclass Post_processing-request (<Post_processing-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Post_processing-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Post_processing-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<Post_processing-request> is deprecated: use naviai_localization_msgs-srv:Post_processing-request instead.")))

(cl:ensure-generic-function 'method-val :lambda-list '(m))
(cl:defmethod method-val ((m <Post_processing-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:method-val is deprecated.  Use naviai_localization_msgs-srv:method instead.")
  (method m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Post_processing-request>) ostream)
  "Serializes a message object of type '<Post_processing-request>"
  (cl:let* ((signed (cl:slot-value msg 'method)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Post_processing-request>) istream)
  "Deserializes a message object of type '<Post_processing-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'method) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Post_processing-request>)))
  "Returns string type for a service object of type '<Post_processing-request>"
  "naviai_localization_msgs/Post_processingRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Post_processing-request)))
  "Returns string type for a service object of type 'Post_processing-request"
  "naviai_localization_msgs/Post_processingRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Post_processing-request>)))
  "Returns md5sum for a message object of type '<Post_processing-request>"
  "fa5c84d5a65a5a4021f12794a0fc5951")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Post_processing-request)))
  "Returns md5sum for a message object of type 'Post_processing-request"
  "fa5c84d5a65a5a4021f12794a0fc5951")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Post_processing-request>)))
  "Returns full string definition for message of type '<Post_processing-request>"
  (cl:format cl:nil "int32 method~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Post_processing-request)))
  "Returns full string definition for message of type 'Post_processing-request"
  (cl:format cl:nil "int32 method~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Post_processing-request>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Post_processing-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Post_processing-request
    (cl:cons ':method (method msg))
))
;//! \htmlinclude Post_processing-response.msg.html

(cl:defclass <Post_processing-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass Post_processing-response (<Post_processing-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Post_processing-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Post_processing-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<Post_processing-response> is deprecated: use naviai_localization_msgs-srv:Post_processing-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Post_processing-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:success-val is deprecated.  Use naviai_localization_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <Post_processing-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:message-val is deprecated.  Use naviai_localization_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Post_processing-response>) ostream)
  "Serializes a message object of type '<Post_processing-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Post_processing-response>) istream)
  "Deserializes a message object of type '<Post_processing-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Post_processing-response>)))
  "Returns string type for a service object of type '<Post_processing-response>"
  "naviai_localization_msgs/Post_processingResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Post_processing-response)))
  "Returns string type for a service object of type 'Post_processing-response"
  "naviai_localization_msgs/Post_processingResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Post_processing-response>)))
  "Returns md5sum for a message object of type '<Post_processing-response>"
  "fa5c84d5a65a5a4021f12794a0fc5951")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Post_processing-response)))
  "Returns md5sum for a message object of type 'Post_processing-response"
  "fa5c84d5a65a5a4021f12794a0fc5951")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Post_processing-response>)))
  "Returns full string definition for message of type '<Post_processing-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Post_processing-response)))
  "Returns full string definition for message of type 'Post_processing-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Post_processing-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Post_processing-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Post_processing-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Post_processing)))
  'Post_processing-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Post_processing)))
  'Post_processing-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Post_processing)))
  "Returns string type for a service object of type '<Post_processing>"
  "naviai_localization_msgs/Post_processing")