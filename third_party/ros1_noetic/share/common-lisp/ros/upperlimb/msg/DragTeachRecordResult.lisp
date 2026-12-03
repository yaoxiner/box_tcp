; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude DragTeachRecordResult.msg.html

(cl:defclass <DragTeachRecordResult> (roslisp-msg-protocol:ros-message)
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
   (name
    :reader name
    :initarg :name
    :type cl:string
    :initform "")
   (total_time
    :reader total_time
    :initarg :total_time
    :type cl:float
    :initform 0.0)
   (state_code
    :reader state_code
    :initarg :state_code
    :type cl:integer
    :initform 0))
)

(cl:defclass DragTeachRecordResult (<DragTeachRecordResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DragTeachRecordResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DragTeachRecordResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<DragTeachRecordResult> is deprecated: use upperlimb-msg:DragTeachRecordResult instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <DragTeachRecordResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:success-val is deprecated.  Use upperlimb-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <DragTeachRecordResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:message-val is deprecated.  Use upperlimb-msg:message instead.")
  (message m))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <DragTeachRecordResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:name-val is deprecated.  Use upperlimb-msg:name instead.")
  (name m))

(cl:ensure-generic-function 'total_time-val :lambda-list '(m))
(cl:defmethod total_time-val ((m <DragTeachRecordResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:total_time-val is deprecated.  Use upperlimb-msg:total_time instead.")
  (total_time m))

(cl:ensure-generic-function 'state_code-val :lambda-list '(m))
(cl:defmethod state_code-val ((m <DragTeachRecordResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:state_code-val is deprecated.  Use upperlimb-msg:state_code instead.")
  (state_code m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<DragTeachRecordResult>)))
    "Constants for message type '<DragTeachRecordResult>"
  '((:SUCCESS . 0)
    (:ROBOT_CONTROL_STATE_EXCEPTION . 1)
    (:FILE_NAME_EXISTED . 2)
    (:FILE_SAVE_FAILED . 3)
    (:USER_OPERATION_EXCEPTION . 4))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'DragTeachRecordResult)))
    "Constants for message type 'DragTeachRecordResult"
  '((:SUCCESS . 0)
    (:ROBOT_CONTROL_STATE_EXCEPTION . 1)
    (:FILE_NAME_EXISTED . 2)
    (:FILE_SAVE_FAILED . 3)
    (:USER_OPERATION_EXCEPTION . 4))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DragTeachRecordResult>) ostream)
  "Serializes a message object of type '<DragTeachRecordResult>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'total_time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'state_code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DragTeachRecordResult>) istream)
  "Deserializes a message object of type '<DragTeachRecordResult>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'total_time) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'state_code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DragTeachRecordResult>)))
  "Returns string type for a message object of type '<DragTeachRecordResult>"
  "upperlimb/DragTeachRecordResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DragTeachRecordResult)))
  "Returns string type for a message object of type 'DragTeachRecordResult"
  "upperlimb/DragTeachRecordResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DragTeachRecordResult>)))
  "Returns md5sum for a message object of type '<DragTeachRecordResult>"
  "9f3848e7072c9944fd10bcceb3a57996")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DragTeachRecordResult)))
  "Returns md5sum for a message object of type 'DragTeachRecordResult"
  "9f3848e7072c9944fd10bcceb3a57996")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DragTeachRecordResult>)))
  "Returns full string definition for message of type '<DragTeachRecordResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%string name             # 最后生成的文件名称~%float64 total_time      # 轨迹的当前总时长~%int32 state_code        # 状态码~%~%~%byte SUCCESS                          = 0           # 当前无法记录(机器人状态不允许执行动作)~%byte ROBOT_CONTROL_STATE_EXCEPTION    = 1           # 轨迹记录过程中退出了示教模式或因为当前不在示教模式而无法进入轨迹记录状态~%byte FILE_NAME_EXISTED                = 2           # 给定的文件名已存在~%byte FILE_SAVE_FAILED                 = 3           # 文件保存失败~%byte USER_OPERATION_EXCEPTION         = 4           # 用户操作异常(取消/新数据等)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DragTeachRecordResult)))
  "Returns full string definition for message of type 'DragTeachRecordResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%string name             # 最后生成的文件名称~%float64 total_time      # 轨迹的当前总时长~%int32 state_code        # 状态码~%~%~%byte SUCCESS                          = 0           # 当前无法记录(机器人状态不允许执行动作)~%byte ROBOT_CONTROL_STATE_EXCEPTION    = 1           # 轨迹记录过程中退出了示教模式或因为当前不在示教模式而无法进入轨迹记录状态~%byte FILE_NAME_EXISTED                = 2           # 给定的文件名已存在~%byte FILE_SAVE_FAILED                 = 3           # 文件保存失败~%byte USER_OPERATION_EXCEPTION         = 4           # 用户操作异常(取消/新数据等)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DragTeachRecordResult>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:length (cl:slot-value msg 'name))
     8
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DragTeachRecordResult>))
  "Converts a ROS message object to a list"
  (cl:list 'DragTeachRecordResult
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':name (name msg))
    (cl:cons ':total_time (total_time msg))
    (cl:cons ':state_code (state_code msg))
))
