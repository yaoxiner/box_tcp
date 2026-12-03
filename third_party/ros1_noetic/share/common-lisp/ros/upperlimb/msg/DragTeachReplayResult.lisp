; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude DragTeachReplayResult.msg.html

(cl:defclass <DragTeachReplayResult> (roslisp-msg-protocol:ros-message)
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
   (state_code
    :reader state_code
    :initarg :state_code
    :type cl:integer
    :initform 0))
)

(cl:defclass DragTeachReplayResult (<DragTeachReplayResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DragTeachReplayResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DragTeachReplayResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<DragTeachReplayResult> is deprecated: use upperlimb-msg:DragTeachReplayResult instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <DragTeachReplayResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:success-val is deprecated.  Use upperlimb-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <DragTeachReplayResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:message-val is deprecated.  Use upperlimb-msg:message instead.")
  (message m))

(cl:ensure-generic-function 'state_code-val :lambda-list '(m))
(cl:defmethod state_code-val ((m <DragTeachReplayResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:state_code-val is deprecated.  Use upperlimb-msg:state_code instead.")
  (state_code m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<DragTeachReplayResult>)))
    "Constants for message type '<DragTeachReplayResult>"
  '((:SUCCESS . 0)
    (:ROBOT_CONTROL_STATE_EXCEPTION . 1)
    (:FILE_NAME_INVALID . 2)
    (:FILE_NOT_FOUND . 3)
    (:FILE_INVALID . 4)
    (:FILE_READ_FAILED . 5)
    (:REPLAY_START_FAILED . 6)
    (:USER_OPERATION_EXCEPTION . 7)
    (:REPLAY_INTERRUPTED . 8)
    (:MOVE_TO_FIRST_POINT_FAILED . 9)
    (:MOVE_TO_FIRST_POINT_PREEMPTED . 10)
    (:INPUT_PARAM_INVALID . 11))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'DragTeachReplayResult)))
    "Constants for message type 'DragTeachReplayResult"
  '((:SUCCESS . 0)
    (:ROBOT_CONTROL_STATE_EXCEPTION . 1)
    (:FILE_NAME_INVALID . 2)
    (:FILE_NOT_FOUND . 3)
    (:FILE_INVALID . 4)
    (:FILE_READ_FAILED . 5)
    (:REPLAY_START_FAILED . 6)
    (:USER_OPERATION_EXCEPTION . 7)
    (:REPLAY_INTERRUPTED . 8)
    (:MOVE_TO_FIRST_POINT_FAILED . 9)
    (:MOVE_TO_FIRST_POINT_PREEMPTED . 10)
    (:INPUT_PARAM_INVALID . 11))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DragTeachReplayResult>) ostream)
  "Serializes a message object of type '<DragTeachReplayResult>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let* ((signed (cl:slot-value msg 'state_code)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DragTeachReplayResult>) istream)
  "Deserializes a message object of type '<DragTeachReplayResult>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'state_code) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DragTeachReplayResult>)))
  "Returns string type for a message object of type '<DragTeachReplayResult>"
  "upperlimb/DragTeachReplayResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DragTeachReplayResult)))
  "Returns string type for a message object of type 'DragTeachReplayResult"
  "upperlimb/DragTeachReplayResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DragTeachReplayResult>)))
  "Returns md5sum for a message object of type '<DragTeachReplayResult>"
  "9d11514c6a87b00c9b4b7387792dd015")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DragTeachReplayResult)))
  "Returns md5sum for a message object of type 'DragTeachReplayResult"
  "9d11514c6a87b00c9b4b7387792dd015")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DragTeachReplayResult>)))
  "Returns full string definition for message of type '<DragTeachReplayResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%int32 state_code        # 状态码~%~%~%byte SUCCESS                          = 0           # 执行成功~%byte ROBOT_CONTROL_STATE_EXCEPTION    = 1           # 机器人控制状态异常，无法执行动作~%byte FILE_NAME_INVALID                = 2           # 文件名无效~%byte FILE_NOT_FOUND                   = 3           # 指定的文件不存在~%byte FILE_INVALID                     = 4           # 文件无效或损坏~%byte FILE_READ_FAILED                 = 5           # 文件读取失败~%byte REPLAY_START_FAILED              = 6           # 回放启动失败~%byte USER_OPERATION_EXCEPTION         = 7           # 用户操作异常(取消/新数据等)~%byte REPLAY_INTERRUPTED               = 8           # 回放被中断~%byte MOVE_TO_FIRST_POINT_FAILED       = 9           # 移动到第一个点失败~%byte MOVE_TO_FIRST_POINT_PREEMPTED    = 10          # 移动到第一个点被抢占~%byte INPUT_PARAM_INVALID              = 11          # 输入参数无效~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DragTeachReplayResult)))
  "Returns full string definition for message of type 'DragTeachReplayResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%int32 state_code        # 状态码~%~%~%byte SUCCESS                          = 0           # 执行成功~%byte ROBOT_CONTROL_STATE_EXCEPTION    = 1           # 机器人控制状态异常，无法执行动作~%byte FILE_NAME_INVALID                = 2           # 文件名无效~%byte FILE_NOT_FOUND                   = 3           # 指定的文件不存在~%byte FILE_INVALID                     = 4           # 文件无效或损坏~%byte FILE_READ_FAILED                 = 5           # 文件读取失败~%byte REPLAY_START_FAILED              = 6           # 回放启动失败~%byte USER_OPERATION_EXCEPTION         = 7           # 用户操作异常(取消/新数据等)~%byte REPLAY_INTERRUPTED               = 8           # 回放被中断~%byte MOVE_TO_FIRST_POINT_FAILED       = 9           # 移动到第一个点失败~%byte MOVE_TO_FIRST_POINT_PREEMPTED    = 10          # 移动到第一个点被抢占~%byte INPUT_PARAM_INVALID              = 11          # 输入参数无效~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DragTeachReplayResult>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DragTeachReplayResult>))
  "Converts a ROS message object to a list"
  (cl:list 'DragTeachReplayResult
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':state_code (state_code msg))
))
