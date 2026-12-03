; Auto-generated. Do not edit!


(cl:in-package naviai_localization_msgs-srv)


;//! \htmlinclude MappingStart-request.msg.html

(cl:defclass <MappingStart-request> (roslisp-msg-protocol:ros-message)
  ((map_name
    :reader map_name
    :initarg :map_name
    :type cl:string
    :initform "")
   (z_floor
    :reader z_floor
    :initarg :z_floor
    :type cl:float
    :initform 0.0)
   (z_ceil
    :reader z_ceil
    :initarg :z_ceil
    :type cl:float
    :initform 0.0)
   (resolution
    :reader resolution
    :initarg :resolution
    :type cl:float
    :initform 0.0)
   (scene
    :reader scene
    :initarg :scene
    :type cl:integer
    :initform 0))
)

(cl:defclass MappingStart-request (<MappingStart-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MappingStart-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MappingStart-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<MappingStart-request> is deprecated: use naviai_localization_msgs-srv:MappingStart-request instead.")))

(cl:ensure-generic-function 'map_name-val :lambda-list '(m))
(cl:defmethod map_name-val ((m <MappingStart-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:map_name-val is deprecated.  Use naviai_localization_msgs-srv:map_name instead.")
  (map_name m))

(cl:ensure-generic-function 'z_floor-val :lambda-list '(m))
(cl:defmethod z_floor-val ((m <MappingStart-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:z_floor-val is deprecated.  Use naviai_localization_msgs-srv:z_floor instead.")
  (z_floor m))

(cl:ensure-generic-function 'z_ceil-val :lambda-list '(m))
(cl:defmethod z_ceil-val ((m <MappingStart-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:z_ceil-val is deprecated.  Use naviai_localization_msgs-srv:z_ceil instead.")
  (z_ceil m))

(cl:ensure-generic-function 'resolution-val :lambda-list '(m))
(cl:defmethod resolution-val ((m <MappingStart-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:resolution-val is deprecated.  Use naviai_localization_msgs-srv:resolution instead.")
  (resolution m))

(cl:ensure-generic-function 'scene-val :lambda-list '(m))
(cl:defmethod scene-val ((m <MappingStart-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:scene-val is deprecated.  Use naviai_localization_msgs-srv:scene instead.")
  (scene m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MappingStart-request>) ostream)
  "Serializes a message object of type '<MappingStart-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'map_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'map_name))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'z_floor))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'z_ceil))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'resolution))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'scene)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MappingStart-request>) istream)
  "Deserializes a message object of type '<MappingStart-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'map_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'map_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'z_floor) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'z_ceil) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'resolution) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'scene) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MappingStart-request>)))
  "Returns string type for a service object of type '<MappingStart-request>"
  "naviai_localization_msgs/MappingStartRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MappingStart-request)))
  "Returns string type for a service object of type 'MappingStart-request"
  "naviai_localization_msgs/MappingStartRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MappingStart-request>)))
  "Returns md5sum for a message object of type '<MappingStart-request>"
  "1fea0c19aa37d4ec2d1f54ec72430121")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MappingStart-request)))
  "Returns md5sum for a message object of type 'MappingStart-request"
  "1fea0c19aa37d4ec2d1f54ec72430121")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MappingStart-request>)))
  "Returns full string definition for message of type '<MappingStart-request>"
  (cl:format cl:nil "string map_name~%float32 z_floor~%float32 z_ceil~%float32 resolution~%int32 scene~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MappingStart-request)))
  "Returns full string definition for message of type 'MappingStart-request"
  (cl:format cl:nil "string map_name~%float32 z_floor~%float32 z_ceil~%float32 resolution~%int32 scene~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MappingStart-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'map_name))
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MappingStart-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MappingStart-request
    (cl:cons ':map_name (map_name msg))
    (cl:cons ':z_floor (z_floor msg))
    (cl:cons ':z_ceil (z_ceil msg))
    (cl:cons ':resolution (resolution msg))
    (cl:cons ':scene (scene msg))
))
;//! \htmlinclude MappingStart-response.msg.html

(cl:defclass <MappingStart-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass MappingStart-response (<MappingStart-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MappingStart-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MappingStart-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-srv:<MappingStart-response> is deprecated: use naviai_localization_msgs-srv:MappingStart-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MappingStart-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:success-val is deprecated.  Use naviai_localization_msgs-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MappingStart-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-srv:message-val is deprecated.  Use naviai_localization_msgs-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MappingStart-response>) ostream)
  "Serializes a message object of type '<MappingStart-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MappingStart-response>) istream)
  "Deserializes a message object of type '<MappingStart-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MappingStart-response>)))
  "Returns string type for a service object of type '<MappingStart-response>"
  "naviai_localization_msgs/MappingStartResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MappingStart-response)))
  "Returns string type for a service object of type 'MappingStart-response"
  "naviai_localization_msgs/MappingStartResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MappingStart-response>)))
  "Returns md5sum for a message object of type '<MappingStart-response>"
  "1fea0c19aa37d4ec2d1f54ec72430121")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MappingStart-response)))
  "Returns md5sum for a message object of type 'MappingStart-response"
  "1fea0c19aa37d4ec2d1f54ec72430121")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MappingStart-response>)))
  "Returns full string definition for message of type '<MappingStart-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MappingStart-response)))
  "Returns full string definition for message of type 'MappingStart-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MappingStart-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MappingStart-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MappingStart-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MappingStart)))
  'MappingStart-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MappingStart)))
  'MappingStart-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MappingStart)))
  "Returns string type for a service object of type '<MappingStart>"
  "naviai_localization_msgs/MappingStart")