; Auto-generated. Do not edit!


(cl:in-package chassis_msgs-msg)


;//! \htmlinclude Trigger.msg.html

(cl:defclass <Trigger> (roslisp-msg-protocol:ros-message)
  ((trigger
    :reader trigger
    :initarg :trigger
    :type cl:boolean
    :initform cl:nil)
   (trigger_type
    :reader trigger_type
    :initarg :trigger_type
    :type cl:string
    :initform ""))
)

(cl:defclass Trigger (<Trigger>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Trigger>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Trigger)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name chassis_msgs-msg:<Trigger> is deprecated: use chassis_msgs-msg:Trigger instead.")))

(cl:ensure-generic-function 'trigger-val :lambda-list '(m))
(cl:defmethod trigger-val ((m <Trigger>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:trigger-val is deprecated.  Use chassis_msgs-msg:trigger instead.")
  (trigger m))

(cl:ensure-generic-function 'trigger_type-val :lambda-list '(m))
(cl:defmethod trigger_type-val ((m <Trigger>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader chassis_msgs-msg:trigger_type-val is deprecated.  Use chassis_msgs-msg:trigger_type instead.")
  (trigger_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Trigger>) ostream)
  "Serializes a message object of type '<Trigger>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'trigger) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'trigger_type))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'trigger_type))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Trigger>) istream)
  "Deserializes a message object of type '<Trigger>"
    (cl:setf (cl:slot-value msg 'trigger) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'trigger_type) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'trigger_type) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Trigger>)))
  "Returns string type for a message object of type '<Trigger>"
  "chassis_msgs/Trigger")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Trigger)))
  "Returns string type for a message object of type 'Trigger"
  "chassis_msgs/Trigger")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Trigger>)))
  "Returns md5sum for a message object of type '<Trigger>"
  "3978771e85ee148b16785b4f84de06c4")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Trigger)))
  "Returns md5sum for a message object of type 'Trigger"
  "3978771e85ee148b16785b4f84de06c4")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Trigger>)))
  "Returns full string definition for message of type '<Trigger>"
  (cl:format cl:nil "# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）~%~%bool trigger          # 车体急停触发状态（true=触发急停，false=正常）~%string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Trigger)))
  "Returns full string definition for message of type 'Trigger"
  (cl:format cl:nil "# Trigger.msg：急停触发核心数据（被 TriggerStamped 嵌套）~%~%bool trigger          # 车体急停触发状态（true=触发急停，false=正常）~%string trigger_type   # 急停触发类型（如 \"manual\"=手动急停、\"fault\"=故障急停、\"remote\"=远程急停）~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Trigger>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'trigger_type))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Trigger>))
  "Converts a ROS message object to a list"
  (cl:list 'Trigger
    (cl:cons ':trigger (trigger msg))
    (cl:cons ':trigger_type (trigger_type msg))
))
