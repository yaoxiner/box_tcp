; Auto-generated. Do not edit!


(cl:in-package module_common_msgs-msg)


;//! \htmlinclude ModuleStatus.msg.html

(cl:defclass <ModuleStatus> (roslisp-msg-protocol:ros-message)
  ((status
    :reader status
    :initarg :status
    :type cl:integer
    :initform 0)
   (error_info
    :reader error_info
    :initarg :error_info
    :type (cl:vector module_common_msgs-msg:ErrorInfo)
   :initform (cl:make-array 0 :element-type 'module_common_msgs-msg:ErrorInfo :initial-element (cl:make-instance 'module_common_msgs-msg:ErrorInfo))))
)

(cl:defclass ModuleStatus (<ModuleStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ModuleStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ModuleStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name module_common_msgs-msg:<ModuleStatus> is deprecated: use module_common_msgs-msg:ModuleStatus instead.")))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <ModuleStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader module_common_msgs-msg:status-val is deprecated.  Use module_common_msgs-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'error_info-val :lambda-list '(m))
(cl:defmethod error_info-val ((m <ModuleStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader module_common_msgs-msg:error_info-val is deprecated.  Use module_common_msgs-msg:error_info instead.")
  (error_info m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ModuleStatus>)))
    "Constants for message type '<ModuleStatus>"
  '((:IDLE . 0)
    (:INITIALIZING . 1)
    (:RUNNING . 2)
    (:PAUSED . 3)
    (:COMPLETED . 4)
    (:DEGRADED . 5)
    (:ERROR . 6)
    (:RECOVERING . 7)
    (:SYNCING . 8))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ModuleStatus)))
    "Constants for message type 'ModuleStatus"
  '((:IDLE . 0)
    (:INITIALIZING . 1)
    (:RUNNING . 2)
    (:PAUSED . 3)
    (:COMPLETED . 4)
    (:DEGRADED . 5)
    (:ERROR . 6)
    (:RECOVERING . 7)
    (:SYNCING . 8))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ModuleStatus>) ostream)
  "Serializes a message object of type '<ModuleStatus>"
  (cl:let* ((signed (cl:slot-value msg 'status)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'error_info))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'error_info))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ModuleStatus>) istream)
  "Deserializes a message object of type '<ModuleStatus>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'status) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'error_info) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'error_info)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'module_common_msgs-msg:ErrorInfo))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ModuleStatus>)))
  "Returns string type for a message object of type '<ModuleStatus>"
  "module_common_msgs/ModuleStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ModuleStatus)))
  "Returns string type for a message object of type 'ModuleStatus"
  "module_common_msgs/ModuleStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ModuleStatus>)))
  "Returns md5sum for a message object of type '<ModuleStatus>"
  "d41b0e68657ab3a0e0501d5aec5e571e")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ModuleStatus)))
  "Returns md5sum for a message object of type 'ModuleStatus"
  "d41b0e68657ab3a0e0501d5aec5e571e")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ModuleStatus>)))
  "Returns full string definition for message of type '<ModuleStatus>"
  (cl:format cl:nil "int32 IDLE =         0 # 算法未启动 / 无任务分配~%int32 INITIALIZING = 1 # 算法启动阶段~%int32 RUNNING =      2 # 算法正常迭代~%int32 PAUSED =       3 # 算法临时暂停~%int32 COMPLETED =    4 # 单次任务结束~%int32 DEGRADED =     5 # 算法非最优运行~%int32 ERROR =        6 # 算法核心故障~%int32 RECOVERING =   7 # 异常后尝试恢复~%int32 SYNCING =      8 # 算法等待上下游数据~%~%~%int32 status        # 算法运行状态~%ErrorInfo[] error_info~%  ~%================================================================================~%MSG: module_common_msgs/ErrorInfo~%int32 code          # 算法错误码~%string message      # 错误码详细信息~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ModuleStatus)))
  "Returns full string definition for message of type 'ModuleStatus"
  (cl:format cl:nil "int32 IDLE =         0 # 算法未启动 / 无任务分配~%int32 INITIALIZING = 1 # 算法启动阶段~%int32 RUNNING =      2 # 算法正常迭代~%int32 PAUSED =       3 # 算法临时暂停~%int32 COMPLETED =    4 # 单次任务结束~%int32 DEGRADED =     5 # 算法非最优运行~%int32 ERROR =        6 # 算法核心故障~%int32 RECOVERING =   7 # 异常后尝试恢复~%int32 SYNCING =      8 # 算法等待上下游数据~%~%~%int32 status        # 算法运行状态~%ErrorInfo[] error_info~%  ~%================================================================================~%MSG: module_common_msgs/ErrorInfo~%int32 code          # 算法错误码~%string message      # 错误码详细信息~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ModuleStatus>))
  (cl:+ 0
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'error_info) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ModuleStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'ModuleStatus
    (cl:cons ':status (status msg))
    (cl:cons ':error_info (error_info msg))
))
