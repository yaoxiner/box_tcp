; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude MoveLByPath-request.msg.html

(cl:defclass <MoveLByPath-request> (roslisp-msg-protocol:ros-message)
  ((left_arm_path
    :reader left_arm_path
    :initarg :left_arm_path
    :type (cl:vector geometry_msgs-msg:Pose)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Pose :initial-element (cl:make-instance 'geometry_msgs-msg:Pose)))
   (right_arm_path
    :reader right_arm_path
    :initarg :right_arm_path
    :type (cl:vector geometry_msgs-msg:Pose)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Pose :initial-element (cl:make-instance 'geometry_msgs-msg:Pose)))
   (time
    :reader time
    :initarg :time
    :type cl:float
    :initform 0.0)
   (timestamp
    :reader timestamp
    :initarg :timestamp
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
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

(cl:defclass MoveLByPath-request (<MoveLByPath-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveLByPath-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveLByPath-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveLByPath-request> is deprecated: use upperlimb-srv:MoveLByPath-request instead.")))

(cl:ensure-generic-function 'left_arm_path-val :lambda-list '(m))
(cl:defmethod left_arm_path-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:left_arm_path-val is deprecated.  Use upperlimb-srv:left_arm_path instead.")
  (left_arm_path m))

(cl:ensure-generic-function 'right_arm_path-val :lambda-list '(m))
(cl:defmethod right_arm_path-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:right_arm_path-val is deprecated.  Use upperlimb-srv:right_arm_path instead.")
  (right_arm_path m))

(cl:ensure-generic-function 'time-val :lambda-list '(m))
(cl:defmethod time-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:time-val is deprecated.  Use upperlimb-srv:time instead.")
  (time m))

(cl:ensure-generic-function 'timestamp-val :lambda-list '(m))
(cl:defmethod timestamp-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:timestamp-val is deprecated.  Use upperlimb-srv:timestamp instead.")
  (timestamp m))

(cl:ensure-generic-function 'is_async-val :lambda-list '(m))
(cl:defmethod is_async-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:is_async-val is deprecated.  Use upperlimb-srv:is_async instead.")
  (is_async m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <MoveLByPath-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveLByPath-request>) ostream)
  "Serializes a message object of type '<MoveLByPath-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'left_arm_path))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'left_arm_path))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'right_arm_path))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'right_arm_path))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'timestamp))))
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
   (cl:slot-value msg 'timestamp))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_async) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveLByPath-request>) istream)
  "Deserializes a message object of type '<MoveLByPath-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'left_arm_path) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'left_arm_path)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Pose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'right_arm_path) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'right_arm_path)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Pose))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'time) (roslisp-utils:decode-double-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'timestamp) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'timestamp)))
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
    (cl:setf (cl:slot-value msg 'is_async) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveLByPath-request>)))
  "Returns string type for a service object of type '<MoveLByPath-request>"
  "upperlimb/MoveLByPathRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveLByPath-request)))
  "Returns string type for a service object of type 'MoveLByPath-request"
  "upperlimb/MoveLByPathRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveLByPath-request>)))
  "Returns md5sum for a message object of type '<MoveLByPath-request>"
  "873f41e5f1e990d9cb6b45548e8191b9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveLByPath-request)))
  "Returns md5sum for a message object of type 'MoveLByPath-request"
  "873f41e5f1e990d9cb6b45548e8191b9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveLByPath-request>)))
  "Returns full string definition for message of type '<MoveLByPath-request>"
  (cl:format cl:nil "geometry_msgs/Pose[] left_arm_path              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 ~%geometry_msgs/Pose[] right_arm_path             # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 ~%float64 time                                    # 运行总时间 [s]    当指定总时间时 忽略时间戳参数~%float64[] timestamp                             # 每一个关节角路径对应的时间戳 [s]~%bool is_async                                   # 是否同步运行~%int8 arm_type                                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveLByPath-request)))
  "Returns full string definition for message of type 'MoveLByPath-request"
  (cl:format cl:nil "geometry_msgs/Pose[] left_arm_path              # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 ~%geometry_msgs/Pose[] right_arm_path             # 位姿数组,当控制单臂时始终使用索引为0的数据,当控制双臂时索引0为左臂,索引1为右臂 ~%float64 time                                    # 运行总时间 [s]    当指定总时间时 忽略时间戳参数~%float64[] timestamp                             # 每一个关节角路径对应的时间戳 [s]~%bool is_async                                   # 是否同步运行~%int8 arm_type                                   # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveLByPath-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'left_arm_path) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'right_arm_path) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     8
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'timestamp) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveLByPath-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveLByPath-request
    (cl:cons ':left_arm_path (left_arm_path msg))
    (cl:cons ':right_arm_path (right_arm_path msg))
    (cl:cons ':time (time msg))
    (cl:cons ':timestamp (timestamp msg))
    (cl:cons ':is_async (is_async msg))
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude MoveLByPath-response.msg.html

(cl:defclass <MoveLByPath-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass MoveLByPath-response (<MoveLByPath-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveLByPath-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveLByPath-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<MoveLByPath-response> is deprecated: use upperlimb-srv:MoveLByPath-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <MoveLByPath-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MoveLByPath-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveLByPath-response>) ostream)
  "Serializes a message object of type '<MoveLByPath-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveLByPath-response>) istream)
  "Deserializes a message object of type '<MoveLByPath-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveLByPath-response>)))
  "Returns string type for a service object of type '<MoveLByPath-response>"
  "upperlimb/MoveLByPathResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveLByPath-response)))
  "Returns string type for a service object of type 'MoveLByPath-response"
  "upperlimb/MoveLByPathResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveLByPath-response>)))
  "Returns md5sum for a message object of type '<MoveLByPath-response>"
  "873f41e5f1e990d9cb6b45548e8191b9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveLByPath-response)))
  "Returns md5sum for a message object of type 'MoveLByPath-response"
  "873f41e5f1e990d9cb6b45548e8191b9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveLByPath-response>)))
  "Returns full string definition for message of type '<MoveLByPath-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveLByPath-response)))
  "Returns full string definition for message of type 'MoveLByPath-response"
  (cl:format cl:nil "bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveLByPath-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveLByPath-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveLByPath-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MoveLByPath)))
  'MoveLByPath-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MoveLByPath)))
  'MoveLByPath-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveLByPath)))
  "Returns string type for a service object of type '<MoveLByPath>"
  "upperlimb/MoveLByPath")