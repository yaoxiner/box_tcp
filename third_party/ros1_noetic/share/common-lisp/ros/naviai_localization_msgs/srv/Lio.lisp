; Auto-generated. Do not edit!


(cl:in-package naviai_localization_msgs-srv)


;//! \htmlinclude Lio-request.msg.html

(cl:defclass <Lio-request> (roslisp-msg-protocol:ros-message)
  ((method
    :reader method
    :initarg :method
    :type cl:string
    :initform "")
   (map_path
    :reader map_path
    :initarg :map_path
    :type cl:string
    :initform "")
   (x_pos
    :reader x_pos
    :initarg :x_pos
    :type cl:float
    :initform 0.0)
   (y_pos
    :reader y_pos
    :initarg :y_pos
    :type cl:float
    :initform 0.0)
   (z_pos
    :reader z_pos
    :initarg :z_pos
    :type cl:float
    :initform 0.0)
   (x_ori
    :reader x_ori
    :initarg :x_ori
    :type cl:float
    :initform 0.0)
   (y_ori
    :reader y_ori
    :initarg :y_ori
    :type cl:float
    :initform 0.0)
   (z_ori
    :reader z_ori
    :initarg :z_ori
    :type cl:float
    :initform 0.0)
   (w_ori
    :reader w_ori
    :initarg :w_ori
    :type cl:float
    :initform 0.0))
)

(cl:defclass Lio-request (<Lio-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Lio-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Lio-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<Lio-request> is deprecated: use naviai_localization_msgs-srv:Lio-request instead.")))

(cl:ensure-generic-function 'method-val :lambda-list '(m))
(cl:defmethod method-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:method-val is deprecated.  Use naviai_localization_msgs-srv:method instead.")
  (method m))

(cl:ensure-generic-function 'map_path-val :lambda-list '(m))
(cl:defmethod map_path-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:map_path-val is deprecated.  Use naviai_localization_msgs-srv:map_path instead.")
  (map_path m))

(cl:ensure-generic-function 'x_pos-val :lambda-list '(m))
(cl:defmethod x_pos-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:x_pos-val is deprecated.  Use naviai_localization_msgs-srv:x_pos instead.")
  (x_pos m))

(cl:ensure-generic-function 'y_pos-val :lambda-list '(m))
(cl:defmethod y_pos-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:y_pos-val is deprecated.  Use naviai_localization_msgs-srv:y_pos instead.")
  (y_pos m))

(cl:ensure-generic-function 'z_pos-val :lambda-list '(m))
(cl:defmethod z_pos-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:z_pos-val is deprecated.  Use naviai_localization_msgs-srv:z_pos instead.")
  (z_pos m))

(cl:ensure-generic-function 'x_ori-val :lambda-list '(m))
(cl:defmethod x_ori-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:x_ori-val is deprecated.  Use naviai_localization_msgs-srv:x_ori instead.")
  (x_ori m))

(cl:ensure-generic-function 'y_ori-val :lambda-list '(m))
(cl:defmethod y_ori-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:y_ori-val is deprecated.  Use naviai_localization_msgs-srv:y_ori instead.")
  (y_ori m))

(cl:ensure-generic-function 'z_ori-val :lambda-list '(m))
(cl:defmethod z_ori-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:z_ori-val is deprecated.  Use naviai_localization_msgs-srv:z_ori instead.")
  (z_ori m))

(cl:ensure-generic-function 'w_ori-val :lambda-list '(m))
(cl:defmethod w_ori-val ((m <Lio-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:w_ori-val is deprecated.  Use naviai_localization_msgs-srv:w_ori instead.")
  (w_ori m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Lio-request>) ostream)
  "Serializes a message object of type '<Lio-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'method))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'method))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'map_path))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'map_path))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'x_pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'y_pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'z_pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'x_ori))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'y_ori))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'z_ori))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'w_ori))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Lio-request>) istream)
  "Deserializes a message object of type '<Lio-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'method) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'method) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'map_path) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'map_path) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'x_pos) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'y_pos) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'z_pos) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'x_ori) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'y_ori) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'z_ori) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'w_ori) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Lio-request>)))
  "Returns string type for a service object of type '<Lio-request>"
  "naviai_localization_msgs/LioRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Lio-request)))
  "Returns string type for a service object of type 'Lio-request"
  "naviai_localization_msgs/LioRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Lio-request>)))
  "Returns md5sum for a message object of type '<Lio-request>"
  "62c8be89a3329828833d16e4190a65d6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Lio-request)))
  "Returns md5sum for a message object of type 'Lio-request"
  "62c8be89a3329828833d16e4190a65d6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Lio-request>)))
  "Returns full string definition for message of type '<Lio-request>"
  (cl:format cl:nil "string method~%string map_path~%float32 x_pos~%float32 y_pos~%float32 z_pos~%float32 x_ori~%float32 y_ori~%float32 z_ori~%float32 w_ori~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Lio-request)))
  "Returns full string definition for message of type 'Lio-request"
  (cl:format cl:nil "string method~%string map_path~%float32 x_pos~%float32 y_pos~%float32 z_pos~%float32 x_ori~%float32 y_ori~%float32 z_ori~%float32 w_ori~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Lio-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'method))
     4 (cl:length (cl:slot-value msg 'map_path))
     4
     4
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Lio-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Lio-request
    (cl:cons ':method (method msg))
    (cl:cons ':map_path (map_path msg))
    (cl:cons ':x_pos (x_pos msg))
    (cl:cons ':y_pos (y_pos msg))
    (cl:cons ':z_pos (z_pos msg))
    (cl:cons ':x_ori (x_ori msg))
    (cl:cons ':y_ori (y_ori msg))
    (cl:cons ':z_ori (z_ori msg))
    (cl:cons ':w_ori (w_ori msg))
))
;//! \htmlinclude Lio-response.msg.html

(cl:defclass <Lio-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass Lio-response (<Lio-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Lio-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Lio-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<Lio-response> is deprecated: use naviai_localization_msgs-srv:Lio-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Lio-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:success-val is deprecated.  Use naviai_localization_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <Lio-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:message-val is deprecated.  Use naviai_localization_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Lio-response>) ostream)
  "Serializes a message object of type '<Lio-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Lio-response>) istream)
  "Deserializes a message object of type '<Lio-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Lio-response>)))
  "Returns string type for a service object of type '<Lio-response>"
  "naviai_localization_msgs/LioResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Lio-response)))
  "Returns string type for a service object of type 'Lio-response"
  "naviai_localization_msgs/LioResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Lio-response>)))
  "Returns md5sum for a message object of type '<Lio-response>"
  "62c8be89a3329828833d16e4190a65d6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Lio-response)))
  "Returns md5sum for a message object of type 'Lio-response"
  "62c8be89a3329828833d16e4190a65d6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Lio-response>)))
  "Returns full string definition for message of type '<Lio-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Lio-response)))
  "Returns full string definition for message of type 'Lio-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Lio-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Lio-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Lio-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Lio)))
  'Lio-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Lio)))
  'Lio-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Lio)))
  "Returns string type for a service object of type '<Lio>"
  "naviai_localization_msgs/Lio")