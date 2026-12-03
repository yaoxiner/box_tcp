; Auto-generated. Do not edit!


(cl:in-package hand-srv)


;//! \htmlinclude Gesture-request.msg.html

(cl:defclass <Gesture-request> (roslisp-msg-protocol:ros-message)
  ((gesture_name
    :reader gesture_name
    :initarg :gesture_name
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element "")))
)

(cl:defclass Gesture-request (<Gesture-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Gesture-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Gesture-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand-srv:<Gesture-request> is deprecated: use hand-srv:Gesture-request instead.")))

(cl:ensure-generic-function 'gesture_name-val :lambda-list '(m))
(cl:defmethod gesture_name-val ((m <Gesture-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:gesture_name-val is deprecated.  Use hand-srv:gesture_name instead.")
  (gesture_name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Gesture-request>) ostream)
  "Serializes a message object of type '<Gesture-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'gesture_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'gesture_name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Gesture-request>) istream)
  "Deserializes a message object of type '<Gesture-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'gesture_name) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'gesture_name)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Gesture-request>)))
  "Returns string type for a service object of type '<Gesture-request>"
  "hand/GestureRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Gesture-request)))
  "Returns string type for a service object of type 'Gesture-request"
  "hand/GestureRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Gesture-request>)))
  "Returns md5sum for a message object of type '<Gesture-request>"
  "8203578f9e7cd9a8c1f57204f3066ce1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Gesture-request)))
  "Returns md5sum for a message object of type 'Gesture-request"
  "8203578f9e7cd9a8c1f57204f3066ce1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Gesture-request>)))
  "Returns full string definition for message of type '<Gesture-request>"
  (cl:format cl:nil "string[] gesture_name                   # 手势名称,大小写不敏感(当控制一只手时,索引0生效,当控制两只手时,索引0为左手,索引1为右手)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Gesture-request)))
  "Returns full string definition for message of type 'Gesture-request"
  (cl:format cl:nil "string[] gesture_name                   # 手势名称,大小写不敏感(当控制一只手时,索引0生效,当控制两只手时,索引0为左手,索引1为右手)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Gesture-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'gesture_name) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Gesture-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Gesture-request
    (cl:cons ':gesture_name (gesture_name msg))
))
;//! \htmlinclude Gesture-response.msg.html

(cl:defclass <Gesture-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass Gesture-response (<Gesture-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Gesture-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Gesture-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand-srv:<Gesture-response> is deprecated: use hand-srv:Gesture-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <Gesture-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:success-val is deprecated.  Use hand-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <Gesture-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand-srv:message-val is deprecated.  Use hand-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Gesture-response>) ostream)
  "Serializes a message object of type '<Gesture-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Gesture-response>) istream)
  "Deserializes a message object of type '<Gesture-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Gesture-response>)))
  "Returns string type for a service object of type '<Gesture-response>"
  "hand/GestureResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Gesture-response)))
  "Returns string type for a service object of type 'Gesture-response"
  "hand/GestureResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Gesture-response>)))
  "Returns md5sum for a message object of type '<Gesture-response>"
  "8203578f9e7cd9a8c1f57204f3066ce1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Gesture-response)))
  "Returns md5sum for a message object of type 'Gesture-response"
  "8203578f9e7cd9a8c1f57204f3066ce1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Gesture-response>)))
  "Returns full string definition for message of type '<Gesture-response>"
  (cl:format cl:nil "bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                          # 提示信息~%~%~%~%~%~%~%~%# -----------------------------------------------------------------~%# gesture_name~%~%# RESET~%# ROCK~%# ONE~%# TWO~%# THREE~%# FOUR~%# FIVE~%# YEAH~%# POINTING_UP~%# THUMPS_UP~%# ILOVEYOU~%# BIU~%# FUCK~%~%# Tips~%# 可能会存在当前手的状态如果直接控制手势运动的话,会出现无法运动到指定手势的情况~%# 该数据只用来进行单次控制运动,无法通过设置手势数组状态进行连续的控制~%~%# -----------------------------------------------------------------~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Gesture-response)))
  "Returns full string definition for message of type 'Gesture-response"
  (cl:format cl:nil "bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                          # 提示信息~%~%~%~%~%~%~%~%# -----------------------------------------------------------------~%# gesture_name~%~%# RESET~%# ROCK~%# ONE~%# TWO~%# THREE~%# FOUR~%# FIVE~%# YEAH~%# POINTING_UP~%# THUMPS_UP~%# ILOVEYOU~%# BIU~%# FUCK~%~%# Tips~%# 可能会存在当前手的状态如果直接控制手势运动的话,会出现无法运动到指定手势的情况~%# 该数据只用来进行单次控制运动,无法通过设置手势数组状态进行连续的控制~%~%# -----------------------------------------------------------------~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Gesture-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Gesture-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Gesture-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Gesture)))
  'Gesture-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Gesture)))
  'Gesture-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Gesture)))
  "Returns string type for a service object of type '<Gesture>"
  "hand/Gesture")