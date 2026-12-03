; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude MoveJByPose-request.msg.html

(cl:defclass <MoveJByPose-request> (roslisp-msg-protocol:ros-message)
  ((pose
    :reader pose
    :initarg :pose
    :type (cl:vector geometry_msgs-msg:Pose)
   :initform (cl:make-array 2 :element-type 'geometry_msgs-msg:Pose :initial-element (cl:make-instance 'geometry_msgs-msg:Pose)))
   (q7
    :reader q7
    :initarg :q7
    :type (cl:vector cl:float)
   :initform (cl:make-array 2 :element-type 'cl:float :initial-element 0.0))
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

(cl:defclass MoveJByPose-request (<MoveJByPose-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveJByPose-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveJByPose-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveJByPose-request> is deprecated: use upperlimb-srv:MoveJByPose-request instead.")))

(cl:ensure-generic-function 'pose-val :lambda-list '(m))
(cl:defmethod pose-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:pose-val is deprecated.  Use upperlimb-srv:pose instead.")
  (pose m))

(cl:ensure-generic-function 'q7-val :lambda-list '(m))
(cl:defmethod q7-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:q7-val is deprecated.  Use upperlimb-srv:q7 instead.")
  (q7 m))

(cl:ensure-generic-function 'v-val :lambda-list '(m))
(cl:defmethod v-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:v-val is deprecated.  Use upperlimb-srv:v instead.")
  (v m))

(cl:ensure-generic-function 'acc-val :lambda-list '(m))
(cl:defmethod acc-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:acc-val is deprecated.  Use upperlimb-srv:acc instead.")
  (acc m))

(cl:ensure-generic-function 'is_async-val :lambda-list '(m))
(cl:defmethod is_async-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:is_async-val is deprecated.  Use upperlimb-srv:is_async instead.")
  (is_async m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <MoveJByPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveJByPose-request>) ostream)
  "Serializes a message object of type '<MoveJByPose-request>"
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'pose))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-double-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream)))
   (cl:slot-value msg 'q7))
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
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_async) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveJByPose-request>) istream)
  "Deserializes a message object of type '<MoveJByPose-request>"
  (cl:setf (cl:slot-value msg 'pose) (cl:make-array 2))
  (cl:let ((vals (cl:slot-value msg 'pose)))
    (cl:dotimes (i 2)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Pose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream)))
  (cl:setf (cl:slot-value msg 'q7) (cl:make-array 2))
  (cl:let ((vals (cl:slot-value msg 'q7)))
    (cl:dotimes (i 2)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-double-float-bits bits)))))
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
    (cl:setf (cl:slot-value msg 'is_async) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveJByPose-request>)))
  "Returns string type for a service object of type '<MoveJByPose-request>"
  "upperlimb/MoveJByPoseRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJByPose-request)))
  "Returns string type for a service object of type 'MoveJByPose-request"
  "upperlimb/MoveJByPoseRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveJByPose-request>)))
  "Returns md5sum for a message object of type '<MoveJByPose-request>"
  "84670065286d2e0994d5de72f31b8575")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveJByPose-request)))
  "Returns md5sum for a message object of type 'MoveJByPose-request"
  "84670065286d2e0994d5de72f31b8575")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveJByPose-request>)))
  "Returns full string definition for message of type '<MoveJByPose-request>"
  (cl:format cl:nil "geometry_msgs/Pose[2] pose                # 对应的目标位姿     当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂 。    [m]、[rad]~%float64[2] q7                             # 第七关节角度       当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂。     [rad]   Deprecated on 1.4.0+~%float64 v                                 # 最大速度       [rad/s]~%float64 acc                               # 最大加速度      [rad/s^2]~%bool is_async                             # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.~%int8 arm_type                             # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveJByPose-request)))
  "Returns full string definition for message of type 'MoveJByPose-request"
  (cl:format cl:nil "geometry_msgs/Pose[2] pose                # 对应的目标位姿     当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂 。    [m]、[rad]~%float64[2] q7                             # 第七关节角度       当调用左臂或右臂服务时,始终使用索引为0的数据;当调用双臂服务时，索引0为左臂,索引1为右臂。     [rad]   Deprecated on 1.4.0+~%float64 v                                 # 最大速度       [rad/s]~%float64 acc                               # 最大加速度      [rad/s^2]~%bool is_async                             # 执行方式 true:立即返回,并且可以被打断;false:阻塞执行,等待执行完成后返回.~%int8 arm_type                             # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveJByPose-request>))
  (cl:+ 0
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'pose) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     0 (cl:reduce #'cl:+ (cl:slot-value msg 'q7) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     8
     8
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveJByPose-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveJByPose-request
    (cl:cons ':pose (pose msg))
    (cl:cons ':q7 (q7 msg))
    (cl:cons ':v (v msg))
    (cl:cons ':acc (acc msg))
    (cl:cons ':is_async (is_async msg))
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude MoveJByPose-response.msg.html

(cl:defclass <MoveJByPose-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass MoveJByPose-response (<MoveJByPose-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveJByPose-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveJByPose-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveJByPose-response> is deprecated: use upperlimb-srv:MoveJByPose-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MoveJByPose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MoveJByPose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveJByPose-response>) ostream)
  "Serializes a message object of type '<MoveJByPose-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveJByPose-response>) istream)
  "Deserializes a message object of type '<MoveJByPose-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveJByPose-response>)))
  "Returns string type for a service object of type '<MoveJByPose-response>"
  "upperlimb/MoveJByPoseResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJByPose-response)))
  "Returns string type for a service object of type 'MoveJByPose-response"
  "upperlimb/MoveJByPoseResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveJByPose-response>)))
  "Returns md5sum for a message object of type '<MoveJByPose-response>"
  "84670065286d2e0994d5de72f31b8575")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveJByPose-response)))
  "Returns md5sum for a message object of type 'MoveJByPose-response"
  "84670065286d2e0994d5de72f31b8575")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveJByPose-response>)))
  "Returns full string definition for message of type '<MoveJByPose-response>"
  (cl:format cl:nil "bool success                              # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                            # 提示信息~%~%~%~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveJByPose-response)))
  "Returns full string definition for message of type 'MoveJByPose-response"
  (cl:format cl:nil "bool success                              # 执行结果,该结果只反映命令的调用结果,并不能代表动作是否执行到位   ~%string message                            # 提示信息~%~%~%~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveJByPose-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveJByPose-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveJByPose-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MoveJByPose)))
  'MoveJByPose-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MoveJByPose)))
  'MoveJByPose-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveJByPose)))
  "Returns string type for a service object of type '<MoveJByPose>"
  "upperlimb/MoveJByPose")