; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude MoveJ-request.msg.html

(cl:defclass <MoveJ-request> (roslisp-msg-protocol:ros-message)
  ((joints
    :reader joints
    :initarg :joints
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (v
    :reader v
    :initarg :v
    :type cl:float
    :initform 0.0)
   (acc
    :reader acc
    :initarg :acc
    :type cl:float
    :initform 0.0)
   (t
    :reader t
    :initarg :t
    :type cl:float
    :initform 0.0)
   (is_async
    :reader is_async
    :initarg :is_async
    :type cl:boolean
    :initform cl:nil)
   (arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass MoveJ-request (<MoveJ-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveJ-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveJ-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveJ-request> is deprecated: use upperlimb-srv:MoveJ-request instead.")))

(cl:ensure-generic-function 'joints-val :lambda-list '(m))
(cl:defmethod joints-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:joints-val is deprecated.  Use upperlimb-srv:joints instead.")
  (joints m))

(cl:ensure-generic-function 'v-val :lambda-list '(m))
(cl:defmethod v-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:v-val is deprecated.  Use upperlimb-srv:v instead.")
  (v m))

(cl:ensure-generic-function 'acc-val :lambda-list '(m))
(cl:defmethod acc-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:acc-val is deprecated.  Use upperlimb-srv:acc instead.")
  (acc m))

(cl:ensure-generic-function 't-val :lambda-list '(m))
(cl:defmethod t-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:t-val is deprecated.  Use upperlimb-srv:t instead.")
  (t m))

(cl:ensure-generic-function 'is_async-val :lambda-list '(m))
(cl:defmethod is_async-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:is_async-val is deprecated.  Use upperlimb-srv:is_async instead.")
  (is_async m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <MoveJ-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveJ-request>) ostream)
  "Serializes a message object of type '<MoveJ-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'joints))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'joints))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'v))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'acc))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 't))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_async) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveJ-request>) istream)
  "Deserializes a message object of type '<MoveJ-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'joints) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'joints)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits))))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'v) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'acc) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 't) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:slot-value msg 'is_async) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveJ-request>)))
  "Returns string type for a service object of type '<MoveJ-request>"
  "upperlimb/MoveJRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJ-request)))
  "Returns string type for a service object of type 'MoveJ-request"
  "upperlimb/MoveJRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveJ-request>)))
  "Returns md5sum for a message object of type '<MoveJ-request>"
  "38f1681aa87b271456debfce30cfbc09")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveJ-request)))
  "Returns md5sum for a message object of type 'MoveJ-request"
  "38f1681aa87b271456debfce30cfbc09")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveJ-request>)))
  "Returns full string definition for message of type '<MoveJ-request>"
  (cl:format cl:nil "float64[] joints                       # 关节数据,对应的关节数据维度,详情参考下方  [rad]~%float64 v                              # 最大速度    [rad/s]~%float64 acc                            # 最大加速度  [rad/s^2]~%float64 t                              # 从当前位置到目标位置的总时长;当给定该参数的时候,忽略v和acc参数.    [s]~%bool is_async                          # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.~%int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveJ-request)))
  "Returns full string definition for message of type 'MoveJ-request"
  (cl:format cl:nil "float64[] joints                       # 关节数据,对应的关节数据维度,详情参考下方  [rad]~%float64 v                              # 最大速度    [rad/s]~%float64 acc                            # 最大加速度  [rad/s^2]~%float64 t                              # 从当前位置到目标位置的总时长;当给定该参数的时候,忽略v和acc参数.    [s]~%bool is_async                          # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.~%int8 arm_type                          # 机器人身体部位。 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveJ-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'joints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     8
     8
     8
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveJ-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveJ-request
    (cl:cons ':joints (joints msg))
    (cl:cons ':v (v msg))
    (cl:cons ':acc (acc msg))
    (cl:cons ':t (t msg))
    (cl:cons ':is_async (is_async msg))
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude MoveJ-response.msg.html

(cl:defclass <MoveJ-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass MoveJ-response (<MoveJ-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveJ-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveJ-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveJ-response> is deprecated: use upperlimb-srv:MoveJ-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MoveJ-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MoveJ-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveJ-response>) ostream)
  "Serializes a message object of type '<MoveJ-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveJ-response>) istream)
  "Deserializes a message object of type '<MoveJ-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveJ-response>)))
  "Returns string type for a service object of type '<MoveJ-response>"
  "upperlimb/MoveJResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJ-response)))
  "Returns string type for a service object of type 'MoveJ-response"
  "upperlimb/MoveJResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveJ-response>)))
  "Returns md5sum for a message object of type '<MoveJ-response>"
  "38f1681aa87b271456debfce30cfbc09")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveJ-response)))
  "Returns md5sum for a message object of type 'MoveJ-response"
  "38f1681aa87b271456debfce30cfbc09")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveJ-response>)))
  "Returns full string definition for message of type '<MoveJ-response>"
  (cl:format cl:nil "bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                          # 提示信息~%~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveJ-response)))
  "Returns full string definition for message of type 'MoveJ-response"
  (cl:format cl:nil "bool success                            # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                          # 提示信息~%~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveJ-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveJ-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveJ-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MoveJ)))
  'MoveJ-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MoveJ)))
  'MoveJ-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJ)))
  "Returns string type for a service object of type '<MoveJ>"
  "upperlimb/MoveJ")