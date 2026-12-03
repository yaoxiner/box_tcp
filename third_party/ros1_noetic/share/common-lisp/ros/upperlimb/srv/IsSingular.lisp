; Auto-generated. Do not edit!


(cl:in-package upperlimb-srv)


;//! \htmlinclude IsSingular-request.msg.html

(cl:defclass <IsSingular-request> (roslisp-msg-protocol:ros-message)
  ((joints
    :reader joints
    :initarg :joints
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (arm_type
    :reader arm_type
    :initarg :arm_type
    :type cl:fixnum
    :initform 0))
)

(cl:defclass IsSingular-request (<IsSingular-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <IsSingular-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'IsSingular-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<IsSingular-request> is deprecated: use upperlimb-srv:IsSingular-request instead.")))

(cl:ensure-generic-function 'joints-val :lambda-list '(m))
(cl:defmethod joints-val ((m <IsSingular-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:joints-val is deprecated.  Use upperlimb-srv:joints instead.")
  (joints m))

(cl:ensure-generic-function 'arm_type-val :lambda-list '(m))
(cl:defmethod arm_type-val ((m <IsSingular-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:arm_type-val is deprecated.  Use upperlimb-srv:arm_type instead.")
  (arm_type m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <IsSingular-request>) ostream)
  "Serializes a message object of type '<IsSingular-request>"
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
  (cl:let* ((signed (cl:slot-value msg 'arm_type)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <IsSingular-request>) istream)
  "Deserializes a message object of type '<IsSingular-request>"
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
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'arm_type) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<IsSingular-request>)))
  "Returns string type for a service object of type '<IsSingular-request>"
  "upperlimb/IsSingularRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'IsSingular-request)))
  "Returns string type for a service object of type 'IsSingular-request"
  "upperlimb/IsSingularRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<IsSingular-request>)))
  "Returns md5sum for a message object of type '<IsSingular-request>"
  "e9f2bdd7acd291d53796d48ba441ff1d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'IsSingular-request)))
  "Returns md5sum for a message object of type 'IsSingular-request"
  "e9f2bdd7acd291d53796d48ba441ff1d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<IsSingular-request>)))
  "Returns full string definition for message of type '<IsSingular-request>"
  (cl:format cl:nil "float64[] joints                     # 手臂关节数据      [rad]~%int8 arm_type                        # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'IsSingular-request)))
  "Returns full string definition for message of type 'IsSingular-request"
  (cl:format cl:nil "float64[] joints                     # 手臂关节数据      [rad]~%int8 arm_type                        # 参与笛卡尔空间规划的机器人身体部位(必须有左臂或右臂或双臂的索引). 仅当全身控制时有用,用来指定当前要控制的目标部位,可以通过8421码进行叠加。参考 ArmTypeEnum.msg Add on 1.4.0+~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <IsSingular-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'joints) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <IsSingular-request>))
  "Converts a ROS message object to a list"
  (cl:list 'IsSingular-request
    (cl:cons ':joints (joints msg))
    (cl:cons ':arm_type (arm_type msg))
))
;//! \htmlinclude IsSingular-response.msg.html

(cl:defclass <IsSingular-response> (roslisp-msg-protocol:ros-message)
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
   (is_singular
    :reader is_singular
    :initarg :is_singular
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass IsSingular-response (<IsSingular-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <IsSingular-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'IsSingular-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name upperlimb-srv:<IsSingular-response> is deprecated: use upperlimb-srv:IsSingular-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <IsSingular-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:success-val is deprecated.  Use upperlimb-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <IsSingular-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:message-val is deprecated.  Use upperlimb-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'is_singular-val :lambda-list '(m))
(cl:defmethod is_singular-val ((m <IsSingular-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader upperlimb-srv:is_singular-val is deprecated.  Use upperlimb-srv:is_singular instead.")
  (is_singular m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <IsSingular-response>) ostream)
  "Serializes a message object of type '<IsSingular-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_singular) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <IsSingular-response>) istream)
  "Deserializes a message object of type '<IsSingular-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'is_singular) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<IsSingular-response>)))
  "Returns string type for a service object of type '<IsSingular-response>"
  "upperlimb/IsSingularResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'IsSingular-response)))
  "Returns string type for a service object of type 'IsSingular-response"
  "upperlimb/IsSingularResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<IsSingular-response>)))
  "Returns md5sum for a message object of type '<IsSingular-response>"
  "e9f2bdd7acd291d53796d48ba441ff1d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'IsSingular-response)))
  "Returns md5sum for a message object of type 'IsSingular-response"
  "e9f2bdd7acd291d53796d48ba441ff1d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<IsSingular-response>)))
  "Returns full string definition for message of type '<IsSingular-response>"
  (cl:format cl:nil "bool success~%string message~%bool is_singular                     # 请求的手臂关节是否在奇异位置~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'IsSingular-response)))
  "Returns full string definition for message of type 'IsSingular-response"
  (cl:format cl:nil "bool success~%string message~%bool is_singular                     # 请求的手臂关节是否在奇异位置~%~%~%~%#* robot model - arm type joint data length~%#* ------------------------------------------------~%#* | ID | ArmType   | WA1 | U1 | I2 | WA2 |~%#* ------------------------------------------------~%#* | 1  | LEFT_ARM  |  7  | 7  | 7  |  8  |~%#* | 2  | RIGHT_ARM |  7  | 7  | 7  |  8  |~%#* | 4  | NECK      |  2  | 2  | 2  |  2  |~%#* | 8  | WAIST     |  2  | 1  | 2  |  4  |~%#* | 16 | LIFT      |  1  | 0  | 0  |  0  |~%#* ------------------------------------------------~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <IsSingular-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <IsSingular-response>))
  "Converts a ROS message object to a list"
  (cl:list 'IsSingular-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
    (cl:cons ':is_singular (is_singular msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'IsSingular)))
  'IsSingular-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'IsSingular)))
  'IsSingular-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'IsSingular)))
  "Returns string type for a service object of type '<IsSingular>"
  "upperlimb/IsSingular")