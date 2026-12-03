; Auto-generated. Do not edit!


(cl:in-package upperlimb-msg)


;//! \htmlinclude SpeedJ.msg.html

(cl:defclass <SpeedJ> (roslisp-msg-protocol:ros-message)
  ((joint_speed
    :reader joint_speed
    :initarg :joint_speed
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (acc
    :reader acc
    :initarg :acc
    :type cl:float
    :initform 0.0)
   (arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass SpeedJ (<SpeedJ>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SpeedJ>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SpeedJ)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-msg:<SpeedJ> is deprecated: use upperlimb-msg:SpeedJ instead.")))

(cl:ensure-generic-function 'joint_speed-val :lambda-list '(m))
(cl:defmethod joint_speed-val ((m <SpeedJ>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:joint_speed-val is deprecated.  Use upperlimb-msg:joint_speed instead.")
  (joint_speed m))

(cl:ensure-generic-function 'acc-val :lambda-list '(m))
(cl:defmethod acc-val ((m <SpeedJ>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:acc-val is deprecated.  Use upperlimb-msg:acc instead.")
  (acc m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <SpeedJ>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-msg:arm_type-val is deprecated.  Use upperlimb-msg:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SpeedJ>) ostream)
  "Serializes a message object of type '<SpeedJ>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'joint_speed))))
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
   (cl:slot-value msg 'joint_speed))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'acc))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SpeedJ>) istream)
  "Deserializes a message object of type '<SpeedJ>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'joint_speed) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'joint_speed)))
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
    (cl:setf (cl:slot-value msg 'acc) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SpeedJ>)))
  "Returns string type for a message object of type '<SpeedJ>"
  "upperlimb/SpeedJ")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SpeedJ)))
  "Returns string type for a message object of type 'SpeedJ"
  "upperlimb/SpeedJ")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SpeedJ>)))
  "Returns md5sum for a message object of type '<SpeedJ>"
  "99896ec8a882562e8d7fd1ef27647d61")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SpeedJ)))
  "Returns md5sum for a message object of type 'SpeedJ"
  "99896ec8a882562e8d7fd1ef27647d61")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SpeedJ>)))
  "Returns full string definition for message of type '<SpeedJ>"
  (cl:format cl:nil "float64[] joint_speed    # 目标关节速度         [rad/s]~%float64 acc              # 最大加速度           [rad/s^2]~%int8 arm_type            # 机器人身体部位~%~%~%~%~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SpeedJ)))
  "Returns full string definition for message of type 'SpeedJ"
  (cl:format cl:nil "float64[] joint_speed    # 目标关节速度         [rad/s]~%float64 acc              # 最大加速度           [rad/s^2]~%int8 arm_type            # 机器人身体部位~%~%~%~%~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SpeedJ>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'joint_speed) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     8
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SpeedJ>))
  "Converts a ROS message object to a list"
  (cl:list 'SpeedJ
    (cl:cons ':joint_speed (joint_speed msg))
    (cl:cons ':acc (acc msg))
    (cl:cons ':arm_type (arm_type msg))
))
