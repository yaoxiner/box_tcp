; Auto-generated. Do not edit!


(cl:in-package naviai_localization_msgs-msg)


;//! \htmlinclude MappingResult.msg.html

(cl:defclass <MappingResult> (roslisp-msg-protocol:ros-message)
  ((map_name
    :reader map_name
    :initarg :map_name
    :type cl:string
    :initform "")
   (success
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

(cl:defclass MappingResult (<MappingResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MappingResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MappingResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name naviai_localization_msgs-msg:<MappingResult> is deprecated: use naviai_localization_msgs-msg:MappingResult instead.")))

(cl:ensure-generic-function 'map_name-val :lambda-list '(m))
(cl:defmethod map_name-val ((m <MappingResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-msg:map_name-val is deprecated.  Use naviai_localization_msgs-msg:map_name instead.")
  (map_name m))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MappingResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-msg:success-val is deprecated.  Use naviai_localization_msgs-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MappingResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader naviai_localization_msgs-msg:message-val is deprecated.  Use naviai_localization_msgs-msg:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MappingResult>) ostream)
  "Serializes a message object of type '<MappingResult>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'map_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'map_name))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MappingResult>) istream)
  "Deserializes a message object of type '<MappingResult>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'map_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'map_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MappingResult>)))
  "Returns string type for a message object of type '<MappingResult>"
  "naviai_localization_msgs/MappingResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MappingResult)))
  "Returns string type for a message object of type 'MappingResult"
  "naviai_localization_msgs/MappingResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MappingResult>)))
  "Returns md5sum for a message object of type '<MappingResult>"
  "fe4d13539e5bc9d2457fcebcb7d45812")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MappingResult)))
  "Returns md5sum for a message object of type 'MappingResult"
  "fe4d13539e5bc9d2457fcebcb7d45812")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MappingResult>)))
  "Returns full string definition for message of type '<MappingResult>"
  (cl:format cl:nil "string map_name  # 地图名称~%bool success    # 结果~%string message  # 返回消息~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MappingResult)))
  "Returns full string definition for message of type 'MappingResult"
  (cl:format cl:nil "string map_name  # 地图名称~%bool success    # 结果~%string message  # 返回消息~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MappingResult>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'map_name))
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MappingResult>))
  "Converts a ROS message object to a list"
  (cl:list 'MappingResult
    (cl:cons ':map_name (map_name msg))
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
