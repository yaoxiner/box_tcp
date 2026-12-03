; Auto-generated. Do not edit!


(cl:in-package navigation-msg)


;//! \htmlinclude ModuleStatus.msg.html

(cl:defclass <ModuleStatus> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (status
    :reader status
    :initarg :status
    :type cl:fixnum
    :initform 0)
   (faults
    :reader faults
    :initarg :faults
    :type (cl:vector navigation-msg:ErrorInfo)
   :initform (cl:make-array 0 :element-type 'navigation-msg:ErrorInfo :initial-element (cl:make-instance 'navigation-msg:ErrorInfo))))
)

(cl:defclass ModuleStatus (<ModuleStatus>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ModuleStatus>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ModuleStatus)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name navigation-msg:<ModuleStatus> is deprecated: use navigation-msg:ModuleStatus instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <ModuleStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:header-val is deprecated.  Use navigation-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'status-val :lambda-list '(m))
(cl:defmethod status-val ((m <ModuleStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:status-val is deprecated.  Use navigation-msg:status instead.")
  (status m))

(cl:ensure-generic-function 'faults-val :lambda-list '(m))
(cl:defmethod faults-val ((m <ModuleStatus>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader navigation-msg:faults-val is deprecated.  Use navigation-msg:faults instead.")
  (faults m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<ModuleStatus>)))
    "Constants for message type '<ModuleStatus>"
  '((:IDLE . 0)
    (:RUNNING . 1)
    (:PAUSED . 2)
    (:COMPLETED . 3)
    (:ERROR . 4))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'ModuleStatus)))
    "Constants for message type 'ModuleStatus"
  '((:IDLE . 0)
    (:RUNNING . 1)
    (:PAUSED . 2)
    (:COMPLETED . 3)
    (:ERROR . 4))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ModuleStatus>) ostream)
  "Serializes a message object of type '<ModuleStatus>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) ostream)
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'faults))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'faults))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ModuleStatus>) istream)
  "Deserializes a message object of type '<ModuleStatus>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'status)) (cl:read-byte istream))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'faults) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'faults)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'navigation-msg:ErrorInfo))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ModuleStatus>)))
  "Returns string type for a message object of type '<ModuleStatus>"
  "navigation/ModuleStatus")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ModuleStatus)))
  "Returns string type for a message object of type 'ModuleStatus"
  "navigation/ModuleStatus")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ModuleStatus>)))
  "Returns md5sum for a message object of type '<ModuleStatus>"
  "367c91f9d44e377e82e80e05d3bf0146")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ModuleStatus)))
  "Returns md5sum for a message object of type 'ModuleStatus"
  "367c91f9d44e377e82e80e05d3bf0146")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ModuleStatus>)))
  "Returns full string definition for message of type '<ModuleStatus>"
  (cl:format cl:nil "# ModuleStatus.msg~%~%std_msgs/Header header~%uint8 IDLE      = 0   # 空闲~%uint8 RUNNING   = 1   # 任务中~%uint8 PAUSED    = 2   # 暂停~%uint8 COMPLETED = 3   # 任务结束~%uint8 ERROR     = 4   # 故障~%~%uint8 status          # 模块状态~%ErrorInfo[] faults    # 故障信息~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/ErrorInfo~%# ErrorInfo.msg~%~%int32 code    # 故障码~%string msg    # 故障描述~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ModuleStatus)))
  "Returns full string definition for message of type 'ModuleStatus"
  (cl:format cl:nil "# ModuleStatus.msg~%~%std_msgs/Header header~%uint8 IDLE      = 0   # 空闲~%uint8 RUNNING   = 1   # 任务中~%uint8 PAUSED    = 2   # 暂停~%uint8 COMPLETED = 3   # 任务结束~%uint8 ERROR     = 4   # 故障~%~%uint8 status          # 模块状态~%ErrorInfo[] faults    # 故障信息~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: navigation/ErrorInfo~%# ErrorInfo.msg~%~%int32 code    # 故障码~%string msg    # 故障描述~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ModuleStatus>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'faults) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ModuleStatus>))
  "Converts a ROS message object to a list"
  (cl:list 'ModuleStatus
    (cl:cons ':header (header msg))
    (cl:cons ':status (status msg))
    (cl:cons ':faults (faults msg))
))
