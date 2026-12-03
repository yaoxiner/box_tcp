; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude MotionExecuteResult.msg.html

(cl:defclass <MotionExecuteResult> (roslisp-msg-protocol:ros-message)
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

(cl:defclass MotionExecuteResult (<MotionExecuteResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MotionExecuteResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MotionExecuteResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<MotionExecuteResult> is deprecated: use upperlimb-msg:MotionExecuteResult instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MotionExecuteResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:success-val is deprecated.  Use upperlimb-msg:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MotionExecuteResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:message-val is deprecated.  Use upperlimb-msg:message instead.")
  (message m))

(cl:ensure-generic-function 'state_code-val :lambda-list '(m))
(cl:defmethod state_code-val ((m <MotionExecuteResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:state_code-val is deprecated.  Use upperlimb-msg:state_code instead.")
  (state_code m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<MotionExecuteResult>)))
    "Constants for message type '<MotionExecuteResult>"
  '((:SUCCESS . 0)
    (:MOTION_CANT_EXECUTE . 1)
    (:MOTION_NOT_FOUND . 2)
    (:MOTION_ALREADY_RUNNING . 3)
    (:MOVE_TO_FIRST_POINT_FAILED . 4)
    (:MOTION_START_FAILED . 5)
    (:MOVE_TO_FIRST_POINT_PREEMPTED . 6)
    (:MOTION_RUNNING_PREEMPTED . 7)
    (:MOTION_EXECUTION_EXCEPTION . 8))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'MotionExecuteResult)))
    "Constants for message type 'MotionExecuteResult"
  '((:SUCCESS . 0)
    (:MOTION_CANT_EXECUTE . 1)
    (:MOTION_NOT_FOUND . 2)
    (:MOTION_ALREADY_RUNNING . 3)
    (:MOVE_TO_FIRST_POINT_FAILED . 4)
    (:MOTION_START_FAILED . 5)
    (:MOVE_TO_FIRST_POINT_PREEMPTED . 6)
    (:MOTION_RUNNING_PREEMPTED . 7)
    (:MOTION_EXECUTION_EXCEPTION . 8))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MotionExecuteResult>) ostream)
  "Serializes a message object of type '<MotionExecuteResult>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MotionExecuteResult>) istream)
  "Deserializes a message object of type '<MotionExecuteResult>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MotionExecuteResult>)))
  "Returns string type for a message object of type '<MotionExecuteResult>"
  "upperlimb/MotionExecuteResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MotionExecuteResult)))
  "Returns string type for a message object of type 'MotionExecuteResult"
  "upperlimb/MotionExecuteResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MotionExecuteResult>)))
  "Returns md5sum for a message object of type '<MotionExecuteResult>"
  "9cf3e719963baaf71e9ebea7426ce785")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MotionExecuteResult)))
  "Returns md5sum for a message object of type 'MotionExecuteResult"
  "9cf3e719963baaf71e9ebea7426ce785")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MotionExecuteResult>)))
  "Returns full string definition for message of type '<MotionExecuteResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%int32 state_code        # 状态码~%~%# 状态码定义~%byte SUCCESS = 0                            # 执行成功~%byte MOTION_CANT_EXECUTE = 1                # 当前无法控制(机器人状态不允许执行动作)~%byte MOTION_NOT_FOUND = 2                   # 动作未找到(算法层或ROS层未加载该动作)~%byte MOTION_ALREADY_RUNNING = 3             # 已在执行其他动作(需要先停止当前动作)~%byte MOVE_TO_FIRST_POINT_FAILED = 4         # [准备阶段] 移动到第一个点失败~%byte MOTION_START_FAILED = 5                # [启动阶段] 动作启动失败(preloadedTrajMove调用失败)~%byte MOVE_TO_FIRST_POINT_PREEMPTED = 6      # [准备阶段] 移动到第一个点时被抢占~%byte MOTION_RUNNING_PREEMPTED = 7           # [执行阶段] 动作运行中被抢占~%byte MOTION_EXECUTION_EXCEPTION = 8         # [执行阶段] 动作执行失败(执行过程中轨迹状态异常)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MotionExecuteResult)))
  "Returns full string definition for message of type 'MotionExecuteResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%bool success            # 执行结果~%string message          # 执行结果信息~%int32 state_code        # 状态码~%~%# 状态码定义~%byte SUCCESS = 0                            # 执行成功~%byte MOTION_CANT_EXECUTE = 1                # 当前无法控制(机器人状态不允许执行动作)~%byte MOTION_NOT_FOUND = 2                   # 动作未找到(算法层或ROS层未加载该动作)~%byte MOTION_ALREADY_RUNNING = 3             # 已在执行其他动作(需要先停止当前动作)~%byte MOVE_TO_FIRST_POINT_FAILED = 4         # [准备阶段] 移动到第一个点失败~%byte MOTION_START_FAILED = 5                # [启动阶段] 动作启动失败(preloadedTrajMove调用失败)~%byte MOVE_TO_FIRST_POINT_PREEMPTED = 6      # [准备阶段] 移动到第一个点时被抢占~%byte MOTION_RUNNING_PREEMPTED = 7           # [执行阶段] 动作运行中被抢占~%byte MOTION_EXECUTION_EXCEPTION = 8         # [执行阶段] 动作执行失败(执行过程中轨迹状态异常)~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MotionExecuteResult>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MotionExecuteResult>))
  "Converts a ROS message object to a list"
  (cl:list 'MotionExecuteResult
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':state_code (state_code msg))
))
